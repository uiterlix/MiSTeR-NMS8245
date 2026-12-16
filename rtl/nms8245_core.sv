//============================================================================
//  Philips NMS 8245 - system core (everything except the Z80 itself)
//
//  The CPU is kept outside this module so the board logic can be simulated
//  with Verilator by driving the CPU bus from C++ (see sim/).
//
//  Reference for the machine layout: openMSX share/machines/Philips_NMS_8245.xml
//
//    Slot 0      BIOS + MSX-BASIC     0000-7FFF   system ROM 0000-7FFF
//    Slot 1      cartridge            (empty for now)
//    Slot 2      cartridge            (empty for now)
//    Slot 3-0    MSX2 sub ROM         0000-3FFF   system ROM 8000-BFFF (no mirrors)
//    Slot 3-1    empty
//    Slot 3-2    128 KB memory mapper 0000-FFFF
//    Slot 3-3    disk ROM             4000-7FFF   system ROM C000-FFFF
//                WD2793 (Philips)     regs at 7FF8-7FFF and BFF8-BFFF
//
//    I/O (S-3527 MSX-ENGINE decodes 8-port blocks, hence the mirrors)
//    90-97 printer, 98-9F VDP, A0-A7 PSG, A8-AF PPI, B4/B5 RTC, FC-FF mapper
//
//  This program is free software; you can redistribute it and/or modify it
//  under the terms of the GNU General Public License as published by the Free
//  Software Foundation; either version 2 of the License, or (at your option)
//  any later version.
//============================================================================

module nms8245_core
(
	input         clk,            // 21.477270 MHz master clock
	input         reset,

	// CPU clock enables (3.58 MHz = clk / 6), rising and falling phase
	output        cpu_ce_p,
	output        cpu_ce_n,

	// Z80 bus
	input  [15:0] cpu_a,
	input   [7:0] cpu_dout,
	output reg [7:0] cpu_din,
	input         cpu_mreq_n,
	input         cpu_iorq_n,
	input         cpu_rd_n,
	input         cpu_wr_n,
	input         cpu_m1_n,
	input         cpu_rfsh_n,
	output reg    cpu_wait_n,
	output        cpu_int_n,

	// System ROM download (64 KB image: BIOS / sub ROM / disk ROM)
	input         rom_wr,
	input  [15:0] rom_addr,
	input   [7:0] rom_data,

	// Input devices
	input  [10:0] ps2_key,        // MiSTer hps_io ps2_key format
	input   [5:0] joy1_n,         // active low: trigB trigA right left down up
	input   [5:0] joy2_n,
	input         cas_in,
	input  [64:0] rtc,            // hps_io RTC (sets the clock at power-up)

	// Disk image of drive A (hps_io block device 0, .dsk)
	input         img_mounted,
	input         img_readonly,
	input  [63:0] img_size,
	output [31:0] sd_lba,
	output  [5:0] sd_blk_cnt,
	output        sd_rd,
	output        sd_wr,
	input         sd_ack,
	input  [13:0] sd_buff_addr,
	input   [7:0] sd_buff_dout,
	output  [7:0] sd_buff_din,
	input         sd_buff_wr,

	// Video
	output        ce_pix,
	output  [7:0] vga_r,
	output  [7:0] vga_g,
	output  [7:0] vga_b,
	output        vga_hs,
	output        vga_vs,
	output        vga_hblank,
	output        vga_vblank,

	// Audio (unsigned)
	output [15:0] audio,

	// Status
	output        caps_led,
	output        fdd_led
);

