//============================================================================
//  Philips NMS 8245 (MSX2) for MiSTer
//
//  Goal: a faithful replica of one specific machine, verified against
//  openMSX and real hardware measurements. See README.md.
//
//  This program is free software; you can redistribute it and/or modify it
//  under the terms of the GNU General Public License as published by the Free
//  Software Foundation; either version 2 of the License, or (at your option)
//  any later version.
//============================================================================

module emu
(
	//Master input clock
	input         CLK_50M,

	//Async reset from top-level module.
	//Can be used as initial reset.
	input         RESET,

	//Must be passed to hps_io module
	inout  [48:0] HPS_BUS,

	//Base video clock. Usually equals to CLK_SYS.
	output        CLK_VIDEO,

	//Multiple resolutions are supported using different CE_PIXEL rates.
	//Must be based on CLK_VIDEO
	output        CE_PIXEL,

	//Video aspect ratio for HDMI. Most retro systems have ratio 4:3.
	//if VIDEO_ARX[12] or VIDEO_ARY[12] is set then [11:0] contains scaled size instead of aspect ratio.
	output [12:0] VIDEO_ARX,
	output [12:0] VIDEO_ARY,

	output  [7:0] VGA_R,
	output  [7:0] VGA_G,
	output  [7:0] VGA_B,
	output        VGA_HS,
	output        VGA_VS,
	output        VGA_DE,    // = ~(VBlank | HBlank)
	output        VGA_F1,
	output [1:0]  VGA_SL,
	output        VGA_SCALER, // Force VGA scaler
	output        VGA_DISABLE, // analog out is off

	input  [11:0] HDMI_WIDTH,
	input  [11:0] HDMI_HEIGHT,
	output        HDMI_FREEZE,
	output        HDMI_BLACKOUT,
	output        HDMI_BOB_DEINT,

`ifdef MISTER_FB
	// Use framebuffer in DDRAM
	// FB_FORMAT:
	//    [2:0] : 011=8bpp(palette) 100=16bpp 101=24bpp 110=32bpp
	//    [3]   : 0=16bits 565 1=16bits 1555
	//    [4]   : 0=RGB  1=BGR (for 16/24/32 modes)
	//
	// FB_STRIDE either 0 (rounded to 256 bytes) or multiple of pixel size (in bytes)
	output        FB_EN,
	output  [4:0] FB_FORMAT,
	output [11:0] FB_WIDTH,
	output [11:0] FB_HEIGHT,
	output [31:0] FB_BASE,
	output [13:0] FB_STRIDE,
	input         FB_VBL,
	input         FB_LL,
	output        FB_FORCE_BLANK,

`ifdef MISTER_FB_PALETTE
	// Palette control for 8bit modes.
	// Ignored for other video modes.
	output        FB_PAL_CLK,
	output  [7:0] FB_PAL_ADDR,
	output [23:0] FB_PAL_DOUT,
	input  [23:0] FB_PAL_DIN,
	output        FB_PAL_WR,
`endif
`endif

	output        LED_USER,  // 1 - ON, 0 - OFF.

	// b[1]: 0 - LED status is system status OR'd with b[0]
	//       1 - LED status is controled solely by b[0]
	// hint: supply 2'b00 to let the system control the LED.
	output  [1:0] LED_POWER,
	output  [1:0] LED_DISK,

	// I/O board button press simulation (active high)
	// b[1]: user button
	// b[0]: osd button
	output  [1:0] BUTTONS,

	input         CLK_AUDIO, // 24.576 MHz
	output [15:0] AUDIO_L,
	output [15:0] AUDIO_R,
	output        AUDIO_S,   // 1 - signed audio samples, 0 - unsigned
	output  [1:0] AUDIO_MIX, // 0 - no mix, 1 - 25%, 2 - 50%, 3 - 100% (mono)

	//ADC
	inout   [3:0] ADC_BUS,

	//SD-SPI
	output        SD_SCK,
	output        SD_MOSI,
	input         SD_MISO,
	output        SD_CS,
	input         SD_CD,

	//High latency DDR3 RAM interface
	//Use for non-critical time purposes
	output        DDRAM_CLK,
	input         DDRAM_BUSY,
	output  [7:0] DDRAM_BURSTCNT,
	output [28:0] DDRAM_ADDR,
	input  [63:0] DDRAM_DOUT,
	input         DDRAM_DOUT_READY,
	output        DDRAM_RD,
	output [63:0] DDRAM_DIN,
	output  [7:0] DDRAM_BE,
	output        DDRAM_WE,

	//SDRAM interface with lower latency
	output        SDRAM_CLK,
	output        SDRAM_CKE,
	output [12:0] SDRAM_A,
	output  [1:0] SDRAM_BA,
	inout  [15:0] SDRAM_DQ,
	output        SDRAM_DQML,
	output        SDRAM_DQMH,
	output        SDRAM_nCS,
	output        SDRAM_nCAS,
	output        SDRAM_nRAS,
	output        SDRAM_nWE,

`ifdef MISTER_DUAL_SDRAM
	//Secondary SDRAM
	//Set all output SDRAM_* signals to Z ASAP if SDRAM2_EN is 0
	input         SDRAM2_EN,
	output        SDRAM2_CLK,
	output [12:0] SDRAM2_A,
	output  [1:0] SDRAM2_BA,
	inout  [15:0] SDRAM2_DQ,
	output        SDRAM2_nCS,
	output        SDRAM2_nCAS,
	output        SDRAM2_nRAS,
	output        SDRAM2_nWE,
`endif

	input         UART_CTS,
	output        UART_RTS,
	input         UART_RXD,
	output        UART_TXD,
	output        UART_DTR,
	input         UART_DSR,

	// Open-drain User port.
	// 0 - D+/RX
	// 1 - D-/TX
	// 2..6 - USR2..USR6
	// Set USER_OUT to 1 to read from USER_IN.
	input   [6:0] USER_IN,
	output  [6:0] USER_OUT,

	input         OSD_STATUS
);

