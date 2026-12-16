//============================================================================
//  V9938 sprites (sprite mode 1 and 2)
//
//  Follows openMSX SpriteChecker.cc / SpriteConverter.hh:
//
//    - sprites are checked on line L and shown on line L+1; the check uses
//      display line + R#23, a sprite at Y is shown from display line Y+1
//    - the attribute table is scanned during the line, sprite n at clock
//      182 + 32n (bitmap modes) or 226 + 32n (character modes); the scan
//      stops at Y = 208 (mode 1) or 216 (mode 2)
//    - at most 4 (mode 1) or 8 (mode 2) sprites per line; S#0 gets the 5th
//      or 9th sprite number 6 clocks after its Y was read, but only while F
//      and 5S are both clear; otherwise S#0 holds the last sprite scanned
//    - only the last line of the top border and the display lines with the
//      screen enabled are checked
//    - collision between the selected sprites of a line (not colour 0 unless
//      TP, not with CC or IC in mode 2, only on-screen pixels); the flag goes
//      up when the beam is 5 pixels past the colliding pixel (measured on a
//      V9958), S#3-S#6 = X + 12, Y + 8
//    - mode 2: per-line colours, CC (OR with the sprite before it, which
//      makes sprites before the first CC=0 sprite invisible), IC, EC
//
//  VRAM reads use the even clocks of port B; the display fetch only uses the
//  odd ones. (The data of a sprite is read right after its Y, not in the
//  horizontal blanking as on the real chip: only visible when the CPU
//  changes the tables during the line.)
//
//  This program is free software; you can redistribute it and/or modify it
//  under the terms of the GNU General Public License as published by the Free
//  Software Foundation; either version 2 of the License, or (at your option)
//  any later version.
//============================================================================

module vdp_spr
(
	input             clk,
	input             reset,

	input      [10:0] hcnt,
	input signed [9:0] dl,           // display line counter
	input             check_line,   // sprites are checked on this line
	input       [1:0] spr_mode,     // 0 none, 1, 2
	input             bitmap,
	input             planar,
	input             size16,       // R#1 bit 1
	input             mag,          // R#1 bit 0
	input             tp,           // R#8 bit 5
	input       [7:0] r5, r6, r11, r23,
	input             f_flag,       // S#0 F
	input      [10:0] left_sprites,

	// VRAM (port B, odd clocks)
	output reg        rd,
	output reg [16:0] addr,
	input       [7:0] q,

	// Pixel for the current clock (line L+1)
	input       [7:0] beam_x,       // 0..255
	input             beam_in,      // beam is in the display area
	output reg        hit,
	output reg  [3:0] color,

	// Status
	input             s0_read,
	input             s5_read,
	output reg        st_5s,
	output reg        st_c,
	output reg  [4:0] st_num,
	output reg  [8:0] col_x,
	output reg  [9:0] col_y
);

localparam TICKS = 1368;

wire [10:0] first_read = bitmap ? 11'd182 : 11'd226;
wire  [3:0] limit      = (spr_mode == 2) ? 4'd8 : 4'd4;
wire  [7:0] term_y     = (spr_mode == 2) ? 8'd216 : 8'd208;
wire  [5:0] mag_size   = (size16 ? 6'd16 : 6'd8) << mag;

function [16:0] phys(input [16:0] a);
	phys = planar ? {a[0], a[16:1]} : a;
endfunction

function [31:0] dbl(input [15:0] p);
	for(int i = 0; i < 16; i++) begin
		dbl[31 - 2*i] = p[15 - i];
		dbl[30 - 2*i] = p[15 - i];
	end
endfunction

