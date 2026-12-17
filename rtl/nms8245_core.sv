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

module nms8245_core #(
	// Master clock. The NMS 8245 has a 21.328125 MHz crystal (service
	// manual: X3; VDP CPUCLK adjusted to 3.554685 MHz), not the usual
	// 21.477270 MHz: CPU 3.5547 MHz, PAL frame 49.8 Hz. The VDP, CPU, PSG and
	// SCC follow it; the RTC (32.768 kHz crystal), the FDC and drive (4 MHz
	// crystal), the cassette and the mouse keep real time with it.
	parameter int CLK_HZ = 21328125
)
(
	input         clk,            // master clock (CLK_HZ)
	input         reset,

	// CPU clock enables (clk / 6), rising and falling phase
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
	output        cpu_wait_n,
	output        cpu_int_n,

	// System ROM download (64 KB image: BIOS / sub ROM / disk ROM), into
	// SDRAM; cart_dl_wait holds the download while a write is busy
	input         rom_dl,         // download in progress (machine in reset)
	input         rom_wr,
	input  [15:0] rom_addr,
	input   [7:0] rom_data,

	// Input devices
	input  [10:0] ps2_key,        // MiSTer hps_io ps2_key format
	input   [5:0] joy1_n,         // active low: trigB trigA right left down up
	input   [5:0] joy2_n,
	input  [24:0] ps2_mouse,      // MiSTer hps_io ps2_mouse
	input   [1:0] mouse_port,     // 0 none, 1 port 1, 2 port 2 (instead of that joystick)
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
	output        fdd_led,

	// cartridges in slots 1 and 2: images in SDRAM, 2 MB per slot
	input         cart_dl,         // download of an image
	input   [1:0] cart_dl_slot,    // 0: slot 1, 1: slot 2, 2: cassette (.CAS)
	input         cart_dl_wr,
	input  [20:0] cart_dl_addr,
	input   [7:0] cart_dl_data,
	output        cart_dl_wait,
	input   [5:0] cart1_type,      // see cart_slot force_type
	input   [5:0] cart2_type,

	// Cartridge SRAM save file (hps_io block device 0, mounted by Main after
	// a cartridge load); sd_buff_addr/dout/wr are shared with the disk
	input         sav_slot,        // the cartridge the save file belongs to (0: slot 1)
	input         sav_mounted,
	input         sav_readonly,
	input         sav_load,        // reload the SRAM from the file
	input         sav_save,        // write the SRAM to the file if it changed
	output        sav_busy,        // loading: hold the machine in reset
	output        sav_avail,       // a save file is mounted and the cartridge has SRAM
	output [31:0] sav_lba,
	output  [5:0] sav_blk_cnt,
	output        sav_rd,
	output        sav_wr,
	input         sav_ack,
	output  [7:0] sav_buff_din,
	input         cas_rewind,
	output        cas_active,      // tape moving

	input         sdram_init,
	output [12:0] SDRAM_A,
	output  [1:0] SDRAM_BA,
	input  [15:0] SDRAM_DQ_I,
	output [15:0] SDRAM_DQ_O,
	output        SDRAM_DQ_OE,
	output        SDRAM_DQML,
	output        SDRAM_DQMH,
	output        SDRAM_nCS,
	output        SDRAM_nRAS,
	output        SDRAM_nCAS,
	output        SDRAM_nWE,
	output        SDRAM_CKE
);

// The CPU clock (cpu_ce_p / cpu_ce_n) is the V9938's CPUCLK output (see
// the VDP below). The PSG in the S-3527 is fed the CPU clock enable (the
// YM2149 model divides internally, as the 1.79 MHz PSG clock on the board).

//----------------------------------------------------------------------------
// Bus cycle decoding (for the memories and chips outside the S-3527)
//----------------------------------------------------------------------------
wire mem_rd = ~cpu_mreq_n & ~cpu_rd_n & cpu_rfsh_n;
wire mem_wr = ~cpu_mreq_n & ~cpu_wr_n;
wire io_rd  = ~cpu_iorq_n & ~cpu_rd_n & cpu_m1_n;
wire io_wr  = ~cpu_iorq_n & ~cpu_wr_n & cpu_m1_n;

reg mem_wr_d, io_wr_d, io_rd_d, mem_rd_d;
always @(posedge clk) {mem_wr_d, io_wr_d, io_rd_d, mem_rd_d} <= {mem_wr, io_wr, io_rd, mem_rd};