assign ADC_BUS  = 'Z;
assign USER_OUT = '1;
assign {UART_RTS, UART_TXD, UART_DTR} = 0;
assign {SD_SCK, SD_MOSI, SD_CS} = 'Z;

// DDR3: the four save state slots (rtl/savestate.sv)
assign DDRAM_CLK      = clk_sys;
assign DDRAM_BURSTCNT = 8'd1;
assign DDRAM_BE       = 8'hFF;

wire   cas_active;
assign LED_USER    = ioctl_download | cas_active;
assign LED_DISK    = {1'b0, fdd_led};
assign LED_POWER   = 0;
assign BUTTONS     = 0;
assign VGA_SCALER  = 0;
assign VGA_DISABLE = 0;
assign HDMI_FREEZE = 0;
assign HDMI_BLACKOUT = 0;
assign HDMI_BOB_DEINT = 0;

assign AUDIO_S   = 1;
assign AUDIO_MIX = 0;

//////////////////////////////////////////////////////////////////

`include "build_id.v"
localparam CONF_STR = {
	"MSX-NMS8245;SS3E000000:80000;",
	"F1,ROMBIN,Load System ROM;",
	"S1,DSK,Mount Drive A:;",
	"SC2,VHDIMGDSK,Mount SD Card 1;",
	"SC3,VHDIMGDSK,Mount SD Card 2;",
	"S4,LIBIMG,Mount Save Library;",
	"-;",
	"FS2,ROMMX1MX2,Load Cartridge 1;",
	"O[20:14],Cartridge 1 mapper,Auto,Plain,ASCII 8K,ASCII 16K,Konami,Konami SCC,Generic 8K,Sound Cart SCC+,ASCII8 8K SRAM,ASCII8 2K SRAM,Koei 8K SRAM,Koei 32K SRAM,Wizardry,ASCII16 2K SRAM,ASCII16 8K SRAM,ASCII8 32K SRAM,ASCII8 reversed,Generic 16K,Page 2 (8000),Normal 0000,Normal 4000,Normal 8000,Normal C000,Mirrored 0000,Mirrored 4000,Mirrored 8000,Mirrored C000,MSX-DOS2,MSX-Write,Padial 8K,Padial 16K,R-Type,Cross Blaim,Harry Fox,Super Lode Runner,Super Swangi,Game Master 2,Halnote,RAM File,Majutsushi DAC,Synthesizer DAC,Keyboard Master,PlayBall,Nettou Yakyuu,Namco,Wonder Kid,Dooly,MSXtra,Neo-8,Neo-16,Zemina 25-in-1,Zemina 80-in-1,Zemina 90-in-1,Zemina 126-in-1,Korean 128-in-1,Al-Alamiah 30-in-1,RetroHard 31-in-1,MultiRom,Matra Compilation,Holy Quran,Holy Quran 2,Arc,MegaFlashROM SCC,Manbow 2,Manbow 2 (v2),Hamaraja Night,RBSC 2MB Flash,MegaFlashROM SCC+,Konami Ultimate,Repro Cart V1,Repro Cart V2,Yamanooto,ASCII16-X,Matra INK,ROM Hunter Mk2,MegaFlash SCC+ SD;",
	"FS3,ROMMX1MX2,Load Cartridge 2;",
	"O[31:25],Cartridge 2 mapper,Auto,Plain,ASCII 8K,ASCII 16K,Konami,Konami SCC,Generic 8K,Sound Cart SCC+,ASCII8 8K SRAM,ASCII8 2K SRAM,Koei 8K SRAM,Koei 32K SRAM,Wizardry,ASCII16 2K SRAM,ASCII16 8K SRAM,ASCII8 32K SRAM,ASCII8 reversed,Generic 16K,Page 2 (8000),Normal 0000,Normal 4000,Normal 8000,Normal C000,Mirrored 0000,Mirrored 4000,Mirrored 8000,Mirrored C000,MSX-DOS2,MSX-Write,Padial 8K,Padial 16K,R-Type,Cross Blaim,Harry Fox,Super Lode Runner,Super Swangi,Game Master 2,Halnote,RAM File,Majutsushi DAC,Synthesizer DAC,Keyboard Master,PlayBall,Nettou Yakyuu,Namco,Wonder Kid,Dooly,MSXtra,Neo-8,Neo-16,Zemina 25-in-1,Zemina 80-in-1,Zemina 90-in-1,Zemina 126-in-1,Korean 128-in-1,Al-Alamiah 30-in-1,RetroHard 31-in-1,MultiRom,Matra Compilation,Holy Quran,Holy Quran 2,Arc,MegaFlashROM SCC,Manbow 2,Manbow 2 (v2),Hamaraja Night,RBSC 2MB Flash,MegaFlashROM SCC+,Konami Ultimate,Repro Cart V1,Repro Cart V2,Yamanooto,ASCII16-X,Matra INK,ROM Hunter Mk2,MegaFlash SCC+ SD;",
	"D0R[22],Save SRAM;",
	"D0R[23],Reload SRAM;",
	"D0O[24],Autosave SRAM,On,Off;",
	"-;",
	"F4,CAS,Load Cassette;",
	"TA,Rewind Cassette;",
	"-;",
	"O1,Aspect ratio,Original,Full Screen;",
	"O23,Scandoubler Fx,None,HQ2x,CRT 25%,CRT 50%;",
	"-;",
	"O[33:32],Save state slot,1,2,3,4;",
	"R[34],Save state;",
	"R[35],Restore state;",
	"R[36],Save manager;",
	"-;",
	"OD,Joysticks Swap,No,Yes;",
	"OBC,Mouse,Off,Port 1,Port 2;",
	"-;",
	"R0,Reset;",
	"J,Fire 1,Fire 2;",
	"V,v",`BUILD_DATE
};

