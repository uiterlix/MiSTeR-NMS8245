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

	// cartridges in slots 1 and 2: images in SDRAM, 8 MB per slot
	input         cart_dl,         // download of an image
	input   [1:0] cart_dl_slot,    // 0: slot 1, 1: slot 2, 2: cassette (.CAS)
	input         cart_dl_wr,
	input  [22:0] cart_dl_addr,
	input   [7:0] cart_dl_data,
	output        cart_dl_wait,
	input   [6:0] cart1_type,      // see cart_slot force_type
	input   [6:0] cart2_type,

	// Cartridge SRAM save file (hps_io block device 0, mounted by Main after
	// a cartridge load); sd_buff_addr/dout/wr are shared with the disk
	input         sav_slot,        // the cartridge the save file belongs to (0: slot 1)
	input         sav_mounted,
	input         sav_readonly,
	input         sav_load,        // reload the SRAM from the file
	input         sav_save,        // write the SRAM to the file if it changed
	output        sav_busy,        // loading, or filling a flash chip: hold the machine in reset
	output        sav_avail,       // a save file is mounted and the cartridge has SRAM
	output [31:0] sav_lba,
	output  [5:0] sav_blk_cnt,
	output        sav_rd,
	output        sav_wr,
	input         sav_ack,
	output  [7:0] sav_buff_din,

	// SD cards of a MegaFlashROM SCC+ SD (hps_io block devices 2 and 3, one
	// block at a time); img_size and sd_buff_* are shared with the disk
	input         mmc1_mounted,
	input         mmc1_readonly,
	output [31:0] mmc1_lba,
	output        mmc1_rd,
	output        mmc1_wr,
	input         mmc1_ack,
	output  [7:0] mmc1_buff_din,
	input         mmc2_mounted,
	input         mmc2_readonly,
	output [31:0] mmc2_lba,
	output        mmc2_rd,
	output        mmc2_wr,
	input         mmc2_ack,
	output  [7:0] mmc2_buff_din,

	input         cas_rewind,
	output        cas_active,      // tape moving

	// Save states (rtl/savestate.sv): CPU registers, DDR3 slots
	input         ss_save,
	input         ss_load,
	input   [1:0] ss_slot,
	output        ss_busy,
	input         ss_mgr,          // open the save manager
	output        mgr,             // manager mode
	input         lib_mounted,     // save library (rtl/ssmgr.sv)
	input         lib_readonly,
	output [31:0] lib_lba,
	output        lib_rd,
	output        lib_wr,
	input         lib_ack,
	output  [7:0] lib_buff_din,
	input         cpu_halt_n,
	input [211:0] cpu_reg,
	output [211:0] cpu_dir,
	output        cpu_dirset,
	output        cpu_ss_rst,      // CPU reset while a state is put back
	output [28:0] ddr_addr,
	output        ddr_rd,
	output        ddr_we,
	output [63:0] ddr_din,
	input  [63:0] ddr_dout,
	input         ddr_dout_ready,
	input         ddr_busy,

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
// the VDP below), stopped while a save state is taken or put back. The PSG
// in the S-3527 is fed the CPU clock enable (the YM2149 model divides
// internally, as the 1.79 MHz PSG clock on the board).
wire vdp_ce_p, vdp_ce_n, ss_freeze;
assign cpu_ce_p = vdp_ce_p & ~ss_freeze;
assign cpu_ce_n = vdp_ce_n & ~ss_freeze;

// Chips: also reset while a save state is put back (not the floppy
// controller and drive, nor the cassette player)
wire ss_mrst;
wire mreset = reset | ss_mrst;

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
	.reset(mreset),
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
	.psg_c(psg_c),
	.ss_ld(ss_ld),
	.ss_d(ss_d[168:0]),
	.ss_q(ss_q[168:0])
);

// Keyboard (matrix and ghosting of the keyboard itself)
keyboard keyboard
(
	.clk(clk),
	.reset(mreset),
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
	.reset(mreset),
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
	.reset(mreset),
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
	.dskchg_rd(fdc_dskchg_rd),
	.ss_ld(ss_ld),
	.ss_d(ss_d[200:169]),
	.ss_q(ss_q[200:169])
);

