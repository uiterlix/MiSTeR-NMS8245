//============================================================================
//  Cartridge slot: ROM mappers, the Konami SCC, the Konami Sound Cartridge
//
//  The ROM image lives in SDRAM (at most 2 MB per slot); this module maps CPU
//  addresses of its slot to an offset in the image. Mapper behaviour follows
//  openMSX (RomPlain, RomPageNN, RomAscii8kB, RomAscii16kB, RomKonami,
//  RomKonamiSCC, RomGeneric8kB): eight 8 KB banks, bank numbers wrap at the
//  ROM size like Rom8kBBlocks::setRom (Konami: mask 31), bytes past the end
//  of the image (padding to 8/16 KB) read FF, unmapped banks read FF.
//
//  Type: chosen in the OSD, or guessed while the image is downloaded like
//  openMSX RomFactory guessRomType (without its software database):
//  - smaller than 64 KB: "AB" header with BASIC text in page 2 and at most
//    16 KB: page 2 only; otherwise plain, mirrored, at the location
//    RomPlain::guessLocation derives from the header's routine pointers
//  - 64 KB without header: plain
//  - otherwise count "LD (nnnn),A" to mapper registers and take the mapper
//    with the most hits (ASCII8 one less; ties go to the later of ASCII8,
//    ASCII16, generic 8 KB, Konami, Konami SCC)
//
//  Sound Cartridge (SCC-I / "SCC+", openMSX MSXSCCPlusCart, subtype
//  "expanded": 128 KB RAM, used by Snatcher and SD Snatcher): chosen in the
//  OSD, needs no image. Four 8 KB banks (registers 5000/7000/9000/B000,
//  value & 0F), mode register at BFFE/BFFF (bit 5: SCC+ mode, bit 4: all
//  banks RAM, bits 0/1/2: bank 0/1/2 RAM, bank 2 only in SCC+ mode). The SCC
//  is at 9800-9FFF when bank register 3 & 3F = 3F (SCC mode), the SCC+ at
//  B800-BFFF when bank register 4 bit 7 is set (SCC+ mode). Banks in RAM
//  mode take writes; others take bank register and SCC writes. The RAM is
//  in SDRAM (rom_off, ram_wr) and is not cleared at power-up.
//
//  Battery-backed SRAM (openMSX RomAscii8_8, RomAscii16_2; chosen in the
//  OSD, openMSX finds them in its software database):
//  - ASCII8 with 8 KB / 2 KB SRAM, Koei 8 KB / 32 KB, Wizardry: a bank
//    value with the SRAM bit set (Wizardry 80h, the others the number of
//    8 KB ROM blocks) maps SRAM block value & (blocks - 1) into the page.
//    It reads in every page; it takes writes in 8000-BFFF (Koei also
//    4000-5FFF).
//  - ASCII16 with 2 KB / 8 KB SRAM: bank value 10h maps the SRAM, mirrored,
//    into the 16 KB page; writes only in 8000-BFFF.
//  The SRAM is in SDRAM too (sram = 1: rom_off is the SRAM offset); the
//  top level loads and saves it as a MiSTer .sav file (sram_blocks).
//============================================================================

module cart_slot
(
	input             clk,
	input             reset,          // also held during the download
	input             ce_3m58,

	// image download
	input             dl,
	input             dl_wr,
	input      [20:0] dl_addr,
	input       [7:0] dl_data,
	input       [3:0] force_type,     // 0 auto, 1 plain, 2 ASCII8, 3 ASCII16, 4 Konami, 5 Konami SCC,
	                                  // 6 generic 8 KB, 7 Sound Cartridge, 8 ASCII8 8 KB SRAM,
	                                  // 9 ASCII8 2 KB SRAM, 10 Koei 8 KB, 11 Koei 32 KB, 12 Wizardry,
	                                  // 13 ASCII16 2 KB SRAM, 14 ASCII16 8 KB SRAM

	// CPU, slot selected
	input             sel,
	input      [15:0] a,
	input       [7:0] d,
	input             wr_s,           // first clock of a memory write
	input             rd_s,           // first clock of a memory read

	output            rom_rd,         // the address reads the image (or the Sound Cartridge RAM)
	output            ram_wr,         // the write goes to the Sound Cartridge RAM or the SRAM at rom_off
	output     [20:0] rom_off,
	output            sram,           // rom_rd / ram_wr are for the SRAM (rom_off[14:0])
	output reg  [6:0] sram_blocks,    // SRAM size in 512-byte blocks (0: none)
	output            scc_rd,         // the address reads the SCC
	output      [7:0] scc_q,
	output signed [10:0] sound,
	output reg  [3:0] mtype           // T_* below
);

