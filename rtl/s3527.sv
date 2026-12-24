//============================================================================
//  Yamaha S-3527 MSX-ENGINE (IC on the NMS 8245 main board)
//
//  One chip on the real board, one module here. Its blocks, from the
//  functional diagram of the NMS 8245 service manual (U11 "MSX controller"):
//    - clock buffer (the V9938's CPUCLK in, the Z80 clock out) and the wait
//      generator: one wait state on every M1 cycle, no other waits (MSX
//      Info 3/1988)
//    - I/O decoding in 8-port blocks, hence the mirrors: 90-97 printer,
//      98-9F VDP chip selects (VDPR/VDPW), A0-A7 PSG, A8-AF PPI
//    - slot selection: ROMCS (slot 0), SLTSL1, SLTSL2 and, with the
//      secondary slot register of slot 3 (FFFF, read back inverted), SLT30
//      and SLT33; memory control (RAS/CAS/WE) of the user RAM in slot 3-2
//    - the PPI (8255 function): primary slot register A8, keyboard row and
//      column (A9), port C AA (keyboard row, cassette motor, CAPS LED, key
//      click), bit set/reset AB
//    - the PSG (YM2149 function) with the joystick interface: port A reads
//      the port selected by port B bit 6 and the cassette input
//    - the printer interface (no printer connected: reads FF, BUSY)
//
//  Outside it, as on the board: the memory mapper, ROM control and RTC
//  address latch (the M60003A gate array, m60003a.sv), the keyboard matrix
//  (keyboard.sv), the memory chips, the joystick ports (mouse.sv), and the
//  audio mixing of the PSG and key click pins (they leave the chip on
//  separate pins).
//
//  This program is free software; you can redistribute it and/or modify it
//  under the terms of the GNU General Public License as published by the Free
//  Software Foundation; either version 2 of the License, or (at your option)
//  any later version.
//============================================================================

module s3527
(
	input         clk,
	input         reset,
	input         ce_p,           // CPU clock, rising phase

	// Z80 bus
	input  [15:0] a,
	input   [7:0] din,            // CPU data out
	output  [7:0] dout,           // data the chip drives during a read
	output        oe,             // the chip drives the data bus
	input         mreq_n,
	input         iorq_n,
	input         rd_n,
	input         wr_n,
	input         m1_n,
	input         rfsh_n,
	output reg    wait_n,

	// Slot selects of the current address (qualify with MREQ/RD/WR)
	output        romcs,          // slot 0, pages 0 and 1 (system ROM)
	output        sltsl1,         // cartridge slot 1
	output        sltsl2,         // cartridge slot 2
	output        slt30,          // slot 3-0
	output        slt33,          // slot 3-3
	output        ram_cs,         // slot 3-2: the user RAM (memory control)
	output        sslot_sel,      // FFFF in slot 3: the secondary slot register

	// I/O chip selects (address decode only, qualify with IORQ/RD/WR)
	output        cs_vdp,

	// PPI pins
	output  [3:0] kbd_row,
	input   [7:0] kbd_col,        // active low
	output        cas_motor_n,
	output        caps_led_n,
	output        key_click,

	// PSG pins
	input   [5:0] joy1_n,         // joystick port 1, pins 1-4, 6, 7 (active low)
	input   [5:0] joy2_n,
	input         cas_in,
	output        pb_wr,          // a write to port B (the strobe pins change)
	output [11:0] psg_a,
	output [11:0] psg_b,
	output [11:0] psg_c,

	// Save states: slot, PPI and PSG registers
	input         ss_ld,
	input [168:0] ss_d,
	output [168:0] ss_q
);

//----------------------------------------------------------------------------
// Wait generator: one extra wait state on every M1 cycle
//----------------------------------------------------------------------------
reg m1_prev = 1;
always @(posedge clk) begin
	if(reset) begin
		m1_prev <= 1;
		wait_n  <= 1;
	end
	else if(ce_p) begin
		wait_n  <= ~(~m1_n & m1_prev);
		m1_prev <= m1_n;
	end
end

//----------------------------------------------------------------------------
// Bus cycles
//----------------------------------------------------------------------------
wire mem_rd = ~mreq_n & ~rd_n & rfsh_n;
wire mem_wr = ~mreq_n & ~wr_n;
wire io_rd  = ~iorq_n & ~rd_n & m1_n;
wire io_wr  = ~iorq_n & ~wr_n & m1_n;

reg mem_wr_d, io_wr_d;
always @(posedge clk) {mem_wr_d, io_wr_d} <= {mem_wr, io_wr};

wire mem_wr_s = mem_wr & ~mem_wr_d;   // first clock of a memory write
wire io_wr_s  = io_wr  & ~io_wr_d;    // first clock of an I/O write

