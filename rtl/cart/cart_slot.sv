//============================================================================
//  Cartridge slot: the board of a ROM cartridge (mapper, SRAM, SCC, DAC)
//
//  The ROM image lives in SDRAM (at most 8 MB per slot); this module maps CPU
//  addresses of its slot to an offset in the image. Every mapper follows the
//  openMSX class of the same name (src/memory/Rom*.cc): eight 8 KB banks,
//  bank numbers wrap at the ROM size like RomBlocks::setRom (Konami: mask
//  31), bytes past the end of the image (padding to 8/16 KB) read FF,
//  unmapped banks read FF.
//
//  Type: chosen in the OSD (force_type, codes T_* below), or guessed while
//  the image is downloaded like openMSX RomFactory guessRomType (without its
//  software database):
//  - smaller than 64 KB: "AB" header with BASIC text in page 2 and at most
//    16 KB: page 2 only; otherwise plain, mirrored, at the location
//    RomPlain::guessLocation derives from the header's routine pointers
//  - 64 KB without header: plain
//  - otherwise count "LD (nnnn),A" to mapper registers and take the mapper
//    with the most hits (ASCII8 one less; ties go to the later of ASCII8,
//    ASCII16, generic 8 KB, Konami, Konami SCC); writes anywhere in the
//    ASCII8-only register windows mean ASCII8 when nothing else is found
//  The other types are only known from openMSX's database there, so here
//  they are chosen in the OSD.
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
//  Battery-backed SRAM (sram = 1: rom_off is the SRAM offset; the top level
//  loads and saves it as a MiSTer .sav file, sram_blocks):
//  - RomAscii8_8: ASCII8 with 8 KB / 2 KB / 32 KB SRAM, Koei 8 KB / 32 KB,
//    Wizardry: a bank value with the SRAM bit set (Wizardry 80h, the others
//    the number of 8 KB ROM blocks) maps SRAM block value & (blocks - 1)
//    into the page. It reads in every page; it takes writes in 8000-BFFF
//    (Koei also 4000-5FFF).
//  - RomAscii16_2: ASCII16 with 2 KB / 8 KB SRAM: bank value 10h maps the
//    SRAM, mirrored, into the 16 KB page; writes only in 8000-BFFF.
//  - RomGameMaster2: 8 KB SRAM in 4 KB halves, writes in B000-BFFF
//  - RomHalnote: 16 KB SRAM at 0000-3FFF
//  - RomRamFile: 16 KB SRAM at 8000-BFFF, writable after an unlock sequence
//    of opcodes
//
//  Flash cartridges: the board is flash_board.sv, the chip amd_flash.sv; the
//  image in SDRAM is the content of the chip. ROM Hunter Mk2 (RAM) is here.
//
//  Cartridges with more than a mapper: I/O ports (io_*: Zemina 90-in-1 77h,
//  RetroHard 31-in-1 94h, Al-Alamiah 30-in-1 00-07h, Arc 7Fh, Keyboard
//  Master 00h/20h), a write to 0000 in any slot (Super Lode Runner), opcode
//  fetches (m1: Holy Quran 2, RAM File), a data transform (Dooly, Holy Quran
//  2), 2 KB RAM (MSXtra), an 8-bit DAC (Majutsushi, Konami Synthesizer).
//  Not emulated: the speech of Keyboard Master (VLM5030), PlayBall and
//  Nettou Yakyuu (openMSX plays recorded samples from separate files); their
//  ROM mapping works, the games run silently.
//============================================================================

module cart_slot #(parameter CLK_HZ = 21328125)
(
	input             clk,
	input             reset,          // also held during the download
	input             ce_3m58,

	// image download
	input             dl,
	input             dl_wr,
	input      [22:0] dl_addr,
	input       [7:0] dl_data,
	input       [6:0] force_type,     // 0 auto, else a T_* code

	// CPU, slot selected
	input             sel,
	input      [15:0] a,
	input       [7:0] d,
	input             wr_s,           // first clock of a memory write
	input             rd_s,           // first clock of a memory read
	input             rd_e,           // clock after a memory read ended
	input             m1,             // opcode fetch (level, with rd_s)
	input             is_wr,          // the current memory cycle is a write
	input             gwr0,           // write to 0000 in any slot (first clock)

	// I/O (all cartridges see every I/O cycle)
	input             io_wr_s,        // first clock of an I/O write
	input             io_rd_s,        // first clock of an I/O read
	input             io_rd,          // I/O read (level)
	output            io_oe,          // this cartridge drives the data bus
	output reg  [7:0] io_q,

	// image data read from SDRAM, and as the cartridge drives it
	input       [7:0] rom_q,
	output reg  [7:0] rom_qx,

	output            rom_rd,         // the address reads the image (or the Sound Cartridge RAM)
	output            ram_wr,         // the write goes to the Sound Cartridge RAM or the SRAM at rom_off
	output     [22:0] rom_off,
	output            sram,           // rom_rd / ram_wr are for the SRAM (rom_off[14:0])
	output reg  [6:0] sram_blocks,    // SRAM size in 512-byte blocks (0: none)
	output            scc_rd,         // the address reads data made on the cartridge (SCC, RAM, status)
	output      [7:0] scc_q,
	output signed [13:0] sound,       // SCC and DAC
	output     [17:0] psg_sound,      // PSGs, full scale as the mixer in nms8245_core wants it
	output reg  [6:0] mtype,          // T_* below

	// flash chip: its cells are the image in SDRAM
	output            flash,          // the cartridge has one
	output     [22:0] sav_base,       // the part that is saved
	output     [14:0] sav_blocks,
	output            fl_busy,        // filling the chip past the image: hold the machine in reset
	output            fl_req,
	output            fl_we,
	output            fl_w16,
	output     [22:0] fl_maddr,
	output      [7:0] fl_mdin,
	input             fl_ready,
	input       [7:0] fl_mq,
	output            fl_changed,

	// MegaFlashROM SCC+ SD
	output            xram,           // rom_rd / ram_wr are for its memory mapper (rom_off[18:0])
	output            has_mmc,        // the cartridge has SD slots
	output            mmc_x,          // SPI byte
	output            mmc_sel,        // SD slot
	output            mmc_cs_n,
	output      [7:0] mmc_d,
	input       [7:0] mmc_q,

	// Save states: mapper registers, SCC, flash board, PSGs, type
	input             ss_ld,
	input    [2374:0] ss_d,
	output   [2374:0] ss_q
);

