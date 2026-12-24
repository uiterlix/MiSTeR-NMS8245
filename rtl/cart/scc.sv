//============================================================================
//  Konami SCC (051649) and SCC-I (2312P001, "SCC+")
//
//  Follows openMSX SCC.cc. Modes (the register map, offset in the window):
//  - Real (SCC game cartridges):   00-7F waves of channels 1-4, 80-9F
//    periods/volumes/enable, E0-FF deformation; reads: 00-7F waves, else FF;
//    reading E0-FF sets the deformation register to FF
//  - Compatible (SCC-I in SCC mode): as Real, but A0-BF reads the wave of
//    channel 5, C0-DF is the deformation register (and its read side effect)
//  - Plus (SCC-I in SCC+ mode): 00-9F waves of channels 1-5, A0-BF
//    periods/volumes/enable, C0-DF deformation; reads: 00-9F waves, else FF
//  Outside Plus mode a write to the wave of channel 4 also writes that of
//  channel 5, so channel 5 plays the table of channel 4.
//  - each channel steps through its 32 samples every period+1 cycles of
//    3.58 MHz; a period of 8 or less stops the channel
//  - output per channel: (sample * volume) >> 4, updated when the channel
//    steps or its period is written (like openMSX)
//  - deformation bit 5: writing a period restarts the waveform; bits 7-6
//    (bit 7 only in Real mode): rotation (reads return the playing
//    position) and write protection
//
//  Reset clears the deformation register and channel enable; the wave
//  tables and volumes keep their contents (power-up: tables FF, volume 15).
//============================================================================

module scc
(
	input             clk,
	input             reset,
	input             ce,           // 3.579545 MHz
	input       [1:0] mode,         // 0 Real, 1 Compatible, 2 Plus
	input             wr,           // one clock per write in the SCC window
	input             rd,           // one clock per read (for the side effect)
	input       [7:0] addr,
	input       [7:0] din,
	output      [7:0] dout,         // latched at the start of the read (rd)
	output reg signed [10:0] sound,

	// Save states: waves, periods, volumes, enable, deformation
	input             ss_ld,
	input    [1432:0] ss_d,
	output   [1432:0] ss_q
);

localparam [1:0] M_REAL = 2'd0, M_COMPAT = 2'd1, M_PLUS = 2'd2;

reg  [7:0] wave[160];             // channels 1-5, 32 samples each
reg [11:0] org_per[5];
reg [11:0] per[5];
reg  [3:0] vol[5];
reg  [4:0] enable;
reg  [7:0] deform;
reg [11:0] cnt[5];
reg  [4:0] pos[5];
reg signed [7:0] out[5];
reg [11:0] rcnt[5];               // deformation timer, per channel
reg  [4:0] shift[5];

initial begin
	for(int i = 0; i < 160; i++) wave[i] = 8'hFF;
	for(int c = 0; c < 5; c++) begin
		org_per[c] = 0; per[c] = 0; vol[c] = 4'd15; cnt[c] = 0; pos[c] = 0;
		out[c] = 0; rcnt[c] = 0; shift[c] = 0;
	end
	enable = 0; deform = 0;
end

function [7:0] widx(input [2:0] c, input [4:0] p);
	widx = {c, p};
endfunction

