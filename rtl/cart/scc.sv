//============================================================================
//  Konami SCC (051649) in the "real" mode of a Konami SCC cartridge
//
//  Follows openMSX SCC.cc (Mode::Real):
//  - 00-7F: wave tables of channels 1-4 (channel 5 plays the table of 4)
//  - 80-9F: periods (12 bit), volumes, channel enable (mirrored twice)
//  - E0-FF: deformation register (write); reading E0-FF sets it to FF
//  - each channel steps through its 32 samples every period+1 cycles of
//    3.58 MHz; a period of 8 or less stops the channel
//  - output per channel: (sample * volume) >> 4, updated when the channel
//    steps or its period is written (like openMSX)
//  - deformation bit 5: writing a period restarts the waveform; bits 7-6:
//    rotation (reads return the playing position) and write protection
//
//  Reset clears the deformation register and channel enable; the wave
//  tables and volumes keep their contents (power-up: tables FF, volume 15).
//============================================================================

module scc
(
	input             clk,
	input             reset,
	input             ce,           // 3.579545 MHz
	input             wr,           // one clock per write, addr in 9800-98FF
	input             rd,           // one clock per read (for the side effect)
	input       [7:0] addr,
	input       [7:0] din,
	output reg  [7:0] dout,
	output reg signed [10:0] sound
);

reg  [7:0] wave[128];             // channels 1-4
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
	for(int i = 0; i < 128; i++) wave[i] = 8'hFF;
	for(int c = 0; c < 5; c++) begin
		org_per[c] = 0; per[c] = 0; vol[c] = 4'd15; cnt[c] = 0; pos[c] = 0;
		out[c] = 0; rcnt[c] = 0; shift[c] = 0;
	end
	enable = 0; deform = 0;
end

// channel 5 plays (and in real mode always holds) the table of channel 4
function [6:0] widx(input [2:0] c, input [4:0] p);
	widx = {(c == 3'd4) ? 2'd3 : c[1:0], p};
endfunction

function signed [7:0] adj(input [7:0] w, input [3:0] v);
	reg signed [12:0] m;
	begin
		m   = $signed(w) * $signed({1'b0, v});
		adj = 8'(m >>> 4);
	end
endfunction

wire [1:0] dmode   = deform[7:6];
wire [4:0] rotate  = (dmode == 2'd1) ? 5'b11111 : (dmode == 2'd2) ? 5'b11000 : (dmode == 2'd3) ? 5'b00111 : 5'b00000;
wire [4:0] rdonly  = (dmode == 2'd0) ? 5'b00000 : (dmode == 2'd2) ? 5'b11000 : 5'b11111;

// read: 00-7F waveform (rotated when deformed), else FF
wire [1:0] rch     = addr[6:5];
wire [2:0] pch     = (rch == 2'd3 && dmode == 2'd1) ? 3'd4 : {1'b0, rch};
always @* begin
	if(addr[7]) dout = 8'hFF;
	else if(rotate[rch]) dout = wave[{rch, 5'(addr[4:0] + shift[pch])}];
	else dout = wave[addr[6:0]];
end

wire [3:0] fa = addr[3:0];
reg  [11:0] np;
reg   [7:0] new_deform;
reg         deform_wr;

always @(posedge clk) begin
	// a changed deformation register restarts the deformation timer
	deform_wr  = 0;
	new_deform = deform;
	if(wr && addr[7:5] == 3'b111) begin deform_wr = (din != deform); new_deform = din; end
	if(rd && addr[7:5] == 3'b111) begin deform_wr = (deform != 8'hFF); new_deform = 8'hFF; end

	if(ce) begin
		for(int c = 0; c < 5; c++) begin
			if(per[c] > 12'd8) begin
				if(cnt[c] >= per[c]) begin
					cnt[c] <= 0;
					pos[c] <= pos[c] + 5'd1;
					out[c] <= enable[c] ? adj(wave[widx(3'(c), pos[c] + 5'd1)], vol[c]) : 8'sd0;
				end
				else cnt[c] <= cnt[c] + 12'd1;
				if(rcnt[c] >= per[c]) begin rcnt[c] <= 0; shift[c] <= shift[c] + 5'd1; end
				else rcnt[c] <= rcnt[c] + 12'd1;
			end
			if(!enable[c]) out[c] <= 0;
		end
	end

	if(wr) begin
		if(!addr[7]) begin
			if(!rdonly[addr[6:5]]) wave[addr[6:0]] <= din;
		end
		else if(addr[7:5] == 3'b100) begin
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
end

always @(posedge clk) sound <= 11'(out[0]) + 11'(out[1]) + 11'(out[2]) + 11'(out[3]) + 11'(out[4]);

endmodule