wire [16:0] sat_base = {r11[1:0], r5, 7'h7F};
wire [16:0] spt_base = {r6[5:0], 11'h7FF};

//----------------------------------------------------------------------------
// Scan of the check line
//----------------------------------------------------------------------------
reg        scanning;
reg  [4:0] n;               // sprite being scanned
reg  [4:0] ph;              // clock within its 32-clock window
reg  [5:0] nscanned;        // sprites scanned before the terminator
reg  [3:0] cnt;             // sprites selected
reg        nth_found;
reg  [4:0] nth;
reg        accept;          // the sprite of this window is selected
reg  [7:0] sline;           // line within the sprite
reg  [7:0] patnum;
reg  [7:0] pleft;

// Next line buffer
reg signed [9:0] nx_x[8];
reg [31:0] nx_pat[8];
reg  [7:0] nx_ca[8];
reg  [3:0] nx_cnt;

// Current line buffer (displayed)
reg signed [9:0] cu_x[8];
reg [31:0] cu_pat[8];
reg  [7:0] cu_ca[8];
reg  [3:0] cu_cnt;

// Collision
reg        col_found;
reg  [8:0] col_min;
reg  [2:0] pair_j;
reg        pairing;

wire [7:0]  line_in_spr = dl[7:0] + r23 - q;       // when q holds Y
wire [7:0]  sl_mag      = mag ? {1'b0, sline[7:1]} : sline;
wire [10:0] pat_idx     = {(size16 ? (patnum & 8'hFC) : patnum), 3'b000} + {7'd0, sl_mag[3:0]};

// Pair test: new sprite (index cnt-1 in nx_*) against sprite pair_j
wire  [2:0] ci     = cnt[2:0] - 1'd1;
wire signed [9:0] xi = nx_x[ci];
wire signed [9:0] xj = nx_x[pair_j];
wire signed [10:0] dxy = xj - xi;
wire        ok_i   = (tp || nx_ca[ci][3:0] != 0) && !(spr_mode == 2 && nx_ca[ci][6:5] != 0);
wire        ok_j   = (tp || nx_ca[pair_j][3:0] != 0) && !(spr_mode == 2 && nx_ca[pair_j][6:5] != 0);
wire [31:0] pj_sh  = dxy[10] ? (nx_pat[pair_j] << (-dxy)) : (nx_pat[pair_j] >> dxy);
wire [31:0] cmask  = xi[9] ? ~(32'hFFFFFFFF << (6'd32 + xi[5:0])) : 32'hFFFFFFFF;
wire [31:0] colpat = nx_pat[ci] & pj_sh & cmask;
wire        near   = (dxy > -$signed({5'd0, mag_size})) && (dxy < $signed({5'd0, mag_size}));
reg   [5:0] clz;
always @* begin
	clz = 32;
	for(int b = 0; b < 32; b++) if(colpat[b]) clz = 31 - b;
end
wire signed [10:0] xcol = xi + $signed({5'd0, clz});

// Phase p of sprite n runs in clock t0 + 1 + 32n + p. Phase 0 issues the Y
// read on an odd clock, so it reaches port B on the even clock first_read.
// (The display fetch's 'sub' lags hcnt by one: it uses the odd clocks.)
wire [10:0] t0 = first_read - 11'd2;

always @(posedge clk) begin
	rd <= 0;

	if(reset) begin
		scanning <= 0;
		nx_cnt   <= 0;
		cu_cnt   <= 0;
		st_5s    <= 0;
		st_c     <= 0;
		st_num   <= 0;
		col_x    <= 0;
		col_y    <= 0;
		col_found<= 0;
		pairing  <= 0;
	end
	else begin
		// Start of the scan
		if(hcnt == t0) begin
			nx_cnt    <= 0;
			cnt       <= 0;
			nth_found <= 0;
			col_found <= 0;
			pairing   <= 0;
			nscanned  <= 0;
			if(check_line && spr_mode != 0) begin
				scanning <= 1;
				n        <= 0;
				ph       <= 0;
			end
			else scanning <= 0;
		end
		else if(scanning) begin
			ph <= ph + 1'd1;
			if(ph == 5'd31) begin
				if(n == 5'd31) begin
					scanning <= 0;
					nscanned <= 6'd32;
				end
				n <= n + 1'd1;
			end
		end

		// Requests leave on even clocks and reach port B on the odd clock
		// after; the data is here three clocks after the request.
		if(scanning) begin
			case(ph)
				5'd0: begin    // Y
					rd   <= 1;
					addr <= phys(sat_base & ((spr_mode == 2) ? {7'h7F, 1'b1, 2'b00, n, 2'd0} : {10'h3FF, n, 2'd0}));
					accept <= 0;
				end
				5'd3: begin
					if(q == term_y) begin
						scanning <= 0;
						nscanned <= {1'b0, n};
					end
					else if({1'b0, line_in_spr} < {2'b00, mag_size}) begin
						if(cnt < limit) begin
							accept <= 1;
							sline  <= line_in_spr;
							cnt    <= cnt + 1'd1;
						end
						else if(!nth_found) begin
							nth_found <= 1;
							nth       <= n;
						end
					end
				end
				5'd4: if(accept) begin    // X
					rd   <= 1;
					addr <= phys(sat_base & ((spr_mode == 2) ? {7'h7F, 1'b1, 2'b00, n, 2'd1} : {10'h3FF, n, 2'd1}));
				end
				5'd6: begin
					if(accept) begin       // pattern number
						rd   <= 1;
						addr <= phys(sat_base & ((spr_mode == 2) ? {7'h7F, 1'b1, 2'b00, n, 2'd2} : {10'h3FF, n, 2'd2}));
					end
					// 5th / 9th sprite flag: visible from clock first_read + 32n + 6
					if(nth_found && nth == n && !f_flag && !st_5s) begin
						st_5s  <= 1;
						st_num <= n;
					end
				end
				5'd7: if(accept) nx_x[ci] <= {2'b00, q};
				5'd8: if(accept) begin    // colour
					rd   <= 1;
					addr <= phys((spr_mode == 2) ? (sat_base & {7'h7F, 1'b0, n, sl_mag[3:0]})
					                             : (sat_base & {10'h3FF, n, 2'd3}));
				end
				5'd9: if(accept) patnum <= q;
				5'd10: if(accept) begin   // pattern, left half
					rd   <= 1;
					addr <= phys(spt_base & {6'h3F, pat_idx});
				end
				5'd11: if(accept) begin
					nx_ca[ci] <= q;
					if(q[7]) nx_x[ci] <= nx_x[ci] - 10'sd32;    // EC
				end
				5'd12: if(accept) begin   // pattern, right half
					rd   <= 1;
					addr <= phys(spt_base & {6'h3F, pat_idx + 11'd16});
				end
				5'd13: if(accept) pleft <= q;
				5'd15: if(accept) begin
					nx_pat[ci] <= mag ? dbl({pleft, size16 ? q : 8'h00}) : {pleft, size16 ? q : 8'h00, 16'h0000};
					nx_cnt     <= cnt;
					pairing    <= (ci != 0) && !st_c;
					pair_j     <= 0;
				end
				default: ;
			endcase
		end

		// Collision: one pair per clock against the sprites selected before
		if(pairing) begin
			if(ok_i && ok_j && near && colpat != 0 && xcol < 11'sd256) begin
				if(!col_found || xcol[8:0] < col_min) col_min <= xcol[8:0];
				col_found <= 1;
			end
			if(pair_j == ci - 1'd1) pairing <= 0;
			pair_j <= pair_j + 1'd1;
		end

		if(col_found && !st_c && !pairing &&
		   ((hcnt >= left_sprites && (hcnt - left_sprites) >= ({2'b00, col_min} + 11'd5) * 4) || hcnt == TICKS - 1)) begin
			st_c  <= 1;
			col_x <= col_min + 9'd12;
			col_y <= dl + 10'sd8;
		end

		// End of the line: S#0 sprite number, hand the sprites to the next line
		if(hcnt == TICKS - 1) begin
			if(check_line && spr_mode != 0 && !st_5s && !(nth_found && !f_flag))
				st_num <= (nscanned > 6'd31) ? 5'd31 : nscanned[4:0];
			cu_cnt <= (check_line && spr_mode != 0) ? nx_cnt : 4'd0;
			for(int i = 0; i < 8; i++) begin
				cu_x[i]   <= nx_x[i];
				cu_pat[i] <= nx_pat[i];
				cu_ca[i]  <= nx_ca[i];
			end
		end

		if(s0_read) begin
			st_5s <= 0;
			st_c  <= 0;
		end
		if(s5_read) begin
			col_x <= 0;
			col_y <= 0;
		end
	end
end

//----------------------------------------------------------------------------
// Pixel of the current line
//----------------------------------------------------------------------------
reg  [7:0] set;
reg  [7:0] cc;
reg  [3:0] first;
reg signed [10:0] off[8];
reg  [3:0] mix;
reg        chain;
always @* begin
	for(int i = 0; i < 8; i++) begin
		off[i] = $signed({3'b000, beam_x}) - cu_x[i];
		set[i] = (i < cu_cnt) && off[i] >= 0 && off[i] < 32 && cu_pat[i][5'd31 - off[i][4:0]];
		cc[i]  = (spr_mode == 2) && cu_ca[i][6];
	end

	// Mode 2: sprites before the first CC=0 sprite are not shown
	first = 4'd8;
	for(int i = 7; i >= 0; i--) if(i < cu_cnt && !cc[i]) first = i;

	hit   = 0;
	color = 0;
	mix   = 0;
	chain = 0;
	for(int i = 7; i >= 0; i--) begin
		if(set[i] && (tp || cu_ca[i][3:0] != 0) && (spr_mode == 1 || i >= first)) begin
			mix   = cu_ca[i][3:0];
			chain = 1;
			for(int j = i + 1; j < 8; j++) begin
				if(!(j < cu_cnt && cc[j])) chain = 0;
				if(chain && set[j]) mix = mix | cu_ca[j][3:0];
			end
			hit   = 1;
			color = (spr_mode == 2) ? mix : cu_ca[i][3:0];
		end
	end
	if(!beam_in) hit = 0;
end

endmodule