wire mem_rd_s  = mem_rd & ~mem_rd_d;   // first clock of a memory read
wire mem_rd_e  = ~mem_rd & mem_rd_d;   // clock after a memory read ended
wire io_rd_s   = io_rd  & ~io_rd_d;    // first clock of an I/O read

wire mem_wr_s  = mem_wr & ~mem_wr_d;   // first clock of a memory write
wire io_wr_s   = io_wr  & ~io_wr_d;    // first clock of an I/O write
wire io_rd_end = ~io_rd & io_rd_d;     // clock after an I/O read ended

// Remember the port of the last I/O read for side effects after the read
reg [7:0] io_rd_port;
always @(posedge clk) if(io_rd) io_rd_port <= cpu_a[7:0];

wire [7:0] port = cpu_a[7:0];

//----------------------------------------------------------------------------
// S-3527 MSX-ENGINE: wait generator, I/O decoding, PPI, PSG, slot and
// mapper registers
//----------------------------------------------------------------------------
wire       romcs, sltsl1, sltsl2, slt30, slt33, sel_ram;
wire       sel_sslot;
wire       sel_vdp;
wire [7:0] eng_q;
wire       eng_oe;
wire [3:0] kbd_row;
wire [7:0] kbd_data;
wire       cas_motor_n, caps_led_n, key_click;
wire       cas_bit;          // cassette input (the .CAS player)
wire       pb_wr;
wire [11:0] psg_a, psg_b, psg_c;
wire [5:0] port1_n, port2_n;

assign caps_led = ~caps_led_n;

s3527 engine
(
	.clk(clk),
	.reset(reset),
	.ce_p(cpu_ce_p),
	.a(cpu_a),
	.din(cpu_dout),
	.dout(eng_q),
	.oe(eng_oe),
	.mreq_n(cpu_mreq_n),
	.iorq_n(cpu_iorq_n),
	.rd_n(cpu_rd_n),
	.wr_n(cpu_wr_n),
	.m1_n(cpu_m1_n),
	.rfsh_n(cpu_rfsh_n),
	.wait_n(cpu_wait_n),
	.romcs(romcs),
	.sltsl1(sltsl1),
	.sltsl2(sltsl2),
	.slt30(slt30),
	.slt33(slt33),
	.ram_cs(sel_ram),
	.sslot_sel(sel_sslot),
	.cs_vdp(sel_vdp),
	.kbd_row(kbd_row),
	.kbd_col(kbd_data),
	.cas_motor_n(cas_motor_n),
	.caps_led_n(caps_led_n),
	.key_click(key_click),
	.joy1_n(port1_n),
	.joy2_n(port2_n),
	.cas_in(cas_bit),
	.pb_wr(pb_wr),
	.psg_a(psg_a),
	.psg_b(psg_b),
	.psg_c(psg_c)
);

// Keyboard (matrix and ghosting of the keyboard itself)
keyboard keyboard
(
	.clk(clk),
	.reset(reset),
	.ps2_key(ps2_key),
	.row(kbd_row),
	.data(kbd_data)
);

