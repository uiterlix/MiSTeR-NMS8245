//============================================================================
//  V9938 command engine
//
//  Follows openMSX VDPCmdEngine.cc (commands, clipping, logical operations,
//  register side effects) and VDPAccessSlots.cc (timing): every VRAM access
//  of a command takes an access slot that is at least a fixed number of
//  memory cycles after the previous access of that command:
//
//    POINT  start 63  read
//    PSET   start 88  read, 24, write
//    SRCH   start 88  read, (88, read)...
//    LINE   start 112 (read, 24, write, 84 or 84+36)...
//    LMMV   start 88  (read, 24, write, 72 or 72+58 at line end)...
//    LMMM   start 64  (read, 32, read, 24, write, 60 or 60+68)...
//    LMCM   start 76  read when the CPU asked for a pixel
//    LMMC   start 88  read, 24, write when the CPU gave a pixel
//    HMMV   start 112 (write, 46 or 46+58)...
//    HMMM   start 100 (read, 24, write, 60 or 60+68)...
//    YMMM   start 100 (read, 24, write, 36 or 36+68)...
//    HMMC   start 112 write when the CPU gave a byte
//
//  With sprites on, every step is one memory cycle longer. The CPU has
//  priority: a slot it takes is not available to the command engine.
//
//  Deliberate difference with openMSX: during LMMC/HMMC/LMCM, TR drops while
//  the engine has not yet taken the byte (or produced the pixel), as on the
//  real chip; openMSX keeps TR set because it executes these instantly.
//
//  The NMS 8245 has no expansion VRAM: with MXS a read returns FF, with MXD
//  writes are not done (timing is unchanged).
//
//  This program is free software; you can redistribute it and/or modify it
//  under the terms of the GNU General Public License as published by the Free
//  Software Foundation; either version 2 of the License, or (at your option)
//  any later version.
//============================================================================

module vdp_cmd
(
	input             clk,
	input             reset,

	// Register writes R#32-R#46
	input             reg_we,
	input       [3:0] reg_idx,       // 0..14 = R#32..R#46
	input       [7:0] reg_val,

	// Status register side effects
	input             s7_read,       // S#7 was read
	input             s9_read,       // S#9 was read

	// Screen mode
	input             g4, g5, g6, g7,

	// Access slot information from the VDP
	input             is_slot,
	input             is_tight,
	input             extra,         // sprites-on table: steps one cycle longer
	input signed [2:0] mem_inc,      // memory cycles in this clock (pad)
	input             cpu_go,        // the CPU takes this slot

	// VRAM access (port A), one clock strobe; read data 2 clocks after it
	output reg        acc,
	output reg        acc_we,
	output reg [16:0] acc_addr,
	output reg  [7:0] acc_wdata,
	input       [7:0] acc_q,

	// Status
	output reg        ce,
	output reg        tr,
	output reg        bd,
	output reg  [7:0] col,
	output reg  [9:0] asx,

	// Save states (taken with the engine idle)
	input             ss_ld,
	input      [89:0] ss_d,
	output     [89:0] ss_q
);

// Registers
reg  [8:0] SX, DX;
reg  [9:0] SY, DY, NX, NY;
reg  [7:0] ARG;
reg  [3:0] CM, LOG;
reg        transfer;

wire DIX = ARG[2], DIY = ARG[3], EQ = ARG[1], MAJ = ARG[0], MXS = ARG[4], MXD = ARG[5];

// Mode properties
wire        bitmap = g4 | g5 | g6 | g7;
wire [9:0]  ppl    = (g5 | g6) ? 10'd512 : 10'd256;          // pixels per line
wire [1:0]  pps    = g5 ? 2'd2 : (g4 | g6) ? 2'd1 : 2'd0;    // log2 pixels per byte
wire [7:0]  cmask  = g7 ? 8'hFF : g5 ? 8'h03 : 8'h0F;

localparam C_POINT = 4'h4, C_PSET = 4'h5, C_SRCH = 4'h6, C_LINE = 4'h7,
           C_LMMV  = 4'h8, C_LMMM = 4'h9, C_LMCM = 4'hA, C_LMMC = 4'hB,
           C_HMMV  = 4'hC, C_HMMM = 4'hD, C_YMMM = 4'hE, C_HMMC = 4'hF;

wire byte_cmd = CM >= C_HMMV;
wire two_op   = CM == C_LMMM || CM == C_HMMM;

