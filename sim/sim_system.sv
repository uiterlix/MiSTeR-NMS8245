//============================================================================
//  Simulation-only top level: nms8245_core + A-Z80
//
//  On the FPGA the CPU is T80 (VHDL, see NMS8245.sv). Verilator cannot read
//  VHDL, so the simulation uses A-Z80, a Z80 reconstructed from die analysis,
//  clocked by a real 3.58 MHz clock derived from the core's clock enables.
//============================================================================

module sim_system
(
	input         clk,            // 21.477270 MHz
	input         reset,

	input         rom_wr,
	input  [15:0] rom_addr,
	input   [7:0] rom_data,

	input  [10:0] ps2_key,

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
	output        dbg_wait_n
);

wire        cpu_ce_p, cpu_ce_n;
wire [15:0] cpu_a;
wire  [7:0] cpu_din;
wire        cpu_mreq_n, cpu_iorq_n, cpu_rd_n, cpu_wr_n, cpu_m1_n, cpu_rfsh_n;
wire        cpu_wait_n, cpu_int_n;

// 3.58 MHz CPU clock: rises on the core's rising-phase enable
reg cpu_clk = 0;
always @(posedge clk) begin
	if(cpu_ce_p) cpu_clk <= 1;
	else if(cpu_ce_n) cpu_clk <= 0;
end

wire [7:0] D;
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
	.nHALT(),
	.nBUSACK(),
	.nWAIT(cpu_wait_n),
	.nINT(cpu_int_n),
	.nNMI(1'b1),
	.nRESET(~reset),
	.nBUSRQ(1'b1),
	.CLK(cpu_clk),
	.A(cpu_a),
	.D(D)
);

nms8245_core core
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

	.rom_wr(rom_wr),
	.rom_addr(rom_addr),
	.rom_data(rom_data),

	.ps2_key(ps2_key),
	.joy1_n(6'h3F),
	.joy2_n(6'h3F),
	.cas_in(1'b0),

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
	.fdd_led()
);

assign cpu_clk_o  = cpu_clk;
assign dbg_a      = cpu_a;
assign dbg_d      = D;
assign dbg_m1_n   = cpu_m1_n;
assign dbg_mreq_n = cpu_mreq_n;
assign dbg_iorq_n = cpu_iorq_n;
assign dbg_rd_n   = cpu_rd_n;
assign dbg_wr_n   = cpu_wr_n;
assign dbg_wait_n = cpu_wait_n;

endmodule
