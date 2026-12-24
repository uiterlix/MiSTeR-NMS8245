//============================================================================
//  Boards of the flash cartridges: everything around the flash chip
//
//  After the openMSX classes RomManbow2, MegaFlashRomSCCPlus, ...PlusSD,
//  KonamiUltimateCollection, ReproCartridgeV1/V2, Yamanooto, RomAscii16X and
//  RomMatraInk. This module has the bank, configuration and volume registers
//  and decodes the CPU's accesses; the flash chip (amd_flash), the SCC-I and
//  the PSGs are separate chips, in cart_slot.
//
//  A single write can do several things at once (registers, SCC, flash
//  command); the order in which the registers take effect within it follows
//  openMSX, hence the blocking assignments to the n_* copies. The flash
//  address is always the one before the write.
//
//  MegaFlashROM SCC+ SD: subslots 0 recovery ROM (the first 16 KB of the
//  flash), 1 MegaFlashROM SCC+ (from 64 KB), 2 512 KB memory mapper, 3
//  MegaSD (the last 1 MB, ASCII8; banks 40-7F: SD cards). The SD port returns
//  the byte that was shifted in during the access before: its driver (Nextor,
//  MegaFlashRomSD/mfrsd.asm) reads one extra byte before the card's data
//  response, which by the SD specification follows at once. (openMSX has no
//  such register but delays the card's responses by the same amounts.)
//  The ports of its memory mapper can only be written; the NMS 8245's own
//  mapper answers reads. FFFF only goes to the subslot register.
//============================================================================

module flash_board
(
	input             clk,
	input             reset,
	input       [3:0] board,          // B_* below

	input             sel,
	input      [15:0] a,
	input       [7:0] d,
	input             wr_s,
	input             rd_s,
	input             io_wr_s,

	output reg [22:0] fl_addr,        // flash address of a
	output reg        fl_rd,          // reads of a come from the flash
	output reg        fl_wr,          // this write goes to the flash (with sel & wr_s)
	output reg        reg_rd,         // reads of a give reg_q
	output reg  [7:0] reg_q,

	output reg        scc_rd,         // reads of a come from the SCC
	output reg        scc_wr,         // this write goes to the SCC (with sel & wr_s)
	output      [1:0] scc_mode,       // see scc.sv
	output      [2:0] scc_vol,        // gain in halves (2: normal)
	output            dac_wr,

	output            psg_lat,        // PSG at 10h: register latch / data write
	output            psg_wr,
	output            psg_in,         // port 12h reads the PSG
	output            psg2_lat,       // second PSG (Repro Cartridge V2, A0h)
	output            psg2_wr,
	output      [8:0] psg_gain,       // /128 (164: level of the machine's PSG)
	output      [8:0] psg2_gain,

	// MegaFlashROM SCC+ SD
	output            wp_pin,         // flash Vpp/WP# low
	output            ram,            // a is in the memory mapper, at ram_a
	output     [18:0] ram_a,
	output            sd_x,           // SPI byte (both directions)
	output reg        sd_card,        // SD slot
	output            sd_cs_n,
	output      [7:0] sd_d,
	input       [7:0] sd_q,           // the card's byte, one clock after sd_x

	// Save states: bank, configuration and volume registers
	input             ss_ld,
	input     [325:0] ss_d,
	output    [325:0] ss_q
);

localparam [3:0] B_NONE = 0, B_MFRSCC = 1, B_MANBOW = 2, B_MANBOW2 = 3, B_HAMA = 4, B_RBSC = 5,
                 B_MFRP = 6, B_KUC = 7, B_REPRO1 = 8, B_REPRO2 = 9, B_YAMA = 10, B_A16X = 11,
                 B_MATRA = 12, B_MFRSD = 13;

wire mb_fam = board >= B_MFRSCC && board <= B_RBSC;
wire kuc_fam = board == B_KUC || board == B_REPRO1 || board == B_REPRO2;

