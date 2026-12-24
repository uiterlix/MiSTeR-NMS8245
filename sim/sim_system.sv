//============================================================================
//  Simulation-only top level: nms8245_core + CPU
//
//  Default: the same T80pa as the FPGA build (NMS8245.sv), converted from
//  VHDL to a Verilog netlist with GHDL (sim/t80/, tools/gen_t80_verilog.sh),
//  clocked by clk_sys with the core's clock enables, exactly as on the FPGA.
//
//  With +define+SIM_AZ80: A-Z80, a Z80 reconstructed from die analysis,
//  clocked by a real 3.58 MHz clock derived from the clock enables. Useful
//  as a second opinion on CPU behaviour.
//============================================================================

module sim_system #(parameter int CLK_HZ = 21328125)
(
	input         clk,            // master clock (CLK_HZ)
	input         reset,

	input         rom_dl,
	input         rom_wr,
	input  [15:0] rom_addr,
	input   [7:0] rom_data,

	input  [10:0] ps2_key,
	input  [64:0] rtc,
	input  [24:0] ps2_mouse,
	input   [1:0] mouse_port,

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
	output        fdd_led,

	input         cart_dl,
	input   [1:0] cart_dl_slot,
	input         cas_rewind,
	output        cas_active,
	input         cart_dl_wr,
	input  [22:0] cart_dl_addr,
	input   [7:0] cart_dl_data,
	output        cart_dl_wait,
	input   [6:0] cart1_type,
	input   [6:0] cart2_type,
	input         sav_slot,
	input         sav_mounted,
	input         sav_readonly,
	input         sav_load,
	input         sav_save,
	output        sav_busy,
	output        sav_avail,
	output [31:0] sav_lba,
	output  [5:0] sav_blk_cnt,
	output        sav_rd,
	output        sav_wr,
	input         sav_ack,
	output  [7:0] sav_buff_din,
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
	input         ss_save,
	input         ss_load,
	input   [1:0] ss_slot,
	output        ss_busy,
	input         ss_mgr,
	output        mgr,
	input         lib_mounted,
	input         lib_readonly,
	output [31:0] lib_lba,
	output        lib_rd,
	output        lib_wr,
	input         lib_ack,
	output  [7:0] lib_buff_din,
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
	output        SDRAM_nRAS,
	output        SDRAM_nCAS,
	output        SDRAM_nWE,

	output        ce_pix,
	output  [7:0] r,
	output  [7:0] g,
	output  [7:0] b,
	output        hs,
	output        vs,
	output        hblank,
	output        vblank,
	output [15:0] audio,

	// debug view of the CPU bus
	output        cpu_clk_o,
	output [15:0] dbg_a,
	output  [7:0] dbg_d,
	output        dbg_m1_n,
	output        dbg_mreq_n,
	output        dbg_iorq_n,
	output        dbg_rd_n,
	output        dbg_wr_n,
	output        dbg_wait_n,
	output        dbg_psg_step,     // PSG generator step and channel levels
	output [11:0] dbg_psg_a,
	output [11:0] dbg_psg_b,
	output [11:0] dbg_psg_c,
	output        dbg_psg_wr,       // PSG register write: register, value
	output  [3:0] dbg_psg_reg,
	output  [7:0] dbg_psg_val
);

wire        cpu_ce_p, cpu_ce_n;
wire [15:0] cpu_a;
wire  [7:0] cpu_din;
wire        cpu_mreq_n, cpu_iorq_n, cpu_rd_n, cpu_wr_n, cpu_m1_n, cpu_rfsh_n;
wire        cpu_wait_n, cpu_int_n;
wire        cpu_halt_n, cpu_dirset, cpu_ss_rst;
wire [211:0] cpu_reg, cpu_dir;

// 3.58 MHz CPU clock: rises on the core's rising-phase enable
reg cpu_clk = 0;
always @(posedge clk) begin
	if(cpu_ce_p) cpu_clk <= 1;
	else if(cpu_ce_n) cpu_clk <= 0;
end

wire [7:0] D;

