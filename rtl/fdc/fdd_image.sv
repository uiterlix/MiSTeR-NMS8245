//============================================================================
//  3.5" disk drive media: one raw MFM track in block RAM, backed by a .dsk
//  image on the MiSTer SD card (hps_io block device).
//
//  Follows openMSX (SectorBasedDisk, RealDrive, RawTrack):
//   - the track under the head is synthesised from 9 sectors of the image in
//     the standard IBM layout (6250 bytes: gap4a, IAM, gap1, 9 x 658-byte
//     sectors, gap4b) with real address/data CRCs; a track that runs past
//     the end of the image reads as an empty track (all 4E, no headers)
//   - every byte carries a 9th bit: "an address mark starts here" (the idam
//     list of RawTrack, kept per byte so writes can set and clear it)
//   - writes by the controller make the track dirty; a flush decodes every
//     sector with a valid header and data mark (any layout written by Write
//     Track) and writes sectors 1..sectors-per-track back to the image
//   - the track is re-read when the head moves, the side changes, the motor
//     stops or on request, but only if it was modified, which makes the
//     result identical to openMSX re-reading it each time
//   - geometry as Disk::detectGeometry: 1440 sectors is 9/2, otherwise the
//     boot sector, then the FAT media byte, then 9 sectors and 720 = 1 side
//============================================================================

module fdd_image
(
	input             clk,
	input             reset,

	// hps_io block device
	input             img_mounted,
	input             img_readonly,
	input      [63:0] img_size,
	output reg [31:0] sd_lba,
	output reg  [5:0] sd_blk_cnt,
	output reg        sd_rd,
	output reg        sd_wr,
	input             sd_ack,
	input      [13:0] sd_buff_addr,
	input       [7:0] sd_buff_dout,
	output      [7:0] sd_buff_din,
	input             sd_buff_wr,

	output reg        inserted,
	output reg        readonly,
	output reg        mounted,        // one clock after an insert or eject

	// head position
	input             motor,
	input       [6:0] cyl,
	input             side,
	input             inval,          // step / side select: re-read if modified
	input             reload,         // re-read unconditionally
	input             flush,          // write back if dirty
	output            valid,          // the RAM holds the track under the head

	// controller port
	input      [12:0] a_addr,
	input             a_we,
	input       [8:0] a_wdata,        // {address mark, byte}
	output reg  [8:0] a_q
);

localparam [12:0] TRK_LEN = 13'd6250;