//----------------------------------------------------------------------------
// Save states (not part of the machine)
//----------------------------------------------------------------------------
localparam int SSW = 5777;                 // chips' state: see the ss_d ranges
wire [SSW-1:0] ss_d, ss_q;
wire        ss_ld, ss_mem, ss_ram_we, ss_vram_we, vdp_cmd_busy;
wire [16:0] ss_ma;
wire  [7:0] ss_md;
wire  [7:0] va_q;
reg   [7:0] ram_q;

savestate #(.SW(SSW)) savestate
(
	.clk(clk),
	.reset(reset),
	.save(ss_save),
	.load(ss_load),
	.slot(ss_slot),
	.busy(ss_busy),
	.mgr_open(ss_mgr),
	.mgr_resume(sm_resume),
	.mgr_copy(sm_ddr_act),
	.mgr(mgr),
	.ce_p(vdp_ce_p),
	.freeze(ss_freeze),
	.m1_n(cpu_m1_n),
	.mreq_n(cpu_mreq_n),
	.rd_n(cpu_rd_n),
	.halt_n(cpu_halt_n),
	.int_n(cpu_int_n),
	.din(cpu_din),
	.cpu_reg(cpu_reg),
	.cpu_dir(cpu_dir),
	.cpu_dirset(cpu_dirset),
	.cpu_rst(cpu_ss_rst),
	.vdp_busy(vdp_cmd_busy),
	.mrst(ss_mrst),
	.ss_ld(ss_ld),
	.ss_d(ss_d),
	.ss_q(ss_q),
	.mem_en(ss_mem),
	.mem_a(ss_ma),
	.mem_d(ss_md),
	.ram_we(ss_ram_we),
	.vram_we(ss_vram_we),
	.ram_q(ram_q),
	.vram_q(va_q),
	.ddr_addr(ss_ddr_addr),
	.ddr_rd(ss_ddr_rd),
	.ddr_we(ss_ddr_we),
	.ddr_din(ss_ddr_din),
	.ddr_dout(ddr_dout),
	.ddr_dout_ready(ddr_dout_ready),
	.ddr_busy(ddr_busy)
);

// Save manager: program ROM, library controller (I/O 40h-48h in manager mode)
wire        sm_resume, sm_oe, sm_ddr_act;
wire  [7:0] sm_q, sm_rom_q;
wire [28:0] ss_ddr_addr, sm_ddr_addr;
wire        ss_ddr_rd, ss_ddr_we, sm_ddr_rd, sm_ddr_we;
wire [63:0] ss_ddr_din, sm_ddr_din;

ssmgr ssmgr
(
	.clk(clk),
	.reset(reset),
	.mgr(mgr),
	.a(cpu_a),
	.din(cpu_dout),
	.io_wr_s(io_wr_s),
	.io_rd_end(io_rd_end),
	.io_rd_port(io_rd_port),
	.oe(sm_oe),
	.dout(sm_q),
	.rom_q(sm_rom_q),
	.resume(sm_resume),
	.ddr_act(sm_ddr_act),
	.ddr_addr(sm_ddr_addr),
	.ddr_rd(sm_ddr_rd),
	.ddr_we(sm_ddr_we),
	.ddr_din(sm_ddr_din),
	.ddr_dout(ddr_dout),
	.ddr_dout_ready(ddr_dout_ready),
	.ddr_busy(ddr_busy),
	.img_mounted(lib_mounted),
	.img_readonly(lib_readonly),
	.img_size(img_size),
	.sd_lba(lib_lba),
	.sd_rd(lib_rd),
	.sd_wr(lib_wr),
	.sd_ack(lib_ack),
	.sd_buff_addr(sd_buff_addr),
	.sd_buff_dout(sd_buff_dout),
	.sd_buff_din(lib_buff_din),
	.sd_buff_wr(sd_buff_wr)
);

assign ddr_addr = sm_ddr_act ? sm_ddr_addr : ss_ddr_addr;
assign ddr_din  = sm_ddr_act ? sm_ddr_din  : ss_ddr_din;
assign ddr_rd   = ss_ddr_rd | sm_ddr_rd;
assign ddr_we   = ss_ddr_we | sm_ddr_we;