//----------------------------------------------------------------------------
// Registers
//----------------------------------------------------------------------------
reg [11:0] bank[4];                // the other boards: one set of bank registers
reg  [7:0] sbank[16];              // MegaFlashROM SCC+: {subslot, page}
reg  [7:0] raw[4];                 // bank values as written (SCC enable)
reg        scc_en;                 // Manbow 2 family
reg  [7:0] sccm;                   // SCC-I mode register (BFFE/BFFF)
reg  [7:0] cfg;                    // MFR SCC+ / KUC mapper register / Yamanooto CFGR / Repro V2 mapper type
reg  [7:0] offs;                   // bank offset
reg  [7:0] subs;                   // MFR SCC+ subslot register
reg        wen;                    // Repro Cartridges: flash writable (7FFF = 50h)
reg  [2:0] mainb;                  // Repro Cartridges: main block
reg  [7:0] vol;                    // Repro Cartridge V2: volumes
reg  [7:0] enar;                   // Yamanooto enable register
reg  [2:0] fpga;                   // Yamanooto: ID read sequence

// Yamanooto: 0000-3FFF and C000-FFFF mirror 8000-BFFF and 4000-7FFF
wire [15:0] am   = (board == B_YAMA && (a[15:14] == 2'b00 || a[15:14] == 2'b11)) ? {~a[15], a[14:0]} : a;
wire        mid  = am[15:14] == 2'b01 || am[15:14] == 2'b10;          // 4000-BFFF
wire  [1:0] pg   = am[14:13] - 2'd2;                                  // 8 KB page in it
wire        w98  = am[15:11] == 5'b10011;                             // 9800-9FFF
wire        wB8  = am[15:11] == 5'b10111;                             // B800-BFFF
wire        bffe = am[15:1] == 15'h5FFF;                              // BFFE/BFFF