function [15:0] crc_byte(input [15:0] c, input [7:0] d);
	integer i;
	reg [15:0] r;
	begin
		r = c ^ {d, 8'h00};
		for(i = 0; i < 8; i = i + 1) r = r[15] ? ({r[14:0], 1'b0} ^ 16'h1021) : {r[14:0], 1'b0};
		crc_byte = r;
	end
endfunction

localparam [15:0] CRC_A1  = crc_byte(16'hFFFF, 8'hA1);
localparam [15:0] CRC_IAM = crc_byte(crc_byte(crc_byte(crc_byte(16'hFFFF, 8'hA1), 8'hA1), 8'hA1), 8'hFE);

function [12:0] wrap(input [13:0] x);
	wrap = (x >= {1'b0, TRK_LEN}) ? 13'(x - {1'b0, TRK_LEN}) : x[12:0];
endfunction

//----------------------------------------------------------------------------
// Track RAM (true dual port, 8192 x 9, 6250 used)
//----------------------------------------------------------------------------
reg  [8:0] ram[8192];
reg [12:0] b_addr;     // port B is driven combinationally by the sequencer
reg        b_we;
reg  [8:0] b_wdata;
reg  [8:0] b_q;

// Quartus true dual-port template: a write returns the new data on its own
// port (the only same-port read-during-write mode of a Cyclone V M10K).
always @(posedge clk) begin
	if(a_we) begin ram[a_addr] <= a_wdata; a_q <= a_wdata; end
	else a_q <= ram[a_addr];
end

always @(posedge clk) begin
	if(b_we) begin ram[b_addr] <= b_wdata; b_q <= b_wdata; end
	else b_q <= ram[b_addr];
end

assign sd_buff_din = b_q[7:0];

//----------------------------------------------------------------------------
// Image geometry and track state
//----------------------------------------------------------------------------
reg [31:0] nsec;
reg  [7:0] spt, sides;
reg  [6:0] l_cyl;
reg        l_side;
reg        l_valid, modified, dirty, need_reload, flush_pend, mount_pend;
reg        motor_d;

initial begin
	inserted = 0; readonly = 0; mount_pend = 0; nsec = 0; spt = 8'd9; sides = 8'd2;
end

assign valid = inserted & l_valid & ~need_reload & (l_cyl == cyl) & (l_side == side);

wire [22:0] base_now = spt * ({7'd0, side} + sides * cyl);     // logical sector of R=1
wire [22:0] base_l   = spt * ({7'd0, l_side} + sides * l_cyl);

//----------------------------------------------------------------------------
// Sequencer
//----------------------------------------------------------------------------
localparam S_IDLE = 0, S_GEO = 1, S_LOAD = 2, S_GEN = 3, S_FSCAN = 4, S_FHDR = 5, S_FDM = 6, S_FWR = 7;

reg  [2:0] state;
reg        ph, geo_fat, sd_busy, empty;
reg [12:0] idx;        // track position
reg  [3:0] sec_j;      // sector being generated (0..8), 9 = gap4b
reg  [9:0] sec_o;      // offset within the 658-byte sector
reg [15:0] crc;
reg  [7:0] g0, g18, g19, g1a, g1b;
reg [12:0] f_fe, f_data, f_cnt;
reg  [5:0] f_k;
reg [47:0] f_hdr;
reg [31:0] f_win;
reg  [7:0] f_r;

// data byte positions of a synthesised track: 206 + 658 * j + offset
function [12:0] sec_pos(input [3:0] j);
	sec_pos = 13'd206 + 13'd658 * {9'd0, j};
endfunction

// standard track layout byte (not the data bytes)
reg [7:0] gen_val;
reg       gen_idam, gen_data, gen_crc_init, gen_crc_upd;
always @* begin
	gen_val = 8'h4E; gen_idam = 0; gen_data = 0; gen_crc_init = 0; gen_crc_upd = 0;
	if(empty) gen_val = 8'h4E;
	else if(idx < 13'd80)  gen_val = 8'h4E;
	else if(idx < 13'd92)  gen_val = 8'h00;
	else if(idx < 13'd95)  gen_val = 8'hC2;
	else if(idx < 13'd96)  gen_val = 8'hFC;
	else if(idx < 13'd146) gen_val = 8'h4E;
	else if(sec_j < 4'd9) begin
		if(sec_o < 10'd12) gen_val = 8'h00;
		else if(sec_o < 10'd15) begin gen_val = 8'hA1; gen_crc_init = (sec_o == 10'd12); gen_crc_upd = (sec_o != 10'd12); end
		else if(sec_o == 10'd15) begin gen_val = 8'hFE; gen_idam = 1; gen_crc_upd = 1; end
		else if(sec_o == 10'd16) begin gen_val = {1'b0, l_cyl}; gen_crc_upd = 1; end
		else if(sec_o == 10'd17) begin gen_val = {7'd0, l_side}; gen_crc_upd = 1; end
		else if(sec_o == 10'd18) begin gen_val = {4'd0, sec_j} + 8'd1; gen_crc_upd = 1; end
		else if(sec_o == 10'd19) begin gen_val = 8'h02; gen_crc_upd = 1; end
		else if(sec_o == 10'd20) gen_val = crc[15:8];
		else if(sec_o == 10'd21) gen_val = crc[7:0];
		else if(sec_o < 10'd44) gen_val = 8'h4E;
		else if(sec_o < 10'd56) gen_val = 8'h00;
		else if(sec_o < 10'd59) begin gen_val = 8'hA1; gen_crc_init = (sec_o == 10'd56); gen_crc_upd = (sec_o != 10'd56); end
		else if(sec_o == 10'd59) begin gen_val = 8'hFB; gen_crc_upd = 1; end
		else if(sec_o < 10'd572) gen_data = 1;
		else if(sec_o == 10'd572) gen_val = crc[15:8];
		else if(sec_o == 10'd573) gen_val = crc[7:0];
		else gen_val = 8'h4E;
	end
end

wire [3:0] ld_j = sd_buff_addr[12:9];

always @* begin
	b_we    = 0;
	b_wdata = {gen_idam, gen_val};
	case(state)
		S_LOAD:  begin
		         	b_addr  = sec_pos(ld_j) + {4'd0, sd_buff_addr[8:0]};
		         	b_wdata = {1'b0, sd_buff_dout};
		         	b_we    = sd_ack & sd_buff_wr & (ld_j < 4'd9);
		         end
		S_GEN:   begin b_addr = idx; b_we = ~ph & ~gen_data; end
		S_FHDR:  b_addr = wrap({1'b0, f_fe} + 14'd1 + {8'd0, f_k});
		S_FDM:   b_addr = wrap({1'b0, f_fe} + 14'd7 + {8'd0, f_k});
		S_FWR:   b_addr = wrap({1'b0, f_data} + {5'd0, sd_buff_addr[8:0]});
		default: b_addr = idx;
	endcase
end

always @(posedge clk) begin
	mounted <= 0;
	motor_d <= motor;

	if(reset) begin
		state <= S_IDLE;
		sd_rd <= 0; sd_wr <= 0;
		l_valid <= 0; dirty <= 0; modified <= 0; need_reload <= 0; flush_pend <= 0;
	end
	else begin
		// requests from the controller
		if(inval & modified) need_reload <= 1;
		if(motor_d & ~motor & modified) need_reload <= 1;
		if(reload) need_reload <= 1;
		if(flush) flush_pend <= 1;
		if(a_we & valid) begin dirty <= 1; modified <= 1; end

		case(state)
		S_IDLE:
			if(mount_pend) begin
				mount_pend <= 0;
				l_valid <= 0; dirty <= 0; modified <= 0; need_reload <= 0; flush_pend <= 0;
				spt <= 8'd9; sides <= (nsec == 32'd720) ? 8'd1 : 8'd2;   // fallback
				if(inserted && nsec != 32'd1440 && nsec != 0) begin
					geo_fat <= 0; sd_lba <= 0; sd_blk_cnt <= 0; sd_rd <= 1; sd_busy <= 0;
					state <= S_GEO;
				end
			end
			else if(dirty & (flush_pend | ~valid)) begin
				flush_pend <= 0;
				if(readonly) dirty <= 0;
				else begin
					idx <= 0; f_cnt <= TRK_LEN; ph <= 0;
					state <= S_FSCAN;
				end
			end
			else if(flush_pend) flush_pend <= 0;
			else if(motor & inserted & ~valid) begin
				l_cyl <= cyl; l_side <= side; need_reload <= 0;
				l_valid <= 0; modified <= 0;
				idx <= 0; sec_j <= 0; sec_o <= 0; ph <= 0;
				if({9'd0, base_now} + 32'd8 >= nsec) begin
					empty <= 1;
					state <= S_GEN;
				end
				else begin
					empty <= 0;
					sd_lba <= {9'd0, base_now}; sd_blk_cnt <= 6'd8; sd_rd <= 1; sd_busy <= 0;
					state <= S_LOAD;
				end
			end

		// boot sector / FAT media byte
		S_GEO: begin
			if(sd_ack) begin sd_rd <= 0; sd_busy <= 1; end
			if(sd_ack & sd_buff_wr) begin
				case(sd_buff_addr)
					14'h000: g0  <= sd_buff_dout;
					14'h018: g18 <= sd_buff_dout;
					14'h019: g19 <= sd_buff_dout;
					14'h01A: g1a <= sd_buff_dout;
					14'h01B: g1b <= sd_buff_dout;
					default: ;
				endcase
			end
			if(sd_busy & ~sd_ack) begin
				sd_busy <= 0;
				if(!geo_fat) begin
					if(g0 == 8'hE9 || g0 == 8'hEB) begin
						if({g19, g18} != 0 && {g19, g18} < 16'd256 && {g1b, g1a} != 0 && {g1b, g1a} < 16'd256) begin
							spt <= g18; sides <= g1a;
						end
						state <= S_IDLE;
					end
					else if(nsec >= 32'd2) begin
						geo_fat <= 1; sd_lba <= 32'd1; sd_rd <= 1;
					end
					else state <= S_IDLE;
				end
				else begin
					if(g0 >= 8'hF8) begin
						spt   <= g0[1] ? 8'd8 : 8'd9;
						sides <= g0[0] ? 8'd2 : 8'd1;
					end
					state <= S_IDLE;
				end
			end
		end

		// 9 sectors straight into their data positions
		S_LOAD: begin
			if(sd_ack) begin sd_rd <= 0; sd_busy <= 1; end
			if(sd_busy & ~sd_ack) begin
				sd_busy <= 0;
				state <= S_GEN;
			end
		end

		// everything around the data, with CRCs (two clocks per byte)
		S_GEN: begin
			if(!ph) begin
				if(!gen_data) begin
					if(gen_crc_init) crc <= CRC_A1;
					else if(gen_crc_upd) crc <= crc_byte(crc, gen_val);
				end
				ph <= 1;
			end
			else begin
				ph <= 0;
				if(gen_data) crc <= crc_byte(crc, b_q[7:0]);
				if(idx >= 13'd146) begin
					if(sec_o == 10'd657) begin sec_o <= 0; sec_j <= sec_j + 1'd1; end
					else sec_o <= sec_o + 1'd1;
				end
				if(idx == TRK_LEN - 1'd1) begin
					l_valid <= 1;
					state <= S_IDLE;
				end
				idx <= idx + 1'd1;
			end
		end

		// flush: find address marks (RawTrack::decodeAll)
		S_FSCAN:
			if(!ph) ph <= 1;
			else begin
				ph <= 0;
				if(b_q[8] && b_q[7:0] == 8'hFE) begin
					f_fe <= idx; f_k <= 0;
					state <= S_FHDR;
				end
				else if(f_cnt == 1) begin dirty <= 0; state <= S_IDLE; end
				idx <= wrap({1'b0, idx} + 14'd1);
				f_cnt <= f_cnt - 1'd1;
			end

		// C H R N CRC CRC
		S_FHDR:
			if(!ph) ph <= 1;
			else begin
				ph <= 0;
				f_hdr <= {f_hdr[39:0], b_q[7:0]};
				if(f_k == 5) begin
					f_k <= 0; f_win <= 0;
					state <= S_FDM;
				end
				else f_k <= f_k + 1'd1;
			end

		// data mark within 43 bytes after the header
		S_FDM: begin
			if(f_k == 0 && !ph) begin
				// header CRC (computed once all 6 bytes are in)
				if(crc_byte(crc_byte(crc_byte(crc_byte(CRC_IAM, f_hdr[47:40]), f_hdr[39:32]), f_hdr[31:24]), f_hdr[23:16]) != f_hdr[15:0]) begin
					state <= (f_cnt == 0) ? S_IDLE : S_FSCAN;
					if(f_cnt == 0) dirty <= 0;
				end
				else begin
					f_r <= f_hdr[31:24];
					ph <= 1;
				end
			end
			else if(!ph) ph <= 1;
			else begin
				ph <= 0;
				f_win <= {f_win[23:0], b_q[7:0]};
				if(f_k >= 3 && f_win[23:0] == 24'hA1A1A1 && (b_q[7:0] == 8'hFB || b_q[7:0] == 8'hF8)) begin
					f_data <= wrap({1'b0, f_fe} + 14'd8 + f_k);
					if(f_r >= 8'd1 && f_r <= spt) begin
						if({9'd0, base_l} + {24'd0, f_r} - 32'd1 >= nsec) begin
							dirty <= 0;                      // beyond the image: abort
							state <= S_IDLE;
						end
						else begin
							sd_lba <= {9'd0, base_l} + {24'd0, f_r} - 32'd1;
							sd_blk_cnt <= 0; sd_wr <= 1; sd_busy <= 0;
							state <= S_FWR;
						end
					end
					else state <= (f_cnt == 0) ? S_IDLE : S_FSCAN;
				end
				else if(f_k == 45) begin
					state <= (f_cnt == 0) ? S_IDLE : S_FSCAN;
					if(f_cnt == 0) dirty <= 0;
				end
				f_k <= f_k + 1'd1;
			end
		end

		S_FWR: begin
			if(sd_ack) begin sd_wr <= 0; sd_busy <= 1; end
			if(sd_busy & ~sd_ack) begin
				sd_busy <= 0;
				state <= (f_cnt == 0) ? S_IDLE : S_FSCAN;
				if(f_cnt == 0) dirty <= 0;
			end
		end

		default: state <= S_IDLE;
		endcase
	end

	// image insert / eject (handled when the sequencer is idle)
	if(img_mounted) begin
		inserted   <= (img_size != 0);
		readonly   <= img_readonly;
		nsec       <= img_size[40:9];
		mount_pend <= 1;
		mounted    <= 1;
	end
	if(reset & ~img_mounted) mount_pend <= 0;
end

endmodule