// Joystick ports: MSX mouse on port 1 or 2 (strobe on pin 8 = PSG port B
// bit 4 / 5)
wire [5:0] mouse_n;
mouse #(.CLK_HZ(CLK_HZ)) mouse
(
	.clk(clk),
	.reset(reset),
	.ps2_mouse(ps2_mouse),
	.pb_wr(pb_wr && mouse_port != 2'd0),
	.strobe(mouse_port == 2'd2 ? cpu_dout[5] : cpu_dout[4]),
	.port_n(mouse_n)
);

assign port1_n = (mouse_port == 2'd1) ? mouse_n : joy1_n;
assign port2_n = (mouse_port == 2'd2) ? mouse_n : joy2_n;

//----------------------------------------------------------------------------
// M60003A gate array: memory mapper, ROM control, RTC control, floppy drive
// control (FDC chip select, side/drive/motor latches, DRQ/INTRQ status)
//----------------------------------------------------------------------------
wire [2:0]  seg;
wire        sel_sysrom;
wire [15:0] rom_a;
wire [3:0]  rtc_a;
wire        sel_rtc, rtc_wr;
wire        sel_fdc;
wire        fdc_side, fdc_ds0, fdc_ds1, fdc_motor;
wire        fdc_drq, fdc_intrq, fdc_dskchg, fdc_dskchg_rd;
wire [7:0]  ga_q;
wire        ga_oe;

m60003a gate_array
(
	.clk(clk),
	.reset(reset),
	.a(cpu_a),
	.din(cpu_dout),
	.dout(ga_q),
	.oe(ga_oe),
	.iorq_n(cpu_iorq_n),
	.rd_n(cpu_rd_n),
	.wr_n(cpu_wr_n),
	.m1_n(cpu_m1_n),
	.mreq_n(cpu_mreq_n),
	.rfsh_n(cpu_rfsh_n),
	.romcs(romcs),
	.slt30(slt30),
	.slt33(slt33),
	.seg(seg),
	.rom_oe(sel_sysrom),
	.rom_a(rom_a),
	.rtc_a(rtc_a),
	.rtc_cs(sel_rtc),
	.rtc_wr(rtc_wr),
	.fdc_cs(sel_fdc),
	.side_sl(fdc_side),
	.ds0(fdc_ds0),
	.ds1(fdc_ds1),
	.motor_on(fdc_motor),
	.drq(fdc_drq),
	.intrq(fdc_intrq),
	.dskchg(fdc_dskchg),
	.dskchg_rd(fdc_dskchg_rd)
);

//----------------------------------------------------------------------------
// System ROM (64 KB, U7) in SDRAM at 6.5 MB, read like a cartridge ROM (see
// SDRAM below); main RAM (128 KB) in block RAM
//----------------------------------------------------------------------------

// Power-on RAM pattern as measured on a real 8245 (openMSX initialContent):
// (00 FF) x 128 followed by (FF 00) x 128, repeating every 512 bytes. The
// block RAM is configured with it (rtl/ram_init.mif, tools/gen_ram_mif.py);
// like DRAM, a reset does not change the content.
(* ram_init_file = "rtl/ram_init.mif" *) reg [7:0] ram[131072];

`ifdef VERILATOR
initial for(int i = 0; i < 131072; i++) ram[i] = (i[0] ^ i[8]) ? 8'hFF : 8'h00;
`endif

reg  [7:0] ram_q;
wire [16:0] ram_a = {seg, cpu_a[13:0]};
always @(posedge clk) begin
	if(mem_wr_s & sel_ram) ram[ram_a] <= cpu_dout;
	ram_q <= ram[ram_a];
end

wire [7:0] ram_rd = ram_q;

//----------------------------------------------------------------------------
// WD2793 floppy controller and drive A (see rtl/fdc)
//----------------------------------------------------------------------------
wire [7:0] fdc_q;
philips_fdc #(.CLK_HZ(CLK_HZ)) fdc
(
	.clk(clk),
	.reset(reset),
	.sel(sel_fdc),
	.a(cpu_a[1:0]),
	.rd(mem_rd),
	.wr(mem_wr_s),
	.din(cpu_dout),
	.dout(fdc_q),
	.drq_o(fdc_drq),
	.intrq_o(fdc_intrq),
	.led(fdd_led),
	.side_sl(fdc_side),
	.ds0(fdc_ds0),
	.motor_on(fdc_motor),
	.dskchg(fdc_dskchg),
	.dskchg_rd(fdc_dskchg_rd),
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
// RTC (RP5C01)
//----------------------------------------------------------------------------
wire [3:0] rtc_q;
rp5c01 #(.CLK_HZ(CLK_HZ)) rtc_chip
(
	.clk(clk),
	.reset(reset),
	.a(rtc_a),
	.wr(rtc_wr),
	.din(cpu_dout[3:0]),
	.dout(rtc_q),
	.rtc(rtc)
);

//----------------------------------------------------------------------------
// VDP (V9938, 128 KB VRAM)
//----------------------------------------------------------------------------
wire [7:0] vdp_q;
wire       vdp_int;
wire [16:0] va_addr, vb_addr;
wire        va_we;
wire  [7:0] va_wdata, va_q, vb_q;

v9938 vdp
(
	.clk(clk),
	.reset(reset),
	.port(port[1:0]),
	.wr(io_wr_s & sel_vdp),
	.rd_start(io_rd & ~io_rd_d & sel_vdp),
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
	.va_addr(va_addr),
	.va_we(va_we),
	.va_wdata(va_wdata),
	.va_q(va_q),
	.vb_addr(vb_addr),
	.vb_q(vb_q),
	.cpu_ce_p(cpu_ce_p),
	.cpu_ce_n(cpu_ce_n),
	.too_fast()
);

// VRAM: four 64K x 4 DRAMs on the board
vram vram_chips
(
	.clk(clk),
	.a_addr(va_addr),
	.a_we(va_we),
	.a_wdata(va_wdata),
	.a_q(va_q),
	.b_addr(vb_addr),
	.b_q(vb_q)
);

assign cpu_int_n = ~vdp_int;

//----------------------------------------------------------------------------
// Cartridge slots 1 and 2 (not expanded)
//----------------------------------------------------------------------------
wire sel_cart1 = sltsl1;
wire sel_cart2 = sltsl2;

wire        c1_rom_rd, c2_rom_rd, c1_scc_rd, c2_scc_rd, c1_ram_wr, c2_ram_wr, c1_sram, c2_sram;
wire  [6:0] c1_sblk, c2_sblk;
wire [20:0] c1_off, c2_off;
wire  [7:0] c1_scc_q, c2_scc_q, c1_qx, c2_qx, c1_io_q, c2_io_q;
wire        c1_io_oe, c2_io_oe;
reg   [7:0] cart_q;                                   // SDRAM read data (port A)
wire        gwr0 = mem_wr_s & (cpu_a == 16'h0000);   // seen by every cartridge
wire signed [10:0] c1_sound, c2_sound;

cart_slot cart1
(
	.clk(clk),
	.reset(reset),
	.ce_3m58(cpu_ce_p),
	.dl(cart_dl & (cart_dl_slot == 2'd0)),
	.dl_wr(cart_dl_wr),
	.dl_addr(cart_dl_addr),
	.dl_data(cart_dl_data),
	.force_type(cart1_type),
	.sel(sel_cart1),
	.a(cpu_a),
	.d(cpu_dout),
	.wr_s(mem_wr_s),
	.rd_s(mem_rd_s),
	.rd_e(mem_rd_e),
	.m1(~cpu_m1_n),
	.is_wr(~cpu_wr_n),
	.gwr0(gwr0),
	.io_wr_s(io_wr_s),
	.io_rd_s(io_rd_s),
	.io_rd(io_rd),
	.io_oe(c1_io_oe),
	.io_q(c1_io_q),
	.rom_q(cart_q),
	.rom_qx(c1_qx),
	.rom_rd(c1_rom_rd),
	.ram_wr(c1_ram_wr),
	.rom_off(c1_off),
	.sram(c1_sram),
	.sram_blocks(c1_sblk),
	.scc_rd(c1_scc_rd),
	.scc_q(c1_scc_q),
	.sound(c1_sound),
	.mtype()
);

cart_slot cart2
(
	.clk(clk),
	.reset(reset),
	.ce_3m58(cpu_ce_p),
	.dl(cart_dl & (cart_dl_slot == 2'd1)),
	.dl_wr(cart_dl_wr),
	.dl_addr(cart_dl_addr),
	.dl_data(cart_dl_data),
	.force_type(cart2_type),
	.sel(sel_cart2),
	.a(cpu_a),
	.d(cpu_dout),
	.wr_s(mem_wr_s),
	.rd_s(mem_rd_s),
	.rd_e(mem_rd_e),
	.m1(~cpu_m1_n),
	.is_wr(~cpu_wr_n),
	.gwr0(gwr0),
	.io_wr_s(io_wr_s),
	.io_rd_s(io_rd_s),
	.io_rd(io_rd),
	.io_oe(c2_io_oe),
	.io_q(c2_io_q),
	.rom_q(cart_q),
	.rom_qx(c2_qx),
	.rom_rd(c2_rom_rd),
	.ram_wr(c2_ram_wr),
	.rom_off(c2_off),
	.sram(c2_sram),
	.sram_blocks(c2_sblk),
	.scc_rd(c2_scc_rd),
	.scc_q(c2_scc_q),
	.sound(c2_sound),
	.mtype()
);

//----------------------------------------------------------------------------
// Cassette (.CAS image in SDRAM at 4 MB)
//----------------------------------------------------------------------------
wire        sdr_ready, sdr_busy, sdr_ready_b;
reg         b_sav = 0;            // the port B access in progress is the SRAM save engine's
wire        sav_have;
wire  [7:0] sdr_q;
wire        cas_dl = cart_dl & (cart_dl_slot == 2'd2);
wire        cas_rd_req;
wire [20:0] cas_rd_addr;

cas_player #(.CLK_HZ(CLK_HZ)) cas
(
	.clk(clk),
	.dl(cas_dl),
	.dl_wr(cart_dl_wr),
	.dl_addr(cart_dl_addr),
	.rewind(cas_rewind),
	.motor(~cas_motor_n),
	.rd_req(cas_rd_req),
	.rd_addr(cas_rd_addr),
	.rd_ready(sdr_ready_b & ~b_sav),
	.rd_data(sdr_q),
	.cas_bit(cas_bit),
	.active(cas_active)
);

//----------------------------------------------------------------------------
// SDRAM
//
// Port A: system ROM or cartridge image download (machine in reset), or a
// CPU read of the system ROM or a cartridge ROM, or a CPU access to
// cartridge RAM (started at the
// beginning of the access; done within 9 clocks, the CPU takes the data at
// least 12 clocks after MREQ).
// Port B: cassette image download and playback (the CPU keeps running).
// Its requests wait for a moment when port A cannot be needed for at least
// 10 clocks: a memory cycle that started without a cartridge read, or just
// after a cartridge read was served.
//----------------------------------------------------------------------------
wire       cart_rd = mem_rd_s & ((sel_cart1 & c1_rom_rd) | (sel_cart2 & c2_rom_rd));
wire       sysrom_rd = mem_rd_s & sel_sysrom;
wire       a_rd    = cart_rd | sysrom_rd;                 // a CPU read on port A
wire       cart_wr = mem_wr_s & ((sel_cart1 & c1_ram_wr) | (sel_cart2 & c2_ram_wr));

wire       b_safe = reset | (mem_rd_s & ~a_rd) | (mem_wr_s & ~cart_wr) | sdr_ready;
reg        b_pend = 0, b_busy = 0, b_wr;
reg [20:0] b_addr;
reg  [7:0] b_din;
reg        s_pend = 0, s_wr;
reg [14:0] s_addr;
reg  [7:0] s_din;
wire       b_go   = b_pend & ~b_busy & b_safe;            // cassette first
wire       s_go   = s_pend & ~b_pend & ~b_busy & b_safe;  // then the SRAM save engine
wire       sv_req, sv_we;
wire [14:0] sv_addr;
wire  [7:0] sv_din;

always @(posedge clk) begin
	if(cas_rd_req) begin b_pend <= 1; b_wr <= 0; b_addr <= cas_rd_addr; end
	if(cas_dl & cart_dl_wr) begin b_pend <= 1; b_wr <= 1; b_addr <= cart_dl_addr; b_din <= cart_dl_data; end
	if(sv_req) begin s_pend <= 1; s_wr <= sv_we; s_addr <= sv_addr; s_din <= sv_din; end
	if(b_go) begin b_pend <= 0; b_busy <= 1; b_sav <= 0; end
	if(s_go) begin s_pend <= 0; b_busy <= 1; b_sav <= 1; end
	if(sdr_ready_b) b_busy <= 0;
end

//----------------------------------------------------------------------------
// Cartridge SRAM: in SDRAM at 6 MB (slot 1) and 7 MB (slot 2), at most 32 KB
//----------------------------------------------------------------------------
wire c_sram = sel_cart2 ? c2_sram : c1_sram;

sram_save sram_save
(
	.clk(clk),
	.mounted(sav_mounted),
	.readonly(sav_readonly),
	.img_size(img_size),
	.load_req(sav_load),
	.save_req(sav_save),
	.written(cart_wr & c_sram & (sav_slot ? sel_cart2 : sel_cart1)),
	.blocks(sav_slot ? c2_sblk : c1_sblk),
	.busy_load(sav_busy),
	.have(sav_have),
	.sd_lba(sav_lba),
	.sd_blk_cnt(sav_blk_cnt),
	.sd_rd(sav_rd),
	.sd_wr(sav_wr),
	.sd_ack(sav_ack),
	.sd_buff_addr(sd_buff_addr),
	.sd_buff_dout(sd_buff_dout),
	.sd_buff_wr(sd_buff_wr),
	.sd_buff_din(sav_buff_din),
	.req(sv_req),
	.we(sv_we),
	.addr(sv_addr),
	.din(sv_din),
	.ready(sdr_ready_b & b_sav),
	.q(sdr_q)
);
assign sav_avail = sav_have & ((sav_slot ? c2_sblk : c1_sblk) != 0);

sdram sdram
(
	.clk(clk),
	.init(sdram_init),
	.addr(rom_dl     ? {9'b0_0110_1000, rom_addr} :      // system ROM at 6.5 MB
	      (cart_dl & ~cas_dl) ? {3'b000, cart_dl_slot[0], cart_dl_addr} :
	      sel_sysrom ? {9'b0_0110_1000, rom_a} :
	      c_sram ? {4'b0011, sel_cart2, 5'd0, sel_cart2 ? c2_off[14:0] : c1_off[14:0]} :
	               {3'b000, sel_cart2, sel_cart2 ? c2_off : c1_off}),
	.rd(~rom_dl & ~(cart_dl & ~cas_dl) & a_rd),
	.wr(rom_dl ? rom_wr : (cart_dl & ~cas_dl) ? cart_dl_wr : cart_wr),
	.din(rom_dl ? rom_data : (cart_dl & ~cas_dl) ? cart_dl_data : cpu_dout),
	.dout(sdr_q),
	.ready(sdr_ready),
	.busy(sdr_busy),
	.addr_b(s_go ? {4'b0011, sav_slot, 5'd0, s_addr} : {4'b0010, b_addr}),
	.rd_b((b_go & ~b_wr) | (s_go & ~s_wr)),
	.wr_b((b_go & b_wr) | (s_go & s_wr)),
	.din_b(s_go ? s_din : b_din),
	.ready_b(sdr_ready_b),
	.SDRAM_A(SDRAM_A),
	.SDRAM_BA(SDRAM_BA),
	.SDRAM_DQ_I(SDRAM_DQ_I),
	.SDRAM_DQ_O(SDRAM_DQ_O),
	.SDRAM_DQ_OE(SDRAM_DQ_OE),
	.SDRAM_DQML(SDRAM_DQML),
	.SDRAM_DQMH(SDRAM_DQMH),
	.SDRAM_nCS(SDRAM_nCS),
	.SDRAM_nRAS(SDRAM_nRAS),
	.SDRAM_nCAS(SDRAM_nCAS),
	.SDRAM_nWE(SDRAM_nWE),
	.SDRAM_CKE(SDRAM_CKE)
);

assign cart_dl_wait = cas_dl ? (b_pend | b_busy) : ((cart_dl | rom_dl) & sdr_busy);

always @(posedge clk) begin
	if(a_rd) cart_q <= 8'hFF;
	if(sdr_ready) cart_q <= sdr_q;
end

//----------------------------------------------------------------------------
// CPU read data
//----------------------------------------------------------------------------
always @(posedge clk) begin
	cpu_din <= 8'hFF;
	if(mem_rd) begin
		if(eng_oe)          cpu_din <= eng_q;   // FFFF in slot 3
		else if(sel_fdc)    cpu_din <= fdc_q;   // WD2793
		else if(ga_oe)      cpu_din <= ga_q;    // disk latches, DRQ/INTRQ
		else if(sel_sysrom) cpu_din <= cart_q;
		else if(sel_ram)    cpu_din <= ram_rd;
		else if(sel_cart1 & c1_scc_rd) cpu_din <= c1_scc_q;
		else if(sel_cart2 & c2_scc_rd) cpu_din <= c2_scc_q;
		else if(sel_cart1 & c1_rom_rd) cpu_din <= c1_qx;   // as the cartridge drives it
		else if(sel_cart2 & c2_rom_rd) cpu_din <= c2_qx;
	end
	else if(io_rd) begin
		if(sel_vdp)         cpu_din <= vdp_q;
		else if(eng_oe)     cpu_din <= eng_q;   // PSG, PPI, printer
		else if(ga_oe)      cpu_din <= ga_q;    // mapper
		else if(sel_rtc)    cpu_din <= {4'hF, rtc_q};   // RTC drives D0-D3 only
		else if(c1_io_oe)   cpu_din <= c1_io_q;           // cartridge I/O ports
		else if(c2_io_oe)   cpu_din <= c2_io_q;
	end
end

//----------------------------------------------------------------------------
// Audio: PSG + key click
//----------------------------------------------------------------------------
// Levels as in openMSX for this machine, with openMSX's 1.0 = 8192:
//   PSG channel (volume 21000/32767): full scale 4095 x 41/32 = 5246
//   key click (PPI volume 16000, 8-bit DAC 80h -> FFh): 3969
//   SCC channel (ROM cartridge volume 9000, x 1/128): (wave x vol >> 4) x 281/16
wire        [13:0] psg_sum = psg_a + psg_b + psg_c;
wire signed [18:0] psg_mix = $signed({5'd0, psg_sum} * 19'sd41) >>> 5;
wire signed [18:0] scc_mix = ((19'(c1_sound) + 19'(c2_sound)) * 19'sd281) >>> 4;
wire signed [18:0] mix     = psg_mix + (key_click ? 19'sd3969 : 19'sd0) + scc_mix;
assign audio = (mix > 19'sd32767) ? 16'h7FFF : (mix < -19'sd32768) ? 16'h8000 : mix[15:0];

endmodule
