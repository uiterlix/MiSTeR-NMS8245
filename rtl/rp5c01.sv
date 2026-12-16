//============================================================================
//  RP5C01 real time clock (register file only)
//
//  Port B4 (write): register select, port B5 (read/write): data.
//  4 blocks of 13 nibbles + mode (D), test (E) and reset (F) registers.
//  Reads return the nibble with the upper 4 bits set.
//
//  TODO: time keeping in block 0, alarm, 12/24h, leap year, init from the
//        MiSTer RTC, battery-backed save of blocks 2 and 3 (nms_8245.cmos).
//============================================================================

module rp5c01
(
	input        clk,
	input        reset,
	input        wr_addr,
	input        wr_data,
	input  [7:0] din,
	output [7:0] dout
);

reg [3:0] regsel;
reg [3:0] mode;            // TE AE M1 M0
reg [3:0] mem[4][13];

initial begin
	for(int b = 0; b < 4; b++)
		for(int r = 0; r < 13; r++) mem[b][r] = 4'h0;
end

always @(posedge clk) begin
	if(reset) begin
		regsel <= 0;
		mode   <= 0;
	end
	else begin
		if(wr_addr) regsel <= din[3:0];
		if(wr_data) begin
			if(regsel < 4'd13)       mem[mode[1:0]][regsel] <= din[3:0];
			else if(regsel == 4'd13) mode <= din[3:0];
		end
	end
end

wire [3:0] nib = (regsel < 4'd13)  ? mem[mode[1:0]][regsel] :
                 (regsel == 4'd13) ? mode : 4'hF;

assign dout = {4'hF, nib};

endmodule
