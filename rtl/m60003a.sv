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
//    - floppy drive control, at 7FF8-7FFF of slot 3-3 in pages 1 and 2
//      (mirrored at BFF8-BFFF):
//        7FF8-7FFB  FDC-CS: the WD2793 (U8) registers
//        7FFC       side select latch (bit 0 drives SIDE-SL); reads back
//                   the whole byte
//        7FFD       drive latch: bits 1:0 drive select (00/10 = DS0,
//                   01 = DS1, 11 = none), bit 7 MOTOR-ON; reads back the
//                   byte with bit 2 = disk changed (active low). The
//                   drive cable has no disk-change line and the schematic
//                   does not show where the gate array gets this bit; it
//                   is kept as openMSX has it (unverified)
//        7FFF       read: bit 7 = /DRQ, bit 6 = /INTRQ of the WD2793
//      (latch layout and read-back as openMSX PhilipsFDC.cc)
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
	input         mreq_n,
	input         rfsh_n,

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
	output        fdc_cs,         // FDC-CS: WD2793 registers 7FF8-7FFB
	output        side_sl,        // SIDE-SL
	output        ds0,            // DS0 (drive A, active high here)
	output        ds1,            // DS1 (drive B, not fitted)
	output        motor_on,       // MOTOR-ON
	input         drq,            // from the WD2793
	input         intrq,          // from the WD2793
	input         dskchg,         // disk changed (see rtl/fdc; not a drive line)
	output        dskchg_rd,      // 7FFD read with drive A selected (clears it)

	// Save states: mapper, RTC address and disk latches
	input         ss_ld,
	input  [31:0] ss_d,
	output [31:0] ss_q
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
	if(ss_ld) {mapper[3], mapper[2], mapper[1], mapper[0]} <= ss_d[11:0];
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
	if(ss_ld) rtc_a <= ss_d[15:12];
end

assign rtc_cs = sel_rtc_d;
assign rtc_wr = io_wr_s & sel_rtc_d;

//----------------------------------------------------------------------------
// Floppy drive control
//----------------------------------------------------------------------------
wire mem_rd = ~mreq_n & ~rd_n & rfsh_n;
wire mem_wr = ~mreq_n & ~wr_n;

reg mem_wr_d;
always @(posedge clk) mem_wr_d <= mem_wr;
wire mem_wr_s = mem_wr & ~mem_wr_d;   // first clock of a memory write

wire fdc_area = slt33 && (page == 2'd1 || page == 2'd2) && (a[13:3] == 11'h7FF);
assign fdc_cs = fdc_area & ~a[2];

reg [7:0] side_reg, drv_reg;
always @(posedge clk) begin
	if(reset) begin
		side_reg <= 0;
		drv_reg  <= 0;
	end
	else if(mem_wr_s & fdc_area) begin
		if(a[2:0] == 3'd4) side_reg <= din;
		if(a[2:0] == 3'd5) drv_reg  <= din;
	end
	if(ss_ld) {drv_reg, side_reg} <= ss_d[31:16];
end

assign ss_q = {drv_reg, side_reg, rtc_a, mapper[3], mapper[2], mapper[1], mapper[0]};

assign side_sl   = side_reg[0];
assign ds0       = ~drv_reg[0];
assign ds1       = drv_reg[1:0] == 2'b01;
assign motor_on  = drv_reg[7];
assign dskchg_rd = mem_rd & fdc_area & (a[2:0] == 3'd5) & ds0;

//----------------------------------------------------------------------------
// Read data: the mapper registers and the disk latches
//----------------------------------------------------------------------------
wire ga_mem = mem_rd & fdc_area & a[2];

assign oe   = (io_rd & sel_mapper) | ga_mem;
assign dout = ga_mem ? (a[1:0] == 2'd0 ? side_reg :
                        a[1:0] == 2'd1 ? {drv_reg[7:3], ~(ds0 & dskchg), drv_reg[1:0]} :
                        a[1:0] == 2'd3 ? {~drq, ~intrq, 6'h3F} : 8'hFF) :
                       {5'b11111, mapper[port[1:0]]};

endmodule
