//============================================================================
//  VRAM of the NMS 8245: 128 KB in four 64K x 4 DRAMs on the main board,
//  driven by the V9938 (U15)
//
//  The V9938 multiplexes its VRAM accesses in time (the access slots of
//  vdp_slots.svh); here the display and the CPU / command engine side each
//  get a port, with a read result one clock after the address, as before
//  this memory moved out of v9938.sv. Like DRAM, a reset leaves the content
//  alone; at power-up it reads 0.
//
//  This program is free software; you can redistribute it and/or modify it
//  under the terms of the GNU General Public License as published by the Free
//  Software Foundation; either version 2 of the License, or (at your option)
//  any later version.
//============================================================================

module vram
(
	input             clk,

	// CPU / command engine side
	input      [16:0] a_addr,
	input             a_we,
	input       [7:0] a_wdata,
	output reg  [7:0] a_q,

	// display side (read only)
	input      [16:0] b_addr,
	output reg  [7:0] b_q
);

reg [7:0] mem[131072];

always @(posedge clk) begin
	if(a_we) mem[a_addr] <= a_wdata;
	a_q <= mem[a_addr];
end

always @(posedge clk) b_q <= mem[b_addr];

endmodule