// Types; the codes are the OSD order (0 = auto)
localparam [6:0]
	T_PLAIN   = 1,  T_ASCII8  = 2,  T_ASCII16 = 3,  T_KONAMI  = 4,  T_SCC     = 5,
	T_GEN8    = 6,  T_SCCP    = 7,  T_A8S8    = 8,  T_A8S2    = 9,  T_KOEI8   = 10,
	T_KOEI32  = 11, T_WIZ     = 12, T_A16S2   = 13, T_A16S8   = 14, T_A8S32   = 15,
	T_A8R     = 16, T_GEN16   = 17, T_PAGE2   = 18, T_N0000   = 19, T_N4000   = 20,
	T_N8000   = 21, T_NC000   = 22, T_M0000   = 23, T_M4000   = 24, T_M8000   = 25,
	T_MC000   = 26, T_DOS2    = 27, T_MSXW    = 28, T_PAD8    = 29, T_PAD16   = 30,
	T_RTYPE   = 31, T_CROSSB  = 32, T_HFOX    = 33, T_SLR     = 34, T_SWANGI  = 35,
	T_GM2     = 36, T_HALNOTE = 37, T_RAMFILE = 38, T_MAJU    = 39, T_SYNTH   = 40,
	T_KBDM    = 41, T_PLAYB   = 42, T_NETTOU  = 43, T_NAMCO   = 44, T_WKID    = 45,
	T_DOOLY   = 46, T_MSXTRA  = 47, T_NEO8    = 48, T_NEO16   = 49, T_Z25     = 50,
	T_Z80     = 51, T_Z90     = 52, T_Z126    = 53, T_K128    = 54, T_ALAM    = 55,
	T_RH31    = 56, T_MULTI   = 57, T_MATRA   = 58, T_HQ      = 59, T_HQ2     = 60,
	T_ARC     = 61,
	// flash cartridges (flash_board.sv)
	T_MFRSCC  = 62, T_MANBOW  = 63, T_MANBOW2 = 64, T_HAMA    = 65, T_RBSC    = 66,
	T_MFRP    = 67, T_KUC     = 68, T_REPRO1  = 69, T_REPRO2  = 70, T_YAMA    = 71,
	T_A16X    = 72, T_MATRAI  = 73,
	T_ROMHUN  = 74,
	T_MFRSD   = 75, T_NONE    = 127;