wire [7:0] port = a[7:0];

wire sel_psg    = port[7:3] == 5'b10100;      // A0-A7
wire sel_ppi    = port[7:3] == 5'b10101;      // A8-AF
wire sel_prn    = port[7:3] == 5'b10010;      // 90-97

assign cs_vdp   = port[7:3] == 5'b10011;      // 98-9F

//----------------------------------------------------------------------------
// PPI
//----------------------------------------------------------------------------
reg [7:0] slot_reg;       // port A8
reg [7:0] ppi_c;          // port AA
always @(posedge clk) begin
	if(reset) begin
		slot_reg <= 8'h00;
		ppi_c    <= 8'h70;  // motor off, CAPS LED off
	end
	else if(io_wr_s & sel_ppi) begin
		case(port[1:0])
			2'd0: slot_reg <= din;
			2'd2: ppi_c    <= din;
			2'd3: if(~din[7]) ppi_c[din[3:1]] <= din[0];   // bit set/reset
			default: ;
		endcase
	end
	if(ss_ld) {ppi_c, slot_reg} <= ss_d[15:0];
end

assign kbd_row     = ppi_c[3:0];
assign cas_motor_n = ppi_c[4];
assign caps_led_n  = ppi_c[6];
assign key_click   = ppi_c[7];

//----------------------------------------------------------------------------
// Slots: primary slot register, secondary slot register of slot 3
//----------------------------------------------------------------------------
reg [7:0] sslot3;

wire [1:0] page = a[15:14];
wire [1:0] prim = slot_reg[{page, 1'b0} +: 2];
wire [1:0] sec  = sslot3[{page, 1'b0} +: 2];
assign sslot_sel = (a == 16'hFFFF) && (slot_reg[7:6] == 2'd3);

assign romcs  = (prim == 2'd0) && ~a[15];
assign sltsl1 = (prim == 2'd1);
assign sltsl2 = (prim == 2'd2);
assign slt30  = (prim == 2'd3) && (sec == 2'd0);
assign slt33  = (prim == 2'd3) && (sec == 2'd3);
assign ram_cs = (prim == 2'd3) && (sec == 2'd2) && ~sslot_sel;

always @(posedge clk) begin
	if(reset) sslot3 <= 8'h00;
	else if(mem_wr_s & sslot_sel) sslot3 <= din;
	if(ss_ld) sslot3 <= ss_d[23:16];
end

//----------------------------------------------------------------------------
// PSG
//----------------------------------------------------------------------------
reg  [3:0] psg_addr;
wire [7:0] psg_q;
wire [7:0] psg_iob;
wire       psg_latch = io_wr_s & sel_psg & (port[1:0] == 2'd0);
wire       psg_write = io_wr_s & sel_psg & (port[1:0] == 2'd1);

always @(posedge clk) begin
	if(reset) psg_addr <= 0; else if(psg_latch) psg_addr <= din[3:0];
	if(ss_ld) psg_addr <= ss_d[27:24];
end

assign pb_wr = psg_write && psg_addr == 4'd15;

// Port A: the joystick port selected by port B bit 6, keyboard type, cassette
// TODO: bit 6 (keyboard type / CSAR) value for the European 8245 to be verified
wire [5:0] joy_sel = psg_iob[6] ? joy2_n : joy1_n;
wire [7:0] psg_ioa = {cas_in, 1'b1, joy_sel};

psg psg
(
	.clk(clk),
	.ce(ce_p),
	.reset(reset),
	.wr(psg_write),
	.addr(psg_addr),
	.din(din),
	.dout(psg_q),
	.ch_a(psg_a),
	.ch_b(psg_b),
	.ch_c(psg_c),
	.iob(psg_iob),
	.step(),
	.ss_ld(ss_ld),
	.ss_d(ss_d[168:28]),
	.ss_q(ss_q[168:28])
);

assign ss_q[27:0] = {psg_addr, sslot3, ppi_c, slot_reg};

// Reads ignore the port direction bits (openMSX: ignorePortDirections)
wire [7:0] psg_rd = (psg_addr == 4'd14) ? psg_ioa : psg_q;

//----------------------------------------------------------------------------
// Read data
//----------------------------------------------------------------------------
assign oe = (mem_rd & sslot_sel) | (io_rd & (sel_psg | sel_ppi | sel_prn));

assign dout = mem_rd     ? ~sslot3 :
              sel_psg    ? ((port[1:0] == 2'd2) ? psg_rd : 8'hFF) :
              sel_ppi    ? (port[1:0] == 2'd0 ? slot_reg :
                            port[1:0] == 2'd1 ? kbd_col  :
                            port[1:0] == 2'd2 ? ppi_c    : 8'hFF) :
                           8'hFF;     // printer interface: no printer, BUSY

endmodule