//----------------------------------------------------------------------------
// Clipping (openMSX clipNX_* / clipNY_*), from the current register values
//----------------------------------------------------------------------------
function [9:0] min10(input [9:0] a, input [9:0] b);
	min10 = (a < b) ? a : b;
endfunction

wire [9:0] sx_u   = byte_cmd ? ({1'b0, SX} >> pps) : {1'b0, SX};
wire [9:0] dx_u   = byte_cmd ? ({1'b0, DX} >> pps) : {1'b0, DX};
wire [9:0] lim_u  = byte_cmd ? (ppl >> pps) : ppl;              // units per line
wire [9:0] nx_in  = (CM == C_YMMM) ? (10'd512 >> pps) : byte_cmd ? (NX >> pps) : NX;
wire [9:0] nx_u   = (nx_in == 0) ? lim_u : nx_in;
wire [9:0] lo_x   = two_op ? ((sx_u < dx_u) ? sx_u : dx_u) : (CM == C_LMCM) ? sx_u : dx_u;
wire [9:0] hi_x   = two_op ? ((sx_u > dx_u) ? sx_u : dx_u) : (CM == C_LMCM) ? sx_u : dx_u;
wire       x_out  = (dx_u >= lim_u && CM != C_LMCM) || ((two_op || CM == C_LMCM) && sx_u >= lim_u);
wire [9:0] nx_clip = x_out ? 10'd1 : min10(nx_u, DIX ? lo_x + 1'd1 : lim_u - hi_x);

wire [10:0] ny_full = (NY == 0) ? 11'd1024 : {1'b0, NY};
wire  [9:0] lo_y    = (two_op || CM == C_YMMM) ? ((SY < DY) ? SY : DY) : (CM == C_LMCM) ? SY : DY;
wire [10:0] ny_clip = DIY ? ((ny_full < {1'b0, lo_y} + 1'd1) ? ny_full : {1'b0, lo_y} + 1'd1) : ny_full;

//----------------------------------------------------------------------------
// Addressing and pixel operations (openMSX Graphic*Mode)
//----------------------------------------------------------------------------
function [16:0] addr_of(input [9:0] x, input [9:0] y);
	if(g4)      addr_of = {y[9:0], x[7:1]};
	else if(g5) addr_of = {y[9:0], x[8:2]};
	else if(g6) addr_of = {x[1], y[8:0], x[8:2]};
	else        addr_of = {x[0], y[8:0], x[7:1]};
endfunction

function [7:0] point_of(input [7:0] b, input [9:0] x);
	if(g4 | g6) point_of = x[0] ? {4'h0, b[3:0]} : {4'h0, b[7:4]};
	else if(g5) case(x[1:0])
		2'd0: point_of = {6'd0, b[7:6]};
		2'd1: point_of = {6'd0, b[5:4]};
		2'd2: point_of = {6'd0, b[3:2]};
		2'd3: point_of = {6'd0, b[1:0]};
	endcase
	else point_of = b;
endfunction

// Shift a colour to the position of pixel x; mask has 1s outside the pixel
function [15:0] place(input [7:0] c, input [9:0] x);   // {colour, mask}
	if(g4 | g6) place = x[0] ? {4'h0, c[3:0], 8'hF0} : {c[3:0], 4'h0, 8'h0F};
	else if(g5) case(x[1:0])
		2'd0: place = {c[1:0], 6'd0, 8'h3F};
		2'd1: place = {2'd0, c[1:0], 4'd0, 8'hCF};
		2'd2: place = {4'd0, c[1:0], 2'd0, 8'hF3};
		2'd3: place = {6'd0, c[1:0], 8'hFC};
	endcase
	else place = {c, 8'h00};
endfunction

// Logical operation: returns {write, data}
function [8:0] logop(input [3:0] op, input [7:0] src, input [7:0] c, input [7:0] m);
	if(op[3] && c == 0) logop = 9'h000;                // transparent: no write
	else case(op[2:0])
		3'd0: logop = {1'b1, (src & m) | c};
		3'd1: logop = {1'b1, src & (c | m)};
		3'd2: logop = {1'b1, src | c};
		3'd3: logop = {1'b1, src ^ c};
		3'd4: logop = {1'b1, (src & m) | ~(c | m)};
		default: logop = 9'h000;                       // undefined: nothing
	endcase