localparam [3:0] T_NONE = 0, T_PLAIN = 1, T_PAGE2 = 2, T_ASCII8 = 3, T_ASCII16 = 4,
                 T_KONAMI = 5, T_SCC = 6, T_GEN8 = 7, T_SCCP = 8,
                 T_A8S8 = 9, T_A8S2 = 10, T_KOEI8 = 11, T_KOEI32 = 12, T_WIZ = 13,
                 T_A16S2 = 14, T_A16S8 = 15;

//----------------------------------------------------------------------------
// Download: size, header bytes, mapper register write counts
//----------------------------------------------------------------------------
reg [21:0] size = 0;
reg  [7:0] h0[10];                // bytes 0000-0009
reg  [7:0] h1[10];                // bytes 4000-4009
reg  [7:0] b8k, b16k;             // bytes at init & 1FFF and init & 3FFF
reg  [7:0] p1, p2;                // the two bytes before the current one
reg  [7:0] p3;
reg [15:0] n_scc, n_kon, n_a8, n_a16;
reg [15:0] n_a8w;          // writes anywhere in 6800-6FFF / 7800-7FFF (fallback)
reg        dl_d;

initial for(int i = 0; i < 10; i++) begin h0[i] = 0; h1[i] = 0; end

wire [15:0] init_a = {h0[3], h0[2]};
wire [15:0] text_a = {h0[9], h0[8]};

