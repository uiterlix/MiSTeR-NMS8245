//============================================================================
//  WD2793 disk controller of the NMS 8245, with one 3.5" DS drive
//
//  Registers (7FF8-7FFB, FDC-CS from the gate array):
//    0  read: status        write: command
//    1  track
//    2  sector
//    3  data
//  The side, drive select and motor latches at 7FFC/7FFD and the DRQ/INTRQ
//  status at 7FFF are in the M60003A gate array (m60003a.sv); this module
//  gets their output lines SIDE-SL, DS0 and MOTOR-ON, as the drive does.
//
//  The WD2793 follows openMSX WD2793.cc, the drive RealDrive.cc, as closely
//  as possible: same state machine, same timing. Time is counted in
//  microseconds, which makes everything exact: a rotation is 200000 us
//  (300 rpm), the index pulse 4000 us, a byte on the 6250-byte standard
//  track 32 us, step rates 6/12/20/30 ms, the E delay 30 ms, head unload
//  after 3 s. The drive's angle is a counter in the same microseconds.
//
//  Deliberate difference: with the motor off openMSX lets a sector search
//  run on the last track that was read (a model artefact); here no sector
//  passes the head, as on the real machine (the WD2793 waits for index
//  pulses).
//
//  The track under the head is held by fdd_image.sv. If the controller
//  needs it while it is still being read from the SD card, time (this
//  module's microseconds, and with it the disk rotation) holds still.
//============================================================================

module philips_fdc #(parameter int CLK_HZ = 21328125)   // master clock (NMS 8245: 21.328125 MHz)
(
	input             clk,            // master clock, CLK_HZ
	input             reset,

	input             sel,            // FDC-CS
	input       [1:0] a,
	input             rd,             // level
	input             wr,             // one-clock strobe
	input       [7:0] din,
	output reg  [7:0] dout,
	output            drq_o,          // DRQ
	output            intrq_o,        // INTRQ
	output            led,

	// drive lines from the gate array
	input             side_sl,
	input             ds0,
	input             motor_on,
	output            dskchg,         // disk changed flag (see m60003a.sv)
	input             dskchg_rd,

	input             img_mounted,
	input             img_readonly,
	input      [63:0] img_size,
	output     [31:0] sd_lba,
	output      [5:0] sd_blk_cnt,
	output            sd_rd,
	output            sd_wr,
	input             sd_ack,
	input      [13:0] sd_buff_addr,
	input       [7:0] sd_buff_dout,
	output      [7:0] sd_buff_din,
	input             sd_buff_wr
);

localparam [17:0] ROT_US = 18'd200000;
localparam [17:0] IDX_US = 18'd4000;
localparam [12:0] TRK_LEN = 13'd6250;
localparam [31:0] HLD_IDLE = 32'd3000000;

localparam [7:0] BUSY = 8'h01, INDEX = 8'h02, S_DRQ = 8'h02, TRACK00 = 8'h04, LOST_DATA = 8'h04,
                 CRC_ERROR = 8'h08, SEEK_ERROR = 8'h10, RNF = 8'h10, HEAD_LOADED = 8'h20,
                 RECORD_TYPE = 8'h20, WRITE_PROT = 8'h40, NOT_READY = 8'h80;