//----------------------------------------------------------------------------
// Download: size, header bytes, mapper register write counts
//----------------------------------------------------------------------------
reg [23:0] size = 0;              // image size (8 MB at most)
reg  [7:0] h0[10];                // bytes 0000-0009
reg  [7:0] h1[10];                // bytes 4000-4009
reg  [7:0] r94;                   // byte 0094 (MSX-DOS2: register range)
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
		r94 <= 0;
	end
	else if(dl & dl_wr) begin
		size <= {1'b0, dl_addr} + 24'd1;
		if(dl_addr < 23'd10) h0[dl_addr[3:0]] <= dl_data;
		if(dl_addr >= 23'h4000 && dl_addr < 23'h400A) h1[4'(dl_addr - 23'h4000)] <= dl_data;
		if(dl_addr == 23'h94) r94 <= dl_data;
		if(dl_addr[22:13] == 0 && dl_addr[12:0] == init_a[12:0]) b8k  <= dl_data;
		if(dl_addr[22:14] == 0 && dl_addr[13:0] == init_a[13:0]) b16k <= dl_data;
		// the triple ending at the previous byte (openMSX: i < size - 3)
		if(dl_addr >= 23'd3 && p3 == 8'h32) begin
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

reg  [6:0] guess;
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

always @(posedge clk) begin
	if(reset) begin
		if(force_type == T_SCCP)       mtype <= T_SCCP;     // needs no image
		else if(size == 0)             mtype <= T_NONE;
		else if(force_type == 7'd0)    mtype <= guess;
		else if(force_type > T_MFRSD) mtype <= T_NONE;
		else                           mtype <= force_type;
	end
	if(ss_ld) mtype <= ss_d[333:327];
end

always @*
	case(mtype)
		T_A8S2, T_A16S2:              sram_blocks = 7'd4;
		T_A8S8, T_KOEI8, T_WIZ,
		T_A16S8, T_GM2:               sram_blocks = 7'd16;
		T_HALNOTE, T_RAMFILE:         sram_blocks = 7'd32;
		T_KOEI32, T_A8S32:            sram_blocks = 7'd64;
		default:                      sram_blocks = 7'd0;
	endcase

wire a8f  = mtype == T_ASCII8 || mtype == T_A8S8 || mtype == T_A8S2 || mtype == T_A8S32 ||
            mtype == T_KOEI8 || mtype == T_KOEI32 || mtype == T_WIZ;     // ASCII8 family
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
// these mappers use at most 2 MB of the image (the flash boards have their own banks)
wire [21:0] msize = (size > 24'h200000) ? 22'h200000 : size[21:0];
wire [8:0] nr8  = 9'(msize[21:13]) + ((msize[12:0] != 0) ? 9'd1 : 9'd0);     // 8 KB blocks
wire [7:0] nr16 = 8'(msize[21:14]) + ((msize[13:0] != 0) ? 8'd1 : 8'd0);     // 16 KB blocks

reg [7:0] bank[8];
reg [7:0] bvalid;
reg       scc_en;

// RomBlocks::setRom (8 KB): {valid, block}
function [8:0] map8(input [15:0] blk, input [8:0] nr, input [8:0] msk);
	reg [15:0] b;
	begin
		b = (blk < {7'd0, nr}) ? blk : (blk & {7'd0, msk});
		map8 = (b < {7'd0, nr}) ? {1'b1, b[7:0]} : 9'd0;
	end
endfunction

// RomBlocks::setRom (16 KB): {valid, first 8 KB block}
function [8:0] map16(input [15:0] blk, input [7:0] nr);
	reg [15:0] b;
	begin
		b = (blk < {8'd0, nr}) ? blk : (blk & {8'd0, nr - 8'd1});
		map16 = (b < {8'd0, nr}) ? {1'b1, b[6:0], 1'b0} : 9'd0;
	end
endfunction

wire [8:0] msk8 = (mtype == T_KONAMI || mtype == T_MAJU) ? 9'd31 : nr8 - 9'd1;

// extra registers of some cartridges
reg  [7:0] matra_off;              // Matra Compilation block offset
reg  [1:0] arc_cnt;                // Arc protection counter
reg        alam_lock;              // Al-Alamiah 30-in-1 mapper locked
reg  [2:0] multi_cnt = 3'd7;       // MultiRom: game, counts resets (power-up: 7 -> 0)
reg  [2:0] dooly_conv;             // Dooly data conversion
reg        hq2_dec;                // Holy Quran 2: decrypting (after the first opcode fetch)
reg  [7:0] rf_shift;               // RAM File: unlock shift register
reg  [3:0] ny_redir;               // Nettou Yakyuu: page redirected to the sample player
reg  [7:0] dac;                    // Majutsushi / Synthesizer DAC
reg [13:0] neo_reg[6];             // Neo-8 / Neo-16 block registers
reg        gm_sen, gm_wofs;        // Game Master 2: SRAM writable, write offset (4 KB half)
reg  [7:0] gm_srd, gm_soff;        // Game Master 2: page reads SRAM, its 4 KB half
reg        hn_sen, hn_suben;       // Halnote: SRAM at 0000-3FFF, sub-mapper at 7000-7FFF
reg  [7:0] hn_sub[2];              // Halnote: 2 KB sub-banks

wire       fb_dac_wr;              // Konami Ultimate Collection: DAC write

reg        reset_d;
always @(posedge clk) reset_d <= reset;

reg [8:0] m;
reg [2:0] rp;
reg [15:0] v16;
reg [7:0] pg8;

// bank setters (RomBlocks::setRom / setUnmapped)
task automatic set8(input [2:0] p, input [15:0] blk);
	reg [8:0] mm;
	begin
		mm = map8(blk, nr8, msk8);
		bvalid[p] <= mm[8];
		bank[p]   <= mm[7:0];
	end
endtask

task automatic unm8(input [2:0] p);
	begin
		bvalid[p] <= 1'b0;
		bank[p]   <= 8'hFF;
	end
endtask

task automatic set16(input [1:0] p, input [15:0] blk);
	reg [8:0] mm;
	begin
		mm = map16(blk, nr16);
		{bvalid[{p, 1'b0}], bank[{p, 1'b0}]} <= mm;
		{bvalid[{p, 1'b1}], bank[{p, 1'b1}]} <= {mm[8], mm[7:1], 1'b1};
	end
endtask

task automatic unm16(input [1:0] p);
	begin
		unm8({p, 1'b0});
		unm8({p, 1'b1});
	end
endtask

// current block of a page, 255 when unmapped (RomBlocks::blockNr)
function [7:0] blk_nr(input [2:0] p);
	blk_nr = bvalid[p] ? bank[p] : 8'hFF;
endfunction

// reset mapping of the plain types: ROM from 8 KB page 'base', mirrored or not
task automatic plain(input [2:0] base, input mir);
	begin
		for(int p = 0; p < 8; p++) begin
			rp = 3'(p) - base;
			if(3'(p) >= base && {6'd0, rp} < nr8) set8(3'(p), {13'd0, rp});
			else if(mir) set8(3'(p), {13'd0, rp} & {7'd0, nr8 - 9'd1});
			else unm8(3'(p));
		end
	end
endtask

wire [2:0] wpg = a[15:13];         // 8 KB page of the address

always @(posedge clk) begin
	if(reset & ~reset_d) multi_cnt <= multi_cnt + 3'd1;
	if(reset) begin
		scc_en <= 0;
		matra_off <= 8'd2; arc_cnt <= 0; alam_lock <= 0; dooly_conv <= 0;
		ny_redir <= 0; dac <= 8'h80;
		gm_sen <= 0; gm_wofs <= 0; gm_srd <= 0; gm_soff <= 0;
		hn_sen <= 0; hn_suben <= 0; hn_sub[0] <= 0; hn_sub[1] <= 0;
		for(int i = 0; i < 6; i++) neo_reg[i] <= 0;
		for(int p = 0; p < 8; p++) unm8(3'(p));
		case(mtype)
			T_PLAIN:   plain({first16, 1'b0}, 1'b1);
			T_N0000:   plain(3'd0, 1'b0);
			T_N4000:   plain(3'd2, 1'b0);
			T_N8000:   plain(3'd4, 1'b0);
			T_NC000:   plain(3'd6, 1'b0);
			T_M0000:   plain(3'd0, 1'b1);
			T_M4000:   plain(3'd2, 1'b1);
			T_M8000:   plain(3'd4, 1'b1);
			T_MC000:   plain(3'd6, 1'b1);
			T_PAGE2:   begin set8(3'd4, 16'd0); set8(3'd5, 16'd1); end
			T_ASCII8, T_A8S8, T_A8S2, T_A8S32, T_KOEI8, T_KOEI32, T_WIZ, T_A8R,
			T_HQ, T_HQ2, T_NETTOU, T_HALNOTE:
			           for(int p = 2; p < 6; p++) set8(3'(p), 16'd0);
			T_ASCII16, T_A16S2, T_A16S8, T_MSXW, T_SWANGI:
			           begin set16(2'd1, 16'd0); set16(2'd2, 16'd0); end
			T_KONAMI, T_MAJU:
			           for(int p = 0; p < 8; p++) set8(3'(p), (p < 2) ? 16'(p) : (p >= 6) ? 16'(p - 4) : 16'(p - 2));
			T_SCC:     for(int p = 0; p < 8; p++) set8(3'(p), (p < 2) ? 16'(p + 2) : (p >= 6) ? 16'(p - 6) : 16'(p - 2));
			T_GEN8, T_Z80, T_K128, T_MATRA, T_GM2, T_DOOLY:
			           for(int p = 2; p < 6; p++) set8(3'(p), 16'(p - 2));
			T_PAD8:    begin set8(3'd0, 16'd0); set8(3'd1, 16'd0); for(int p = 2; p < 6; p++) set8(3'(p), 16'(p - 2)); end
			T_GEN16, T_HFOX, T_Z126, T_SYNTH, T_PLAYB, T_ARC:
			           begin set16(2'd1, 16'd0); set16(2'd2, 16'd1); end
			T_PAD16, T_WKID:
			           begin set16(2'd0, 16'd0); set16(2'd1, 16'd0); set16(2'd2, 16'd2); end
			T_DOS2, T_KBDM:
			           set16(2'd1, 16'd0);
			T_SLR:     set16(2'd2, 16'd0);
			T_RTYPE:   begin set16(2'd1, 16'h17); set16(2'd2, 16'd0); end
			T_CROSSB:  begin set16(2'd0, 16'd1); set16(2'd1, 16'd0); set16(2'd2, 16'd1); set16(2'd3, 16'd1); end
			T_NAMCO:   begin set8(3'd2, 16'd0); set8(3'd3, 16'd0); set8(3'd4, 16'd1); set8(3'd5, 16'd1); end
			T_NEO8:    for(int p = 0; p < 6; p++) set8(3'(p), 16'd0);
			T_NEO16:   for(int p = 0; p < 3; p++) set16(2'(p), 16'd0);
			T_Z25:     begin
			           	set8(3'd0, 16'h3F); set8(3'd1, 16'h3F);
			           	set8(3'd2, 16'h3F); set8(3'd3, 16'h3E); set8(3'd4, 16'h3D); set8(3'd5, 16'h3C);
			           	set8(3'd6, 16'h3F); set8(3'd7, 16'h3E);
			           end
			T_Z90:     for(int p = 2; p < 6; p++) set8(3'(p), 16'(p[0]));                 // OUT 77h,0
			T_ALAM, T_RH31:                                                                // OUT x,0
			           begin
			           	set16(2'd0, (mtype == T_RH31) ? 16'd1 : 16'd0); set16(2'd1, (mtype == T_RH31) ? 16'd0 : 16'd1);
			           	set16(2'd2, (mtype == T_RH31) ? 16'd1 : 16'd0); set16(2'd3, (mtype == T_RH31) ? 16'd0 : 16'd1);
			           end
			T_MULTI:   for(int p = 0; p < 4; p++) set16(2'(p), {11'd0, multi_cnt + ((reset & ~reset_d) ? 3'd1 : 3'd0), 2'(p)});
			T_RAMFILE, T_MSXTRA: ;     // fixed mapping, see the reads
			default: ;
		endcase
	end
	else begin
		//--------------------------------------------------------------------
		// memory writes in the slot
		//--------------------------------------------------------------------
		if(sel & wr_s) case(mtype)
			T_ASCII8, T_A8S8, T_A8S2, T_A8S32, T_KOEI8, T_KOEI32, T_WIZ, T_PAD8:
				if(a[15:13] == 3'd3) set8({1'b0, a[12:11]} + 3'd2, {8'd0, d});
			T_A8R:
				if(a[15:13] == 3'd3) set8(3'd5 - {1'b0, a[12:11]}, {8'd0, d});
			T_NETTOU:
				if(a[15:13] == 3'd3) begin
					ny_redir[a[12:11]] <= d[7];
					if(d[7]) unm8({1'b0, a[12:11]} + 3'd2);
					else     set8({1'b0, a[12:11]} + 3'd2, {8'd0, d});
				end
			T_ASCII16, T_A16S2, T_A16S8, T_PAD16:
				if((a[15:11] == 5'b01100 || a[15:11] == 5'b01110) && !((mtype == T_A16S2 || mtype == T_A16S8) && d == 8'h10))
					set16({1'b0, a[12]} + 2'd1, {8'd0, d});
			T_MSXW:
				if(a[15:11] == 5'b01100 || a[15:11] == 5'b01110 || a == 16'h6FFF || a == 16'h7FFF)
					set16({1'b0, a[12]} + 2'd1, {8'd0, d});
			T_KONAMI, T_MAJU:
				if(mtype == T_MAJU && a[15:12] == 4'h5) dac <= d;
				else if(a[15:13] >= 3'd3 && a[15:13] <= 3'd5) begin
					set8(a[15:13], {8'd0, d});
					case(a[15:13])
						3'd3: set8(3'd1, {8'd0, d});
						3'd4: set8(3'd6, {8'd0, d});
						3'd5: set8(3'd7, {8'd0, d});
						default: ;
					endcase
				end
			T_SCC:
				if(a >= 16'h5000 && a < 16'hC000 && !(scc_en && a[15:11] == 5'b10011)) begin
					if(a[15:11] == 5'b10010) scc_en <= (d[5:0] == 6'h3F);
					if(a[12:11] == 2'b10) begin
						set8(a[15:13], {8'd0, d});
						case(a[15:13])
							3'd2: set8(3'd6, {8'd0, d});
							3'd3: set8(3'd7, {8'd0, d});
							3'd4: set8(3'd0, {8'd0, d});
							3'd5: set8(3'd1, {8'd0, d});
							default: ;
						endcase
					end
				end
			T_GEN8:
				if(a[15:14] == 2'b01 || a[15:14] == 2'b10) set8(a[15:13], {8'd0, d});
			T_GEN16:
				if(a[15:14] == 2'b01 || a[15:14] == 2'b10) set16(a[15:14], {8'd0, d});
			T_DOS2:
				if((r94 == 8'h00 && a == 16'h7FF0) || (r94 == 8'h60 && a[15:12] == 4'h6) ||
				   (r94 == 8'h7F && a == 16'h7FFE))
					set16(2'd1, {8'd0, d});
			T_RTYPE:
				if(a[15:14] == 2'b01) set16(2'd2, {8'd0, d & (d[4] ? 8'h17 : 8'h1F)});
			T_CROSSB:
				case(d[1:0])
					2'd0, 2'd1: begin set16(2'd0, 16'd1); set16(2'd1, 16'd0); set16(2'd2, 16'd1); set16(2'd3, 16'd1); end
					2'd2:       begin unm16(2'd0); set16(2'd1, 16'd0); set16(2'd2, 16'd2); unm16(2'd3); end
					default:    begin unm16(2'd0); set16(2'd1, 16'd0); set16(2'd2, 16'd3); unm16(2'd3); end
				endcase
			T_HFOX:
				if(a[15:12] == 4'h6) set16(2'd1, {14'd0, d[0], 1'b0});
				else if(a[15:12] == 4'h7) set16(2'd2, {14'd0, d[0], 1'b1});
			T_SWANGI:
				if(a == 16'h8000) set16(2'd2, {9'd0, d[7:1]});
			T_WKID:
				if(a[15:14] == 2'b10) set16(2'd2, {8'd0, d});
			T_SYNTH:
				if((a & 16'hC010) == 16'h4000) dac <= d;
			T_NEO8:
				if(a[13:11] >= 3'd2) begin
					v16 = {2'b00, neo_reg[a[13:11] - 3'd2]};
					if(!a[0]) v16[7:0] = d; else v16[13:8] = d[5:0];
					neo_reg[a[13:11] - 3'd2] <= v16[13:0];
					set8(a[13:11] - 3'd2, v16);
				end
			T_NEO16:
				if(a[13:11] >= 3'd2 && !a[11]) begin
					v16 = {2'b00, neo_reg[a[13:12] - 2'd1]};
					if(!a[0]) v16[7:0] = d; else v16[13:8] = d[5:0];
					neo_reg[a[13:12] - 2'd1] <= v16[13:0];
					set16(a[13:12] - 2'd1, v16);
				end
			T_Z25:
				if(a == 16'h0000) begin
					set8(3'd0, 16'h3F); set8(3'd1, 16'h3F);
					set8(3'd2, {8'd0, d});            set8(3'd3, {8'd0, d} - 16'd1);
					set8(3'd4, {8'd0, d} - 16'd2);    set8(3'd5, {8'd0, d} - 16'd3);
					set8(3'd6, {8'd0, d});            set8(3'd7, {8'd0, d} - 16'd1);
				end
			T_Z80:
				if(a[15:2] == 14'h1000) set8(3'd2 + {1'b0, a[1:0]}, {8'd0, d});
			T_Z126:
				if(a == 16'h4000) set16(2'd1, {8'd0, d});
				else if(a == 16'h4001) set16(2'd2, {8'd0, d});
			T_K128:
				if(a == 16'h6000) for(int p = 2; p < 6; p++) set8(3'(p), {8'd0, d ^ 8'(p - 2)});
			T_MATRA:
				if(a == 16'hBA00) begin
					matra_off <= d;
					if(d >= 8'd2) for(int p = 2; p < 6; p++) set8(3'(p), {8'd0, blk_nr(3'(p))} + {8'd0, d} - 16'd2);
				end
				else if(matra_off >= 8'd2 && (a == 16'h5000 || a == 16'h6000 || a == 16'h8000 || a == 16'hA000))
					set8(wpg, {8'd0, d} + {8'd0, matra_off} - 16'd2);
			T_HQ:
				if(a[15:12] == 4'h5) set8({1'b0, a[11:10]} + 3'd2, {8'd0, d});
			T_HQ2:
				if(a[15:12] == 4'h5) set8({1'b0, a[11:10]} + 3'd2, {9'd0, d[6:0]});
			T_DOOLY:
				if(a[15:12] == 4'h8) dooly_conv <= d[2:0];
			T_GM2:
				if(a >= 16'h6000 && a < 16'hB000 && !a[12]) begin
					// a[15:13] = 3, 4 or 5 (6000, 8000, A000)
					if(wpg == 3'd5) gm_sen <= d[4];
					gm_srd[wpg] <= d[4];
					if(d[4]) begin
						gm_soff[wpg] <= d[5];
						gm_wofs      <= d[5];
					end
					else set8(wpg, {12'd0, d[3:0]});
				end
			T_HALNOTE:
				if(a[15:14] == 2'b01 || a[15:14] == 2'b10) begin
					if(a == 16'h77FF) hn_sub[0] <= d;
					else if(a == 16'h7FFF) hn_sub[1] <= d;
					else if(a[12:0] == 13'h0FFF) begin
						set8(wpg, {8'd0, d});
						if(wpg == 3'd2) hn_sen   <= d[7];
						if(wpg == 3'd3) hn_suben <= d[7];
					end
				end
			default: ;
		endcase

		if(fb_dac_wr) dac <= d;             // Konami Ultimate Collection

		// Super Lode Runner: a write to 0000 in any slot
		if(mtype == T_SLR && gwr0) set16(2'd2, {8'd0, d});

		//--------------------------------------------------------------------
		// I/O writes (and reads that act as writes)
		//--------------------------------------------------------------------
		if(io_wr_s && mtype == T_Z90 && a[7:0] == 8'h77) begin
			pg8 = {d[5:0], 1'b0};
			case(d[7:6])
				2'b00, 2'b01: begin set8(3'd2, {8'd0, pg8}); set8(3'd3, {8'd0, pg8} + 16'd1); set8(3'd4, {8'd0, pg8}); set8(3'd5, {8'd0, pg8} + 16'd1); end
				2'b10:        begin set8(3'd2, {8'd0, pg8 & 8'hFD}); set8(3'd3, {8'd0, pg8 & 8'hFD} + 16'd1);
				                    set8(3'd4, {8'd0, pg8 | 8'h02}); set8(3'd5, {8'd0, pg8 | 8'h02} + 16'd1); end
				default:      begin set8(3'd2, {8'd0, pg8}); set8(3'd3, {8'd0, pg8} + 16'd1); set8(3'd4, {8'd0, pg8} + 16'd1); set8(3'd5, {8'd0, pg8}); end
			endcase
		end
		if(io_wr_s && mtype == T_RH31 && a[7:0] == 8'h94) begin
			pg8 = {2'b00, d[4:0], 1'b0};
			set16(2'd0, {8'd0, pg8} + 16'd1); set16(2'd1, {8'd0, pg8});
			set16(2'd2, {8'd0, pg8} + 16'd1); set16(2'd3, {8'd0, pg8});
		end
		if((io_wr_s || io_rd_s) && mtype == T_ALAM && a[7:3] == 5'd0) begin
			// a read writes FF (the cartridge does not look at WR)
			v16 = {8'd0, io_wr_s ? d : 8'hFF};
			if(!alam_lock) begin
				pg8 = {2'b00, v16[4:0], 1'b0};
				set16(2'd0, {8'd0, pg8}); set16(2'd1, {8'd0, pg8} + 16'd1);
				set16(2'd2, {8'd0, pg8}); set16(2'd3, {8'd0, pg8} + 16'd1);
			end
			if(v16[5]) alam_lock <= 1;
		end
		if(io_wr_s && mtype == T_ARC && a[7:0] == 8'h7F && d == 8'h35) arc_cnt <= arc_cnt + 2'd1;
	end

	if(ss_ld) begin
		for(int i = 0; i < 8; i++) bank[i] <= ss_d[i*8 +: 8];
		for(int i = 0; i < 6; i++) neo_reg[i] <= ss_d[102 + i*14 +: 14];
		{bvalid, scc_en, matra_off, arc_cnt, alam_lock, multi_cnt, dooly_conv, ny_redir, dac} <= ss_d[101:64];
		{hn_sub[1], hn_sub[0], hn_suben, hn_sen, gm_soff, gm_srd, gm_wofs, gm_sen} <= ss_d[221:186];
	end
end

//----------------------------------------------------------------------------
// Opcode fetches (Holy Quran 2, RAM File): latched at the start of the read,
// acted on at its end with the data the cartridge gave
//----------------------------------------------------------------------------
reg rd_m1, rd_lo;
always @(posedge clk) begin
	if(sel & rd_s) begin
		rd_m1 <= m1;
		rd_lo <= a[15:14] == 2'b01;      // 4000-7FFF
	end
	if(reset) begin
		rd_m1 <= 0; hq2_dec <= 0; rf_shift <= 0;
	end
	else if(rd_e & rd_m1) begin
		rd_m1 <= 0;
		if(mtype == T_HQ2) hq2_dec <= 1;
		if(mtype == T_RAMFILE && rd_lo) rf_shift <= {rf_shift[6:0], (rom_q & 8'h44) == 8'h44};
	end
	if(ss_ld) {rf_shift, hq2_dec} <= ss_d[230:222];
end

//----------------------------------------------------------------------------
// SRAM (RomAscii8_8, RomAscii16_2, RomGameMaster2, RomHalnote, RomRamFile)
//----------------------------------------------------------------------------
reg  [7:0] s_rd;                   // 8 KB pages that read the SRAM
reg  [1:0] s_blk[8];               // ASCII8: SRAM block per page
wire       s8     = a8f && mtype != T_ASCII8;
wire       s16    = a16f && mtype != T_ASCII16;
wire [7:0] s_en   = (mtype == T_WIZ) ? 8'h80 : nr8[7:0];                // the SRAM bit
wire [7:0] s_wpg  = (mtype == T_KOEI8 || mtype == T_KOEI32) ? 8'h34 : 8'h30;   // pages that take writes
wire [1:0] s_msk  = (mtype == T_KOEI32 || mtype == T_A8S32) ? 2'd3 : 2'd0;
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
	if(ss_ld) begin
		s_rd <= ss_d[238:231];
		for(int i = 0; i < 8; i++) s_blk[i] <= ss_d[239 + i*2 +: 2];
	end
end

wire [14:0] s_mask = (sram_blocks == 7'd4) ? 15'h07FF : (sram_blocks == 7'd16) ? 15'h1FFF : 15'h7FFF;

// Game Master 2: the 4 KB half of the page; writes only in B000-BFFF
wire        gm_hit = mtype == T_GM2 && gm_srd[pg];
wire        gm_w   = gm_sen && a[15:12] == 4'hB;
// Halnote: 16 KB at 0000-3FFF while enabled
wire        hn_hit = mtype == T_HALNOTE && hn_sen && a[15:14] == 2'b00;
// RAM File: 16 KB at 8000-BFFF, writable after the unlock sequence
wire        rf_hit = mtype == T_RAMFILE && a[15:14] == 2'b10;
wire        rf_w   = (rf_shift & 8'h31) == 8'h11;

wire        s_hit  = ((s8 | s16) && s_rd[pg]) || gm_hit || hn_hit || rf_hit;
wire [14:0] s_off  = gm_hit  ? {2'b00, (is_wr ? gm_wofs : gm_soff[pg]), a[11:0]} :
                     (hn_hit | rf_hit) ? {1'b0, a[13:0]} :
                     s16     ? (a[14:0] & s_mask) :
                               ({s_blk[pg], a[12:0]} & {2'b11, s_mask[12:0]});
wire        s_wr   = gm_hit  ? gm_w :
                     hn_hit  ? 1'b1 :
                     rf_hit  ? rf_w :
                     s_hit && !(s8 && a[15:13] == 3'd3) &&
                     (s16 ? (a[15:14] == 2'b10) : s_wpg[pg]);
// Game Master 2 writes B000-BFFF while the SRAM is writable, even when the
// page shows ROM
wire        gm_wo  = mtype == T_GM2 && gm_w && !gm_hit && is_wr;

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
	if(ss_ld) begin
		for(int i = 0; i < 4; i++) sp_bank[i] <= ss_d[255 + i*8 +: 8];
		sp_mode <= ss_d[294:287];
	end
end

//----------------------------------------------------------------------------
// MSXtra: 2 KB RAM at 6000-7FFF (mirrored), initial content A5 5A
//----------------------------------------------------------------------------
reg  [7:0] xt_ram[2048];
reg  [7:0] xt_q;
initial for(int i = 0; i < 2048; i++) xt_ram[i] = i[0] ? 8'h5A : 8'hA5;
wire       xt_ram_sel = mtype == T_MSXTRA && a[15:13] == 3'd3;
always @(posedge clk) begin
	if(sel & wr_s & xt_ram_sel) xt_ram[a[10:0]] <= d;
	xt_q <= xt_ram[a[10:0]];
end

//----------------------------------------------------------------------------
// ROM Hunter Mk2: 8 KB ROM and 256 KB RAM (in SDRAM at 1 MB of the slot's
// space; not saved). Configuration register at 3FFF: bit 1 writes go to RAM
// in 4000-7FFF and the mapper is off, bits 2/0 mapper (00 ASCII16, 01
// ASCII8, 11 Konami), bit 3 RAM write-protected and readable in 4000-7FFF.
//----------------------------------------------------------------------------
wire       is_rh  = mtype == T_ROMHUN;
reg  [4:0] rh_bank[4];
reg  [3:0] rh_cfg;
wire       rh_in  = a[15:14] == 2'b01 || a[15:14] == 2'b10;
wire [1:0] rh_pg  = a[14:13] - 2'd2;
wire       rh_rom = !rh_cfg[3] && a[15:14] == 2'b01;
wire       rh_w   = is_rh && rh_in && !rh_cfg[3] && (a[15] || rh_cfg[1]);
wire [22:0] rh_ram = {5'b00100, rh_bank[rh_pg], a[12:0]};
always @(posedge clk) begin
	if(reset) begin
		rh_cfg <= 0;
		for(int i = 0; i < 4; i++) rh_bank[i] <= 0;
	end
	else if(is_rh & sel & wr_s) begin
		if(a == 16'h3FFF) rh_cfg <= d[3:0];
		else if(rh_in && !rh_cfg[1])
			case({rh_cfg[2], rh_cfg[0]})
				2'b00: if(a[15:13] == 3'd3 && !a[11]) begin
					rh_bank[{a[12], 1'b0}] <= {d[3:0], 1'b0};
					rh_bank[{a[12], 1'b1}] <= {d[3:0], 1'b1};
				end
				2'b01: if(a[15:13] == 3'd3) rh_bank[a[12:11]] <= d[4:0];
				2'b11: if(a[15:13] != 3'd2) rh_bank[rh_pg] <= d[4:0];
				default: ;
			endcase
	end
	if(ss_ld) begin
		for(int i = 0; i < 4; i++) rh_bank[i] <= ss_d[295 + i*5 +: 5];
		rh_cfg <= ss_d[318:315];
	end
end

//----------------------------------------------------------------------------
// Flash cartridges: board logic, flash chip
//----------------------------------------------------------------------------
assign     has_mmc = mtype == T_MFRSD;
assign     flash = (mtype >= T_MFRSCC && mtype <= T_MATRAI) || has_mmc;
wire [3:0] board = has_mmc ? 4'd13 : flash ? 4'(mtype - T_MFRSCC) + 4'd1 : 4'd0;
reg  [2:0] chip;
always @*
	case(mtype)
		T_RBSC:                    chip = 3'd1;   // AM29F016D
		T_MFRP:                    chip = 3'd2;   // M29W800DB
		T_KUC, T_REPRO1, T_REPRO2,
		T_MFRSD:                   chip = 3'd3;   // M29W640GB
		T_YAMA:                    chip = 3'd4;   // S29GL064N90TFI04
		T_A16X:                    chip = 3'd5;   // S29GL064S70TFI040
		default:                   chip = 3'd0;   // AM29F040B
	endcase

// Manbow 2: only the last 64 KB can be written; Hamaraja Night: 128 KB at 256 KB
wire       is_mb    = mtype == T_MANBOW || mtype == T_MANBOW2;
wire       is_hama  = mtype == T_HAMA;
wire [7:0] wp       = is_mb ? 8'h7F : is_hama ? 8'hCF : 8'h00;
assign sav_base   = is_mb ? 23'h070000 : is_hama ? 23'h040000 : 23'd0;
assign sav_blocks = !flash  ? 15'd0   : is_mb ? 15'd128 : is_hama ? 15'd256 :
                    chip == 3'd0 ? 15'd1024 : chip == 3'd1 ? 15'd4096 : chip == 3'd2 ? 15'd2048 : 15'd16384;

wire [22:0] fb_addr, fl_raddr;
wire        fb_fl_rd, fb_fl_wr, fb_reg_rd, fb_scc_rd, fb_scc_wr, fl_array;
wire  [7:0] fb_reg_q, fl_q;
wire  [1:0] fb_scc_mode;
wire  [2:0] fb_scc_vol;
wire        psg_lat, psg_wr, psg_in, psg2_lat, psg2_wr;
wire  [8:0] psg_gain, psg2_gain;
wire        wp_pin, fb_ram;
wire [18:0] fb_ram_a;

flash_board flash_board
(
	.clk(clk), .reset(reset), .board(board),
	.sel(sel), .a(a), .d(d), .wr_s(wr_s), .rd_s(rd_s), .io_wr_s(io_wr_s),
	.fl_addr(fb_addr), .fl_rd(fb_fl_rd), .fl_wr(fb_fl_wr), .reg_rd(fb_reg_rd), .reg_q(fb_reg_q),
	.scc_rd(fb_scc_rd), .scc_wr(fb_scc_wr), .scc_mode(fb_scc_mode), .scc_vol(fb_scc_vol), .dac_wr(fb_dac_wr),
	.psg_lat(psg_lat), .psg_wr(psg_wr), .psg_in(psg_in), .psg2_lat(psg2_lat), .psg2_wr(psg2_wr),
	.psg_gain(psg_gain), .psg2_gain(psg2_gain),
	.wp_pin(wp_pin), .ram(fb_ram), .ram_a(fb_ram_a),
	.sd_x(mmc_x), .sd_card(mmc_sel), .sd_cs_n(mmc_cs_n), .sd_d(mmc_d), .sd_q(mmc_q),
	.ss_ld(ss_ld), .ss_d(ss_d[2092:1767]), .ss_q(ss_q[2092:1767])
);

wire fb_cell = fb_fl_rd & ~fb_reg_rd & ~fb_scc_rd;      // the read goes to the flash chip

amd_flash #(.CLK_HZ(CLK_HZ)) amd_flash
(
	.clk(clk), .reset(reset), .en(flash), .chip(chip), .wp(wp), .wp_pin(wp_pin),
	.addr(fb_addr), .wr(sel & wr_s & fb_fl_wr), .rd(sel & rd_s & fb_cell), .d(d),
	.array(fl_array), .raddr(fl_raddr), .q(fl_q),
	.mem_req(fl_req), .mem_we(fl_we), .mem_w16(fl_w16), .mem_addr(fl_maddr), .mem_din(fl_mdin),
	.mem_ready(fl_ready), .mem_q(fl_mq), .changed(fl_changed),
	.dl(dl), .img_size(size), .init_busy(fl_busy)
);

// what the chip gives is decided at the start of the read
reg  arr_l;
always @(posedge clk) if(rd_s) arr_l <= fl_array;
wire fl_arr = rd_s ? fl_array : arr_l;

//----------------------------------------------------------------------------
// Reads
//----------------------------------------------------------------------------
wire sccp   = (mtype == T_SCCP);
wire in_scc = sccp ? (sp_scc | sp_sccp) :
              (mtype == T_SCC) && scc_en && a[15:11] == 5'b10011;   // 9800-9FFF
wire pb_st  = mtype == T_PLAYB && a == 16'hBFFF;                    // PlayBall: sample player idle

// fixed ROM windows: RAM File and MSXtra 8 KB at 4000-7FFF / 4000-5FFF,
// Halnote sub-mapper 2 KB banks at 7000-7FFF
wire fix_rf = mtype == T_RAMFILE && a[15:14] == 2'b01;
wire fix_xt = mtype == T_MSXTRA  && a[15:13] == 3'd2;
wire hn_sub_sel = mtype == T_HALNOTE && hn_suben && a[15:12] == 4'h7;
wire [22:0] hn_sub_off = 23'h80000 + {4'b0000, hn_sub[a[11]], 11'd0} + {12'd0, a[10:0]};
wire fixed  = fix_rf | fix_xt | hn_sub_sel;
wire [22:0] fix_off = hn_sub_sel ? hn_sub_off : {10'd0, a[12:0]};

assign sram    = s_hit | gm_wo;
assign xram    = fb_ram;
assign rom_off = fb_ram         ? {4'd0, fb_ram_a} :
                 flash          ? fl_raddr :
                 is_rh          ? ((rh_rom & ~is_wr) ? {10'd0, a[12:0]} : rh_ram) :
                 sccp           ? {6'd0, sp_bank[sp_reg][3:0], a[12:0]} :
                 (s_hit | gm_wo) ? {8'd0, gm_wo ? {2'b00, gm_wofs, a[11:0]} : s_off} :
                 fixed          ? fix_off :
                                  {2'd0, bank[a[15:13]], a[12:0]};
assign rom_rd  = fb_ram ? sel :
                 flash ? (sel && fb_cell && fl_arr) :
                 is_rh ? (sel && rh_in && (!rh_rom || {1'b0, rom_off} < size)) :
                 sccp  ? (sel && !in_scc && sp_in) :
                 s_hit ? sel :
                 fixed ? sel && ({1'b0, rom_off} < size) :
                 sel && !in_scc && !xt_ram_sel && !pb_st && bvalid[a[15:13]] && ({1'b0, rom_off} < size);
assign ram_wr  = fb_ram ? sel :
                 sccp  ? (sel && sp_in && !sp_mreg && sp_ram[sp_reg]) :
                 is_rh ? (sel && rh_w) : (sel && (s_wr || gm_wo));

wire [7:0] scc_out;
assign scc_rd  = sel && (in_scc || xt_ram_sel || pb_st || fb_scc_rd || fb_reg_rd || (fb_cell && !fl_arr));
assign scc_q   = xt_ram_sel ? xt_q : pb_st ? 8'hFF : fb_reg_rd ? fb_reg_q : (fb_cell && !fl_arr) ? fl_q : scc_out;

// data transforms of the image (Dooly, Holy Quran 2)
function [7:0] hq2_lut(input [7:0] i);
	hq2_lut = (((i << 4) & 8'h50) | ((i >> 3) & 8'h05) | ((i << 1) & 8'hA0) |
	           ((i << 2) & 8'h08) | ((i >> 6) & 8'h02)) ^ 8'h4D;
endfunction

always @* begin
	rom_qx = rom_q;
	if(mtype == T_HQ2 && hq2_dec) rom_qx = hq2_lut(rom_q);
	if(mtype == T_DOOLY)
		case(dooly_conv)
			3'd0: rom_qx = rom_q;
			3'd1: rom_qx = (rom_q & 8'hF8) | ((rom_q << 2) & 8'h04) | ((rom_q >> 1) & 8'h03);
			3'd4: rom_qx = (rom_q & 8'hF8) | ((rom_q >> 2) & 8'h01) | ((rom_q << 1) & 8'h06);
			3'd2, 3'd5, 3'd6:
				case(rom_q[2:0])
					3'd1, 3'd2, 3'd4: rom_qx = rom_q & 8'hF8;
					3'd3, 3'd5, 3'd6:
						case(dooly_conv)
							3'd2:    rom_qx = (rom_q & 8'hF8) | ((((rom_q << 2) & 8'h04) | ((rom_q >> 1) & 8'h03)) ^ 8'h07);
							3'd5:    rom_qx = rom_q ^ 8'h07;
							default: rom_qx = (rom_q & 8'hF8) | ((((rom_q >> 2) & 8'h01) | ((rom_q << 1) & 8'h06)) ^ 8'h07);
						endcase
					default: rom_qx = rom_q;
				endcase
			default: rom_qx = rom_q | 8'h07;
		endcase
end

//----------------------------------------------------------------------------
// I/O reads
//----------------------------------------------------------------------------
wire io_arc  = mtype == T_ARC  && a[7:0] == 8'h7F;
wire io_kbdm = mtype == T_KBDM && (a[7:0] == 8'h00 || a[7:0] == 8'h20);
wire [7:0] psg_q;
assign io_oe = io_rd && (io_arc || io_kbdm || psg_in);
always @*
	if(psg_in)                io_q = psg_q;
	else if(io_arc)                io_q = (arc_cnt == 2'd3) ? 8'hDA : 8'hFF;
	else if(a[7:0] == 8'h00)  io_q = 8'h00;       // VLM5030 not busy (no speech)
	else                      io_q = 8'hFF;

//----------------------------------------------------------------------------
// Sound: SCC, DAC
//----------------------------------------------------------------------------
wire signed [10:0] scc_sound;

scc scc
(
	.clk(clk),
	.reset(reset),
	.ce(ce_3m58),
	.mode(flash ? fb_scc_mode : !sccp ? 2'd0 : sp_mode[5] ? 2'd2 : 2'd1),
	.wr(sel & wr_s & (flash ? fb_scc_wr : in_scc & ~(sccp & (sp_mreg | sp_ram[sp_reg])))),
	.rd(sel & rd_s & (in_scc | fb_scc_rd)),
	.addr(a[7:0]),
	.din(d),
	.dout(scc_out),
	.sound(scc_sound),
	.ss_ld(ss_ld),
	.ss_d(ss_d[1766:334]),
	.ss_q(ss_q[1766:334])
);

// 8-bit unsigned DAC (openMSX DACSound8U), at about the level of a PSG channel
wire has_dac = mtype == T_MAJU || mtype == T_SYNTH || mtype == T_KUC;
wire signed [10:0] dac_sound = has_dac ? {{2{~dac[7]}}, dac[6:0], 2'b00} : 11'sd0;
wire signed [14:0] scc_g = 15'(scc_sound) * $signed({1'b0, fb_scc_vol});       // gain in halves
assign sound = 14'(scc_g >>> 1) + 14'(dac_sound);

// PSGs on the flash cartridges (reads of the I/O ports R14/R15: FF)
reg  [3:0] psg_reg, psg2_reg;
wire [7:0] psg_rq;
wire [11:0] p1a, p1b, p1c, p2a, p2b, p2c;
assign psg_q = (psg_reg[3:1] == 3'd7) ? 8'hFF : psg_rq;
always @(posedge clk) begin
	if(reset) begin psg_reg <= 0; psg2_reg <= 0; end
	else begin
		if(psg_lat)  psg_reg  <= d[3:0];
		if(psg2_lat) psg2_reg <= d[3:0];
	end
	if(ss_ld) {psg2_reg, psg_reg} <= ss_d[326:319];
end

psg psg1
(
	.clk(clk), .ce(ce_3m58), .reset(reset), .wr(psg_wr), .addr(psg_reg), .din(d), .dout(psg_rq),
	.ch_a(p1a), .ch_b(p1b), .ch_c(p1c), .iob(), .step(),
	.ss_ld(ss_ld), .ss_d(ss_d[2233:2093]), .ss_q(ss_q[2233:2093])
);

psg psg2
(
	.clk(clk), .ce(ce_3m58), .reset(reset), .wr(psg2_wr), .addr(psg2_reg), .din(d), .dout(),
	.ch_a(p2a), .ch_b(p2b), .ch_c(p2c), .iob(), .step(),
	.ss_ld(ss_ld), .ss_d(ss_d[2374:2234]), .ss_q(ss_q[2374:2234])
);

// Save state of the slot's own registers
genvar gq;
generate
	for(gq = 0; gq < 8; gq++) begin : ssb
		assign ss_q[gq*8 +: 8]       = bank[gq];
		assign ss_q[239 + gq*2 +: 2] = s_blk[gq];
	end
	for(gq = 0; gq < 6; gq++) begin : ssn
		assign ss_q[102 + gq*14 +: 14] = neo_reg[gq];
	end
	for(gq = 0; gq < 4; gq++) begin : ssk
		assign ss_q[255 + gq*8 +: 8] = sp_bank[gq];
		assign ss_q[295 + gq*5 +: 5] = rh_bank[gq];
	end
endgenerate
assign ss_q[101:64]  = {bvalid, scc_en, matra_off, arc_cnt, alam_lock, multi_cnt, dooly_conv, ny_redir, dac};
assign ss_q[238:222] = {s_rd, rf_shift, hq2_dec};
assign ss_q[294:287] = sp_mode;
assign ss_q[333:315] = {mtype, psg2_reg, psg_reg, rh_cfg};

reg [22:0] pm1, pm2;
always @(posedge clk) begin
	pm1 <= (14'(p1a) + 14'(p1b) + 14'(p1c)) * psg_gain;
	pm2 <= (14'(p2a) + 14'(p2b) + 14'(p2c)) * psg2_gain;
end
assign psg_sound = 18'((24'(pm1) + 24'(pm2)) >> 7);

endmodule