`ifdef SIM_AZ80
wire       cpu_drive = ~cpu_rd_n | (~cpu_m1_n & ~cpu_iorq_n);   // read or interrupt acknowledge
assign D = cpu_drive ? cpu_din : 8'hzz;

z80_top_direct_n cpu
(
	.nM1(cpu_m1_n),
	.nMREQ(cpu_mreq_n),
	.nIORQ(cpu_iorq_n),
	.nRD(cpu_rd_n),
	.nWR(cpu_wr_n),
	.nRFSH(cpu_rfsh_n),
	.nHALT(cpu_halt_n),
	.nBUSACK(),
	.nWAIT(cpu_wait_n),
	.nINT(cpu_int_n),
	.nNMI(1'b1),
	.nRESET(~(reset | cpu_ss_rst)),
	.nBUSRQ(1'b1),
	.CLK(cpu_clk),
	.A(cpu_a),
	.D(D)
);
assign cpu_reg = 0;                // no save states with A-Z80
`else
T80pa cpu
(
	.RESET_n(~(reset | cpu_ss_rst)),
	.R800_mode(1'b0),
	.CLK(clk),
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
	.OUT0(1'b0),
	.A(cpu_a),
	.DI(cpu_din),
	.DO(D),
	.REG(cpu_reg),
	.DIRSet(cpu_dirset),
	.DIR(cpu_dir)
);
`endif

nms8245_core #(.CLK_HZ(CLK_HZ)) core
(
	.clk(clk),
	.reset(reset),

	.cpu_ce_p(cpu_ce_p),
	.cpu_ce_n(cpu_ce_n),
	.cpu_a(cpu_a),
	.cpu_dout(D),
	.cpu_din(cpu_din),
	.cpu_mreq_n(cpu_mreq_n),
	.cpu_iorq_n(cpu_iorq_n),
	.cpu_rd_n(cpu_rd_n),
	.cpu_wr_n(cpu_wr_n),
	.cpu_m1_n(cpu_m1_n),
	.cpu_rfsh_n(cpu_rfsh_n),
	.cpu_wait_n(cpu_wait_n),
	.cpu_int_n(cpu_int_n),

	.rom_dl(rom_dl),
	.rom_wr(rom_wr),
	.rom_addr(rom_addr),
	.rom_data(rom_data),

	.ps2_key(ps2_key),
	.joy1_n(6'h3F),
	.joy2_n(6'h3F),
	.cas_in(1'b0),
	.rtc(rtc),
	.ps2_mouse(ps2_mouse),
	.mouse_port(mouse_port),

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

	.ce_pix(ce_pix),
	.vga_r(r),
	.vga_g(g),
	.vga_b(b),
	.vga_hs(hs),
	.vga_vs(vs),
	.vga_hblank(hblank),
	.vga_vblank(vblank),

	.audio(audio),

	.caps_led(),
	.fdd_led(fdd_led),

	.cart_dl(cart_dl),
	.cart_dl_slot(cart_dl_slot),
	.cart_dl_wr(cart_dl_wr),
	.cart_dl_addr(cart_dl_addr),
	.cart_dl_data(cart_dl_data),
	.cart_dl_wait(cart_dl_wait),
	.cart1_type(cart1_type),
	.cart2_type(cart2_type),
	.sav_slot(sav_slot),
	.sav_mounted(sav_mounted),
	.sav_readonly(sav_readonly),
	.sav_load(sav_load),
	.sav_save(sav_save),
	.sav_busy(sav_busy),
	.sav_avail(sav_avail),
	.sav_lba(sav_lba),
	.sav_blk_cnt(sav_blk_cnt),
	.sav_rd(sav_rd),
	.sav_wr(sav_wr),
	.sav_ack(sav_ack),
	.sav_buff_din(sav_buff_din),
	.mmc1_mounted(mmc1_mounted),
	.mmc1_readonly(mmc1_readonly),
	.mmc1_lba(mmc1_lba),
	.mmc1_rd(mmc1_rd),
	.mmc1_wr(mmc1_wr),
	.mmc1_ack(mmc1_ack),
	.mmc1_buff_din(mmc1_buff_din),
	.mmc2_mounted(mmc2_mounted),
	.mmc2_readonly(mmc2_readonly),
	.mmc2_lba(mmc2_lba),
	.mmc2_rd(mmc2_rd),
	.mmc2_wr(mmc2_wr),
	.mmc2_ack(mmc2_ack),
	.mmc2_buff_din(mmc2_buff_din),
	.cas_rewind(cas_rewind),
	.cas_active(cas_active),
	.ss_save(ss_save),
	.ss_load(ss_load),
	.ss_slot(ss_slot),
	.ss_busy(ss_busy),
	.ss_mgr(ss_mgr),
	.mgr(mgr),
	.lib_mounted(lib_mounted),
	.lib_readonly(lib_readonly),
	.lib_lba(lib_lba),
	.lib_rd(lib_rd),
	.lib_wr(lib_wr),
	.lib_ack(lib_ack),
	.lib_buff_din(lib_buff_din),
	.cpu_halt_n(cpu_halt_n),
	.cpu_reg(cpu_reg),
	.cpu_dir(cpu_dir),
	.cpu_dirset(cpu_dirset),
	.cpu_ss_rst(cpu_ss_rst),
	.ddr_addr(ddr_addr),
	.ddr_rd(ddr_rd),
	.ddr_we(ddr_we),
	.ddr_din(ddr_din),
	.ddr_dout(ddr_dout),
	.ddr_dout_ready(ddr_dout_ready),
	.ddr_busy(ddr_busy),
	.sdram_init(sdram_init),
	.SDRAM_A(SDRAM_A),
	.SDRAM_BA(SDRAM_BA),
	.SDRAM_DQ_I(SDRAM_DQ_I),
	.SDRAM_DQ_O(SDRAM_DQ_O),
	.SDRAM_DQ_OE(SDRAM_DQ_OE),
	.SDRAM_DQML(SDRAM_DQML),
	.SDRAM_DQMH(SDRAM_DQMH),
	.SDRAM_nCS(),
	.SDRAM_nRAS(SDRAM_nRAS),
	.SDRAM_nCAS(SDRAM_nCAS),
	.SDRAM_nWE(SDRAM_nWE),
	.SDRAM_CKE()
);

assign cpu_clk_o  = cpu_clk;
assign dbg_a      = cpu_a;
assign dbg_d      = cpu_rd_n ? D : cpu_din;   // reads: the data going into the CPU
assign dbg_m1_n   = cpu_m1_n;
assign dbg_mreq_n = cpu_mreq_n;
assign dbg_iorq_n = cpu_iorq_n;
assign dbg_rd_n   = cpu_rd_n;
assign dbg_wr_n   = cpu_wr_n;
assign dbg_wait_n = cpu_wait_n;
assign dbg_psg_step = core.engine.psg.step;
assign dbg_psg_a    = core.engine.psg.ch_a;
assign dbg_psg_b    = core.engine.psg.ch_b;
assign dbg_psg_c    = core.engine.psg.ch_c;
assign dbg_psg_wr   = core.engine.psg.wr;
assign dbg_psg_reg  = core.engine.psg.addr;
assign dbg_psg_val  = core.engine.psg.din;

endmodule