endfunction

//----------------------------------------------------------------------------
// Engine
//----------------------------------------------------------------------------
localparam A_RDSRC = 2'd0, A_RDDST = 2'd1, A_WR = 2'd2;

reg  [1:0] act;               // next access
reg  [7:0] step;              // memory cycles needed since the last access
reg signed [9:0] wcnt;        // memory cycles since the last access
reg        wait_xfer;         // waiting for the CPU (LMMC/HMMC/LMCM)
reg  [9:0] ADX, ANX;
reg  [7:0] tmp_src, tmp_dst, tmp_col;
reg  [2:0] rd_pipe;
reg        rd_is_src;

wire go = ce && !wait_xfer && is_slot && !cpu_go && (wcnt >= $signed({2'b00, step}));

wire [9:0] tx_p = byte_cmd ? (10'd1 << pps) : 10'd1;       // pixels per step
wire [9:0] adx_n = DIX ? ADX - tx_p : ADX + tx_p;
wire [9:0] asx_n = DIX ? asx - tx_p : asx + tx_p;
wire [9:0] dy_n  = DIY ? DY - 1'd1 : DY + 1'd1;
wire [9:0] sy_n  = DIY ? SY - 1'd1 : SY + 1'd1;

wire [7:0] ext = {7'd0, extra};

// Source address of the next read
wire [9:0]  src_x  = (CM == C_POINT) ? {1'b0, SX} : (CM == C_YMMM) ? ADX : asx;
wire [16:0] src_a  = addr_of(src_x, SY);
wire [16:0] dst_a  = addr_of(ADX, DY);

// Pixel to write
wire [7:0]  pcol   = (CM == C_LMMM) ? tmp_src : (CM == C_LMMC) ? (tmp_col & cmask) : (col & cmask);
wire [15:0] placed = place(pcol, ADX);
wire [8:0]  lres   = logop(LOG, tmp_dst, placed[15:8], placed[7:0]);

task done;
	ce        <= 0;
	CM        <= 0;
	wait_xfer <= 0;
endtask

task next_step(input [1:0] a, input [7:0] cycles);
	act  <= a;
	step <= cycles + ext;
	wcnt <= mem_inc - (is_tight ? 3'sd1 : 3'sd0);   // a tight slot ends one cycle late
endtask

// End of a horizontal run of a block command; returns via registers
task block_advance(input [7:0] d_pixel, input [7:0] d_line, input [1:0] first_act);
	if(ANX == 1) begin
		DY  <= dy_n;
		NY  <= NY - 1'd1;
		ADX <= {1'b0, DX};
		ANX <= nx_clip;
		if(two_op || CM == C_YMMM || CM == C_LMCM) SY <= sy_n;
		if(two_op || CM == C_LMCM) asx <= {1'b0, SX};
		if(ny_clip == 1) done;
		next_step(first_act, d_line);
	end
	else begin
		ADX <= adx_n;
		ANX <= ANX - 1'd1;
		if(two_op) asx <= asx_n;
		next_step(first_act, d_pixel);
	end
endtask

// LINE step after the write (openMSX executeLine). The error term lives in
// ASX, which S#8/S#9 show whatever the command (as on the real chip).
wire [10:0] la_plus = {1'b0, asx} + {1'b0, NX};
wire        l_minor = asx < NY;
wire  [9:0] l_next  = (l_minor ? la_plus[9:0] : asx) - NY;
wire        l_x_end = (ANX == NX) || ((adx_n & ppl) != 0);

always @(posedge clk) begin
	acc     <= 0;
	acc_we  <= 0;
	rd_pipe <= {rd_pipe[1:0], 1'b0};

	if(reset) begin
		SX <= 0; SY <= 0; DX <= 0; DY <= 0; NX <= 0; NY <= 0;
		ARG <= 0; CM <= 0; LOG <= 0; col <= 0;
		ce <= 0; tr <= 0; bd <= 0; asx <= 0;
		transfer  <= 0;
		wait_xfer <= 0;
		rd_pipe   <= 0;
	end
	else begin
		if(ce && wcnt < 10'sd400) wcnt <= wcnt + mem_inc;

		//------------------------------------------------------------------
		// Read data arrives
		//------------------------------------------------------------------
		if(rd_pipe[2] && ce) begin
			if(!rd_is_src) tmp_dst <= acc_q;
			else begin
				case(CM)
					C_POINT: begin
						col <= MXS ? 8'hFF : point_of(acc_q, src_x);
						done;
					end
					C_SRCH: begin
						if(((MXS ? 8'hFF : point_of(acc_q, asx)) == (col & cmask)) ^ EQ) begin
							bd <= 1;
							done;
						end
						else begin
							asx <= asx_n;
							if((asx_n & ppl) != 0) done;
						end
					end
					C_LMCM: begin
						col      <= MXS ? 8'hFF : point_of(acc_q, asx);
						tr       <= 1;
						if(ANX == 1) begin
							SY  <= sy_n;
							NY  <= NY - 1'd1;
							asx <= {1'b0, SX};
							ANX <= nx_clip;
							if(ny_clip == 1) done;
						end
						else begin
							asx <= asx_n;
							ANX <= ANX - 1'd1;
						end
					end
					C_LMMM:  tmp_src <= MXS ? 8'hFF : point_of(acc_q, asx);
					default: tmp_src <= MXS ? 8'hFF : acc_q;
				endcase
			end
		end

		//------------------------------------------------------------------
		// CPU transfer handshake
		//------------------------------------------------------------------
		if(ce && wait_xfer && transfer) begin
			wait_xfer <= 0;
			wcnt      <= mem_inc;
			step      <= 8'd1;
		end

		//------------------------------------------------------------------
		// Access
		//------------------------------------------------------------------
		if(go) begin
			case(act)
				A_RDSRC: begin
					if((CM == C_LMCM) && !transfer) wait_xfer <= 1;
					else begin
						acc       <= 1;
						acc_addr  <= src_a;
						rd_pipe[0]<= 1;
						rd_is_src <= 1;
						if(CM == C_LMCM) begin
							transfer  <= 0;
							wait_xfer <= 1;
						end
						case(CM)
							C_LMMM:  next_step(A_RDDST, 8'd32);
							C_HMMM,
							C_YMMM:  next_step(A_WR, 8'd24);
							C_SRCH:  next_step(A_RDSRC, 8'd88);
							default: next_step(A_RDSRC, 8'd1);
						endcase
					end
				end

				A_RDDST: begin
					if((CM == C_LMMC) && !transfer) wait_xfer <= 1;
					else begin
						if(CM == C_LMMC) begin
							tmp_col  <= col;
							transfer <= 0;
							tr       <= 1;
						end
						acc       <= 1;
						acc_addr  <= dst_a;
						rd_pipe[0]<= 1;
						rd_is_src <= 0;
						next_step(A_WR, 8'd24);
					end
				end

				A_WR: begin
					if((CM == C_HMMC) && !transfer) wait_xfer <= 1;
					else begin
						acc_addr <= dst_a;
						if(byte_cmd) begin
							acc       <= ~MXD;
							acc_we    <= ~MXD;
							acc_wdata <= (CM == C_HMMV || CM == C_HMMC) ? col : tmp_src;
						end
						else begin
							acc       <= ~MXD & lres[8];
							acc_we    <= ~MXD & lres[8];
							acc_wdata <= lres[7:0];
						end

						case(CM)
							C_PSET: done;

							C_LINE: begin
								asx <= l_next;
								if(!MAJ) begin
									ADX <= adx_n;
									ANX <= ANX + 1'd1;
									if(l_x_end) done;
									else if(l_minor) begin
										DY <= dy_n;
										if(DIY && DY == 0) done;
									end
								end
								else begin
									DY <= dy_n;
									if(DIY && DY == 0) done;
									if(l_minor) ADX <= adx_n;
									ANX <= ANX + 1'd1;
									if((ANX == NX) || (l_minor && ((adx_n & ppl) != 0)) || (!l_minor && ((ADX & ppl) != 0))) done;
								end
								next_step(A_RDDST, l_minor ? 8'd120 : 8'd84);
							end

							C_LMMV: block_advance(8'd72, 8'd130, A_RDDST);
							C_LMMM: block_advance(8'd60, 8'd128, A_RDSRC);
							C_LMMC: begin
								block_advance(8'd1, 8'd1, A_RDDST);
								wait_xfer <= 1;
							end
							C_HMMV: block_advance(8'd46, 8'd104, A_WR);
							C_HMMM: block_advance(8'd60, 8'd128, A_RDSRC);
							C_YMMM: block_advance(8'd36, 8'd104, A_RDSRC);
							C_HMMC: begin
								transfer <= 0;
								tr       <= 1;
								block_advance(8'd1, 8'd1, A_WR);
								wait_xfer <= 1;
							end
							default: done;
						endcase
					end
				end
				default: ;
			endcase
		end

		//------------------------------------------------------------------
		// Status reads
		//------------------------------------------------------------------
		if(s7_read) begin
			if(!ce) tr <= 0;
			else if(CM == C_LMCM) tr <= 0;   // until the next pixel is read
			transfer <= 1;
		end
		if(s9_read) bd <= 0;

		//------------------------------------------------------------------
		// Register writes
		//------------------------------------------------------------------
		if(reg_we) begin
			case(reg_idx)
				4'd0:  SX[7:0] <= reg_val;
				4'd1:  SX[8]   <= reg_val[0];
				4'd2:  SY[7:0] <= reg_val;
				4'd3:  SY[9:8] <= reg_val[1:0];
				4'd4:  DX[7:0] <= reg_val;
				4'd5:  DX[8]   <= reg_val[0];
				4'd6:  DY[7:0] <= reg_val;
				4'd7:  DY[9:8] <= reg_val[1:0];
				4'd8:  NX[7:0] <= reg_val;
				4'd9:  NX[9:8] <= reg_val[1:0];
				4'd10: NY[7:0] <= reg_val;
				4'd11: NY[9:8] <= reg_val[1:0];
				4'd12: begin
					col      <= reg_val;
					transfer <= 1;
					if(!ce) tr <= 0;
					else if(CM == C_LMMC || CM == C_HMMC) tr <= 0;   // until taken
				end
				4'd13: ARG <= reg_val;
				4'd14: begin
					CM  <= reg_val[7:4];
					LOG <= reg_val[3:0];
					wait_xfer <= 0;
					if(!bitmap || reg_val[7:6] == 2'b00) ce <= 0;  // V9938: commands only in G4-G7
					else begin
						ce   <= 1;
						wcnt <= mem_inc + 10'sd1;    // counted from the port write
						ADX  <= {1'b0, DX};
						ANX  <= 0;
						if(reg_val[7:4] == C_SRCH || reg_val[7:4] == C_LMMM || reg_val[7:4] == C_HMMM ||
						   reg_val[7:4] == C_LMCM) asx <= {1'b0, SX};
						case(reg_val[7:4])
							C_POINT: begin act <= A_RDSRC; step <= 8'd63  + ext; end
							C_PSET:  begin act <= A_RDDST; step <= 8'd88  + ext; end
							C_SRCH:  begin act <= A_RDSRC; step <= 8'd88  + ext; end
							C_LINE:  begin act <= A_RDDST; step <= 8'd112 + ext; end
							C_LMMV:  begin act <= A_RDDST; step <= 8'd88  + ext; end
							C_LMMM:  begin act <= A_RDSRC; step <= 8'd64  + ext; end
							C_LMCM:  begin act <= A_RDSRC; step <= 8'd76  + ext; tr <= 0; transfer <= 1; end
							C_LMMC:  begin act <= A_RDDST; step <= 8'd88  + ext; tr <= 1; end
							C_HMMV:  begin act <= A_WR;    step <= 8'd112 + ext; end
							C_HMMM,
							C_YMMM:  begin act <= A_RDSRC; step <= 8'd100 + ext; end
							default: begin act <= A_WR;    step <= 8'd112 + ext; tr <= 1; end  // HMMC
						endcase
					end
				end
				default: ;
			endcase
		end

		// The first line count needs the clipped width; LINE starts its
		// error term at (NX-1)/2 (openMSX startLine)
		if(ce && ANX == 0 && CM != C_LINE && !(reg_we && reg_idx == 4'd14)) ANX <= nx_clip;
		if(reg_we && reg_idx == 4'd14 && reg_val[7:4] == C_LINE && bitmap) asx <= (NX - 1'd1) >> 1;

		// Leaving the bitmap modes stops a running command
		if(ce && !bitmap) done;
	end

	if(ss_ld) {tr, bd, asx, col, LOG, ARG, NY, NX, DY, SY, DX, SX} <= ss_d;
end

assign ss_q = {tr, bd, asx, col, LOG, ARG, NY, NX, DY, SY, DX, SX};

endmodule
