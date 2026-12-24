//============================================================================
//  Yamaha V9938 (MSX-VIDEO) - 128 KB VRAM
//
//  Behaviour follows the openMSX VDP model (src/video/VDP*.cc), which is
//  based on measurements on real V9938/V9958 chips:
//
//    - 1368 VDP clocks per line, 313 (PAL) / 262 (NTSC) lines per frame
//    - display line counter reset at line 8 + vertical adjust, to a value
//      that depends on R#9 at that moment; display starts when it reaches 0
//      and ends when it reaches 192/212; line interrupt at R#19 - R#23
//    - horizontal position from R#18 (left border of 256-pixel modes at
//      258 + (adjust-7)*4 clocks, text modes 36 clocks further right)
//    - VRAM tables addressed as (register mask AND index), so unused
//      register bits mirror tables exactly like the real chip
//    - G6/G7 use the interleaved (planar) VRAM layout
//    - CPU VRAM accesses wait for the measured access slots
//      (vdp_slots.svh); a request that arrives while the previous one is
//      still waiting is lost, like on the real chip
//
//  Not yet implemented: superimpose / digitize, light pen, mouse.
//
//  This program is free software; you can redistribute it and/or modify it
//  under the terms of the GNU General Public License as published by the Free
//  Software Foundation; either version 2 of the License, or (at your option)
//  any later version.
//============================================================================

module v9938
(
	input            clk,          // master clock (XTAL: 21.328125 MHz on the NMS 8245)
	input            reset,

	// CPUCLK: the Z80 clock (XTAL / 6), as clock enables for its rising
	// and falling edge
	output           cpu_ce_p,
	output           cpu_ce_n,

	// CPU interface
	input      [1:0] port,         // port of the current access (A1:A0)
	input            wr,           // one-clock write strobe
	input            rd_start,     // one-clock strobe at the start of a read (IORQ falls)
	input            rd_end,       // one-clock strobe after a read completed
	input      [1:0] rd_port,      // port of the read that just completed
	input      [7:0] din,
	output reg [7:0] dout,
	output           int_n,
	output           irq,

	// Video (pixel every 2 clocks = 512 pixels per line resolution)
	output           ce_pix,
	output reg [7:0] r,
	output reg [7:0] g,
	output reg [7:0] b,
	output reg       hs,
	output reg       vs,
	output reg       hblank,
	output reg       vblank,

	// VRAM (four 64K x 4 DRAMs on the board, vram.sv): CPU / command
	// engine side and display side, data one clock after the address
	output reg [16:0] va_addr,
	output reg       va_we,
	output reg [7:0] va_wdata,
	input      [7:0] va_q,
	output reg [16:0] vb_addr,
	input      [7:0] vb_q,

	// Debug
	output reg       too_fast,     // a CPU VRAM request was lost

	// Save states: registers, latches, palette, flags; the command engine
	// (idle when the state is taken)
	output           cmd_busy,
	input            ss_ld,
	input    [661:0] ss_d,
	output   [661:0] ss_q
);