function [15:0] crc_byte(input [15:0] c, input [7:0] d);
	integer i;
	reg [15:0] r;
	begin
		r = c ^ {d, 8'h00};
		for(i = 0; i < 8; i = i + 1) r = r[15] ? ({r[14:0], 1'b0} ^ 16'h1021) : {r[14:0], 1'b0};
		crc_byte = r;
	end
endfunction

localparam [15:0] CRC_A1x2 = crc_byte(crc_byte(16'hFFFF, 8'hA1), 8'hA1);
localparam [15:0] CRC_A1x3 = crc_byte(CRC_A1x2, 8'hA1);
localparam [15:0] CRC_IAM  = crc_byte(CRC_A1x3, 8'hFE);
localparam [15:0] CRC_DAM  = crc_byte(CRC_A1x3, 8'hFB);
localparam [15:0] CRC_DDAM = crc_byte(CRC_A1x3, 8'hF8);

function [12:0] wrap(input [13:0] x);
	wrap = (x >= {1'b0, TRK_LEN}) ? 13'(x - {1'b0, TRK_LEN}) : x[12:0];
endfunction

// a <= b on the free-running microsecond clock
function le(input [31:0] x, input [31:0] y);
	le = ~(y - x) >> 31;
endfunction

//----------------------------------------------------------------------------
// Microseconds
//----------------------------------------------------------------------------
reg  [24:0] us_acc;
reg  [31:0] now;
reg  [17:0] angle;
wire        pause;
wire        motor_a;

always @(posedge clk) begin
	if(reset) begin
		us_acc <= 0;
		now    <= 0;
	end
	else if(!pause) begin
		if(us_acc >= 25'(CLK_HZ - 1000000)) begin
			us_acc <= us_acc - 25'(CLK_HZ - 1000000);
			now    <= now + 1'd1;
			if(motor_a) angle <= (angle == ROT_US - 1'd1) ? 18'd0 : angle + 1'd1;
		end
		else us_acc <= us_acc + 25'd1000000;
	end
end

//----------------------------------------------------------------------------
// Drive A and the Philips glue
//----------------------------------------------------------------------------
reg        side_a;            // side seen by drive A (follows SIDE-SL while selected)
reg        side_l, ds0_l, motor_l;    // the lines one clock ago
reg  [6:0] head;
reg        changed;
wire       inserted, readonly, mounted, trk_valid;

wire sel_a    = ds0;
assign motor_a = sel_a & motor_on;
assign led     = motor_a;

// READY (pin 32) is tied to +5 V on the NMS 8245 main board (service manual
// page 18): the controller never sees a drive that is not ready, and the
// drive cable has no READY line. Without a disk (or with the motor off)
// there are no index pulses, so a type II command waits until the disk ROM
// gives up and sends Force Interrupt. (openMSX: ready = disk inserted.)
wire ready    = 1'b1;
wire idx_ok   = motor_a & inserted;
wire index_p  = idx_ok & (angle < IDX_US);
wire track00  = motor_a & (head == 0);                        // Philips: signals need the motor
wire wprot    = sel_a ? (motor_a & (readonly | ~inserted)) : 1'b1;

// start of the n-th index pulse from now (motor on, disk in)
function [31:0] idx_time(input [31:0] t, input [17:0] ang, input [2:0] n);
	idx_time = t + {14'd0, ROT_US - ang} + {14'd0, ROT_US} * (n - 1'd1);
endfunction

//----------------------------------------------------------------------------
// Track RAM port (fdd_image)
//----------------------------------------------------------------------------
reg  [12:0] e_addr;
reg         e_rd;
reg         wq_valid;
reg  [12:0] wq_addr;
reg   [8:0] wq_data;
reg         fetch_req;
reg  [12:0] fetch_addr;
wire  [8:0] ram_q;

wire ram_ready = ~motor_a | trk_valid;
wire wq_go     = wq_valid & ~fetch_req & ram_ready;
wire er_go     = e_rd & ~fetch_req & ~wq_valid & ram_ready;
wire [12:0] ra_addr = fetch_req ? fetch_addr : wq_valid ? wq_addr : e_addr;
wire        ra_we   = wq_go & motor_a;
wire  [8:0] rq      = motor_a ? ram_q : 9'd0;                 // motor off: the track is gone

reg e_qv, f_qv;
always @(posedge clk) begin
	e_qv <= er_go;
	f_qv <= fetch_req;
end

assign pause = (e_rd | wq_valid) & ~ram_ready;

reg  img_inval, img_reload, img_flush;

fdd_image image
(
	.clk(clk),
	.reset(reset),
	.img_mounted(img_mounted),
	.img_readonly(img_readonly),
	.img_size(img_size),
	.sd_lba(sd_lba),
	.sd_blk_cnt(sd_blk_cnt),
	.sd_rd(sd_rd),
	.sd_wr(sd_wr),
	.sd_ack(sd_ack),
	.sd_buff_addr(sd_buff_addr),
	.sd_buff_dout(sd_buff_dout),
	.sd_buff_din(sd_buff_din),
	.sd_buff_wr(sd_buff_wr),
	.inserted(inserted),
	.readonly(readonly),
	.mounted(mounted),
	.motor(motor_a),
	.cyl(head),
	.side(side_a),
	.inval(img_inval),
	.reload(img_reload),
	.flush(img_flush),
	.valid(trk_valid),
	.a_addr(ra_addr),
	.a_we(ra_we),
	.a_wdata(wq_data),
	.a_q(ram_q)
);

//----------------------------------------------------------------------------
// WD2793 state
//----------------------------------------------------------------------------
localparam [3:0] EV_NONE = 0, EV_SEEK = 1, EV_T2_LOADED = 2, EV_T2_NOT_FOUND = 3, EV_T2_ROTATED = 4,
                 EV_CHECK_WRITE = 5, EV_PRE_WRITE = 6, EV_WRITE_SECTOR = 7, EV_POST_WRITE = 8,
                 EV_T3_LOADED = 9, EV_T3_ROTATED = 10, EV_WRITE_TRACK = 11, EV_READ_TRACK = 12;

reg  [7:0] cmd, status, trk, sec, dreg, dout_reg;
reg        dir_in, drq_on, imm_irq, hld_on, wait_index, p5_inf, written, last_a1, last_crc;
reg  [1:0] irq_mode;                       // 0 off, 1 on, 2 at irq_at
reg [31:0] drq_at, irq_at, hld_at, ev_at, pulse5;
reg  [3:0] ev;
reg [12:0] cur, avail;
reg [15:0] crc;

// sector found by the last search (RawTrack::Sector)
reg [12:0] s_fe;                           // position of the FE byte
reg  [7:0] s_trk, s_sec, s_n;
reg        s_crcerr, s_has, s_del;
reg [12:0] s_data;                         // first data byte
reg  [5:0] s_gap;                          // dataIdx - addrIdx

wire drq = drq_on & le(drq_at, now);
wire irq = imm_irq | (irq_mode == 2'd1) | ((irq_mode == 2'd2) & le(irq_at, now));
wire hld = hld_on & le(hld_at, now) & ~le(hld_at + HLD_IDLE, now);

assign drq_o   = drq;
assign intrq_o = irq;
assign dskchg  = changed;

wire is_type1  = ~cmd[7];
wire is_type4  = (cmd[7:4] == 4'hD);
wire is_rdsec  = (cmd[7:5] == 3'b100);
wire is_wrsec  = (cmd[7:5] == 3'b101);
wire is_rdaddr = (cmd[7:4] == 4'hC);
wire is_rdtrk  = (cmd[7:4] == 4'hE);
wire is_wrtrk  = (cmd[7:4] == 4'hF);

reg [7:0] st_peek;
always @* begin
	st_peek = status;
	if(is_type1 | is_type4) begin
		st_peek = st_peek & ~(INDEX | TRACK00 | HEAD_LOADED | WRITE_PROT);
		if(index_p) st_peek = st_peek | INDEX;
		if(track00) st_peek = st_peek | TRACK00;
		if(hld)     st_peek = st_peek | HEAD_LOADED;
		if(wprot)   st_peek = st_peek | WRITE_PROT;
	end
	else st_peek = drq ? (st_peek | S_DRQ) : (st_peek & ~S_DRQ);
	st_peek = ready ? (st_peek & ~NOT_READY) : (st_peek | NOT_READY);
end

always @* begin
	case(a)
		2'd0: dout = st_peek;
		2'd1: dout = trk;
		2'd2: dout = sec;
		2'd3: dout = dreg;
	endcase
end

//----------------------------------------------------------------------------
// Engine: everything openMSX does at one moment in time, done in a burst of
// clocks. n_* are the next values of the WD2793 registers; the tasks below
// mirror the methods of WD2793.cc and change n_*.
//----------------------------------------------------------------------------
localparam [3:0] E_IDLE = 0, E_SCAN = 1, E_DEC = 2, E_DMARK = 3, E_RDSEC = 4, E_EOS = 5,
                 E_QUIRK = 6, E_QCHK = 7, E_CRC = 8;
localparam [2:0] R_T2SEARCH = 0, R_RDADDR = 1, R_T2ROT = 2, R_T3ROT = 3, R_QUIRK = 4;

reg  [3:0] e_state;
reg  [2:0] e_ret;
reg        ph;
reg [31:0] t_act;
reg [17:0] a_act;
reg [12:0] sc_pos, sc_cnt;
reg  [5:0] dk;
reg [47:0] hdr;
reg [23:0] win;
reg [12:0] crc_ptr, crc_left;
reg [15:0] disk_crc;

// pending actions
reg        cmd_pend, eos_pend, idx_pend;
reg  [7:0] cmd_val;
reg [31:0] cmd_t, eos_t, idx_t;
reg [17:0] cmd_ang, eos_ang, idx_ang;

// CPU access edges
reg  rd_q;
wire rd_s = sel & rd & ~rd_q;
reg  chg_clr;                               // 7FFD read: clear the flag when the read ends
reg  fetch_pend;                            // data byte read: dreg <= rq when f_qv
reg  rd_trk_end;

// next state
reg  [7:0] n_cmd, n_status, n_trk, n_sec, n_dreg, n_dout_reg;
reg        n_dir_in, n_drq_on, n_imm_irq, n_hld_on, n_wait_index, n_p5_inf, n_written, n_last_a1, n_last_crc;
reg  [1:0] n_irq_mode;
reg [31:0] n_drq_at, n_irq_at, n_hld_at, n_ev_at, n_pulse5;
reg  [3:0] n_ev;
reg [12:0] n_cur, n_avail;
reg [15:0] n_crc;
reg  [6:0] n_head;
reg        n_flush, n_reload, n_inval;
reg  [3:0] n_e_state;
reg  [2:0] n_e_ret;
reg [12:0] n_sc_pos, n_sc_cnt;
reg        n_wq_valid;
reg [12:0] n_wq_addr;
reg  [8:0] n_wq_data;
reg [31:0] next_t;
reg [17:0] sa;
reg [18:0] dlt;
reg  [7:0] v, crc2;
reg        prev_a1, idam;
reg [31:0] diff;
reg [12:0] k;
reg [12:0] n_crc_ptr, n_crc_left;
reg        x_crcerr, x_has, x_del;         // decode results of this clock
reg [12:0] x_data;
reg  [5:0] x_gap;

task end_cmd(input [31:0] t);
	begin
		if(n_hld_on && le(n_hld_at, t) && !le(n_hld_at + HLD_IDLE, t)) n_hld_at = t;
		n_drq_on   = 0;
		n_irq_mode = 2'd1;
		n_status   = n_status & ~BUSY;
	end
endtask

task post_write(input [12:0] addr, input [8:0] data);
	begin
		n_wq_valid = 1;
		n_wq_addr  = addr;
		n_wq_data  = data;
	end
endtask

task schedule(input [3:0] e, input [31:0] t);
	begin
		n_ev    = e;
		n_ev_at = t;
	end
endtask

// drive.step(): only drive A has a mechanism
task drive_step(input dir);
	begin
		if(sel_a) begin
			if(dir) begin if(n_head < 7'd85) n_head = n_head + 1'd1; end
			else    begin if(n_head > 7'd0)  n_head = n_head - 1'd1; end
			n_inval = 1;
		end
	end
endtask

task step(input [31:0] t);
	begin
		if(n_cmd[4] || n_cmd[7:5] == 3'b000) n_trk = n_dir_in ? n_trk + 1'd1 : n_trk - 1'd1;
		if(!n_dir_in && track00) begin
			n_trk = 0;
			end_cmd(t);                         // endType1Cmd: verify is not emulated
		end
		else begin
			drive_step(n_dir_in);
			case(n_cmd[1:0])
				2'd0: schedule(EV_SEEK, t + 32'd6000);
				2'd1: schedule(EV_SEEK, t + 32'd12000);
				2'd2: schedule(EV_SEEK, t + 32'd20000);
				2'd3: schedule(EV_SEEK, t + 32'd30000);
			endcase
		end
	end
endtask

task seek(input [31:0] t);
	begin
		if(n_trk == n_dreg) end_cmd(t);
		else begin
			n_dir_in = (n_dreg > n_trk);
			step(t);
		end
	end
endtask

// getNextSector(): scan for the next address mark
task search(input [31:0] t, input [17:0] ang, input [2:0] ret);
	reg [12:0] s;
	begin
		s = 13'((ang + 18'd31) >> 5) + 13'd4;
		n_sc_pos  = (s >= TRK_LEN) ? 13'd0 : s;
		n_sc_cnt  = TRK_LEN;
		n_e_state = E_SCAN;
		n_e_ret   = ret;
	end
endtask

task type2_loaded(input [31:0] t, input [17:0] ang);
	begin
		if(n_cmd[7:5] == 3'b101 && wprot) begin
			n_status = n_status | WRITE_PROT;
			end_cmd(t);
		end
		else begin
			n_p5_inf = ~idx_ok;
			n_pulse5 = idx_time(t, ang, 3'd5);
			search(t, ang, R_T2SEARCH);
		end
	end
endtask

task start_type1(input [31:0] t);
	begin
		n_status = (n_status & ~(SEEK_ERROR | CRC_ERROR)) | BUSY;
		if(n_cmd[3]) begin n_hld_on = 1; n_hld_at = t; end
		else n_hld_on = 0;
		case(n_cmd[7:4])
			4'h0: begin n_trk = 8'hFF; n_dreg = 8'h00; seek(t); end
			4'h1: seek(t);
			4'h2, 4'h3: step(t);
			4'h4, 4'h5: begin n_dir_in = 1; step(t); end
			default:    begin n_dir_in = 0; step(t); end
		endcase
	end
endtask

task start_type2(input [31:0] t, input [17:0] ang);
	begin
		n_status  = (n_status & ~(LOST_DATA | RNF | RECORD_TYPE | WRITE_PROT)) | BUSY;
		n_written = 0;
		if(!ready) end_cmd(t);
		else begin
			n_hld_on = 1; n_hld_at = t;
			if(n_cmd[2]) schedule(EV_T2_LOADED, t + 32'd30000);
			else type2_loaded(t, ang);
		end
	end
endtask

task type3_loaded(input [31:0] t, input [17:0] ang);
	begin
		if(n_cmd[7:4] == 4'hF && wprot) begin
			n_status = n_status | WRITE_PROT;
			end_cmd(t);
		end
		else if(n_cmd[7:4] == 4'hC) search(t, ang, R_RDADDR);
		else if(!idx_ok) end_cmd(t);
		else schedule(EV_T3_ROTATED, idx_time(t, ang, 3'd1));
	end
endtask

task start_type3(input [31:0] t, input [17:0] ang);
	begin
		n_status = (n_status & ~(LOST_DATA | RNF | RECORD_TYPE)) | BUSY;
		if(!ready) end_cmd(t);
		else begin
			if(n_cmd[7:4] == 4'hF) begin n_drq_on = 1; n_drq_at = t; end
			n_hld_on = 1; n_hld_at = t;
			if(n_cmd[2]) schedule(EV_T3_LOADED, t + 32'd30000);
			else type3_loaded(t, ang);
		end
	end
endtask

task start_type4(input [31:0] t, input [17:0] ang);
	begin
		if(n_cmd[3:0] == 4'd0) n_imm_irq = 0;
		if(n_cmd[2] && ready && idx_ok) begin
			n_irq_mode = 2'd2;
			n_irq_at   = idx_time(t, ang, 3'd1);
		end
		if(n_cmd[3]) n_imm_irq = 1;
		n_drq_on = 0;
		n_status = n_status & ~BUSY;
	end
endtask

task set_command(input [7:0] val, input [31:0] t, input [17:0] ang);
	begin
		if(n_cmd[7:5] == 3'b101 || n_cmd[7:4] == 4'hF) n_flush = 1;
		n_ev         = EV_NONE;
		n_wait_index = 0;
		n_cmd        = val;
		n_irq_mode   = 2'd0;
		casez(val[7:4])
			4'b0???:          start_type1(t);
			4'b10??:          start_type2(t, ang);
			4'hD:             start_type4(t, ang);
			default:          start_type3(t, ang);
		endcase
	end
endtask

// after the sector search (scan result in found/p)
task search_done(input found, input [12:0] p);
	begin
		sa  = 18'({5'd0, p} + 18'd1) << 5;                   // angle of the C byte
		dlt = {1'b0, sa} - {1'b0, a_act};
		if($signed(dlt) < 4) dlt = dlt + {1'b0, ROT_US};
		next_t = t_act + {13'd0, dlt};
		case(e_ret)
			R_T2SEARCH:
				if(found && (n_p5_inf || !le(n_pulse5, next_t))) begin
					s_fe <= p;
					schedule(EV_T2_ROTATED, next_t);
				end
				else if(!n_p5_inf) schedule(EV_T2_NOT_FOUND, n_pulse5);
				else n_wait_index = 1;
			R_RDADDR:
				if(!found) begin
					n_status = n_status | RNF;
					end_cmd(t_act);
				end
				else begin
					s_fe    <= p;
					n_cur   = wrap({1'b0, p} + 14'd1);
					n_avail = 13'd6;
					schedule(EV_T3_ROTATED, next_t);
					n_e_state = E_RDSEC;           // sectorReg = track[addrIdx] (the C byte)
				end
			default: ;
		endcase
	end
endtask

task start_read_sector(input [31:0] t);
	begin
		n_crc    = x_del ? CRC_DDAM : CRC_DAM;
		n_drq_on = 1;
		n_drq_at = t + ({26'd0, x_gap} + 32'd2) * 32'd32;
		n_cur    = x_data;
		n_avail  = 13'd128 << s_n[1:0];
		n_crc_ptr  = x_data;                     // the CRC follows the CPU from here
		n_crc_left = 0;
	end
endtask

task start_write_sector(input [31:0] t);
	begin
		n_drq_on = 1;
		n_drq_at = t + 32'd9 * 32'd32;
		schedule(EV_CHECK_WRITE, t + 32'd17 * 32'd32);
	end
endtask

// after decoding the sector header at s_fe
task decode_done;
	begin
		case(e_ret)
			R_T2ROT: begin
				n_status = x_crcerr ? (n_status | CRC_ERROR) : (n_status & ~CRC_ERROR);
				if(x_crcerr || s_trk != n_trk || s_sec != n_sec || !x_has) search(t_act, a_act, R_T2SEARCH);
				else if(n_cmd[5]) start_write_sector(t_act);
				else start_read_sector(t_act);
			end
			R_T3ROT: begin
				n_drq_on = 1;
				n_drq_at = t_act + 32'd32;
			end
			R_QUIRK: begin
				if(x_has) post_write(wrap({1'b0, x_data} + 14'd6250 - 14'd4), 9'h014);
				if(n_sc_pos == TRK_LEN - 1'd1) n_e_state = E_IDLE;
				else begin n_sc_pos = n_sc_pos + 1'd1; n_e_state = E_QUIRK; end
			end
			default: ;
		endcase
	end
endtask

// event handlers (executeUntil)
task run_event(input [3:0] e, input [31:0] t, input [17:0] ang);
	begin
		n_ev = EV_NONE;
		case(e)
			EV_SEEK:
				if(!n_cmd[7]) begin
					if(n_cmd[7:5] == 3'b000) seek(t);
					else end_cmd(t);
				end
			EV_T2_LOADED:    if(n_cmd[7:6] == 2'b10) type2_loaded(t, ang);
			EV_T2_NOT_FOUND: if(n_cmd[7:6] == 2'b10) begin n_status = n_status | RNF; end_cmd(t); end
			EV_T2_ROTATED:   if(n_cmd[7:6] == 2'b10) begin n_e_state = E_DEC; n_e_ret = R_T2ROT; dk <= 0; end
			EV_CHECK_WRITE:
				if(n_cmd[7:5] == 3'b101) begin
					if(!n_written) begin
						n_status = n_status | LOST_DATA;
						end_cmd(t);
					end
					else begin
						n_cur    = wrap({1'b0, s_fe} + 14'd29);
						n_drq_on = 0;
						n_avail  = 13'd16;
						schedule(EV_PRE_WRITE, t + 32'd12 * 32'd32);
					end
				end
			EV_PRE_WRITE:
				if(n_cmd[7:5] == 3'b101) begin
					n_avail = n_avail - 1'd1;
					if(n_avail != 0) begin
						post_write(n_cur, (n_avail >= 13'd4) ? 9'h000 : 9'h0A1);
						n_cur = wrap({1'b0, n_cur} + 14'd1);
						n_drq_on = 0;
						schedule(EV_PRE_WRITE, t + 32'd32);
					end
					else begin
						v = n_cmd[0] ? 8'hF8 : 8'hFB;
						post_write(n_cur, {1'b0, v});
						n_cur = wrap({1'b0, n_cur} + 14'd1);
						n_crc = crc_byte(CRC_A1x3, v);
						n_dout_reg = n_dreg;
						n_written  = 0;
						n_avail    = 13'd128 << s_n[1:0];
						n_drq_on = 1; n_drq_at = t;
						schedule(EV_WRITE_SECTOR, t + 32'd32);
					end
				end
			EV_WRITE_SECTOR:
				if(n_cmd[7:5] == 3'b101) begin
					post_write(n_cur, {1'b0, n_dout_reg});
					n_cur   = wrap({1'b0, n_cur} + 14'd1);
					n_crc   = crc_byte(n_crc, n_dout_reg);
					n_avail = n_avail - 1'd1;
					if(n_avail != 0) begin
						if(n_written) begin n_dout_reg = n_dreg; n_written = 0; end
						else begin n_dout_reg = 0; n_status = n_status | LOST_DATA; end
						n_drq_on = 1; n_drq_at = t;
						schedule(EV_WRITE_SECTOR, t + 32'd32);
						if(n_avail == 13'd1) n_drq_on = 0;
					end
					else begin
						n_avail  = 13'd3;
						n_drq_on = 0;
						schedule(EV_POST_WRITE, t + 32'd32);
					end
				end
			EV_POST_WRITE:
				if(n_cmd[7:5] == 3'b101) begin
					n_avail = n_avail - 1'd1;
					if(n_avail != 0) begin
						post_write(n_cur, {1'b0, (n_avail == 13'd2) ? n_crc[15:8] : n_crc[7:0]});
						n_cur = wrap({1'b0, n_cur} + 14'd1);
						n_drq_on = 0;
						schedule(EV_POST_WRITE, t + 32'd32);
					end
					else begin
						post_write(n_cur, 9'h0FE);
						n_cur   = wrap({1'b0, n_cur} + 14'd1);
						n_flush = 1;
						if(!n_cmd[4]) end_cmd(t);
						else begin
							n_drq_on = 0;
							n_sec = n_sec + 1'd1;
							type2_loaded(t, ang);
						end
					end
				end
			EV_T3_LOADED:
				if(n_cmd[7:6] == 2'b11 && n_cmd[7:4] != 4'hD) type3_loaded(t, ang);
			EV_T3_ROTATED:
				case(n_cmd[7:4])
					4'hC: begin n_e_state = E_DEC; n_e_ret = R_T3ROT; dk <= 0; end
					4'hE: begin
						n_sc_pos = 0;
						n_cur    = 0;
						n_avail  = TRK_LEN;
						schedule(EV_READ_TRACK, t + 32'd200000);
						n_drq_on = 1;
						n_drq_at = t + 32'd32;
						n_e_state = E_QUIRK;
					end
					4'hF:
						if(!n_written) begin
							n_status = n_status | LOST_DATA;
							end_cmd(t);
						end
						else begin
							n_cur = 0; n_avail = TRK_LEN;
							n_last_a1 = 0; n_last_crc = 0;
							n_dout_reg = n_dreg; n_written = 0;
							n_drq_on = 1; n_drq_at = t;
							schedule(EV_WRITE_TRACK, t + 32'd32);
						end
					default: ;
				endcase
			EV_WRITE_TRACK:
				if(n_cmd[7:4] == 4'hF) begin
					prev_a1 = n_last_a1;
					n_last_a1 = 0;
					v = n_dout_reg; crc2 = 0; idam = 0;
					if(n_last_crc) n_last_crc = 0;
					else if(v == 8'hF5) begin v = 8'hA1; n_last_a1 = 1; n_crc = CRC_A1x2; end
					else if(v == 8'hF6) v = 8'hC2;
					else if(v == 8'hF7) begin v = n_crc[15:8]; crc2 = n_crc[7:0]; n_last_crc = 1; end
					else if(v == 8'hFE) idam = prev_a1;
					post_write(n_cur, {idam, v});
					n_cur   = wrap({1'b0, n_cur} + 14'd1);
					n_crc   = crc_byte(n_crc, v);
					n_avail = n_avail - 1'd1;
					if(n_avail != 0) begin
						n_drq_on = 1; n_drq_at = t;
						schedule(EV_WRITE_TRACK, t + 32'd32);
						if(!n_last_crc) begin
							if(n_written) begin n_dout_reg = n_dreg; n_written = 0; end
							else begin n_dout_reg = 0; n_status = n_status | LOST_DATA; end
						end
						else begin
							n_dout_reg = crc2;
							n_drq_on   = 0;
						end
					end
					else begin
						n_flush = 1;
						end_cmd(t);
					end
				end
			EV_READ_TRACK:
				if(n_cmd[7:4] == 4'hE) begin
					n_reload = 1;
					end_cmd(t);
				end
			default: ;
		endcase
	end
endtask

// angle of the disk at time t (t at most a few microseconds ago)
function [17:0] ang_at(input [31:0] t);
	reg [17:0] d;
	begin
		d = 18'(now - t);
		if(!motor_a) ang_at = angle;
		else ang_at = (angle >= d) ? angle - d : angle + ROT_US - d;
	end
endfunction

always @(posedge clk) begin
	rd_q       <= sel & rd;
	side_l     <= side_sl;
	ds0_l      <= ds0;
	motor_l    <= motor_on;
	img_inval  <= 0;
	img_reload <= 0;
	img_flush  <= 0;
	fetch_req  <= 0;
	if(er_go) e_rd <= 0;
	if(wq_go) wq_valid <= 0;

	n_cmd = cmd; n_status = status; n_trk = trk; n_sec = sec; n_dreg = dreg; n_dout_reg = dout_reg;
	n_dir_in = dir_in; n_drq_on = drq_on; n_imm_irq = imm_irq; n_hld_on = hld_on; n_wait_index = wait_index;
	n_p5_inf = p5_inf; n_written = written; n_last_a1 = last_a1; n_last_crc = last_crc;
	n_irq_mode = irq_mode; n_drq_at = drq_at; n_irq_at = irq_at; n_hld_at = hld_at; n_ev_at = ev_at;
	n_pulse5 = pulse5; n_ev = ev; n_cur = cur; n_avail = avail; n_crc = crc; n_head = head;
	n_flush = 0; n_reload = 0; n_inval = 0;
	n_e_state = e_state; n_e_ret = e_ret; n_sc_pos = sc_pos; n_sc_cnt = sc_cnt;
	n_wq_valid = wq_valid & ~wq_go; n_wq_addr = wq_addr; n_wq_data = wq_data;
	n_crc_ptr = crc_ptr; n_crc_left = crc_left;
	x_crcerr = 0; x_has = 0; x_data = s_data; x_del = s_del; x_gap = s_gap;

	if(reset) begin
		n_cmd = 0; n_status = 0; n_trk = 0; n_dreg = 0; n_dir_in = 1;
		n_drq_on = 0; n_irq_mode = 0; n_imm_irq = 0; n_hld_on = 0; n_ev = EV_NONE; n_wait_index = 0;
		n_sec = 8'h01;
		n_e_state = E_IDLE;
		n_wq_valid = 0;
		e_rd <= 0; ph <= 0;
		cmd_pend <= 1; cmd_val <= 8'h03; cmd_t <= 0; cmd_ang <= angle;   // reset executes Restore
		eos_pend <= 0; idx_pend <= 0; fetch_pend <= 0; rd_trk_end <= 0; chg_clr <= 0;
		n_crc_left = 0;
		side_a <= 0;
	end
	else begin
		//------------------------------------------------------------------
		// CPU register writes
		//------------------------------------------------------------------
		if(sel & wr) begin
			case(a)
				2'd0: begin
					// setCommandReg aborts whatever is going on
					cmd_pend <= 1; cmd_val <= din; cmd_t <= now; cmd_ang <= angle;
					eos_pend <= 0; idx_pend <= 0;
					n_e_state = E_IDLE; e_rd <= 0; ph <= 0;
					n_crc_left = 0;
				end
				2'd1: n_trk = din;
				2'd2: n_sec = din;
				2'd3: begin
					n_dreg = din;
					if(drq && (is_wrsec || is_wrtrk)) begin
						n_written = 1;
						n_drq_on  = 0;
					end
				end
			endcase
		end

		//------------------------------------------------------------------
		// Drive lines from the gate array
		//------------------------------------------------------------------
		// the drive follows SIDE-SL while it is selected
		if(ds0 && (!ds0_l || side_sl != side_l)) begin side_a <= side_sl; n_inval = 1; end
		// the index signal changes with the motor (openMSX setMotor -> indexChanged)
		if(ds0 != ds0_l || motor_on != motor_l) begin idx_pend <= 1; idx_t <= now; idx_ang <= angle; end

		//------------------------------------------------------------------
		// CPU register reads
		//------------------------------------------------------------------
		if(rd_s) begin
			case(a)
				2'd0: begin
					n_status = st_peek;
					if(n_irq_mode == 2'd1 || (n_irq_mode == 2'd2 && le(n_irq_at, now))) n_irq_mode = 2'd0;
				end
				2'd3:
					if((is_rdsec || is_rdaddr || is_rdtrk) && drq) begin
						// the byte under the head now; if the CPU is more than a byte late the
						// bytes in between are lost (and still go through the CRC)
						diff = now - n_drq_at;
						k = (diff[31:18] != 0) ? 13'h1FFF : 13'(diff[17:5]) + 13'd1;
						if(k > n_avail) k = n_avail;
						if(k > 13'd1) n_status = n_status | LOST_DATA;
						fetch_req  <= 1;
						fetch_addr <= wrap({1'b0, n_cur} + {1'b0, k} - 14'd1);
						fetch_pend <= 1;
						if(is_rdsec) n_crc_left = n_crc_left + k;
						n_cur    = wrap({1'b0, n_cur} + {1'b0, k});
						n_avail  = n_avail - k;
						n_drq_at = n_drq_at + {14'd0, k, 5'd0};
						if(n_avail == 0) begin
							if(is_rdsec) begin
								eos_pend <= 1; eos_t <= now; eos_ang <= angle;
							end
							else begin
								if(is_rdtrk) n_reload = 1;
								if(is_rdaddr) n_status = s_crcerr ? (n_status | CRC_ERROR) : (n_status & ~CRC_ERROR);
								end_cmd(now);
							end
						end
					end
			endcase
		end
		if(f_qv & fetch_pend) begin
			n_dreg = rq[7:0];
			fetch_pend <= 0;
		end

		//------------------------------------------------------------------
		// Engine
		//------------------------------------------------------------------
		case(e_state)
		E_IDLE:
			if(ph) begin
				// CRC of the bytes the CPU has read (one at a time, behind the CPU)
				if(e_qv) begin
					ph <= 0;
					n_crc = crc_byte(n_crc, rq[7:0]);
					n_crc_ptr  = wrap({1'b0, n_crc_ptr} + 14'd1);
					n_crc_left = n_crc_left - 1'd1;
				end
			end
			else if(cmd_pend && !(sel & wr & (a == 2'd0))) begin
				cmd_pend <= 0;
				t_act <= cmd_t; a_act <= cmd_ang;
				set_command(cmd_val, cmd_t, cmd_ang);
			end
			else if(n_ev != EV_NONE && le(n_ev_at, now)) begin
				t_act <= n_ev_at; a_act <= ang_at(n_ev_at);
				run_event(n_ev, n_ev_at, ang_at(n_ev_at));
			end
			else if(n_crc_left != 0) begin
				if(!e_rd) begin e_addr <= n_crc_ptr; e_rd <= 1; ph <= 1; end
			end
			else if(eos_pend) begin
				eos_pend <= 0;
				t_act <= eos_t; a_act <= eos_ang;
				dk <= 0; ph <= 0;
				n_e_state = E_EOS;
			end
			else if(idx_pend) begin
				idx_pend <= 0;
				// indexChanged(): a search waiting for index pulses starts now
				if(n_wait_index && idx_ok) begin
					n_wait_index = 0;
					n_pulse5 = idx_time(idx_t, idx_ang, 3'd5);
					n_p5_inf = 0;
					t_act <= idx_t; a_act <= idx_ang;
					search(idx_t, idx_ang, R_T2SEARCH);
				end
			end

		E_SCAN:
			if(!motor_a) begin
				n_e_state = E_IDLE;
				search_done(1'b0, 13'd0);
			end
			else if(!ph) begin
				if(!e_rd) begin e_addr <= n_sc_pos; e_rd <= 1; ph <= 1; end
			end
			else if(e_qv) begin
				ph <= 0;
				if(rq[8] && rq[7:0] == 8'hFE) begin
					n_e_state = E_IDLE;
					search_done(1'b1, n_sc_pos);
				end
				else if(n_sc_cnt == 13'd1) begin
					n_e_state = E_IDLE;
					search_done(1'b0, 13'd0);
				end
				else begin
					n_sc_pos = wrap({1'b0, n_sc_pos} + 14'd1);
					n_sc_cnt = n_sc_cnt - 1'd1;
				end
			end

		// read the C byte into the sector register (Read Address)
		E_RDSEC:
			if(!ph) begin
				if(!e_rd) begin e_addr <= n_cur; e_rd <= 1; ph <= 1; end
			end
			else if(e_qv) begin
				ph <= 0;
				n_sec = rq[7:0];
				n_e_state = E_IDLE;
			end

		// decodeSectorImpl(): C H R N CRC CRC, then the data mark
		E_DEC:
			if(!ph) begin
				if(!e_rd) begin e_addr <= wrap({1'b0, s_fe} + 14'd1 + {8'd0, dk}); e_rd <= 1; ph <= 1; end
			end
			else if(e_qv) begin
				ph <= 0;
				hdr <= {hdr[39:0], rq[7:0]};
				if(dk == 5) begin
					dk <= 0;
					n_e_state = E_CRC;
				end
				else dk <= dk + 1'd1;
			end

		E_CRC: begin
			s_trk <= hdr[47:40];
			s_sec <= hdr[31:24];
			s_n   <= hdr[23:16];
			s_has <= 0;
			s_del <= 0;
			if(crc_byte(crc_byte(crc_byte(crc_byte(CRC_IAM, hdr[47:40]), hdr[39:32]), hdr[31:24]), hdr[23:16]) != hdr[15:0]) begin
				s_crcerr <= 1;
				n_e_state = E_IDLE;
				x_crcerr = 1;
				decode_done();
			end
			else begin
				s_crcerr <= 0;
				win <= 0; dk <= 0;
				n_e_state = E_DMARK;
			end
		end

		E_DMARK:
			if(!ph) begin
				if(!e_rd) begin e_addr <= wrap({1'b0, s_fe} + 14'd7 + {8'd0, dk}); e_rd <= 1; ph <= 1; end
			end
			else if(e_qv) begin
				ph <= 0;
				win <= {win[15:0], rq[7:0]};
				if(dk >= 3 && win == 24'hA1A1A1 && (rq[7:0] == 8'hFB || rq[7:0] == 8'hF8)) begin
					x_has  = 1;
					x_data = wrap({1'b0, s_fe} + 14'd8 + {8'd0, dk});
					x_del  = (rq[7:0] == 8'hF8);
					x_gap  = 6'd7 + dk;
					s_has  <= 1;
					s_del  <= (rq[7:0] == 8'hF8);
					s_data <= x_data;
					s_gap  <= 6'd7 + dk;
					n_e_state = E_IDLE;
					decode_done();
				end
				else if(dk == 6'd45) begin
					n_e_state = E_IDLE;
					decode_done();
				end
				dk <= dk + 1'd1;
			end

		// end of a read sector: the CRC bytes on the disk
		E_EOS:
			if(n_crc_left != 0 || (ph && dk[1])) begin
				if(!ph) begin
					if(!e_rd) begin e_addr <= n_crc_ptr; e_rd <= 1; ph <= 1; dk[1] <= 1; end
				end
				else if(e_qv) begin
					ph <= 0; dk[1] <= 0;
					n_crc = crc_byte(n_crc, rq[7:0]);
					n_crc_ptr  = wrap({1'b0, n_crc_ptr} + 14'd1);
					n_crc_left = n_crc_left - 1'd1;
				end
			end
			else if(!ph) begin
				if(!e_rd) begin e_addr <= wrap({1'b0, n_cur} + {13'd0, dk[0]}); e_rd <= 1; ph <= 1; end
			end
			else if(e_qv) begin
				ph <= 0;
				disk_crc <= {disk_crc[7:0], rq[7:0]};
				if(!dk[0]) dk <= 1;
				else begin
					n_cur = wrap({1'b0, n_cur} + 14'd2);
					n_status = ({disk_crc[7:0], rq[7:0]} == n_crc) ? (n_status & ~CRC_ERROR) : (n_status | CRC_ERROR);
					if(s_del) n_status = n_status | RECORD_TYPE;
					n_e_state = E_IDLE;
					if(!n_cmd[4]) end_cmd(t_act);
					else begin
						n_drq_on = 0;
						n_sec = n_sec + 1'd1;
						type2_loaded(t_act, a_act);
					end
				end
			end

		// Read Track: the first A1 of each A1 A1 A1 FE (and of the data mark
		// of a valid sector) reads as 14 (RawTrack::applyWd2793ReadTrackQuirk)
		E_QUIRK:
			if(!ph) begin
				if(!e_rd) begin e_addr <= n_sc_pos; e_rd <= 1; ph <= 1; end
			end
			else if(e_qv) begin
				ph <= 0;
				if(rq[8]) begin
					s_fe <= n_sc_pos;
					win <= 0; dk <= 0;
					n_e_state = E_QCHK;
				end
				else if(n_sc_pos == TRK_LEN - 1'd1) n_e_state = E_IDLE;
				else n_sc_pos = n_sc_pos + 1'd1;
			end

		E_QCHK:
			// bytes i-3 .. i
			if(!ph) begin
				if(!e_rd && !n_wq_valid) begin e_addr <= wrap({1'b0, s_fe} + 14'd6250 - 14'd3 + {8'd0, dk}); e_rd <= 1; ph <= 1; end
			end
			else if(e_qv) begin
				ph <= 0;
				win <= {win[15:0], rq[7:0]};
				if(dk == 3) begin
					dk <= 0;
					if(win == 24'hA1A1A1 && rq[7:0] == 8'hFE) begin
						post_write(wrap({1'b0, s_fe} + 14'd6250 - 14'd3), 9'h014);
						n_e_state = E_DEC;
						n_e_ret   = R_QUIRK;
					end
					else if(n_sc_pos == TRK_LEN - 1'd1) n_e_state = E_IDLE;
					else begin n_sc_pos = n_sc_pos + 1'd1; n_e_state = E_QUIRK; end
				end
				else dk <= dk + 1'd1;
			end

		default: n_e_state = E_IDLE;
		endcase

		if(dskchg_rd) chg_clr <= 1;
		if(chg_clr && !dskchg_rd) begin chg_clr <= 0; changed <= 0; end

		// head unload after 3 s idle
		if(n_hld_on && le(n_hld_at + HLD_IDLE, now)) n_hld_on = 0;

		// a new disk: disk changed, and a waiting search may start
		if(mounted) begin
			changed  <= 1;
			idx_pend <= 1; idx_t <= now; idx_ang <= angle;
		end
	end

`ifdef FDC_TRACE
	clk_cnt <= clk_cnt + 1'd1;
	if(!reset && sel && wr) $display("FDCW %.6f %0d %02X", $itor(clk_cnt) / $itor(CLK_HZ), a, din);
	if(!reset) begin
		if(cmd_pend && e_state == E_IDLE && !ph && !(sel & wr & (a == 2'd0)))
			$display("FDC %0d us: command %02X  trk %0d sec %0d data %0d head %0d", cmd_t, cmd_val, trk, sec, dreg, head);
		if(e_state == E_IDLE && !ph && !cmd_pend && ev != EV_NONE && le(ev_at, now))
			$display("FDC %0d us: event %0d  trk %0d head %0d status %02X", ev_at, ev, trk, head, status);
		if(n_ev != ev || n_ev_at != ev_at)
			if(n_ev != EV_NONE) $display("FDC   schedule event %0d at %0d us", n_ev, n_ev_at);
		if(n_irq_mode == 2'd1 && irq_mode != 2'd1) $display("FDC %0d us: INTRQ  status %02X trk %0d", now, n_status, n_trk);
	end
`endif
	cmd <= n_cmd; status <= n_status; trk <= n_trk; sec <= n_sec; dreg <= n_dreg; dout_reg <= n_dout_reg;
	dir_in <= n_dir_in; drq_on <= n_drq_on; imm_irq <= n_imm_irq; hld_on <= n_hld_on; wait_index <= n_wait_index;
	p5_inf <= n_p5_inf; written <= n_written; last_a1 <= n_last_a1; last_crc <= n_last_crc;
	irq_mode <= n_irq_mode; drq_at <= n_drq_at; irq_at <= n_irq_at; hld_at <= n_hld_at; ev_at <= n_ev_at;
	pulse5 <= n_pulse5; ev <= n_ev; cur <= n_cur; avail <= n_avail; crc <= n_crc; head <= n_head;
	e_state <= n_e_state; e_ret <= n_e_ret; sc_pos <= n_sc_pos; sc_cnt <= n_sc_cnt;
	wq_valid <= n_wq_valid; wq_addr <= n_wq_addr; wq_data <= n_wq_data;
	crc_ptr <= n_crc_ptr; crc_left <= n_crc_left;
	if(n_flush)  img_flush  <= 1;
	if(n_reload) img_reload <= 1;
	if(n_inval)  img_inval  <= 1;
end

`ifdef FDC_TRACE
reg [63:0] clk_cnt = 0;
`endif

initial begin
	head = 0; angle = 0; changed = 0; e_state = E_IDLE; ev = EV_NONE; crc_ptr = 0;
end

endmodule