//----------------------------------------------------------------------------
// MegaFlashROM SCC+ SD
//----------------------------------------------------------------------------
wire        is_sd = board == B_MFRSD;
reg   [7:0] ccr;                   // config register (7FFC)
reg   [1:0] offh;                  // offset bits 9-8
reg   [7:0] b3[4];                 // subslot 3 (MegaSD) banks
reg   [4:0] mm[4];                 // memory mapper segments
wire        exp    = !ccr[2];
wire        ssr    = is_sd && exp && a == 16'hFFFF;
wire  [1:0] ss     = !exp ? 2'd1 : 2'(subs >> {a[15:14], 1'b0});
wire        s1     = is_sd && ss == 2'd1 && !ssr;
wire        s3     = is_sd && ss == 2'd3 && mid;
wire        sd_hit = s3 && a[15:13] == 3'd2 && b3[0][7:6] == 2'b01;       // 4000-5FFF
assign ram     = is_sd && ss == 2'd2 && !ssr && !ccr[5];
assign ram_a   = {mm[a[15:14]], a[13:0]};
assign wp_pin  = is_sd && ccr[1];
assign sd_x    = sel && sd_hit && (rd_s || (wr_s && a[12:11] != 2'b11));
assign sd_cs_n = a[12];
assign sd_d    = wr_s ? d : 8'hFF;

reg   [7:0] sd_sh, sd_rq;          // shift register, byte given to the CPU
reg         sd_x1;
always @(posedge clk) begin
	sd_x1 <= sd_x;
	if(sd_x)  sd_rq <= sd_sh;
	if(sd_x1) sd_sh <= sd_q;
	if(reset) sd_card <= 0;
	else if(sel && sd_hit && wr_s && a[12:11] == 2'b11) sd_card <= d[0];
end

//----------------------------------------------------------------------------
// Flash address
//----------------------------------------------------------------------------
wire        lin   = cfg[7:6] == 2'b01;                                // MFR SCC+: linear 64 KB mode
wire  [1:0] sub   = !cfg[4] ? 2'd0 : 2'(subs >> {a[15:14], 1'b0});    // and its subslot
wire  [7:0] sb    = sbank[{sub, lin ? a[15:14] : pg}];
wire  [8:0] sbo   = {1'b0, sb} + {1'b0, offs};
wire [12:0] mlow  = {a[11:0], a[12]};                                 // CPU A12 is flash A0
wire [19:0] maddr = (lin ? {sbo[5:0], a[13], mlow} : {sbo[6:0], mlow}) + {sub, 18'd0};
wire [11:0] bk    = bank[pg];
wire  [7:0] kbk   = bk[7:0] + offs;
// MegaFlashROM SCC+ SD, subslot 1: 9-bit banks, 10-bit offset, 64 KB up
wire  [1:0] mpg   = lin ? a[15:14] : pg;
wire  [8:0] mbk   = bank[mpg][8:0];
wire        dsk   = ccr[4] && !mpg[1] && mbk == {8'd0, mpg[0]};           // DSK kernel instead
wire  [9:0] mbo   = dsk ? {9'b111111101, mpg[0]} : {1'b0, mbk} + {offh, offs};
wire [22:0] m1addr = (lin ? {mbo[8:0], a[13:0]} : {mbo, a[12:0]}) + 23'h010000;

always @* begin
	case(board)
		B_MFRP:   fl_addr = {3'd0, maddr};
		B_MFRSD:  fl_addr = (ss == 2'd0) ? {9'd0, a[13:0]} : (ss == 2'd3) ? {3'b111, b3[pg][6:0], a[12:0]} : m1addr;
		B_KUC:    fl_addr = {cfg[7:6], kbk, a[12:0]};
		B_REPRO1: fl_addr = {mainb[1:0], bk[7:0], a[12:0]};
		B_REPRO2: fl_addr = {mainb, bk[6:0], a[12:0]};
		B_YAMA:   fl_addr = {bk[9:0], a[12:0]};
		B_A16X:   fl_addr = {bank[{1'b0, ~a[14]}][8:0], a[13:0]};
		B_MATRA:  fl_addr = {6'd0, wr_s, a};                          // writes at 10000
		default:  fl_addr = {2'd0, bk[7:0], a[12:0]};                 // the chip wraps at its size
	endcase
end

//----------------------------------------------------------------------------
// SCC window. KUC and the Repro Cartridges decode address bit 8 (the SCC
// answers only where it is 0).
//----------------------------------------------------------------------------
function scc_win(input [7:0] m, input [7:0] b2, input [7:0] b3);
	case(board)
		B_MFRP, B_MFRSD:
		         scc_win = m[5] ? (b3[7] && wB8) : (b2[5:0] == 6'h3F && w98);
		B_YAMA:  scc_win = m[5] ? (b3[7] && wB8 && !bffe) : (b2[5:0] == 6'h3F && w98);
		default: scc_win = !m[4] && !a[8] &&
		                   (m[5] ? (b3[7] && wB8) : (b2[5:0] == 6'h3F && w98));
	endcase
endfunction

wire mfr_scc = is_sd ? (s1 && cfg[7:5] == 3'd0) : cfg[7:6] == 2'b00;   // SCC available

assign scc_mode = (mb_fam || board == B_NONE) ? 2'd0 : sccm[5] ? 2'd2 : 2'd1;
assign scc_vol  = (board == B_REPRO2) ? vol[2:0] : 3'd2;

//----------------------------------------------------------------------------
// Reads
//----------------------------------------------------------------------------
wire ya_reg = board == B_YAMA && enar[0] && a[15:2] == 14'h1FFF;      // 7FFC-7FFF, not mirrored
always @* begin
	fl_rd  = mid;
	scc_rd = 0;
	reg_rd = 0;
	reg_q  = 8'hFF;
	case(board)
		B_NONE:   fl_rd = 0;
		B_RBSC:   ;
		B_MFRP: begin
			fl_rd  = lin | mid;
			scc_rd = mfr_scc && scc_win(sccm, raw[2], raw[3]);
			if(cfg[4] && a == 16'hFFFF) begin reg_rd = 1; reg_q = ~subs; end
		end
		B_MFRSD: begin
			fl_rd  = !ssr && (ss == 2'd0 || (ss == 2'd1 && (lin | mid)) || (s3 && !sd_hit));
			scc_rd = mfr_scc && scc_win(sccm, raw[2], raw[3]);
			if(ssr)    begin reg_rd = 1; reg_q = ~subs; end
			if(sd_hit) begin reg_rd = 1; reg_q = sd_rq; end
		end
		B_KUC, B_REPRO1: scc_rd = scc_win(sccm, bank[2][7:0], bank[3][7:0]);
		B_REPRO2: scc_rd = cfg[1:0] == 0 && scc_win(sccm, bank[2][7:0], bank[3][7:0]);
		B_YAMA: begin
			fl_rd  = !cfg[2];
			scc_rd = !cfg[3] && scc_win(sccm, raw[2], raw[3]);
			if(ya_reg) begin
				reg_rd = 1; scc_rd = 0;
				case(a[1:0])
					2'd0:    reg_q = !cfg[6] ? 8'hFF : (fpga == 3'd1) ? 8'h1F : (fpga == 3'd2) ? 8'h23 :
					                 (fpga == 3'd0) ? 8'hFF : 8'h00;
					2'd1:    reg_q = cfg | 8'h80;
					2'd2:    reg_q = offs;
					default: reg_q = enar;
				endcase
			end
		end
		B_A16X, B_MATRA: fl_rd = 1;
		default:  scc_rd = scc_en && w98;                               // Manbow 2 family
	endcase
end

//----------------------------------------------------------------------------
// Writes
//----------------------------------------------------------------------------
// Register values after the configuration part of this write
reg [7:0] n_cfg, n_sccm, n_enar, n_offs, n_ccr;
reg [1:0] n_offh;
reg       n_wen, b_set;
reg [1:0] b_idx;                                                          // bank register to write
reg [9:0] ya_bank;
always @* begin
	n_cfg = cfg; n_sccm = sccm; n_enar = enar; n_offs = offs; n_wen = wen;
	n_ccr = ccr; n_offh = offh;
	fl_wr = 0; scc_wr = 0; b_set = 0; b_idx = pg;
	case(board)
		B_MFRP: begin
			if(!cfg[2] && a[15:1] == 15'h3FFF) n_cfg = d;
			if(n_cfg[7:6] == 2'b00) begin
				if(bffe) n_sccm = d;
				// in a RAM segment of the SCC-I the SCC takes no writes
				scc_wr = scc_win(n_sccm, raw[2], raw[3]) && !n_sccm[4];
			end
			if(!scc_wr) begin
				fl_wr = (n_cfg[7:6] == 2'b01) | mid;
				if(!n_cfg[1] && mid) case(n_cfg[7:5])
					3'b000: b_set = a[12:11] == 2'b10;                           // Konami SCC
					3'b001: b_set = !(n_cfg[3] && a < 16'h6000) &&               // Konami
					                !(a < 16'h5000 || a[15:11] == 5'b01011);
					3'b010, 3'b011: b_set = 1;                                   // 64 KB
					3'b100, 3'b101: begin b_set = a[15:13] == 3'd3; b_idx = a[12:11]; end   // ASCII8
					default: begin                                               // ASCII16
						b_set = a[15:13] == 3'd3 && !a[11]; b_idx = {a[12], 1'b0};
					end
				endcase
			end
		end
		B_MFRSD: begin
			if(s1) begin
				if(!ccr[7] && a == 16'h7FFC) n_ccr = d;
				if(!cfg[2] && a == 16'h7FFF) n_cfg = d;
				if(!cfg[1] && a == 16'h7FFD) n_offs = d;
				if(!cfg[1] && a == 16'h7FFE) n_offh = d[1:0];
				if(n_cfg[7:5] == 3'b000) begin
					if(bffe) n_sccm = d;
					scc_wr = scc_win(n_sccm, raw[2], raw[3]) && !n_sccm[4];
				end
				if(!scc_wr && !n_cfg[1] && mid) case(n_cfg[7:5])
					3'b000: b_set = a[12:11] == 2'b10;
					3'b001: b_set = !(n_cfg[3] && a < 16'h6000) && !(a < 16'h5000 || a[15:11] == 5'b01011);
					3'b010, 3'b011: b_set = 1;
					3'b100, 3'b101: begin b_set = a[15:13] == 3'd3; b_idx = a[12:11]; end
					default: begin b_set = a[15:13] == 3'd3 && !a[11]; b_idx = {a[12], 1'b0}; end
				endcase
			end
			fl_wr = n_ccr[0] && !scc_wr && !ssr &&
			        (ss == 2'd0 || (ss == 2'd1 && (lin | mid)) || (s3 && !sd_hit));
		end
		B_KUC:
			if(mid) begin
				scc_wr = scc_win(sccm, bank[2][7:0], bank[3][7:0]);
				if(!scc_wr) begin
					if(!cfg[2] && a == 16'h7FFF) n_cfg = d;
					if(!cfg[2] && a == 16'h7FFE) n_offs = d;
					if(!n_cfg[1]) begin
						if(!n_cfg[5]) b_set = a[12:11] == 2'b10;
						else b_set = !(n_cfg[3] && a < 16'h6000) && !(a < 16'h5000 || a[15:11] == 5'b01011);
						if(bffe) n_sccm = d;
					end
					fl_wr = n_cfg[4];
				end
			end
		B_REPRO1, B_REPRO2:
			if(mid) begin
				scc_wr = (board == B_REPRO1 || cfg[1:0] == 0) && scc_win(sccm, bank[2][7:0], bank[3][7:0]);
				if(!scc_wr) begin
					if(a == 16'h7FFF) n_wen = (d == 8'h50);
					if(board == B_REPRO2 && a == 16'h7FFE) n_cfg = {6'd0, d[1:0]};
					fl_wr = n_wen;
					if(!n_wen) case(board == B_REPRO1 ? 2'd0 : n_cfg[1:0])
						2'd0: begin b_set = a[12:11] == 2'b10; if(bffe) n_sccm = d; end
						2'd1: b_set = !(a < 16'h5000 || a[15:11] == 5'b01011);
						2'd2: begin b_set = a[15:13] == 3'd3; b_idx = a[12:11]; end
						default: begin b_set = a[15:13] == 3'd3 && !a[11]; b_idx = {a[12], 1'b0}; end
					endcase
				end
			end
		B_YAMA: begin
			if(a == 16'h7FFF) n_enar = d;
			else if(enar[0] && a == 16'h7FFE) n_offs = d;
			else if(enar[0] && a == 16'h7FFD) n_cfg = d;
			if(n_enar[4]) fl_wr = !n_cfg[2];
			else if(n_cfg[3]) b_set = !n_cfg[0] && am[15:13] != 3'd2;            // Konami
			else begin
				scc_wr = scc_win(sccm, raw[2], raw[3]);
				b_set  = !n_cfg[0] && am[12:11] == 2'b10;                        // Konami SCC
				if(bffe) n_sccm = d;
			end
		end
		B_A16X:  fl_wr = 1;
		B_MATRA: fl_wr = 1;
		B_NONE:  ;
		default: begin                                                        // Manbow 2 family
			fl_wr  = mid;                       // SCC writes also reach the flash
			scc_wr = scc_en && w98;
			b_set  = mid && a[12:11] == 2'b10;
		end
	endcase
	ya_bank = {2'd0, d} + {n_offs, n_cfg[5:4]};
end
// 16 KB switch of two bank registers (ASCII16 modes)
wire b_two = (board == B_MFRP && n_cfg[7:6] == 2'b11) || (board == B_REPRO2 && n_cfg[1:0] == 2'd3);
wire [1:0] n_sub = !n_cfg[4] ? 2'd0 : 2'(subs >> {a[15:14], 1'b0});
wire mfr_off = board == B_MFRP && n_cfg[7:5] == 3'b000 && d[7] && pg == 0;   // sets the offset instead
wire [7:0] mfr_msk = (n_cfg[7:5] == 3'b000) ? (n_cfg[0] ? 8'h3F : 8'h7F) :
                     (n_cfg[7:5] == 3'b001) ? (n_cfg[0] ? 8'h1F : 8'h7F) : 8'hFF;

always @(posedge clk) begin
	if(reset) begin
		for(int i = 0; i < 4; i++) begin bank[i] <= 12'(i); raw[i] <= 8'(i); end
		for(int i = 0; i < 16; i++) sbank[i] <= {6'd0, 2'(i)};
		scc_en <= 0; sccm <= 0; cfg <= 0; offs <= 0; subs <= 0; wen <= 0; mainb <= 0;
		vol <= 8'b10_000_010; enar <= 0; fpga <= 0;
		ccr <= 8'h03; offh <= 0;
		for(int i = 0; i < 4; i++) begin b3[i] <= (i == 1) ? 8'd1 : 8'd0; mm[i] <= 5'(3 - i); end
	end
	else begin
		if(sel & wr_s) begin
			cfg  <= n_cfg;
			sccm <= n_sccm;
			enar <= n_enar;
			offs <= n_offs;
			wen  <= n_wen;
			ccr  <= n_ccr;
			offh <= n_offh;

			if(b_set) begin
				if(board == B_MFRP) begin
					if(n_cfg[7:6] == 2'b00) raw[pg] <= d;
					if(mfr_off) offs <= {1'b0, d[6:0]};
					else if(b_two) begin
						sbank[{n_sub, b_idx[1], 1'b0}] <= {d[6:0], 1'b0};
						sbank[{n_sub, b_idx[1], 1'b1}] <= {d[6:0], 1'b1};
					end
					else sbank[{n_sub, b_idx}] <= d & mfr_msk;
				end
				else if(board == B_MFRSD) begin
					if(n_cfg[7:5] == 3'b000) raw[pg] <= d;
					if(n_cfg[7:6] == 2'b11) begin
						bank[{b_idx[1], 1'b0}] <= {3'd0, d, 1'b0};
						bank[{b_idx[1], 1'b1}] <= {3'd0, d, 1'b1};
					end
					else bank[b_idx] <= {4'd0, d & ((n_cfg[7:6] == 2'b00 && n_cfg[0]) ? (n_cfg[5] ? 8'h1F : 8'h3F) : 8'hFF)};
				end
				else if(b_two) begin
					bank[{b_idx[1], 1'b0}] <= {4'd0, d[6:0], 1'b0};
					bank[{b_idx[1], 1'b1}] <= {4'd0, d[6:0], 1'b1};
				end
				else if(board == B_YAMA) begin
					bank[pg] <= {2'd0, ya_bank};
					raw[pg]  <= d;
				end
				else bank[b_idx] <= {4'd0, (board == B_REPRO2 && n_cfg[1:0] == 2'd1) ? d & 8'h7F : d};
			end

			if(ssr || (board == B_MFRP && cfg[4] && a == 16'hFFFF)) subs <= d;
			if(s3 && !sd_hit && a[15:13] == 3'd3) b3[a[12:11]] <= d;
			if(mb_fam && board != B_RBSC && a[15:11] == 5'b10010) scc_en <= (d[5:0] == 6'h3F);
			if(board == B_A16X && a[13]) bank[{1'b0, a[12]}] <= {a[11:8], d};

			// Yamanooto: FPGA ID sequence at 7FFC
			if(board == B_YAMA && enar[0] && cfg[6] && a == 16'h7FFC)
				fpga <= (fpga == 3'd0) ? (d == 8'h9F ? 3'd1 : 3'd0) : (fpga == 3'd4) ? 3'd0 : fpga + 3'd1;
		end

		if(io_wr_s) begin
			if(board == B_REPRO1 && a[7:0] == 8'h13) mainb <= {1'b0, d[1:0]};
			if(board == B_REPRO2 && a[7:0] == 8'h33) mainb <= d[2:0];
			if(board == B_REPRO2 && a[7:0] == 8'h31) vol <= d;
			if(is_sd && a[7:2] == 6'b111111) mm[a[1:0]] <= d[4:0];
		end
	end

	if(ss_ld) begin
		for(int i = 0; i < 4; i++) begin
			bank[i] <= ss_d[i*12 +: 12];
			raw[i]  <= ss_d[176 + i*8 +: 8];
			b3[i]   <= ss_d[274 + i*8 +: 8];
			mm[i]   <= ss_d[306 + i*5 +: 5];
		end
		for(int i = 0; i < 16; i++) sbank[i] <= ss_d[48 + i*8 +: 8];
		{offh, ccr, fpga, enar, vol, mainb, wen, subs, offs, cfg, sccm, scc_en} <= ss_d[273:208];
	end
end

genvar gb;
generate
	for(gb = 0; gb < 4; gb++) begin : ss4
		assign ss_q[gb*12 +: 12]    = bank[gb];
		assign ss_q[176 + gb*8 +: 8] = raw[gb];
		assign ss_q[274 + gb*8 +: 8] = b3[gb];
		assign ss_q[306 + gb*5 +: 5] = mm[gb];
	end
	for(gb = 0; gb < 16; gb++) begin : ss16
		assign ss_q[48 + gb*8 +: 8] = sbank[gb];
	end
endgenerate
assign ss_q[273:208] = {offh, ccr, fpga, enar, vol, mainb, wen, subs, offs, cfg, sccm, scc_en};

// 8-bit DAC of the Konami Ultimate Collection (with bank 0 disabled)
assign dac_wr = board == B_KUC && sel && wr_s && mid && !scc_wr && n_cfg[3] && a < 16'h6000 && !a[4];

//----------------------------------------------------------------------------
// PSGs
//----------------------------------------------------------------------------
wire has_psg = board == B_MANBOW2 || board == B_HAMA || board == B_MFRP || board == B_REPRO1 ||
               board == B_REPRO2 || board == B_YAMA || board == B_MFRSD;
wire echo    = (board == B_YAMA && cfg[1]) || (is_sd && ccr[3]);                                // also listens at A0/A1
assign psg_lat  = io_wr_s && has_psg && (a[7:0] == 8'h10 || (echo && a[7:0] == 8'hA0));
assign psg_wr   = io_wr_s && has_psg && (a[7:0] == 8'h11 || (echo && a[7:0] == 8'hA1));
assign psg_in   = (board == B_MANBOW2 || board == B_HAMA) && a[7:0] == 8'h12;
assign psg2_lat = io_wr_s && board == B_REPRO2 && a[7:0] == 8'hA0;
assign psg2_wr  = io_wr_s && board == B_REPRO2 && a[7:0] == 8'hA1;

// openMSX software volumes x cartridge volume 9000 (the machine's PSG: 21000)
assign psg_gain  = !has_psg          ? 9'd0   :
                   board == B_HAMA   ? 9'd351 :
                   board == B_YAMA   ? 9'd211 :
                   board == B_REPRO2 ? {7'd0, vol[7:6]} * 9'd35 : 9'd164;
assign psg2_gain = (board == B_REPRO2) ? {6'd0, vol[5:3]} * 9'd35 : 9'd0;

endmodule