function signed [7:0] adj(input [7:0] w, input [3:0] v);
	reg signed [12:0] m;
	begin
		m   = $signed(w) * $signed({1'b0, v});
		adj = 8'(m >>> 4);
	end
endfunction

wire       plus    = (mode == M_PLUS);
wire       real_m  = (mode == M_REAL);
wire [1:0] dmode   = {deform[7] & real_m, deform[6]};
wire [4:0] rotate  = (dmode == 2'd1) ? 5'b11111 : (dmode == 2'd2) ? 5'b11000 : (dmode == 2'd3) ? 5'b00111 : 5'b00000;
wire [4:0] rdonly  = (dmode == 2'd0) ? 5'b00000 : (dmode == 2'd2) ? 5'b11000 : 5'b11111;

// register map of the current mode
wire       a_wave  = plus ? (addr < 8'hA0) : (addr < 8'h80);
wire [2:0] a_ch    = addr[7:5];                                       // wave channel
wire       a_fv    = plus ? (addr[7:5] == 3'b101) : (addr[7:5] == 3'b100);
wire       a_def   = real_m ? (addr[7:5] == 3'b111) : (addr[7:5] == 3'b110);

// read: waves (rotated when deformed), Compatible A0-BF: channel 5, else FF
wire       r_wave  = a_wave || (mode == M_COMPAT && addr[7:5] == 3'b101);
wire [2:0] rch     = (mode == M_COMPAT && addr[7:5] == 3'b101) ? 3'd4 : a_ch;
// channel 4 rotates with the period of channel 5 when the (unmasked)
// deformation register reads 01xxxxxx (openMSX readWave)
wire [2:0] pch     = (rch == 3'd3 && !plus && deform[7:6] == 2'b01) ? 3'd4 : rch;
reg [7:0] dout_c, dout_l;
// A rotated wave moves on during the read: take the value one CPU clock
// (6 clocks) after the read starts (RD falls in T1, WR in T2), so that a
// read and a write in the same T-state of their instructions are as far
// apart as in openMSX, which does both at the same point of the cycle.
reg [5:0] rd_p = 0;
reg       held = 0;
always @(posedge clk) begin
	rd_p <= {rd_p[4:0], rd};
	if(rd) held <= 0;
	if(rd_p[5]) begin dout_l <= dout_c; held <= 1; end
end
assign dout = held ? dout_l : dout_c;
always @* begin
	if(!r_wave) dout_c = 8'hFF;
	else if(rotate[rch]) dout_c = wave[widx(rch, 5'(addr[4:0] + shift[pch]))];
	else dout_c = wave[widx(rch, addr[4:0])];
end


wire [3:0] fa = addr[3:0];
reg  [11:0] np;
reg   [7:0] new_deform;
reg         deform_wr;

always @(posedge clk) begin
	// a changed deformation register restarts the deformation timer
	deform_wr  = 0;
	new_deform = deform;
	if(wr && a_def) begin deform_wr = (din != deform); new_deform = din; end
	if(rd_p[5] && a_def) begin deform_wr = (deform != 8'hFF); new_deform = 8'hFF; end   // where the read takes its value

	if(ce) begin
		for(int c = 0; c < 5; c++) begin
			if(per[c] > 12'd8) begin
				if(cnt[c] >= per[c]) begin
					cnt[c] <= 0;
					pos[c] <= pos[c] + 5'd1;
					out[c] <= enable[c] ? adj(wave[widx(3'(c), pos[c] + 5'd1)], vol[c]) : 8'sd0;
				end
				else cnt[c] <= cnt[c] + 12'd1;
			end
			// rotation for reads: one sample per period+1 cycles, also for
			// periods of 8 or less (openMSX readWave)
			if(rcnt[c] >= per[c]) begin rcnt[c] <= 0; shift[c] <= shift[c] + 5'd1; end
			else rcnt[c] <= rcnt[c] + 12'd1;
			if(!enable[c]) out[c] <= 0;
		end
	end

	if(wr) begin
		if(a_wave) begin
			if(!rdonly[a_ch]) begin
				wave[widx(a_ch, addr[4:0])] <= din;
				if(!plus && a_ch == 3'd3) wave[widx(3'd4, addr[4:0])] <= din;
			end
		end
		else if(a_fv) begin
			if(fa < 4'd10) begin
				np = fa[0] ? {din[3:0], org_per[fa[3:1]][7:0]} : {org_per[fa[3:1]][11:8], din};
				org_per[fa[3:1]] <= np;
				if(deform[1])      np = {4'd0, np[7:0]};
				else if(deform[0]) np = {8'd0, np[11:8]};
				per[fa[3:1]] <= np;
				cnt[fa[3:1]] <= 0;
				if(deform[5]) begin
					pos[fa[3:1]] <= 0;
					out[fa[3:1]] <= adj(wave[widx(fa[3:1], 5'd0)], vol[fa[3:1]]);
				end
				else out[fa[3:1]] <= adj(wave[widx(fa[3:1], pos[fa[3:1]])], vol[fa[3:1]]);
				if(deform[5]) for(int c = 0; c < 5; c++) begin rcnt[c] <= 0; shift[c] <= 0; end
			end
			else if(fa < 4'd15) vol[fa - 4'd10] <= din[3:0];
			else enable <= din[4:0];
		end
	end

	if(deform_wr) begin
		deform <= new_deform;
		for(int c = 0; c < 5; c++) begin rcnt[c] <= 0; shift[c] <= 0; end
	end

	if(reset) begin
		deform <= 0;
		enable <= 0;
	end

	if(ss_ld) begin
		for(int i = 0; i < 160; i++) wave[i] <= ss_d[i*8 +: 8];
		for(int c = 0; c < 5; c++) begin
			org_per[c] <= ss_d[1280 + c*12 +: 12];
			per[c]     <= ss_d[1340 + c*12 +: 12];
			vol[c]     <= ss_d[1400 + c*4 +: 4];
			cnt[c] <= 0; rcnt[c] <= 0; shift[c] <= 0;
		end
		{deform, enable} <= ss_d[1432:1420];
	end
end

genvar gw;
generate
	for(gw = 0; gw < 160; gw++) begin : ssw
		assign ss_q[gw*8 +: 8] = wave[gw];
	end
	for(gw = 0; gw < 5; gw++) begin : ssc
		assign ss_q[1280 + gw*12 +: 12] = org_per[gw];
		assign ss_q[1340 + gw*12 +: 12] = per[gw];
		assign ss_q[1400 + gw*4 +: 4]   = vol[gw];
	end
endgenerate
assign ss_q[1432:1420] = {deform, enable};

always @(posedge clk) sound <= 11'(out[0]) + 11'(out[1]) + 11'(out[2]) + 11'(out[3]) + 11'(out[4]);

endmodule