// Manager mode: slot 0 shows the manager program in 0000-3FFF and the BIOS
// in 4000-7FFF (for its font)
wire       mgr_rom  = mgr & sel_sysrom & (cpu_a[15:14] == 2'b00);
wire [15:0] rom_ax  = (mgr & (cpu_a[15:14] == 2'b01)) ? {2'b00, cpu_a[13:0]} : rom_a;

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

wire [16:0] ram_a = ss_mem ? ss_ma : {seg, cpu_a[13:0]};
always @(posedge clk) begin
	if(ss_mem ? ss_ram_we : (mem_wr_s & sel_ram)) ram[ram_a] <= ss_mem ? ss_md : cpu_dout;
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
	.reset(mreset),
	.a(rtc_a),
	.wr(rtc_wr),
	.din(cpu_dout[3:0]),
	.dout(rtc_q),
	.rtc(rtc),
	.ss_ld(ss_ld),
	.ss_d(ss_d[364:201]),
	.ss_q(ss_q[364:201])
);

//----------------------------------------------------------------------------
// VDP (V9938, 128 KB VRAM)
//----------------------------------------------------------------------------
wire [7:0] vdp_q;
wire       vdp_int;
wire [16:0] va_addr, vb_addr;
wire        va_we;
wire  [7:0] va_wdata, vb_q;

v9938 vdp
(
	.clk(clk),
	.reset(mreset),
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
	.cpu_ce_p(vdp_ce_p),
	.cpu_ce_n(vdp_ce_n),
	.too_fast(),
	.cmd_busy(vdp_cmd_busy),
	.ss_ld(ss_ld),
	.ss_d(ss_d[1026:365]),
	.ss_q(ss_q[1026:365])
);

// VRAM: four 64K x 4 DRAMs on the board
vram vram_chips
(
	.clk(clk),
	.a_addr(ss_mem ? ss_ma : va_addr),
	.a_we(ss_mem ? ss_vram_we : va_we),
	.a_wdata(ss_mem ? ss_md : va_wdata),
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
wire [22:0] c1_off, c2_off;
wire  [7:0] c1_scc_q, c2_scc_q, c1_qx, c2_qx, c1_io_q, c2_io_q;
wire        c1_io_oe, c2_io_oe;
reg   [7:0] cart_q;                                   // SDRAM read data (port A)
wire        gwr0 = mem_wr_s & (cpu_a == 16'h0000);   // seen by every cartridge
wire signed [13:0] c1_sound, c2_sound;
wire [17:0] c1_psg, c2_psg;
wire        c1_flash, c2_flash, f1_busy, f2_busy, f1_req, f2_req, f1_we, f2_we, f1_w16, f2_w16, f1_chg, f2_chg;
wire [22:0] c1_sbase, c2_sbase, f1_addr, f2_addr;
wire [14:0] c1_fblk, c2_fblk;
wire  [7:0] f1_din, f2_din;
wire        f1_ready, f2_ready;
wire        c1_xram, c2_xram, c1_mmc, c2_mmc, c1_mx, c2_mx, c1_ms, c2_ms, c1_mcs, c2_mcs;
wire  [7:0] c1_md, c2_md, mmc_q;
wire  [7:0] sdr_q;

cart_slot #(.CLK_HZ(CLK_HZ)) cart1
(
	.clk(clk),
	.reset(mreset),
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
	.psg_sound(c1_psg),
	.mtype(),
	.flash(c1_flash),
	.sav_base(c1_sbase),
	.sav_blocks(c1_fblk),
	.fl_busy(f1_busy),
	.fl_req(f1_req),
	.fl_we(f1_we),
	.fl_w16(f1_w16),
	.fl_maddr(f1_addr),
	.fl_mdin(f1_din),
	.fl_ready(f1_ready),
	.fl_mq(sdr_q),
	.fl_changed(f1_chg),
	.xram(c1_xram),
	.has_mmc(c1_mmc),
	.mmc_x(c1_mx),
	.mmc_sel(c1_ms),
	.mmc_cs_n(c1_mcs),
	.mmc_d(c1_md),
	.mmc_q(mmc_q),
	.ss_ld(ss_ld),
	.ss_d(ss_d[3401:1027]),
	.ss_q(ss_q[3401:1027])
);

cart_slot #(.CLK_HZ(CLK_HZ)) cart2
(
	.clk(clk),
	.reset(mreset),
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
	.psg_sound(c2_psg),
	.mtype(),
	.flash(c2_flash),
	.sav_base(c2_sbase),
	.sav_blocks(c2_fblk),
	.fl_busy(f2_busy),
	.fl_req(f2_req),
	.fl_we(f2_we),
	.fl_w16(f2_w16),
	.fl_maddr(f2_addr),
	.fl_mdin(f2_din),
	.fl_ready(f2_ready),
	.fl_mq(sdr_q),
	.fl_changed(f2_chg),
	.xram(c2_xram),
	.has_mmc(c2_mmc),
	.mmc_x(c2_mx),
	.mmc_sel(c2_ms),
	.mmc_cs_n(c2_mcs),
	.mmc_d(c2_md),
	.mmc_q(c1_mmc ? 8'hFF : mmc_q),
	.ss_ld(ss_ld),
	.ss_d(ss_d[5776:3402]),
	.ss_q(ss_q[5776:3402])
);

//----------------------------------------------------------------------------
// SD cards: in the MegaFlashROM SCC+ SD (with one in both slots, that of slot 1)
//----------------------------------------------------------------------------
wire       m_x  = c1_mmc ? c1_mx  : c2_mx;
wire       m_s  = c1_mmc ? c1_ms  : c2_ms;
wire       m_cs = c1_mmc ? c1_mcs : c2_mcs;
wire [7:0] m_d  = c1_mmc ? c1_md  : c2_md;
wire [7:0] mmc1_q, mmc2_q;
assign     mmc_q = m_s ? mmc2_q : mmc1_q;

mmc_spi sd_card1
(
	.clk(clk),
	.xfer(m_x & (m_s == 1'b0)),
	.cs_n(m_cs),
	.din(m_d),
	.dout(mmc1_q),
	.mounted(mmc1_mounted),
	.readonly(mmc1_readonly),
	.img_size(img_size),
	.sd_lba(mmc1_lba),
	.sd_rd(mmc1_rd),
	.sd_wr(mmc1_wr),
	.sd_ack(mmc1_ack),
	.sd_buff_addr(sd_buff_addr),
	.sd_buff_dout(sd_buff_dout),
	.sd_buff_wr(sd_buff_wr),
	.sd_buff_din(mmc1_buff_din)
);

mmc_spi sd_card2
(
	.clk(clk),
	.xfer(m_x & (m_s == 1'b1)),
	.cs_n(m_cs),
	.din(m_d),
	.dout(mmc2_q),
	.mounted(mmc2_mounted),
	.readonly(mmc2_readonly),
	.img_size(img_size),
	.sd_lba(mmc2_lba),
	.sd_rd(mmc2_rd),
	.sd_wr(mmc2_wr),
	.sd_ack(mmc2_ack),
	.sd_buff_addr(sd_buff_addr),
	.sd_buff_dout(sd_buff_dout),
	.sd_buff_wr(sd_buff_wr),
	.sd_buff_din(mmc2_buff_din)
);

//----------------------------------------------------------------------------
// Cassette (.CAS image in SDRAM at 4 MB)
//----------------------------------------------------------------------------
wire        sdr_ready, sdr_busy, sdr_ready_b;
reg   [1:0] b_own = 0;            // whose port B access is in progress: cassette, save engine, flash 1, flash 2
wire        sav_have;
wire        cas_dl = cart_dl & (cart_dl_slot == 2'd2);
wire        cas_rd_req;
wire [20:0] cas_rd_addr;

cas_player #(.CLK_HZ(CLK_HZ)) cas
(
	.clk(clk),
	.dl(cas_dl),
	.dl_wr(cart_dl_wr),
	.dl_addr(cart_dl_addr[20:0]),
	.rewind(cas_rewind),
	.motor(~cas_motor_n),
	.rd_req(cas_rd_req),
	.rd_addr(cas_rd_addr),
	.rd_ready(sdr_ready_b & (b_own == 2'd0)),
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
// Port B: cassette image download and playback, the save engine, program
// and erase of the cartridges' flash chips (the CPU keeps running).
// Its requests wait for a moment when port A cannot be needed for at least
// 10 clocks: a memory cycle that started without a cartridge read, or just
// after a cartridge read was served.
//----------------------------------------------------------------------------
wire       cart_rd = mem_rd_s & ((sel_cart1 & c1_rom_rd) | (sel_cart2 & c2_rom_rd));
wire       sysrom_rd = mem_rd_s & sel_sysrom;
wire       a_rd    = cart_rd | sysrom_rd;                 // a CPU read on port A
wire       cart_wr = mem_wr_s & ((sel_cart1 & c1_ram_wr) | (sel_cart2 & c2_ram_wr));

wire       b_safe = reset | (mem_rd_s & ~a_rd) | (mem_wr_s & ~cart_wr) | sdr_ready;
reg  [3:0] bp = 0;                                        // requests waiting, by owner; 0 is first
reg        b_busy = 0;
reg [24:0] bq_addr[4];
reg  [7:0] bq_din[4];
reg  [3:0] bq_wr, bq_w16;
wire [1:0] b_sel  = bp[0] ? 2'd0 : bp[1] ? 2'd1 : bp[2] ? 2'd2 : 2'd3;
wire       b_go   = (bp != 0) & ~b_busy & b_safe;
wire       sv_req, sv_we, sv_flash;
wire [22:0] sv_addr;
wire  [7:0] sv_din;

always @(posedge clk) begin
	if(b_go) begin bp[b_sel] <= 0; b_busy <= 1; b_own <= b_sel; end
	if(sdr_ready_b) b_busy <= 0;
	if(cas_rd_req) begin bp[0] <= 1; bq_wr[0] <= 0; bq_addr[0] <= {4'b0010, cas_rd_addr}; end
	if(cas_dl & cart_dl_wr) begin
		bp[0] <= 1; bq_wr[0] <= 1; bq_addr[0] <= {4'b0010, cart_dl_addr[20:0]}; bq_din[0] <= cart_dl_data;
	end
	bq_w16[1:0] <= 0;
	if(sv_req) begin
		bp[1] <= 1; bq_wr[1] <= sv_we; bq_din[1] <= sv_din;
		bq_addr[1] <= sv_flash ? {sav_slot, ~sav_slot, sv_addr} : {4'b0011, sav_slot, 5'd0, sv_addr[14:0]};
	end
	if(f1_req) begin bp[2] <= 1; bq_wr[2] <= f1_we; bq_w16[2] <= f1_w16; bq_addr[2] <= {2'b01, f1_addr}; bq_din[2] <= f1_din; end
	if(f2_req) begin bp[3] <= 1; bq_wr[3] <= f2_we; bq_w16[3] <= f2_w16; bq_addr[3] <= {2'b10, f2_addr}; bq_din[3] <= f2_din; end
end
assign f1_ready = sdr_ready_b & (b_own == 2'd2);
assign f2_ready = sdr_ready_b & (b_own == 2'd3);

//----------------------------------------------------------------------------
// Cartridge SRAM: in SDRAM at 6 MB (slot 1) and 7 MB (slot 2), at most 32 KB.
// Cartridge images, which are also the cells of flash cartridges: at 8 MB
// (slot 1) and 16 MB (slot 2). Memory mapper of the MegaFlashROM SCC+ SD,
// 512 KB: at 0 (slot 1) and 512 KB (slot 2).
//----------------------------------------------------------------------------
wire c_sram = sel_cart2 ? c2_sram : c1_sram;
wire c_xram = sel_cart2 ? c2_xram : c1_xram;
wire sv_busy;

sram_save sram_save
(
	.clk(clk),
	.hold(f1_busy | f2_busy),
	.dl(cart_dl & ~cas_dl),
	.mounted(sav_mounted),
	.readonly(sav_readonly),
	.img_size(img_size),
	.load_req(sav_load),
	.save_req(sav_save),
	.written(cart_wr & c_sram & (sav_slot ? sel_cart2 : sel_cart1)),
	.blocks(sav_slot ? c2_sblk : c1_sblk),
	.flash(sav_slot ? c2_flash : c1_flash),
	.fl_base(sav_slot ? c2_sbase : c1_sbase),
	.fl_blocks(sav_slot ? c2_fblk : c1_fblk),
	.fl_changed(sav_slot ? f2_chg : f1_chg),
	.fl_addr(sav_slot ? f2_addr : f1_addr),
	.busy_load(sv_busy),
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
	.to_flash(sv_flash),
	.addr(sv_addr),
	.din(sv_din),
	.ready(sdr_ready_b & (b_own == 2'd1)),
	.q(sdr_q)
);
assign sav_avail = sav_have & (((sav_slot ? c2_sblk : c1_sblk) != 0) | (sav_slot ? c2_flash : c1_flash));
assign sav_busy  = sv_busy | f1_busy | f2_busy;

sdram sdram
(
	.clk(clk),
	.init(sdram_init),
	.addr(rom_dl     ? {9'b0_0110_1000, rom_addr} :      // system ROM at 6.5 MB
	      (cart_dl & ~cas_dl) ? {cart_dl_slot[0], ~cart_dl_slot[0], cart_dl_addr} :
	      sel_sysrom ? {9'b0_0110_1000, rom_ax} :
	      c_sram ? {4'b0011, sel_cart2, 5'd0, sel_cart2 ? c2_off[14:0] : c1_off[14:0]} :
	      c_xram ? {5'd0, sel_cart2, sel_cart2 ? c2_off[18:0] : c1_off[18:0]} :
	               {sel_cart2, ~sel_cart2, sel_cart2 ? c2_off : c1_off}),
	.rd(~rom_dl & ~(cart_dl & ~cas_dl) & a_rd),
	.wr(rom_dl ? rom_wr : (cart_dl & ~cas_dl) ? cart_dl_wr : cart_wr),
	.din(rom_dl ? rom_data : (cart_dl & ~cas_dl) ? cart_dl_data : cpu_dout),
	.dout(sdr_q),
	.ready(sdr_ready),
	.busy(sdr_busy),
	.addr_b(bq_addr[b_sel]),
	.rd_b(b_go & ~bq_wr[b_sel]),
	.wr_b(b_go & bq_wr[b_sel]),
	.w16_b(bq_w16[b_sel]),
	.din_b(bq_din[b_sel]),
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

assign cart_dl_wait = cas_dl ? (bp[0] | b_busy) : ((cart_dl | rom_dl) & sdr_busy);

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
		else if(mgr_rom)    cpu_din <= sm_rom_q;   // save manager
		else if(sel_sysrom) cpu_din <= cart_q;
		else if(sel_ram)    cpu_din <= ram_rd;
		else if(sel_cart1 & c1_scc_rd) cpu_din <= c1_scc_q;
		else if(sel_cart2 & c2_scc_rd) cpu_din <= c2_scc_q;
		else if(sel_cart1 & c1_rom_rd) cpu_din <= c1_qx;   // as the cartridge drives it
		else if(sel_cart2 & c2_rom_rd) cpu_din <= c2_qx;
	end
	else if(io_rd) begin
		if(sel_vdp)         cpu_din <= vdp_q;
		else if(sm_oe)      cpu_din <= sm_q;    // save manager (manager mode only)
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
wire        [19:0] psg_mul = 20'(psg_sum) * 20'd41;                        // up to 503,685
wire signed [18:0] psg_mix = $signed({4'd0, psg_mul[19:5]});
wire signed [23:0] scc_mul = (24'(c1_sound) + 24'(c2_sound)) * 24'sd281;
wire signed [19:0] scc_mix = 20'(scc_mul >>> 4);
wire signed [19:0] mix     = psg_mix + (key_click ? 19'sd3969 : 19'sd0) + scc_mix +
                            $signed({1'b0, c1_psg}) + $signed({1'b0, c2_psg});
assign audio = (mix > 20'sd32767) ? 16'h7FFF : (mix < -20'sd32768) ? 16'h8000 : mix[15:0];

endmodule