////////////////////   CLOCKS   ///////////////////

wire locked;
wire clk_sys;     // 21.328125 MHz master clock: the NMS 8245's crystal (CPU = /6)
wire clk_vid;     // 85.312500 MHz video clock (4x master)

pll pll
(
	.refclk(CLK_50M),
	.rst(0),
	.outclk_0(clk_vid),
	.outclk_1(clk_sys),
	.locked(locked)
);

//////////////////   HPS I/O   ///////////////////

wire [127:0] status;
wire        sav_busy, sav_avail;
wire  [1:0] buttons;
wire        forced_scandoubler;
wire [21:0] gamma_bus;
wire [10:0] ps2_key;
wire [15:0] joy_A, joy_B;
wire [64:0] rtc;
wire [24:0] ps2_mouse;

wire  [4:0] img_mounted;
wire        img_readonly;
wire [63:0] img_size;
wire [31:0] sd_lba[5];
wire  [5:0] sd_blk_cnt[5];
wire  [4:0] sd_rd, sd_wr, sd_ack;
assign sd_blk_cnt[2] = 0;
assign sd_blk_cnt[3] = 0;
assign sd_blk_cnt[4] = 0;
wire [13:0] sd_buff_addr;
wire  [7:0] sd_buff_dout;
wire  [7:0] sd_buff_din[5];
wire        sd_buff_wr;

