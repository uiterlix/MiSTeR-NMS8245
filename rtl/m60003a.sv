//============================================================================
//  Kyocera M60003A gate array (U2 on the NMS 8245 main board)
//
//  Its functions, from the functional diagram of the NMS 8245 service manual
//  (blocks "memory mapper", "row/column address selector", "ROM control",
//  "RTC control" and "floppy drive control"):
//    - memory mapper: the four segment registers at FC-FF for the 128 KB
//      user RAM (two 64 KB banks, CAS1/CAS2, and the row/column address
//      multiplexing of the DRAMs). Unused upper bits read back as 1
//      (openMSX: MapperReadBackBits = largest, measured on an 8245).
//    - ROM control: which 16 KB of the 64 KB system ROM (U7) answers: the
//      BIOS and BASIC in slot 0 (ROMCS from the S-3527), the sub ROM in slot
//      3-0 page 0 (SLT30), the disk ROM in slot 3-3 page 1 (SLT33)
//    - RTC control: the register address of the RP5C01 (U13), written to
//      port B4 and driven on its address pins A0-A3, and its chip select
//      for port B5
//    - floppy drive control: the chip select of the WD2793 (U8) and the
//      Philips disk registers at 7FF8-7FFF of slot 3-3, pages 1 and 2
//      (the registers themselves are still modelled in rtl/fdc)
//
//  Pins from the main board schematic (service manual page 17): A0-A15,
//  D0-D7, MREQ, IORQ, RD, WR, M1, RFSH, RESET, CS1, ROMCS and two slot 3
//  selects from the S-3527, its CAS and MUX; out: ROMCE and MSL to the ROM,
//  L0-L7 (DRAM row/column address) and CAS1/CAS2 to the two 64 KB RAM
//  banks, RTC A0-A3 and RTC CS, RSEL to the S-3527, and to the disk side
//  FDC-CS, MOTOR-ON, SIDE-SL, DS0, DS1, IN-USE, FDC-CLK (from the 4 MHz
//  crystal X1 on the gate array) and RDATA in/out, with DRQ and INTRQ
//  from the WD2793 coming back in.
//
//  Not modelled: RSEL (by the functional diagram an input of the S-3527's
//  memory control, so most likely the RAM select; the core takes the RAM
//  select of slot 3-2 from the S-3527 for now), the DRAM address
//  multiplexing and CAS1/CAS2 (the RAM is block RAM), FDC-CLK and RDATA.
//
//  This program is free software; you can redistribute it and/or modify it
//  under the terms of the GNU General Public License as published by the Free
//  Software Foundation; either version 2 of the License, or (at your option)
//  any later version.
//============================================================================

module m60003a
(
	input         clk,
	input         reset,

	// Z80 bus
	input  [15:0] a,
	input   [7:0] din,            // CPU data out
	output  [7:0] dout,           // data the chip drives during a read
	output        oe,             // the chip drives the data bus
	input         iorq_n,
	input         rd_n,
	input         wr_n,
	input         m1_n,

	// slot selects from the S-3527
	input         romcs,          // slot 0, pages 0 and 1
	input         slt30,          // slot 3-0
	input         slt33,          // slot 3-3

	// memory mapper: segment of the current page (MA14-MA16)
	output  [2:0] seg,

	// ROM control: the 64 KB system ROM
	output        rom_oe,
	output [15:0] rom_a,

	// RTC control
	output reg [3:0] rtc_a,       // RP5C01 A0-A3
	output        rtc_cs,         // port B5 (qualify with RD / WR)
	output        rtc_wr,         // one-clock write strobe for port B5

	// floppy drive control
	output        fdc_sel         // 7FF8-7FFF in slot 3-3, pages 1 and 2
);

//----------------------------------------------------------------------------
// I/O cycles
//----------------------------------------------------------------------------
wire io_rd = ~iorq_n & ~rd_n & m1_n;
wire io_wr = ~iorq_n & ~wr_n & m1_n;

reg io_wr_d;
always @(posedge clk) io_wr_d <= io_wr;
wire io_wr_s = io_wr & ~io_wr_d;      // first clock of an I/O write

wire [7:0] port = a[7:0];
wire sel_mapper = port[7:2] == 6'b111111;     // FC-FF
wire sel_rtc_a  = port == 8'hB4;
wire sel_rtc_d  = port == 8'hB5;

//----------------------------------------------------------------------------
// Memory mapper
//----------------------------------------------------------------------------
reg [2:0] mapper[4];
always @(posedge clk) begin
	if(reset) begin
		mapper[0] <= 3'd3;
		mapper[1] <= 3'd2;
		mapper[2] <= 3'd1;
		mapper[3] <= 3'd0;
	end
	else if(io_wr_s & sel_mapper) mapper[port[1:0]] <= din[2:0];
end

wire [1:0] page = a[15:14];
assign seg = mapper[page];

//----------------------------------------------------------------------------
// ROM control
//----------------------------------------------------------------------------
wire sub  = slt30 && page == 2'd0;
wire disk = slt33 && page == 2'd1;

assign rom_oe = romcs | sub | disk;
assign rom_a  = sub  ? {2'b10, a[13:0]} :
                disk ? {2'b11, a[13:0]} :
                       {1'b0,  a[14:0]};

//----------------------------------------------------------------------------
// RTC control
//----------------------------------------------------------------------------
always @(posedge clk) begin
	if(reset) rtc_a <= 0;
	else if(io_wr_s & sel_rtc_a) rtc_a <= din[3:0];
end

assign rtc_cs = sel_rtc_d;
assign rtc_wr = io_wr_s & sel_rtc_d;

//----------------------------------------------------------------------------
// Floppy drive control
//----------------------------------------------------------------------------
assign fdc_sel = slt33 && (page == 2'd1 || page == 2'd2) && (a[13:3] == 11'h7FF);

//----------------------------------------------------------------------------
// Read data: the mapper registers
//----------------------------------------------------------------------------
assign oe   = io_rd & sel_mapper;
assign dout = {5'b11111, mapper[port[1:0]]};

endmodule