`include "vdp_slots.svh"

localparam TICKS = 1368;

//============================================================================
// Registers
//============================================================================
reg  [7:0] R[47];
reg [13:0] vptr;                // VRAM pointer (A13-A0), A16-A14 in R#14
reg  [7:0] latch;
reg        first;               // first byte of a port 99 pair received
reg  [7:0] pal_latch;
reg        pal_we;
reg  [3:0] pal_wa;
reg  [8:0] pal_wd;
reg        pal_first;
reg  [8:0] palette[16];         // {R[2:0], B[2:0], G[2:0]} (port 9A order)
reg  [7:0] cpu_data;            // shared CPU read/write data latch

reg        F, FH;
reg        eo_field;            // S#2 EO
reg        blink_state;
reg        lb_state;            // fast blink (R#1 bit 2): state for this line
reg  [7:0] lb_cnt;
reg  [7:0] blink_cnt;

// Display mode M5..M1
wire [4:0] mode = {R[0][3], R[0][2], R[0][1], R[1][3], R[1][4]};
wire md_g1    = mode == 5'b00000;
wire md_text1 = mode == 5'b00001 || mode == 5'b00101;     // incl. TEXT1 Q
wire md_t1q   = mode == 5'b00101;
wire md_mc    = mode == 5'b00010 || mode == 5'b00110;     // incl. MULTI Q
wire md_mcq   = mode == 5'b00110;
wire md_g2    = mode == 5'b00100;
wire md_g3    = mode == 5'b01000;
wire md_text2 = mode == 5'b01001;
wire md_g4    = mode == 5'b01100;
wire md_g5    = mode == 5'b10000;
wire md_g6    = mode == 5'b10100;
wire md_g7    = mode == 5'b11100;
wire md_text  = md_text1 | md_text2;
wire md_bitmap= md_g4 | md_g5 | md_g6 | md_g7;
wire md_planar= (mode & 5'b10100) == 5'b10100;
wire md_v9938 = (mode & 5'b11000) != 0;                   // 128 KB pointer

wire screen_on   = R[1][6];
wire sprites_on  = ~R[8][1];
wire tp          = R[8][5];       // colour 0 is a real colour
wire mxc         = R[45][6];      // CPU access to expansion VRAM (none here)

// Standard MSX2 palette {R,B,G} (the BIOS sets it anyway)
function [8:0] pal_init(input [3:0] i);
	case(i)
		 0: pal_init = 9'o000;  1: pal_init = 9'o000;  2: pal_init = 9'o116;  3: pal_init = 9'o337;
		 4: pal_init = 9'o171;  5: pal_init = 9'o273;  6: pal_init = 9'o511;  7: pal_init = 9'o276;
		 8: pal_init = 9'o711;  9: pal_init = 9'o733; 10: pal_init = 9'o616; 11: pal_init = 9'o646;
		12: pal_init = 9'o114; 13: pal_init = 9'o652; 14: pal_init = 9'o555; 15: pal_init = 9'o777;
	endcase
endfunction

// Interleaved VRAM layout of G6/G7: logical A0 selects the bank
function [16:0] planar(input [16:0] a);
	planar = {a[0], a[16:1]};
endfunction

//============================================================================
// Timing
//============================================================================
reg [10:0] hcnt;
reg  [8:0] vcnt;
reg        pal_timing;            // latched at frame start
wire [8:0] lines_per_frame = pal_timing ? 9'd313 : 9'd262;

// Horizontal / vertical adjust (R#18), latched per line / frame
reg  [3:0] hadj;
reg  [3:0] vadj;
wire signed [11:0] hoff = $signed({8'd0, hadj}) * 12'sd4 - 12'sd28;
wire [10:0] left_sprites = 11'd258 + hoff[10:0] + (md_text ? 11'd36 : 11'd0);
wire [10:0] right_border = left_sprites + (md_text ? 11'd960 : 11'd1024);

// Display line counter
reg signed [9:0] dl;
reg        disp_v;               // vertical display area
reg        vr;                   // S#2 VR: low from one line before the display area
reg  [8:0] fh_pulse;             // S#1 FH while the line interrupt is disabled
reg  [4:0] s0_age, s1_age;       // clocks since S#0 / S#1 was read (saturating)
reg  [4:0] f_age, fh_age;        // clocks since F / FH was set (saturating)
reg        slot_area;            // slot table "display enabled" (162 clocks early)
wire [8:0] disp_lines = R[9][7] ? 9'd212 : 9'd192;
wire [10:0] reset_tick = 11'd144 + hoff[10:0];
wire [8:0]  reset_line = 9'd8 + {5'd0, vadj};

always @(posedge clk) begin
	if(reset) begin
		hcnt       <= 0;
		vcnt       <= 0;
		pal_timing <= 0;
		hadj       <= 4'd7;
		vadj       <= 4'd7;
	end
	else begin
		// A new horizontal adjust takes effect where the processing of a
		// line starts, 144 + adjust ticks into it (openMSX syncAtNextLine)
		if(hcnt == reset_tick) hadj <= R[18][3:0] ^ 4'd7;
		if(hcnt == TICKS - 1) begin
			hcnt <= 0;
			if(vcnt == lines_per_frame - 1'd1) begin
				vcnt       <= 0;
				pal_timing <= R[9][1];
				vadj       <= R[18][7:4] ^ 4'd7;
			end
			else vcnt <= vcnt + 1'd1;
		end
		else hcnt <= hcnt + 1'd1;
	end
end

localparam PAL_DELAY = 3, R7_DELAY = 2;   // see the palette lookup below
assign ce_pix = ~hcnt[0] ^ PAL_DELAY[0];   // samples each pixel at the same hcnt as without the delay

//============================================================================
// CPUCLK: XTAL / 6 (the 8245's Z80 runs from this pin, 3.5547 MHz)
//============================================================================
reg [2:0] div6 = 0;
always @(posedge clk) div6 <= (div6 == 3'd5) ? 3'd0 : div6 + 3'd1;

assign cpu_ce_p = (div6 == 3'd0);
assign cpu_ce_n = (div6 == 3'd3);

// VRAM ports: see vram.sv (port A = CPU and command engine, port B = display)

//============================================================================
// CPU VRAM access through the access slots
//============================================================================
wire use_off   = md_bitmap & ~slot_area;
wire use_spron = md_bitmap &  slot_area &  sprites_on;
wire use_sproff= md_bitmap &  slot_area & ~sprites_on;
wire use_text  = ~md_bitmap & md_text;
wire use_char  = ~md_bitmap & ~md_text;

wire is_slot  = use_off    ? SLOT_OFF[hcnt]    : use_spron ? SLOT_SPRON[hcnt] :
                use_sproff ? SLOT_SPROFF[hcnt] : use_text  ? SLOT_TEXT[hcnt]  : SLOT_CHAR[hcnt];
wire is_tight = use_sproff & TIGHT_SPROFF[hcnt];
wire is_late  = use_spron ? LATE_SPRON[hcnt] : use_char ? LATE_CHAR[hcnt] : 1'b0;

// The VDP registers a port access 29 clocks after the Z80's T2 (openMSX
// CPU_REQUEST_DELAY, measured); from then on it needs 16 clocks of lookahead
// (18 for a 'late' slot) and never serves the CPU in a 'tight' slot.
localparam REQ_DELAY = 29;

// Two delay channels: a second port access can come before the first one
// has been registered (only by a faster bus than a Z80, but keep it exact).
reg        req_dly_run[2];
reg  [4:0] req_dly[2];
reg        req_dly_read[2];
reg  [7:0] req_dly_data[2];
reg        req_dly_def[2];       // registration deferred by one clock
wire       req_ch = req_dly_run[0];      // channel for a new request

reg        req_busy;
reg        req_read;
reg  [7:0] req_data;
reg signed [8:0] req_wait;       // distance in memory cycles, see mem_inc
reg  [5:0] req_ticks;            // distance in clocks
reg        req_any;              // the first slot ignoring 'tight' has passed
reg  [1:0] rd_pipe;

wire [16:0] cpu_logical = {R[14][2:0], vptr};
wire [16:0] cpu_phys    = md_planar ? planar(cpu_logical) : cpu_logical;

// The VDP pads its line to 1368 clocks by stretching a few memory cycles in
// the horizontal blanking of the bitmap modes; the lookahead counts memory
// cycles, so a wait across them takes longer (openMSX VDPAccessSlots 'pad').
wire [10:0] hnext = (hcnt == TICKS - 1) ? 11'd0 : hcnt + 1'd1;
reg  [1:0] pad_next;
always @* begin
	pad_next = 0;
	if(use_spron)       case(hnext) 1330: pad_next = 2; 1337: pad_next = 1; 1348: pad_next = 1; default: ; endcase
	else if(use_sproff) case(hnext) 1332: pad_next = 2; 1342: pad_next = 2; default: ; endcase
	else if(use_off)    case(hnext) 1334: pad_next = 2; 1344: pad_next = 2; default: ; endcase
end
wire signed [2:0] mem_inc = 3'sd1 - $signed({1'b0, pad_next});

wire req_go = req_busy && is_slot && !is_tight && (req_wait >= (is_late ? 9'sd18 : 9'sd16));

// Would the pending request be served in the next clock?
wire is_slot_next  = use_off    ? SLOT_OFF[hnext]    : use_spron ? SLOT_SPRON[hnext] :
                     use_sproff ? SLOT_SPROFF[hnext] : use_text  ? SLOT_TEXT[hnext]  : SLOT_CHAR[hnext];
wire is_tight_next = use_sproff & TIGHT_SPROFF[hnext];
wire is_late_next  = use_spron ? LATE_SPRON[hnext] : use_char ? LATE_CHAR[hnext] : 1'b0;
wire req_go_next   = req_busy && !req_go && is_slot_next && !is_tight_next &&
                     (req_wait + mem_inc >= (is_late_next ? 9'sd18 : 9'sd16));

// The slot the request would get if the CPU could use every slot. When that
// is a tight slot and the request came 18 to 21 clocks before it, the VDP
// spends it on a dummy read, which the command engine then cannot use
// (openMSX DUMMY_WINDOW_LO/HI).
wire req_first = req_busy && !req_any && is_slot && (req_wait >= (is_late ? 9'sd18 : 9'sd16));
wire cpu_dummy = req_first && is_tight && req_ticks >= 6'd18 && req_ticks < 6'd22;

task start_request(input is_read);
	req_dly_run[req_ch]  <= 1;
	req_dly_def[req_ch]  <= 0;
	req_dly[req_ch]      <= 0;
	req_dly_read[req_ch] <= is_read;
	req_dly_data[req_ch] <= din;
endtask

//============================================================================
// Register writes, status
//============================================================================
task reg_write(input [5:0] n, input [7:0] v);
	if(n < 6'd47) begin
		R[n] <= v;
		if(n >= 6'd32) begin
			cmd_we  <= 1;
			cmd_idx <= n - 6'd32;
			cmd_val <= v;
		end
		if(n == 6'd0 && !v[4]) FH <= 0;            // clearing IE1 drops FH
		if(n == 6'd16) pal_first <= 0;
		if(n == 6'd13) begin
			// Writing R#13 restarts blinking (openMSX VDP::changeRegister)
			if(blink_state == (v[7:4] == 0)) blink_state <= ~blink_state;
			blink_cnt <= (v[7:4] != 0 && v[3:0] != 0) ? v[7:4] * 8'd10 : 8'd0;
		end
	end
endtask

// A read just after the VDP set F/FH returns 0 for it but clears it anyway
// (openMSX VDP.cc FlagLostWindow, measured on a Sony HB-F700D V9938)
localparam F_LOST_BEFORE  = 13, F_LOST_AFTER  = 15;
localparam FH_LOST_BEFORE = 21, FH_LOST_AFTER = 6;
wire       f_rd  = F  & (f_age  >= F_LOST_AFTER);
wire       fh_rd = R[0][4] ? (FH & (fh_age >= FH_LOST_AFTER)) : (fh_pulse != 0);
wire       VR = vr;

//============================================================================
// Command engine
//============================================================================
reg        cmd_we;
reg  [3:0] cmd_idx;
reg  [7:0] cmd_val;
wire       cmd_acc, cmd_acc_we, cmd_ce, cmd_tr, cmd_bd;
wire [16:0] cmd_addr;
wire [7:0] cmd_wdata, cmd_col;
wire [9:0] cmd_asx;
reg        s7_read, s9_read, s0_read, s5_read;

vdp_cmd cmd
(
	.clk(clk),
	.reset(reset),
	.reg_we(cmd_we),
	.reg_idx(cmd_idx),
	.reg_val(cmd_val),
	.s7_read(s7_read),
	.s9_read(s9_read),
	.g4(md_g4), .g5(md_g5), .g6(md_g6), .g7(md_g7),
	.is_slot(is_slot),
	.is_tight(is_tight),
	.extra(use_spron),
	.mem_inc(mem_inc),
	.cpu_go(req_go | cpu_dummy),
	.acc(cmd_acc),
	.acc_we(cmd_acc_we),
	.acc_addr(cmd_addr),
	.acc_wdata(cmd_wdata),
	.acc_q(va_q),
	.ce(cmd_ce),
	.tr(cmd_tr),
	.bd(cmd_bd),
	.col(cmd_col),
	.asx(cmd_asx),
	.ss_ld(ss_ld),
	.ss_d(ss_d[661:572]),
	.ss_q(ss_q[661:572])
);
assign cmd_busy = cmd_ce;

genvar gs;
generate
	for(gs = 0; gs < 47; gs++) begin : ssr
		assign ss_q[gs*8 +: 8] = R[gs];
	end
	for(gs = 0; gs < 16; gs++) begin : ssp
		assign ss_q[408 + gs*9 +: 9] = palette[gs];
	end
endgenerate
assign ss_q[407:376] = {pal_first, pal_latch, first, latch, vptr};
assign ss_q[571:552] = {blink_cnt, blink_state, eo_field, FH, F, cpu_data};
wire       HR = (hcnt >= right_border) || (hcnt < left_sprites);
reg  [7:0] status;
always @* begin
	case(R[15][3:0])
		4'd0: status = {f_rd, spr_5s, spr_c, spr_num};
		4'd3: status = spr_cx[7:0];
		4'd4: status = {7'h7F, spr_cx[8]};
		4'd5: status = spr_cy[7:0];
		4'd6: status = {6'h3F, spr_cy[9:8]};
		4'd1: status = {1'b0, 1'b0, 5'b00000, fh_rd};       // ID 0 = V9938
		4'd2: status = {cmd_tr, VR, HR, cmd_bd, 2'b11, eo_field, cmd_ce};
		4'd7: status = cmd_col;
		4'd8: status = cmd_asx[7:0];
		4'd9: status = {7'h7F, cmd_asx[8]};
		default: status = 8'h00;
	endcase
end

// A status read takes its value, and has its side effects, at the start of
// the read: the moment openMSX's I/O timestamp stands for (T2 of the I/O
// cycle), which is also what the F/FH lost windows are measured from.
reg  [7:0] status_l;

always @* begin
	case(port)
		2'd0: dout = cpu_data;
		2'd1: dout = rd_start ? status : status_l;
		default: dout = 8'hFF;
	endcase
end

assign irq   = (F & R[1][5]) | (FH & R[0][4]);
assign int_n = ~irq;

//============================================================================
// CPU interface, access arbitration, timing flags
//============================================================================
always @(posedge clk) begin
	va_we   <= 0;
	cmd_we  <= 0;
	s7_read <= 0;
	s9_read <= 0;
	s0_read <= 0;
	s5_read <= 0;
	rd_pipe <= {rd_pipe[0], 1'b0};

	// Command engine access (never in the clock of a CPU access: slots are
	// at least 6 clocks apart and the CPU has priority in a slot)
	if(cmd_acc) begin
		va_addr  <= cmd_addr;
		va_we    <= cmd_acc_we;
		va_wdata <= cmd_wdata;
	end
	if(rd_pipe[1]) cpu_data <= va_q;

	if(reset) begin
		for(int i = 0; i < 47; i++) R[i] <= 8'h00;
		for(int i = 0; i < 16; i++) palette[i] <= pal_init(i);
		pal_we      <= 0;
		vptr        <= 0;
		first       <= 0;
		pal_first   <= 0;
		F           <= 0;
		FH          <= 0;
		eo_field    <= 0;
		blink_state <= 0;
		lb_state    <= 0;
		lb_cnt      <= 0;
		blink_cnt   <= 0;
		dl          <= 10'sd0;
		disp_v      <= 0;
		vr          <= 1;
		fh_pulse    <= 0;
		s0_age      <= 5'h1F;
		s1_age      <= 5'h1F;
		f_age       <= 5'h1F;
		fh_age      <= 5'h1F;
		slot_area   <= 0;
		req_dly_run[0] <= 0;
		req_dly_run[1] <= 0;
		req_dly_def[0] <= 0;
		req_dly_def[1] <= 0;
		req_busy    <= 0;
		rd_pipe     <= 0;
		too_fast    <= 0;
	end
	else begin
		//------------------------------------------------------------------
		// Vertical timing (openMSX VDP::execLineCountReset and friends)
		//------------------------------------------------------------------
		if(hcnt == 0) dl <= dl + 1'd1;

		if(vcnt == reset_line && hcnt == reset_tick)
			dl <= -$signed({1'b0, (R[9][1] ? 9'd44 : 9'd17) + (R[9][7] ? 9'd0 : 9'd10)});

		pal_we <= 0;
		if(pal_we) palette[pal_wa] <= pal_wd;

		if(s0_age != 5'h1F) s0_age <= s0_age + 1'd1;
		if(s1_age != 5'h1F) s1_age <= s1_age + 1'd1;
		if(f_age  != 5'h1F) f_age  <= f_age  + 1'd1;
		if(fh_age != 5'h1F) fh_age <= fh_age + 1'd1;
		if(fh_pulse != 0)   fh_pulse <= fh_pulse - 1'd1;

		// The display area starts at the left border; VR already drops
		// one line earlier (openMSX VDP::peekStatusReg)
		if(hcnt == 11'd202) begin
			if(dl == -10'sd1) vr <= 0;
			if(dl == 0) disp_v <= 1;
			if(dl == $signed({1'b0, disp_lines})) begin
				disp_v <= 0;
				vr     <= 1;
				if(s0_age >= F_LOST_BEFORE) begin
					F     <= 1;
					f_age <= 0;
				end
			end
		end

		// The slot table switches 162 clocks before the display area
		if(hcnt == 11'd40) begin
			if(dl == 0) slot_area <= screen_on;
			else if(dl == $signed({1'b0, disp_lines})) slot_area <= 0;
			else slot_area <= disp_v & screen_on;
		end

		// Line interrupt at the right border of line R#19 - R#23
		// (with IE1 off FH is only visible as a pulse until the next left border)
		if(hcnt == right_border && dl >= 0 && dl < 10'sd256 && dl[7:0] == R[19] - R[23]) begin
			fh_pulse <= (md_text ? 9'd87 : 9'd59) + 9'd27 + 9'd100 + 9'd102;
			if(R[0][4] && s1_age >= FH_LOST_BEFORE) begin
				FH     <= 1;
				fh_age <= 0;
			end
		end

		// Frame start: blink counter, even/odd field
		if(hcnt == 0 && vcnt == 0) begin
			eo_field <= R[9][3] ? ~eo_field : 1'b0;
			if(blink_cnt != 0 && !R[1][2]) begin
				if(blink_cnt == 8'd1) begin
					blink_state <= ~blink_state;
					blink_cnt   <= (~blink_state ? R[13][7:4] : R[13][3:0]) * 8'd10;
				end
				else blink_cnt <= blink_cnt - 1'd1;
			end
		end

		// Fast blink (undocumented R#1 bit 2, the "Cadari" feature): the blink
		// counter runs per line, starting each frame from the frame's values
		// (openMSX VDP::calculateLineBlinkState)
		if(hcnt == 0) begin
			if(vcnt == 0) begin
				lb_state <= blink_state;
				lb_cnt   <= blink_cnt;
			end
			else if(lb_cnt != 0) begin
				if(lb_cnt == 8'd1) begin
					lb_state <= ~lb_state;
					lb_cnt   <= (~lb_state ? R[13][7:4] : R[13][3:0]) * 8'd10;
				end
				else lb_cnt <= lb_cnt - 1'd1;
			end
		end

		//------------------------------------------------------------------
		// CPU VRAM requests
		//------------------------------------------------------------------
		if(req_busy) begin
			if(req_wait < 9'sd200) req_wait <= req_wait + mem_inc;
			if(req_ticks != 6'h3F) req_ticks <= req_ticks + 1'd1;
			if(req_first) req_any <= 1;
			if(req_go) begin
				req_busy <= 0;
				if(!mxc) begin
					va_addr <= cpu_phys;
					if(req_read) rd_pipe[0] <= 1;
					else begin
						va_wdata <= req_data;
						va_we    <= 1;
					end
				end
				else if(req_read) cpu_data <= 8'hFF;      // no expansion VRAM
				vptr <= vptr + 1'd1;
				if(vptr == 14'h3FFF && md_v9938) R[14][2:0] <= R[14][2:0] + 1'd1;
			end
		end

		// Registration. The single request buffer is free again one memory
		// cycle after a plain slot's access, but already one cycle before a
		// late slot's access (openMSX VDP::cpuRequestIsTooEarly).
		for(int c = 0; c < 2; c++) begin
			if(req_dly_run[c]) begin
				if(req_dly[c] == REQ_DELAY - 1) begin
					if(!req_busy || (req_go && is_late)) begin
						req_dly_run[c] <= 0;
						req_busy  <= 1;
						req_read  <= req_dly_read[c];
						req_data  <= req_dly_data[c];
						req_wait  <= mem_inc + (req_dly_def[c] ? 3'sd1 : 3'sd0);
						req_ticks <= req_dly_def[c] ? 6'd2 : 6'd1;
						req_any   <= 0;
					end
					else if(req_go_next && is_late_next && !req_dly_def[c]) begin
						req_dly_def[c] <= 1;              // take it one clock later
					end
					else begin
						req_dly_run[c] <= 0;
						too_fast <= 1;                    // request lost
					end
				end
				else req_dly[c] <= req_dly[c] + 1'd1;
			end
		end

		//------------------------------------------------------------------
		// Port writes
		//------------------------------------------------------------------
		if(wr) begin
			case(port)
				2'd0: begin // VRAM data
					cpu_data <= din;            // shared latch, also for lost writes
					first    <= 0;
					start_request(0);
				end
				2'd1: begin // control
					if(~first) begin
						latch <= din;
						first <= 1;
					end
					else begin
						first <= 0;
						if(din[7]) reg_write(din[5:0], latch);
						else begin
							vptr <= {din[5:0], latch};
							if(~din[6]) start_request(1);   // read ahead
						end
					end
				end
				2'd2: begin // palette
					if(~pal_first) begin
						pal_latch <= din;
						pal_first <= 1;
					end
					else begin
						pal_first <= 0;
						pal_we    <= 1;             // applied one clock later (see PAL_DELAY)
						pal_wa    <= R[16][3:0];
						pal_wd    <= {pal_latch[6:4], pal_latch[2:0], din[2:0]};
						R[16][3:0] <= R[16][3:0] + 1'd1;
					end
				end
				2'd3: begin // indirect register write
					if(R[17][5:0] != 6'd17) reg_write(R[17][5:0], din);
					if(~R[17][7]) R[17][5:0] <= R[17][5:0] + 1'd1;
				end
			endcase
		end

		//------------------------------------------------------------------
		// Read side effects: VRAM after the read, status at its start
		//------------------------------------------------------------------
		if(rd_end && rd_port == 2'd0) begin
			first <= 0;
			start_request(1);                   // read ahead the next byte
		end
		if(rd_start) begin
			case(port)
				2'd1: begin
					status_l <= status;
					first <= 0;
					if(R[15][3:0] == 4'd0) begin
						F      <= 0;
						s0_age <= 0;
					end
					if(R[15][3:0] == 4'd0) s0_read <= 1;
					if(R[15][3:0] == 4'd5) s5_read <= 1;
					if(R[15][3:0] == 4'd7) s7_read <= 1;
					if(R[15][3:0] == 4'd9) s9_read <= 1;
					if(R[15][3:0] == 4'd1 && R[0][4]) begin
						FH     <= 0;
						s1_age <= 0;
					end
				end
				default: ;
			endcase
		end
	end

	if(ss_ld) begin
		for(int i = 0; i < 47; i++) R[i] <= ss_d[i*8 +: 8];
		for(int i = 0; i < 16; i++) palette[i] <= ss_d[408 + i*9 +: 9];
		{pal_first, pal_latch, first, latch, vptr} <= ss_d[407:376];
		{blink_cnt, blink_state, eo_field, FH, F, cpu_data} <= ss_d[571:552];
	end
end

`ifdef CMD_TRACE
// Simulation only: log command engine accesses for tools/check_cmd_timing.py
reg [63:0] trace_tick = 0;
always @(posedge clk) begin
	trace_tick <= trace_tick + 1'd1;
	if(cmd_we && cmd_idx == 4'd14) $display("CMDSTART %0d %0d", trace_tick - 1, cmd_val);
	if(cmd.ce && cmd.wait_xfer && cmd.transfer) $display("CMDSTART %0d xfer", trace_tick);
	if(cmd.go) $display("CMDGO %0d %0d %0d %0d %0d", trace_tick, hcnt, cmd.step,
	                    use_off ? 0 : use_sproff ? 1 : use_spron ? 2 : 3, is_tight);
end
`endif

//============================================================================
// Sprites
//============================================================================
wire [1:0] spr_mode = (md_g1 | (md_mc & ~md_mcq) | md_g2) ? 2'd1 :
                      (md_g3 | md_bitmap)                 ? 2'd2 : 2'd0;
wire       spr_check = sprites_on && screen_on && dl >= -10'sd1 && dl < $signed({1'b0, disp_lines});
wire       spr_rd;
wire [16:0] spr_addr;
wire       spr_hit;
wire [3:0] spr_color;
wire       spr_5s, spr_c;
wire [4:0] spr_num;
wire [8:0] spr_cx;
wire [9:0] spr_cy;
wire [10:0] beam = hcnt - left_sprites;
wire       in_display;

vdp_spr spr
(
	.clk(clk),
	.reset(reset),
	.hcnt(hcnt),
	.dl(dl),
	.check_line(spr_check),
	.spr_mode(spr_mode),
	.bitmap(md_bitmap),
	.planar(md_planar),
	.size16(R[1][1]),
	.mag(R[1][0]),
	.tp(tp),
	.r5(R[5]), .r6(R[6]), .r11(R[11]), .r23(R[23]),
	.f_flag(F),
	.left_sprites(left_sprites),
	.rd(spr_rd),
	.addr(spr_addr),
	.q(vb_q),
	.beam_x(beam[9:2]),
	.beam_in(in_display),
	.hit(spr_hit),
	.color(spr_color),
	.s0_read(s0_read),
	.s5_read(s5_read),
	.st_5s(spr_5s),
	.st_c(spr_c),
	.st_num(spr_num),
	.col_x(spr_cx),
	.col_y(spr_cy)
);

//============================================================================
// Display: fetch sequencer
//
// The screen is fetched one fcell ahead of the beam: during fcell n the
// pixels of fcell n-1 are shown and the VRAM data of fcell n is read through
// port B (a read issued at sub-clock k is available at k+2).
//   text1: 40 ncells of 6 pixels, 24 clocks     text2: 80 ncells, 12 clocks
//   others: 32 groups of 8 pixels (or 16 pixels of 512), 32 clocks
//============================================================================
wire [5:0] cell_w = md_text1 ? 6'd24 : md_text2 ? 6'd12 : 6'd32;
wire [6:0] ncells  = md_text1 ? 7'd40 : md_text2 ? 7'd80 : 7'd32;
wire [10:0] fetch_start = left_sprites - {5'd0, cell_w};

// Vertical position of this line
wire [7:0] y_scr  = dl[7:0] + R[23];          // scrolled line (non-text modes)
wire [4:0] t_row  = dl[7:3];                  // text modes: the row is not scrolled
wire [2:0] t_lic  = dl[2:0] + R[23][2:0];     // ... the line in the character is
wire [7:0] t_line = dl[7:0];

// Table masks (register bits, unused low bits set)
wire [16:0] name_mask = {R[2][6:0], 10'h3FF};
wire [16:0] col_mask  = {R[10][2:0], R[3], 6'h3F};
wire [16:0] pat_mask  = {R[4][5:0], 11'h7FF};

// Bitmap line: (name mask >> 7) & (page mask | y), see openMSX SDLRasterizer
wire        blink_now = R[1][2] ? lb_state : blink_state;
wire        eo_mask   = R[1][2] ? ~lb_state : ((~R[9][2] | eo_field) & ~blink_state);
wire  [9:0] page_mask = {~md_planar, eo_mask, 8'h00};
wire  [9:0] vram_line = name_mask[16:7] & (page_mask | {2'b00, y_scr});

reg  [4:0] sub;
reg  [6:0] fcell;
reg        run;

reg  [7:0] nb[8];             // next fcell data
reg  [7:0] cb[8];             // current fcell data
reg  [7:0] n_tcol, c_tcol;    // text2 blink colour byte

// Character modes: name table index
wire [10:0] g_name_idx  = {1'b0, y_scr[7:3], fcell[4:0]};                       // 32 x 24
wire [11:0] t1_name_idx = {7'd0, t_row} * 12'd40 + {5'd0, fcell} + 12'hC00;   // see openMSX renderText1
wire [11:0] t2_name_idx = {7'd0, t_row} * 12'd80 + {5'd0, fcell};
wire  [8:0] t2_col_idx  = {4'd0, t_row} * 9'd10 + {5'd0, fcell[6:3]};

wire  [2:0] fk = sub[3:1];    // bitmap: byte k of the group, read at sub 2k

always @(posedge clk) begin
	if(spr_rd) vb_addr <= spr_addr;      // even clocks only (display uses odd)

`ifdef VERILATOR
	// Port B sharing: the display fetch issues on odd clocks, sprites on even
	if(spr_rd && hcnt[0]) $error("sprite VRAM read on an odd clock");
	if(run && fcell < ncells && !sub[0] && !hcnt[0]) $error("display VRAM read on an even clock");
`endif

	if(reset) run <= 0;            // the counters restart: wait for the next line
	else if(hcnt == fetch_start) begin
		run  <= 1;
		sub  <= 0;
		fcell <= 0;
	end
	else if(run) begin
		if(sub == cell_w - 1'd1) begin
			sub <= 0;
			for(int i = 0; i < 8; i++) cb[i] <= nb[i];
			c_tcol <= n_tcol;
			if(fcell == ncells) run <= 0;
			else fcell <= fcell + 1'd1;
		end
		else sub <= sub + 1'd1;
	end

	if(run && fcell < ncells) begin
		if(md_bitmap) begin
			if(!sub[0] && sub < 5'd16) begin
				if(md_planar) vb_addr <= planar({vram_line[8:0], fcell[4:0], fk});        // 8 bytes, 256/line
				else          vb_addr <= {vram_line[9:0], fcell[4:0], fk[1:0]};           // 4 bytes, 128/line
			end
			if(!sub[0] && sub >= 5'd2 && sub < 5'd18) nb[(sub - 5'd2) >> 1] <= vb_q;
		end
		else begin
			case(sub)
				5'd0: begin // name
					if(md_text1)      vb_addr <= name_mask & ({5'd0, t1_name_idx} | 17'h1F000);
					else if(md_text2) vb_addr <= name_mask & ({5'd0, t2_name_idx} | 17'h1F000);
					else              vb_addr <= name_mask & ({6'd0, g_name_idx}  | 17'h1FC00);
				end
				5'd2: begin // pattern (name byte in vb_q)
					if(md_text) begin
						if(md_t1q) vb_addr <= pat_mask & ({4'd0, t_line[7:6], vb_q, t_lic} | 17'h1E000);
						else       vb_addr <= pat_mask & ({6'd0, vb_q, t_lic} | 17'h1F800);
					end
					else if(md_mc) begin
						if(md_mcq) vb_addr <= pat_mask & ({4'd0, y_scr[7:6], vb_q, y_scr[4:2]} | 17'h1E000);
						else       vb_addr <= pat_mask & ({6'd0, vb_q, y_scr[4:2]} | 17'h1F800);
					end
					else if(md_g1) vb_addr <= pat_mask & ({6'd0, vb_q, y_scr[2:0]} | 17'h1F800);
					else           vb_addr <= pat_mask & ({4'd0, y_scr[7:6], vb_q, y_scr[2:0]} | 17'h1E000);
					nb[2] <= vb_q;   // the name, for the colour address
				end
				5'd4: begin // colour (pattern byte in vb_q)
					nb[0] <= vb_q;
					if(md_g1)         vb_addr <= col_mask & ({12'd0, nb[2][7:3]} | 17'h1FFC0);
					else if(md_text2) vb_addr <= col_mask & ({8'd0, t2_col_idx} | 17'h1FE00);
					else              vb_addr <= col_mask & ({4'd0, y_scr[7:6], nb[2], y_scr[2:0]} | 17'h1E000);
				end
				5'd6: begin // colour byte
					if(md_text2) begin
						if(fcell[2:0] == 3'd0) n_tcol <= vb_q;
					end
					else nb[1] <= vb_q;
				end
				default: ;
			endcase
		end
	end
end

//============================================================================
// Display: pixel colour
//============================================================================
wire        in_cells = run && fcell != 0;
assign      in_display = disp_v & screen_on & in_cells;
wire  [6:0] dcell    = fcell - 1'd1;
wire  [2:0] px8      = sub[4:2];         // pixel 0..7 (256) or 0..5 (text1)
wire  [3:0] px16     = sub[4:1];         // pixel 0..15 (512) or 0..5 (text2)

reg   [3:0] pix;                         // palette index
reg   [7:0] pix8;                        // G7 direct colour
reg         pix_tr;                      // shows the backdrop (colour 0)

wire  [3:0] fg = R[7][7:4];
wire  [3:0] bg = R[7][3:0];
wire        t2_blink = blink_now & c_tcol[3'd7 - dcell[2:0]];
wire  [7:0] g5b = cb[px16[3:2]];

always @* begin
	pix  = 0;
	pix8 = 0;
	if(md_text1) pix = cb[0][3'd7 - px8] ? fg : bg;
	else if(md_text2) begin
		if(t2_blink) pix = cb[0][3'd7 - px16[2:0]] ? (R[12][7:4] != 0 ? R[12][7:4] : R[12][3:0]) : R[12][3:0];
		else         pix = cb[0][3'd7 - px16[2:0]] ? fg : bg;
	end
	else if(md_mc)  pix = px8[2] ? cb[0][3:0] : cb[0][7:4];
	else if(md_g1 | md_g2 | md_g3) pix = cb[0][3'd7 - px8] ? cb[1][7:4] : cb[1][3:0];
	else if(md_g4)  pix = px8[0] ? cb[px8[2:1]][3:0] : cb[px8[2:1]][7:4];
	else if(md_g5)  begin
		case(px16[1:0])
			2'd0: pix = {2'b00, g5b[7:6]};
			2'd1: pix = {2'b00, g5b[5:4]};
			2'd2: pix = {2'b00, g5b[3:2]};
			2'd3: pix = {2'b00, g5b[1:0]};
		endcase
	end
	else if(md_g6)  pix = px16[0] ? cb[px16[3:1]][3:0] : cb[px16[3:1]][7:4];
	else if(md_g7)  pix8 = cb[px8];
	// Colour 0 shows the backdrop when TP=0, except: G7 never (openMSX
	// SDLRasterizer::precalcColorIndex0), TEXT1/TEXT2/MC always, whatever
	// TP says (measured on a V9958, openMSX issue 2218)
	pix_tr = md_g7 ? 1'b0 : (pix == 0) & (~tp | md_text1 | md_text2 | md_mc);
end

// Border / backdrop: G7 = R#7 as direct colour, G5 = R#7 bits 3-2 for even
// pixels, 1-0 for odd ones (openMSX SDLRasterizer::getBorderColors; in the
// display area hcnt[1] = 1 on even pixels)
wire [3:0] border_idx = md_g5 ? {2'b00, hcnt[1] ? R[7][3:2] : R[7][1:0]} : R[7][3:0];


function [8:0] g7_rgb(input [7:0] c);     // GGGRRRBB -> {R,B,G}
	g7_rgb = {c[4:2], (c[1:0] == 2'd3) ? 3'd7 : {c[1:0], 1'b0}, c[7:5]};
endfunction

// Fixed sprite colours of G7 (V9938 data book p.98), as {R,B,G}
function [8:0] g7_spr(input [3:0] c);
	case(c)
		 0: g7_spr = {3'd0, 3'd0, 3'd0};   1: g7_spr = {3'd0, 3'd2, 3'd0};
		 2: g7_spr = {3'd3, 3'd0, 3'd0};   3: g7_spr = {3'd3, 3'd2, 3'd0};
		 4: g7_spr = {3'd0, 3'd0, 3'd3};   5: g7_spr = {3'd0, 3'd2, 3'd3};
		 6: g7_spr = {3'd3, 3'd0, 3'd3};   7: g7_spr = {3'd3, 3'd2, 3'd3};
		 8: g7_spr = {3'd7, 3'd2, 3'd4};   9: g7_spr = {3'd0, 3'd7, 3'd0};
		10: g7_spr = {3'd7, 3'd0, 3'd0};  11: g7_spr = {3'd7, 3'd7, 3'd0};
		12: g7_spr = {3'd0, 3'd0, 3'd7};  13: g7_spr = {3'd0, 3'd7, 3'd7};
		14: g7_spr = {3'd7, 3'd0, 3'd7};  15: g7_spr = {3'd7, 3'd7, 3'd7};
	endcase
endfunction

// G5: a sprite pixel covers two screen pixels, colour bits 3-2 and 1-0
wire [3:0] spr_idx = md_g5 ? {2'b00, px16[0] ? spr_color[1:0] : spr_color[3:2]} : spr_color;

// The palette is looked up PAL_DELAY clocks after the pixel's colour index
// is known, R#7 for the backdrop R7_DELAY clocks after it was written: a
// palette write then shows from the pixel at the write's time + 1 tick and
// an R#7 write from + 1 tick, as in openMSX, which renders a change at time
// t from the pixel at tick t on (measured with the raster screen of
// tools/mkvdptest.py).
localparam [1:0] SEL_SPR = 0, SEL_PIX = 1, SEL_BRD = 2;

reg  [1:0] sel0;
reg  [7:0] idx0;
always @* begin
	if(spr_hit)                    begin sel0 = SEL_SPR; idx0 = {4'd0, md_g7 ? spr_color : spr_idx}; end
	else if(in_display && !pix_tr) begin sel0 = SEL_PIX; idx0 = md_g7 ? pix8 : {4'd0, pix}; end
	else                           begin sel0 = SEL_BRD; idx0 = 0; end
end

// openMSX draws the display area of the 256-dot modes per dot (4 ticks): a
// dot gets the colour its second half has. q0: a display pixel of such a
// mode in the first half of its dot.
wire       q0 = in_display & ~(md_g5 | md_g6 | md_text2) & ~sub[1];

reg  [1:0] sel_d [PAL_DELAY];
reg        q_d   [PAL_DELAY + 2];
reg  [7:0] idx_d [PAL_DELAY];
reg        par_d [PAL_DELAY];
reg        g7_d  [PAL_DELAY];
reg        g5_d  [PAL_DELAY];
reg  [7:0] r7_d  [R7_DELAY];
always @(posedge clk) begin
	sel_d[0] <= sel0;  idx_d[0] <= idx0;  par_d[0] <= hcnt[1];  g7_d[0] <= md_g7;  g5_d[0] <= md_g5;
	q_d[0] <= q0;
	for(int i = 1; i < PAL_DELAY + 2; i++) q_d[i] <= q_d[i-1];
	for(int i = 1; i < PAL_DELAY; i++) begin
		sel_d[i] <= sel_d[i-1]; idx_d[i] <= idx_d[i-1]; par_d[i] <= par_d[i-1];
		g7_d[i] <= g7_d[i-1];   g5_d[i] <= g5_d[i-1];
	end
	r7_d[0] <= R[7];
	for(int i = 1; i < R7_DELAY; i++) r7_d[i] <= r7_d[i-1];
end

wire [1:0] sel_o = sel_d[PAL_DELAY-1];
wire [7:0] idx_o = idx_d[PAL_DELAY-1];
wire       g7_o  = g7_d[PAL_DELAY-1];
wire [7:0] r7_o  = r7_d[R7_DELAY-1];
wire [3:0] brd_o = g5_d[PAL_DELAY-1] ? {2'b00, par_d[PAL_DELAY-1] ? r7_o[3:2] : r7_o[1:0]} : r7_o[3:0];

reg  [8:0] rgb9;
always @* begin
	case(sel_o)
		SEL_SPR: rgb9 = g7_o ? g7_spr(idx_o[3:0]) : palette[idx_o[3:0]];
		SEL_PIX: rgb9 = g7_o ? g7_rgb(idx_o) : palette[idx_o[3:0]];
		default: rgb9 = g7_o ? g7_rgb(r7_o) : palette[brd_o];
	endcase
end

// Two more clocks, so the first half of a dot can show the second half's
// colour (an even delay keeps ce_pix's sampling phase)
reg  [8:0] rgb9_d1, rgb9_d2;
always @(posedge clk) begin rgb9_d1 <= rgb9; rgb9_d2 <= rgb9_d1; end
wire [8:0] rgb_out = q_d[PAL_DELAY + 1] ? rgb9 : rgb9_d2;

//============================================================================
// Video output
//============================================================================
localparam H_VIS_START = 202;     // end of left erase
localparam H_VIS_END   = 1341;    // start of right erase

// The sync and blanking signals are delayed like the pixels (PAL_DELAY)
reg  [10:0] hcnt_o [PAL_DELAY + 2];
reg   [8:0] vcnt_o [PAL_DELAY + 2];
always @(posedge clk) begin
	hcnt_o[0] <= hcnt; vcnt_o[0] <= vcnt;
	for(int i = 1; i < PAL_DELAY + 2; i++) begin hcnt_o[i] <= hcnt_o[i-1]; vcnt_o[i] <= vcnt_o[i-1]; end
end
wire [10:0] hc = hcnt_o[PAL_DELAY + 1];
wire  [8:0] vc = vcnt_o[PAL_DELAY + 1];

always @(posedge clk) begin
	hs     <= hc < 11'd100;
	vs     <= vc < 9'd3;
	hblank <= (hc < H_VIS_START) || (hc >= H_VIS_END);
	vblank <= vc < 9'd16;
	if(hc >= H_VIS_START && hc < H_VIS_END && vc >= 9'd16) begin
		r <= {rgb_out[8:6], rgb_out[8:6], rgb_out[8:7]};
		b <= {rgb_out[5:3], rgb_out[5:3], rgb_out[5:4]};
		g <= {rgb_out[2:0], rgb_out[2:0], rgb_out[2:1]};
	end
	else {r, g, b} <= 0;
end

endmodule