wire        ioctl_download;
wire [15:0] ioctl_index;
wire        ioctl_wr;
wire [26:0] ioctl_addr;
wire  [7:0] ioctl_dout;
wire        cart_dl_wait;

hps_io #(.CONF_STR(CONF_STR), .VDNUM(5)) hps_io
(
	.clk_sys(clk_sys),
	.HPS_BUS(HPS_BUS),

	.buttons(buttons),
	.status(status),
	.status_menumask({15'd0, ~sav_avail}),
	.forced_scandoubler(forced_scandoubler),
	.gamma_bus(gamma_bus),

	.ps2_key(ps2_key),
	.joystick_0(joy_A),
	.joystick_1(joy_B),
	.RTC(rtc),
	.ps2_mouse(ps2_mouse),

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
	.sd_buff_wr(sd_buff_wr),

	.ioctl_download(ioctl_download),
	.ioctl_index(ioctl_index),
	.ioctl_wr(ioctl_wr),
	.ioctl_addr(ioctl_addr),
	.ioctl_dout(ioctl_dout),
	.ioctl_wait(cart_dl_wait)
);

//////////////////   RESET / ROM LOAD   ///////////////////

// Index 0 = boot.rom (auto-loaded from games/MSX-NMS8245), index 1 = OSD load
wire rom_download = ioctl_download && (ioctl_index[5:0] == 6'd0 || ioctl_index[5:0] == 6'd1);
wire rom_wr       = rom_download && ioctl_wr && (ioctl_addr[26:16] == 0);

reg rom_loaded = 0;
always @(posedge clk_sys) if(rom_download) rom_loaded <= 1;

// Index 2 / 3 = cartridge 1 / 2 (into SDRAM, 8 MB each); the machine is
// held in reset while loading, like switching the power off to insert one.
// Index 4 = cassette (.CAS, into SDRAM): no reset, like inserting a tape.
wire cart_download = ioctl_download && (ioctl_index[5:0] == 6'd2 || ioctl_index[5:0] == 6'd3);
wire cas_download  = ioctl_download && (ioctl_index[5:0] == 6'd4);

wire reset = RESET | status[0] | buttons[1] | ~locked | rom_download | ~rom_loaded | cart_download | sav_busy;

// Cartridge SRAM: Main mounts saves/MSX-NMS8245/<rom>.sav as block
// device 0 after loading a cartridge ("FS"); it belongs to the cartridge
// loaded last. Saved with the OSD entry, or when the OSD opens (Autosave).
reg sav_slot = 0;
always @(posedge clk_sys) if(cart_download) sav_slot <= (ioctl_index[5:0] == 6'd3);

reg  osd_d, save_d, load_d;
always @(posedge clk_sys) begin osd_d <= OSD_STATUS; save_d <= status[22]; load_d <= status[23]; end
wire sav_save = (status[22] & ~save_d) | (~status[24] & OSD_STATUS & ~osd_d);
wire sav_load = status[23] & ~load_d;

//////////////////   MACHINE   ///////////////////

wire        cpu_ce_p, cpu_ce_n;
wire [15:0] cpu_a;
wire  [7:0] cpu_dout, cpu_din;
wire        cpu_mreq_n, cpu_iorq_n, cpu_rd_n, cpu_wr_n, cpu_m1_n, cpu_rfsh_n;
wire        cpu_wait_n, cpu_int_n;

wire        cpu_halt_n, cpu_dirset, cpu_ss_rst;
wire [211:0] cpu_reg, cpu_dir;

T80pa #(.Mode(0), .R800_MULU(0)) cpu
(
	.RESET_n(~(reset | cpu_ss_rst)),
	.R800_mode(1'b0),
	.CLK(clk_sys),
	.CEN_p(cpu_ce_p),
	.CEN_n(cpu_ce_n),
	.WAIT_n(cpu_wait_n),
	.INT_n(cpu_int_n),
	.NMI_n(1'b1),
	.BUSRQ_n(1'b1),
	.M1_n(cpu_m1_n),
	.MREQ_n(cpu_mreq_n),
	.IORQ_n(cpu_iorq_n),
	.RD_n(cpu_rd_n),
	.WR_n(cpu_wr_n),
	.RFSH_n(cpu_rfsh_n),
	.HALT_n(cpu_halt_n),
	.BUSAK_n(),
	.A(cpu_a),
	.DI(cpu_din),
	.DO(cpu_dout),
	.REG(cpu_reg),
	.DIRSet(cpu_dirset),
	.DIR(cpu_dir)
);

// Save states: OSD buttons (MiSTer writes the slots to savestates/MSX-NMS8245)
// and the save manager (a library image mounted as block device 4)
reg  ss_save_d, ss_load_d, ss_mgr_d;
always @(posedge clk_sys) begin ss_save_d <= status[34]; ss_load_d <= status[35]; ss_mgr_d <= status[36]; end
wire ss_save = status[34] & ~ss_save_d;
wire ss_load = status[35] & ~ss_load_d;
wire ss_mgr  = status[36] & ~ss_mgr_d;

// MiSTer joystick bits: 0 right, 1 left, 2 down, 3 up, 4 fire1, 5 fire2
wire [15:0] joy_0 = status[13] ? joy_B : joy_A;
wire [15:0] joy_1 = status[13] ? joy_A : joy_B;
wire  [5:0] joy1_n = ~{joy_0[5], joy_0[4], joy_0[0], joy_0[1], joy_0[2], joy_0[3]};
wire  [5:0] joy2_n = ~{joy_1[5], joy_1[4], joy_1[0], joy_1[1], joy_1[2], joy_1[3]};

wire        ce_pix_sys;
wire  [7:0] r, g, b;
wire        hs, vs, hblank, vblank;
wire        caps_led, fdd_led;

nms8245_core core
(
	.clk(clk_sys),
	.reset(reset),

	.cpu_ce_p(cpu_ce_p),
	.cpu_ce_n(cpu_ce_n),
	.cpu_a(cpu_a),
	.cpu_dout(cpu_dout),
	.cpu_din(cpu_din),
	.cpu_mreq_n(cpu_mreq_n),
	.cpu_iorq_n(cpu_iorq_n),
	.cpu_rd_n(cpu_rd_n),
	.cpu_wr_n(cpu_wr_n),
	.cpu_m1_n(cpu_m1_n),
	.cpu_rfsh_n(cpu_rfsh_n),
	.cpu_wait_n(cpu_wait_n),
	.cpu_int_n(cpu_int_n),

	.rom_dl(rom_download),
	.rom_wr(rom_wr),
	.rom_addr(ioctl_addr[15:0]),
	.rom_data(ioctl_dout),

	.ps2_key(ps2_key),
	.joy1_n(joy1_n),
	.joy2_n(joy2_n),
	.cas_in(1'b0),
	.rtc(rtc),
	.ps2_mouse(ps2_mouse),
	.mouse_port(status[12:11]),

	.img_mounted(img_mounted[1]),        // drive A: block device 1
	.img_readonly(img_readonly),
	.img_size(img_size),
	.sd_lba(sd_lba[1]),
	.sd_blk_cnt(sd_blk_cnt[1]),
	.sd_rd(sd_rd[1]),
	.sd_wr(sd_wr[1]),
	.sd_ack(sd_ack[1]),
	.sd_buff_addr(sd_buff_addr),
	.sd_buff_dout(sd_buff_dout),
	.sd_buff_din(sd_buff_din[1]),
	.sd_buff_wr(sd_buff_wr),

	.sav_slot(sav_slot),                // cartridge save file: block device 0
	.sav_mounted(img_mounted[0]),
	.sav_readonly(img_readonly),
	.sav_load(sav_load),
	.sav_save(sav_save),
	.sav_busy(sav_busy),
	.sav_avail(sav_avail),
	.sav_lba(sd_lba[0]),
	.sav_blk_cnt(sd_blk_cnt[0]),
	.sav_rd(sd_rd[0]),
	.sav_wr(sd_wr[0]),
	.sav_ack(sd_ack[0]),
	.sav_buff_din(sd_buff_din[0]),

	.mmc1_mounted(img_mounted[2]),      // SD card 1: block device 2
	.mmc1_readonly(img_readonly),
	.mmc1_lba(sd_lba[2]),
	.mmc1_rd(sd_rd[2]),
	.mmc1_wr(sd_wr[2]),
	.mmc1_ack(sd_ack[2]),
	.mmc1_buff_din(sd_buff_din[2]),

	.mmc2_mounted(img_mounted[3]),      // SD card 2: block device 3
	.mmc2_readonly(img_readonly),
	.mmc2_lba(sd_lba[3]),
	.mmc2_rd(sd_rd[3]),
	.mmc2_wr(sd_wr[3]),
	.mmc2_ack(sd_ack[3]),
	.mmc2_buff_din(sd_buff_din[3]),

	.ce_pix(ce_pix_sys),
	.vga_r(r),
	.vga_g(g),
	.vga_b(b),
	.vga_hs(hs),
	.vga_vs(vs),
	.vga_hblank(hblank),
	.vga_vblank(vblank),

	.audio(AUDIO_L),

	.caps_led(caps_led),
	.fdd_led(fdd_led),

	.cart_dl(cart_download | cas_download),
	.cart_dl_slot(cas_download ? 2'd2 : {1'b0, ioctl_index[5:0] == 6'd3}),
	.cart_dl_wr(ioctl_wr && ioctl_addr[26:23] == 0 && (~cas_download || ioctl_addr[22:21] == 0)),
	.cart_dl_addr(ioctl_addr[22:0]),
	.cart_dl_data(ioctl_dout),
	.cart_dl_wait(cart_dl_wait),
	.cart1_type(status[20:14]),
	.cart2_type(status[31:25]),
	.cas_rewind(status[10]),
	.cas_active(cas_active),

	.ss_save(ss_save),
	.ss_load(ss_load),
	.ss_slot(status[33:32]),
	.ss_busy(),
	.ss_mgr(ss_mgr),
	.mgr(),
	.lib_mounted(img_mounted[4]),       // save library: block device 4
	.lib_readonly(img_readonly),
	.lib_lba(sd_lba[4]),
	.lib_rd(sd_rd[4]),
	.lib_wr(sd_wr[4]),
	.lib_ack(sd_ack[4]),
	.lib_buff_din(sd_buff_din[4]),
	.cpu_halt_n(cpu_halt_n),
	.cpu_reg(cpu_reg),
	.cpu_dir(cpu_dir),
	.cpu_dirset(cpu_dirset),
	.cpu_ss_rst(cpu_ss_rst),
	.ddr_addr(DDRAM_ADDR),
	.ddr_rd(DDRAM_RD),
	.ddr_we(DDRAM_WE),
	.ddr_din(DDRAM_DIN),
	.ddr_dout(DDRAM_DOUT),
	.ddr_dout_ready(DDRAM_DOUT_READY),
	.ddr_busy(DDRAM_BUSY),
	.sdram_init(~locked),
	.SDRAM_A(SDRAM_A),
	.SDRAM_BA(SDRAM_BA),
	.SDRAM_DQ_I(SDRAM_DQ),
	.SDRAM_DQ_O(sdram_dq_o),
	.SDRAM_DQ_OE(sdram_dq_oe),
	.SDRAM_DQML(SDRAM_DQML),
	.SDRAM_DQMH(SDRAM_DQMH),
	.SDRAM_nCS(SDRAM_nCS),
	.SDRAM_nRAS(SDRAM_nRAS),
	.SDRAM_nCAS(SDRAM_nCAS),
	.SDRAM_nWE(SDRAM_nWE),
	.SDRAM_CKE(SDRAM_CKE)
);

wire [15:0] sdram_dq_o;
wire        sdram_dq_oe;
assign SDRAM_DQ = sdram_dq_oe ? sdram_dq_o : 16'hZZZZ;

// SDRAM clock: the inverted system clock, so the chip samples commands and
// data half a clock after the controller sets them
altddio_out
#(
	.extend_oe_disable("OFF"),
	.intended_device_family("Cyclone V"),
	.invert_output("OFF"),
	.lpm_hint("UNUSED"),
	.lpm_type("altddio_out"),
	.oe_reg("UNREGISTERED"),
	.power_up_high("OFF"),
	.width(1)
)
sdramclk_ddr
(
	.datain_h(1'b0),
	.datain_l(1'b1),
	.outclock(clk_sys),
	.dataout(SDRAM_CLK),
	.aclr(1'b0),
	.aset(1'b0),
	.oe(1'b1),
	.outclocken(1'b1),
	.sclr(1'b0),
	.sset(1'b0)
);

assign AUDIO_R = AUDIO_L;

//////////////////   VIDEO   ///////////////////

// The VDP runs on clk_sys and emits a pixel every 2 clk_sys (10.74 MHz).
// clk_vid is 4x clk_sys from the same PLL, so the pixel enable is re-created
// there as one pulse per 8 clk_vid, which the scandoubler needs (CLK_VIDEO >= 4x ce_pix).
reg  [2:0] vdiv;
reg        ce_pix_vid;
always @(posedge clk_vid) begin
	vdiv       <= vdiv + 1'd1;
	ce_pix_vid <= (vdiv == 3'd0);
end

wire scandoubler = forced_scandoubler || status[3:2];

assign CLK_VIDEO = clk_vid;
assign VGA_F1    = 0;
assign VGA_SL    = (status[3:2] > 2'd1) ? status[3:2] - 2'd1 : 2'd0;

wire vga_de;
video_mixer #(.LINE_LENGTH(700), .GAMMA(1)) video_mixer
(
	.CLK_VIDEO(CLK_VIDEO),
	.CE_PIXEL(CE_PIXEL),
	.ce_pix(ce_pix_vid),

	.scandoubler(scandoubler),
	.hq2x(status[3:2] == 2'd1),
	.gamma_bus(gamma_bus),

	.R(r),
	.G(g),
	.B(b),
	.HSync(hs),
	.VSync(vs),
	.HBlank(hblank),
	.VBlank(vblank),

	.HDMI_FREEZE(HDMI_FREEZE),
	.freeze_sync(),

	.VGA_R(VGA_R),
	.VGA_G(VGA_G),
	.VGA_B(VGA_B),
	.VGA_VS(VGA_VS),
	.VGA_HS(VGA_HS),
	.VGA_DE(vga_de)
);

video_freak video_freak
(
	.*,
	.VGA_DE_IN(vga_de),
	.ARX(status[1] ? 12'd0 : 12'd4),
	.ARY(status[1] ? 12'd0 : 12'd3),
	.CROP_SIZE(12'd0),
	.CROP_OFF(5'd0),
	.SCALE(3'd0)
);

endmodule