always @(posedge clk) begin
	dl_d <= dl;
	if(dl & ~dl_d) begin
		size <= 0;
		n_scc <= 0; n_kon <= 0; n_a8 <= 0; n_a16 <= 0; n_a8w <= 0;
		for(int i = 0; i < 10; i++) begin h0[i] <= 0; h1[i] <= 0; end
	end
	else if(dl & dl_wr) begin
		size <= {1'b0, dl_addr} + 22'd1;
		if(dl_addr < 21'd10) h0[dl_addr[3:0]] <= dl_data;
		if(dl_addr >= 21'h4000 && dl_addr < 21'h400A) h1[4'(dl_addr - 21'h4000)] <= dl_data;
		if(dl_addr[20:13] == 0 && dl_addr[12:0] == init_a[12:0]) b8k  <= dl_data;
		if(dl_addr[20:14] == 0 && dl_addr[13:0] == init_a[13:0]) b16k <= dl_data;
		// the triple ending at the previous byte (openMSX: i < size - 3)
		if(dl_addr >= 21'd3 && p3 == 8'h32) begin
			case({p1, p2})
				16'h5000, 16'h9000, 16'hB000: n_scc <= n_scc + 16'd1;
				16'h4000, 16'h8000, 16'hA000: n_kon <= n_kon + 16'd1;
				16'h6800, 16'h7800:           n_a8  <= n_a8  + 16'd1;
				16'h6000: begin n_kon <= n_kon + 16'd1; n_a8 <= n_a8 + 16'd1; n_a16 <= n_a16 + 16'd1; end
				16'h7000: begin n_scc <= n_scc + 16'd1; n_a8 <= n_a8 + 16'd1; n_a16 <= n_a16 + 16'd1; end
				16'h77FF:                     n_a16 <= n_a16 + 16'd1;
				default: ;
			endcase
			// only ASCII8 has registers in 6800-6FFF and 7800-7FFF
			if((p1[7:3] == 5'b01101 || p1[7:3] == 5'b01111) && !(p1[2:0] == 3'd0 && p2 == 8'h00))
				n_a8w <= n_a8w + 16'd1;   // the exact 6800/7800 are counted above
		end
		p3 <= p2; p2 <= p1; p1 <= dl_data;
	end
end

//----------------------------------------------------------------------------
// Type and plain ROM location
//----------------------------------------------------------------------------
wire        ab0 = h0[0] == 8'h41 && h0[1] == 8'h42;
wire        ab1 = h1[0] == 8'h41 && h1[1] == 8'h42 && size >= 22'h4010;

reg  [3:0] guess;
reg [15:0] g, best;
reg  [7:0] c9;
always @* begin
	g = 0; best = 0;
	c9 = (size <= 22'h2000) ? b8k : b16k;
	if((size <= 22'h2000 ? init_a[12:0] : {1'b0, init_a[13:0]}) < 13'd10) c9 = h0[init_a[3:0]];
	if(size == 0) guess = T_NONE;
	else if(size < 22'h10000) begin
		if(size <= 22'h4000 && ab0 && text_a[15:14] == 2'b10 &&
		   (init_a == 0 || (init_a[15:14] == 2'b10 && c9 == 8'hC9)))
			guess = T_PAGE2;
		else
			guess = T_PLAIN;
	end
	else if(size == 22'h10000 && !ab0) guess = T_PLAIN;
	else begin
		guess = T_GEN8; best = 0;
		// Not in openMSX's guess (it knows such dumps from its database): if
		// none of the exact register addresses is written, writes elsewhere
		// in the ASCII8-only register windows mean ASCII8 (the ASCII8 dump of
		// Nemesis writes 68FF, 70FF, 78FF)
		if(n_a8w != 0) guess = T_ASCII8;
		g = (n_a8 != 0) ? n_a8 - 16'd1 : 16'd0;
		if(g != 0 && g >= best) begin guess = T_ASCII8;  best = g; end
		if(n_a16 != 0 && n_a16 >= best) begin guess = T_ASCII16; best = n_a16; end
		if(n_kon != 0 && n_kon >= best) begin guess = T_KONAMI;  best = n_kon; end
		if(n_scc != 0 && n_scc >= best) begin guess = T_SCC;     best = n_scc; end
	end
end

always @(posedge clk)
	if(reset) case(force_type)
		4'd0:  mtype <= guess;
		4'd7:  mtype <= T_SCCP;
		4'd1:  mtype <= (size == 0) ? T_NONE : T_PLAIN;
		4'd2:  mtype <= (size == 0) ? T_NONE : T_ASCII8;
		4'd3:  mtype <= (size == 0) ? T_NONE : T_ASCII16;
		4'd4:  mtype <= (size == 0) ? T_NONE : T_KONAMI;
		4'd5:  mtype <= (size == 0) ? T_NONE : T_SCC;
		4'd6:  mtype <= (size == 0) ? T_NONE : T_GEN8;
		default: mtype <= (size == 0) ? T_NONE : 4'(force_type + 4'd1);   // 8-14 -> T_A8S8..T_A16S8
	endcase

always @*
	case(mtype)
		T_A8S2, T_A16S2:          sram_blocks = 7'd4;
		T_A8S8, T_KOEI8, T_WIZ,
		T_A16S8:                  sram_blocks = 7'd16;
		T_KOEI32:                 sram_blocks = 7'd64;
		default:                  sram_blocks = 7'd0;
	endcase

wire a8f  = mtype == T_ASCII8 || mtype == T_A8S8 || mtype == T_A8S2 ||
            mtype == T_KOEI8 || mtype == T_KOEI32 || mtype == T_WIZ;      // ASCII8 family
wire a16f = mtype == T_ASCII16 || mtype == T_A16S2 || mtype == T_A16S8;  // ASCII16 family

// RomPlain::guessLocation: count routine pointers per page
reg [2:0] pg0, pg1, pg2;
reg [1:0] first16;                 // ROM start / 16 KB
reg [15:0] ptr;
always @* begin
	pg0 = 0; pg1 = 0; pg2 = 0;
	for(int i = 0; i < 4; i++) begin
		ptr = {h0[3 + 2 * i], h0[2 + 2 * i]};
		if(ab0 && ptr != 0) case(ptr[15:14])
			2'd0: pg0 = pg0 + 3'd1;
			2'd1: pg1 = pg1 + 3'd1;
			2'd2: pg2 = pg2 + 3'd1;
			default: ;
		endcase
		ptr = {h1[3 + 2 * i], h1[2 + 2 * i]};
		if(ab1 && ptr != 0) case(ptr[15:14])
			2'd1: pg0 = pg0 + 3'd1;     // relative to the second 16 KB
			2'd2: pg1 = pg1 + 3'd1;
			2'd3: pg2 = pg2 + 3'd1;
			default: ;
		endcase
	end
	if(pg1 != 0 && pg1 >= pg0 && pg1 >= pg2) first16 = 2'd1;
	else if(pg0 != 0 && pg0 >= pg2)          first16 = 2'd0;
	else if(pg2 != 0)                        first16 = 2'd2;
	else                                     first16 = 2'd0;
end

//----------------------------------------------------------------------------
// Banks
//----------------------------------------------------------------------------
wire [8:0] nr8  = 9'(size[21:13]) + ((size[12:0] != 0) ? 9'd1 : 9'd0);     // 8 KB blocks
wire [7:0] nr16 = 8'(size[21:14]) + ((size[13:0] != 0) ? 8'd1 : 8'd0);     // 16 KB blocks

reg [7:0] bank[8];
reg [7:0] bvalid;
reg       scc_en;

// Rom8kBBlocks::setRom
function [8:0] map8(input [8:0] blk, input [8:0] nr, input [8:0] msk);
	reg [8:0] b;
	begin
		b = (blk < nr) ? blk : (blk & msk);
		map8 = (b < nr) ? {1'b1, b[7:0]} : 9'd0;
	end
endfunction

function [8:0] map16(input [7:0] blk, input [7:0] nr);
	reg [7:0] b;
	begin
		b = (blk < nr) ? blk : (blk & (nr - 8'd1));
		map16 = (b < nr) ? {1'b1, b[6:0], 1'b0} : 9'd0;
	end
endfunction

wire [8:0] msk8 = (mtype == T_KONAMI) ? 9'd31 : nr8 - 9'd1;

reg [8:0] m;
reg [2:0] rp;
always @(posedge clk) begin
	if(reset) begin
		scc_en <= 0;
		for(int p = 0; p < 8; p++) begin
			m = 0;
			case(mtype)
				T_PLAIN: begin
					rp = 3'(p) - {first16, 1'b0};
					if(3'(p) >= {first16, 1'b0} && {6'd0, rp} < nr8) m = map8({6'd0, rp}, nr8, msk8);
					else m = map8({6'd0, rp} & (nr8 - 9'd1), nr8, msk8);
				end
				T_PAGE2:   if(p == 4 || p == 5) m = map8(9'(p - 4), nr8, msk8);
				T_ASCII8, T_A8S8, T_A8S2, T_KOEI8, T_KOEI32, T_WIZ:
				           if(p >= 2 && p <= 5) m = map8(9'd0, nr8, msk8);
				T_ASCII16, T_A16S2, T_A16S8:
				           if(p >= 2 && p <= 5) begin m = map16(8'd0, nr16); m[0] = p[0]; end
				T_KONAMI:  m = map8((p < 2) ? 9'(p) : (p >= 6) ? 9'(p - 4) : 9'(p - 2), nr8, msk8);
				T_SCC:     m = map8((p < 2) ? 9'(p + 2) : (p >= 6) ? 9'(p - 6) : 9'(p - 2), nr8, msk8);
				T_GEN8:    if(p >= 2 && p <= 5) m = map8(9'(p - 2), nr8, msk8);
				default: ;
			endcase
			bvalid[p] <= m[8];
			bank[p]   <= m[7:0];
		end
	end
	else if(sel & wr_s) case(mtype)
		T_ASCII8, T_A8S8, T_A8S2, T_KOEI8, T_KOEI32, T_WIZ:
			if(a[15:13] == 3'd3) begin
				m = map8({1'b0, d}, nr8, msk8);
				{bvalid[{1'b0, a[12:11]} + 3'd2], bank[{1'b0, a[12:11]} + 3'd2]} <= m;
			end
		T_ASCII16, T_A16S2, T_A16S8:
			if((a[15:11] == 5'b01100 || a[15:11] == 5'b01110) && !(mtype != T_ASCII16 && d == 8'h10)) begin
				m = map16(d, nr16);
				{bvalid[{1'b0, a[12], 1'b0} + 3'd2], bank[{1'b0, a[12], 1'b0} + 3'd2]} <= m;
				{bvalid[{1'b0, a[12], 1'b0} + 3'd3], bank[{1'b0, a[12], 1'b0} + 3'd3]} <= {m[8], m[7:1], 1'b1};
			end
		T_KONAMI:
			if(a[15:13] >= 3'd3 && a[15:13] <= 3'd5) begin
				m = map8({1'b0, d}, nr8, msk8);
				{bvalid[a[15:13]], bank[a[15:13]]} <= m;
				case(a[15:13])
					3'd3: {bvalid[1], bank[1]} <= m;
					3'd4: {bvalid[6], bank[6]} <= m;
					3'd5: {bvalid[7], bank[7]} <= m;
					default: ;
				endcase
			end
		T_SCC:
			if(a >= 16'h5000 && a < 16'hC000 && !(scc_en && a[15:11] == 5'b10011)) begin
				if(a[15:11] == 5'b10010) scc_en <= (d[5:0] == 6'h3F);
				if(a[12:11] == 2'b10) begin
					m = map8({1'b0, d}, nr8, msk8);
					{bvalid[a[15:13]], bank[a[15:13]]} <= m;
					case(a[15:13])
						3'd2: {bvalid[6], bank[6]} <= m;
						3'd3: {bvalid[7], bank[7]} <= m;
						3'd4: {bvalid[0], bank[0]} <= m;
						3'd5: {bvalid[1], bank[1]} <= m;
						default: ;
					endcase
				end
			end
		T_GEN8:
			if(a[15:14] == 2'b01 || a[15:14] == 2'b10) begin
				m = map8({1'b0, d}, nr8, msk8);
				{bvalid[a[15:13]], bank[a[15:13]]} <= m;
			end
		default: ;
	endcase
end

//----------------------------------------------------------------------------
// SRAM (RomAscii8_8, RomAscii16_2)
//----------------------------------------------------------------------------
reg  [7:0] s_rd;                   // 8 KB pages that read the SRAM
reg  [1:0] s_blk[8];               // ASCII8: SRAM block per page
wire       s8     = a8f && mtype != T_ASCII8;
wire       s16    = a16f && mtype != T_ASCII16;
wire [7:0] s_en   = (mtype == T_WIZ) ? 8'h80 : nr8[7:0];                // the SRAM bit
wire [7:0] s_wpg  = (mtype == T_KOEI8 || mtype == T_KOEI32) ? 8'h34 : 8'h30;   // pages that take writes
wire [1:0] s_msk  = (mtype == T_KOEI32) ? 2'd3 : 2'd0;
wire [2:0] pg     = a[15:13];

always @(posedge clk) begin
	if(reset) begin
		s_rd <= 0;
		for(int i = 0; i < 8; i++) s_blk[i] <= 0;
	end
	else if(sel & wr_s) begin
		if(s8 && a[15:13] == 3'd3) begin
			s_rd[{1'b0, a[12:11]} + 3'd2]  <= (d & s_en) != 0;
			s_blk[{1'b0, a[12:11]} + 3'd2] <= d[1:0] & s_msk;
		end
		if(s16 && (a[15:11] == 5'b01100 || a[15:11] == 5'b01110))
			{s_rd[{1'b0, a[12], 1'b1} + 3'd2], s_rd[{1'b0, a[12], 1'b0} + 3'd2]} <= {2{d == 8'h10}};
	end
end

wire [14:0] s_mask = (sram_blocks == 7'd4) ? 15'h07FF : (sram_blocks == 7'd16) ? 15'h1FFF : 15'h7FFF;
wire        s_hit  = (s8 | s16) && s_rd[pg];
wire [14:0] s_off  = s16 ? (a[14:0] & s_mask) : ({s_blk[pg], a[12:0]} & {2'b11, s_mask[12:0]});
wire        s_wr   = s_hit && !(s8 && a[15:13] == 3'd3) &&
                     (s16 ? (a[15:14] == 2'b10) : s_wpg[pg]);

//----------------------------------------------------------------------------
// Sound Cartridge: bank registers, mode register
//----------------------------------------------------------------------------
reg  [7:0] sp_bank[4];
reg  [7:0] sp_mode;
wire [1:0] sp_reg  = a[14:13] - 2'd2;                               // 4000-BFFF -> 0-3
wire       sp_in   = a[15:14] == 2'b01 || a[15:14] == 2'b10;
wire [3:0] sp_ram  = sp_mode[4] ? 4'b1111 : {1'b0, sp_mode[5] & sp_mode[2], sp_mode[1], sp_mode[0]};
wire       sp_scc  = !sp_mode[5] && sp_bank[2][5:0] == 6'h3F && a[15:11] == 5'b10011;   // 9800-9FFF
wire       sp_sccp =  sp_mode[5] && sp_bank[3][7]            && a[15:11] == 5'b10111;   // B800-BFFF
wire       sp_mreg = a[15:1] == 15'h5FFF;                                               // BFFE/BFFF

always @(posedge clk) begin
	if(reset) begin
		sp_mode <= 0;
		for(int i = 0; i < 4; i++) sp_bank[i] <= 8'(i);
	end
	else if(mtype == T_SCCP && sel && wr_s && sp_in) begin
		if(sp_mreg) sp_mode <= d;
		else if(!sp_ram[sp_reg] && a[12:11] == 2'b10) sp_bank[sp_reg] <= d;
	end
end

//----------------------------------------------------------------------------
// Reads
//----------------------------------------------------------------------------
wire sccp   = (mtype == T_SCCP);
wire in_scc = sccp ? (sp_scc | sp_sccp) :
              (mtype == T_SCC) && scc_en && a[15:11] == 5'b10011;   // 9800-9FFF

assign sram    = s_hit;
assign rom_off = sccp  ? {4'd0, sp_bank[sp_reg][3:0], a[12:0]} :
                 s_hit ? {6'd0, s_off} : {bank[a[15:13]], a[12:0]};
assign rom_rd  = sccp  ? (sel && !in_scc && sp_in) :
                 s_hit ? sel :
                 sel && !in_scc && bvalid[a[15:13]] && ({1'b0, rom_off} < size);
assign ram_wr  = sccp ? (sel && sp_in && !sp_mreg && sp_ram[sp_reg]) : (sel && s_wr);
assign scc_rd  = sel && in_scc;

scc scc
(
	.clk(clk),
	.reset(reset),
	.ce(ce_3m58),
	.mode(!sccp ? 2'd0 : sp_mode[5] ? 2'd2 : 2'd1),
	.wr(sel & wr_s & in_scc & ~(sccp & (sp_mreg | sp_ram[sp_reg]))),
	.rd(sel & rd_s & in_scc),
	.addr(a[7:0]),
	.din(d),
	.dout(scc_q),
	.sound(sound)
);

endmodule