//----------------------------------------------------------------------------
// Clock enables: CPU = clk/6. PSG is fed the CPU clock enable (the YM2149
// model divides internally, equivalent to the 1.79 MHz PSG clock on the board).
//----------------------------------------------------------------------------
reg [2:0] div6 = 0;
always @(posedge clk) div6 <= (div6 == 3'd5) ? 3'd0 : div6 + 3'd1;

assign cpu_ce_p = (div6 == 3'd0);
assign cpu_ce_n = (div6 == 3'd3);

//----------------------------------------------------------------------------
// One extra wait state on every M1 cycle (MSX standard)
//----------------------------------------------------------------------------
reg m1_prev = 1;
always @(posedge clk) begin
	if(reset) begin
		m1_prev    <= 1;
		cpu_wait_n <= 1;
	end
	else if(cpu_ce_p) begin
		cpu_wait_n <= ~(~cpu_m1_n & m1_prev);
		m1_prev    <= cpu_m1_n;
	end
end

//----------------------------------------------------------------------------
// Bus cycle decoding
//----------------------------------------------------------------------------
wire mem_rd = ~cpu_mreq_n & ~cpu_rd_n & cpu_rfsh_n;
wire mem_wr = ~cpu_mreq_n & ~cpu_wr_n;
wire io_rd  = ~cpu_iorq_n & ~cpu_rd_n & cpu_m1_n;
wire io_wr  = ~cpu_iorq_n & ~cpu_wr_n & cpu_m1_n;

reg mem_wr_d, io_wr_d, io_rd_d;
always @(posedge clk) {mem_wr_d, io_wr_d, io_rd_d} <= {mem_wr, io_wr, io_rd};

wire mem_wr_s  = mem_wr & ~mem_wr_d;   // first clock of a memory write
wire io_wr_s   = io_wr  & ~io_wr_d;    // first clock of an I/O write
wire io_rd_end = ~io_rd & io_rd_d;     // clock after an I/O read ended

// Remember the port of the last I/O read for side effects after the read
reg [7:0] io_rd_port;
always @(posedge clk) if(io_rd) io_rd_port <= cpu_a[7:0];

wire [7:0] port = cpu_a[7:0];

wire sel_prn    = port[7:3] == 5'b10010;      // 90-97
wire sel_vdp    = port[7:3] == 5'b10011;      // 98-9F
wire sel_psg    = port[7:3] == 5'b10100;      // A0-A7
wire sel_ppi    = port[7:3] == 5'b10101;      // A8-AF
wire sel_rtc_a  = port == 8'hB4;
wire sel_rtc_d  = port == 8'hB5;
wire sel_mapper = port[7:2] == 6'b111111;     // FC-FF

//----------------------------------------------------------------------------
// PPI (inside the S-3527): primary slot register, keyboard, cassette, click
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
			2'd0: slot_reg <= cpu_dout;
			2'd2: ppi_c    <= cpu_dout;
			2'd3: if(~cpu_dout[7]) ppi_c[cpu_dout[3:1]] <= cpu_dout[0];   // bit set/reset
			default: ;
		endcase
	end
end

wire [3:0] kbd_row = ppi_c[3:0];
wire       cas_motor_n = ppi_c[4];
wire       key_click = ppi_c[7];
assign     caps_led = ~ppi_c[6];

wire [7:0] kbd_data;
keyboard keyboard
(
	.clk(clk),
	.reset(reset),
	.ps2_key(ps2_key),
	.row(kbd_row),
	.data(kbd_data)
);

//----------------------------------------------------------------------------
// Slot selection
//----------------------------------------------------------------------------
reg [7:0] sslot3;         // secondary slot register of slot 3 (FFFF)

wire [1:0] page = cpu_a[15:14];
wire [1:0] prim = slot_reg[{page, 1'b0} +: 2];
wire [1:0] sec  = sslot3[{page, 1'b0} +: 2];

wire sel_sslot  = (cpu_a == 16'hFFFF) && (slot_reg[7:6] == 2'd3);
wire sel_bios   = (prim == 2'd0) && ~cpu_a[15];
wire sel_sub    = (prim == 2'd3) && (sec == 2'd0) && (page == 2'd0);
wire sel_ram    = (prim == 2'd3) && (sec == 2'd2) && ~sel_sslot;
wire sel_fdcrom = (prim == 2'd3) && (sec == 2'd3) && (page == 2'd1);
wire sel_fdcreg = (prim == 2'd3) && (sec == 2'd3) && (page == 2'd1 || page == 2'd2) && (cpu_a[13:3] == 11'h7FF);

always @(posedge clk) begin
	if(reset) sslot3 <= 8'h00;
	else if(mem_wr_s & sel_sslot) sslot3 <= cpu_dout;
end

//----------------------------------------------------------------------------
// Memory mapper (128 KB, 8 segments). The S-3527 reads back the unused
// upper bits as 1 (openMSX: MapperReadBackBits = largest).
//----------------------------------------------------------------------------
reg [2:0] mapper[4];
always @(posedge clk) begin
	if(reset) begin
		mapper[0] <= 3'd3;
		mapper[1] <= 3'd2;
		mapper[2] <= 3'd1;
		mapper[3] <= 3'd0;
	end
	else if(io_wr_s & sel_mapper) mapper[port[1:0]] <= cpu_dout[2:0];
end

//----------------------------------------------------------------------------
// System ROM (64 KB) and main RAM (128 KB) in block RAM
//----------------------------------------------------------------------------
reg [7:0] rom[65536];
reg [7:0] rom_q;
wire [15:0] rom_a = rom_wr     ? rom_addr :
                    sel_sub    ? {2'b10, cpu_a[13:0]} :
                    sel_fdcrom ? {2'b11, cpu_a[13:0]} :
                                 {1'b0,  cpu_a[14:0]};
always @(posedge clk) begin
	if(rom_wr) rom[rom_a] <= rom_data;
	rom_q <= rom[rom_a];
end

// Power-on RAM pattern as measured on a real 8245 (openMSX initialContent):
// (00 FF) x 128 followed by (FF 00) x 128, repeating every 512 bytes.
//
// Initialising 128 KB of block RAM is impractically slow in Quartus 17, so
// a 1-bit "written" flag per byte (block RAM powers up as 0) selects between
// the stored byte and the pattern. Like DRAM, a reset does not clear it.
reg [7:0] ram[131072];
reg       ram_written[131072];

`ifdef VERILATOR
initial for(int i = 0; i < 131072; i++) ram_written[i] = 1'b0;
`endif

reg  [7:0] ram_q;
reg        ram_wq;
reg        ram_pat;
wire [16:0] ram_a = {mapper[page], cpu_a[13:0]};
always @(posedge clk) begin
	if(mem_wr_s & sel_ram) begin
		ram[ram_a]         <= cpu_dout;
		ram_written[ram_a] <= 1'b1;
	end
	ram_q   <= ram[ram_a];
	ram_wq  <= ram_written[ram_a];
	ram_pat <= ram_a[0] ^ ram_a[8];
end

wire [7:0] ram_rd = ram_wq ? ram_q : {8{ram_pat}};

//----------------------------------------------------------------------------
// WD2793 floppy controller and drive A (see rtl/fdc)
//----------------------------------------------------------------------------
wire [7:0] fdc_q;
philips_fdc fdc
(
	.clk(clk),
	.reset(reset),
	.sel(sel_fdcreg),
	.a(cpu_a[2:0]),
	.rd(mem_rd),
	.wr(mem_wr_s),
	.din(cpu_dout),
	.dout(fdc_q),
	.led(fdd_led),
	.img_mounted(img_mounted),
	.img_readonly(img_readonly),
	.img_size(img_size),
	.sd_lba(sd_lba),
	.sd_blk_cnt(sd_blk_cnt),
	.sd_rd(sd_rd),
	.sd_wr(sd_wr),
	.sd_ack(sd_ack),
	.sd_buff_addr(sd_buff_addr),
	.sd_buff_dout(sd_buff_dout),
	.sd_buff_din(sd_buff_din),
	.sd_buff_wr(sd_buff_wr)
);

//----------------------------------------------------------------------------
// PSG (YM2149 function inside the S-3527)
//----------------------------------------------------------------------------
reg  [3:0] psg_addr;
wire [7:0] psg_q;
wire [7:0] psg_a, psg_b, psg_c;
wire [7:0] psg_iob;
wire       psg_latch = io_wr_s & sel_psg & (port[1:0] == 2'd0);
wire       psg_write = io_wr_s & sel_psg & (port[1:0] == 2'd1);
wire       psg_read  = io_rd & sel_psg & (port[1:0] == 2'd2);

always @(posedge clk) if(reset) psg_addr <= 0; else if(psg_latch) psg_addr <= cpu_dout[3:0];

// Port A: joystick (selected by port B bit 6), keyboard layout, cassette in
wire [5:0] joy_sel = psg_iob[6] ? joy2_n : joy1_n;
// TODO: bit 6 (keyboard type / CSAR) value for the European 8245 to be verified
wire [7:0] psg_ioa = {cas_in, 1'b1, joy_sel};

ym2149 psg
(
	.CLK(clk),
	.CE(cpu_ce_p),
	.RESET(reset),
	.BDIR(psg_latch | psg_write),
	.BC(psg_latch | psg_read),
	.DI(cpu_dout),
	.DO(psg_q),
	.CHANNEL_A(psg_a),
	.CHANNEL_B(psg_b),
	.CHANNEL_C(psg_c),
	.SEL(1'b1),
	.MODE(1'b0),
	.ACTIVE(),
	.IOA_in(psg_ioa),
	.IOA_out(),
	.IOB_in(8'hFF),
	.IOB_out(psg_iob)
);

// The S-3527 ignores the port direction bits on reads (openMSX: ignorePortDirections)
wire [7:0] psg_rd = (psg_addr == 4'd14) ? psg_ioa : psg_q;

//----------------------------------------------------------------------------
// RTC (RP5C01)
//----------------------------------------------------------------------------
wire [7:0] rtc_q;
rp5c01 rtc_chip
(
	.clk(clk),
	.reset(reset),
	.wr_addr(io_wr_s & sel_rtc_a),
	.wr_data(io_wr_s & sel_rtc_d),
	.din(cpu_dout),
	.dout(rtc_q),
	.rtc(rtc)
);

//----------------------------------------------------------------------------
// VDP (V9938, 128 KB VRAM)
//----------------------------------------------------------------------------
wire [7:0] vdp_q;
wire       vdp_int;
v9938 vdp
(
	.clk(clk),
	.reset(reset),
	.port(port[1:0]),
	.wr(io_wr_s & sel_vdp),
	.rd_end(io_rd_end & (io_rd_port[7:3] == 5'b10011)),
	.rd_port(io_rd_port[1:0]),
	.din(cpu_dout),
	.dout(vdp_q),
	.int_n(),
	.irq(vdp_int),
	.ce_pix(ce_pix),
	.r(vga_r),
	.g(vga_g),
	.b(vga_b),
	.hs(vga_hs),
	.vs(vga_vs),
	.hblank(vga_hblank),
	.vblank(vga_vblank),
	.too_fast()
);

assign cpu_int_n = ~vdp_int;

//----------------------------------------------------------------------------
// CPU read data
//----------------------------------------------------------------------------
always @(posedge clk) begin
	cpu_din <= 8'hFF;
	if(mem_rd) begin
		if(sel_sslot)       cpu_din <= ~sslot3;
		else if(sel_fdcreg) cpu_din <= fdc_q;
		else if(sel_bios | sel_sub | sel_fdcrom) cpu_din <= rom_q;
		else if(sel_ram)    cpu_din <= ram_rd;
	end
	else if(io_rd) begin
		if(sel_vdp)         cpu_din <= vdp_q;
		else if(sel_psg)    cpu_din <= (port[1:0] == 2'd2) ? psg_rd : 8'hFF;
		else if(sel_ppi)    case(port[1:0])
		                        2'd0: cpu_din <= slot_reg;
		                        2'd1: cpu_din <= kbd_data;
		                        2'd2: cpu_din <= ppi_c;
		                        default: cpu_din <= 8'hFF;
		                    endcase
		else if(sel_rtc_d)  cpu_din <= rtc_q;
		else if(sel_mapper) cpu_din <= {5'b11111, mapper[port[1:0]]};
		else if(sel_prn)    cpu_din <= 8'hFF;   // no printer: BUSY
	end
end

//----------------------------------------------------------------------------
// Audio: PSG + key click
//----------------------------------------------------------------------------
wire [9:0] psg_sum = psg_a + psg_b + psg_c;
assign audio = {psg_sum, 6'd0} + (key_click ? 16'd4096 : 16'd0);

endmodule
