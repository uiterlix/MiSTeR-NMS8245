//============================================================================
//  Save states
//
//  Not part of the NMS 8245: takes the state of the machine at an opcode
//  fetch and puts it back, for MiSTer's save state slots (four slots in
//  DDR3, written to and read from savestates/MSX-NMS8245/<name>_<n>.ss by
//  the MiSTer main program).
//
//  Taking a state
//    The CPU clock is stopped in T2 of an opcode fetch (M1): the previous
//    instruction is complete (T80 finishes its register writes in T1 of the
//    next fetch) and PC still points at the opcode. Not after a prefix byte
//    (CB, DD, ED, FD: T80 keeps the prefix internally), not in an interrupt
//    acknowledge, not with an interrupt about to be taken, and not while the
//    VDP command engine runs (up to a time-out). In HALT the PC of the HALT
//    instruction is kept, so it is executed again. With the CPU stopped the
//    chips that depend on its clock (PSG, SCC, cassette) stop too; the VDP
//    keeps running, as does the floppy drive.
//    The registers of the chips (s3527, m60003a, rp5c01, v9938, cartridges;
//    see their ss_q ports) and the CPU registers (T80 REG) are copied into
//    one shift register, then main RAM and VRAM are read through their CPU
//    ports, and all of it is written to the slot.
//
//  Putting it back
//    The chips and the CPU are reset (not the floppy controller and the
//    drive, whose state belongs to the disk, nor the cassette player), RAM
//    and VRAM are filled, the chips load their registers (ss_ld), the CPU
//    leaves reset and loads its registers (T80 DIRSet: PC and the address
//    bus), and it starts with the opcode fetch at PC.
//
//  Slot layout (64-bit words, as MiSTer expects): word 0 = {size in 32-bit
//  words after the header, change counter}, word 1 = magic and version,
//  then the shift register, main RAM (128 KB) and VRAM (128 KB). The
//  header is written last; MiSTer saves the slot when the counter changes.
//
//  Not in the state: the contents of memories in SDRAM (cartridge SRAM,
//  flash cells, the memory mapper of the MegaFlashROM SCC+ SD), the VDP's
//  position in the frame and its sprite status, the PSG/SCC tone counters,
//  the floppy controller and the cassette position.
//
//  This program is free software; you can redistribute it and/or modify it
//  under the terms of the GNU General Public License as published by the Free
//  Software Foundation; either version 2 of the License, or (at your option)
//  any later version.
//============================================================================

module savestate #(parameter int SW = 64)       // width of the chips' state
(
	input             clk,
	input             reset,

	input             save,           // one clock: take a state into the slot
	input             load,           // one clock: put the state of the slot back
	input       [1:0] slot,
	output            busy,

	// save manager (rtl/ssmgr.sv): a state taken into the staging area
	// (slot 4), then the machine starts in manager mode; resume puts the
	// staging area back and leaves manager mode
	input             mgr_open,
	input             mgr_resume,
	input             mgr_copy,       // the save manager uses the DDR3: no restore now
	output reg        mgr = 0,

	// CPU
	input             ce_p,           // the CPU clock (before freeze)
	output reg        freeze,         // stop the CPU clock
	input             m1_n,
	input             mreq_n,
	input             rd_n,
	input             halt_n,
	input             int_n,
	input       [7:0] din,            // data the CPU reads
	input     [211:0] cpu_reg,        // T80 REG
	output reg [211:0] cpu_dir,       // T80 DIR
	output reg        cpu_dirset,
	output reg        cpu_rst,

	input             vdp_busy,       // command engine running

	// chips
	output reg        mrst,           // reset the chips
	output reg        ss_ld,
	output   [SW-1:0] ss_d,
	input    [SW-1:0] ss_q,

	// main RAM and VRAM (CPU side ports, used while mem_en)
	output reg        mem_en,
	output reg [16:0] mem_a,
	output reg  [7:0] mem_d,
	output reg        ram_we,
	output reg        vram_we,
	input       [7:0] ram_q,
	input       [7:0] vram_q,

	// DDR3 (64-bit words)
	output     [28:0] ddr_addr,
	output reg        ddr_rd,
	output reg        ddr_we,
	output reg [63:0] ddr_din,
	input      [63:0] ddr_dout,
	input             ddr_dout_ready,
	input             ddr_busy
);

localparam int TW  = ((SW + 212 + 63) / 64) * 64;   // shift register width
localparam int NB  = TW / 64;                         // its words
localparam int MEMW = 32768;                          // RAM + VRAM words
localparam [31:0] SIZE = 32'((1 + NB + MEMW) * 2);  // 32-bit words after the header
localparam [63:0] MAGIC = 64'h0001_5353_3534_3238;   // "8245SS", version 1

localparam [28:0] BASE = 29'h07C00000;               // 3E000000 (bytes)

reg  [TW-1:0] sh;
assign ss_d = sh[SW+211:212];

reg  [15:0] widx;                  // word in the slot
reg   [2:0] cur;                   // slot: 0-3 MiSTer's, 4 the save manager's staging area
reg         to_mgr;
assign ddr_addr = BASE + {10'd0, cur, 16'd0} + {13'd0, widx};

//----------------------------------------------------------------------------
// Capture point
//----------------------------------------------------------------------------
reg        m1_d = 1, m1_new = 0;
reg  [7:0] op_cur = 0, op_prev = 0;
always @(posedge clk) begin
	m1_d <= m1_n;
	if(~m1_n & ~mreq_n & ~rd_n) op_cur <= din;                  // the opcode being fetched
	if(~m1_n & m1_d) begin m1_new <= 1; op_prev <= op_cur; end  // a fetch begins (T1)
	else if(ce_p & ~freeze) m1_new <= 0;
end

wire prefix = op_prev == 8'hCB || op_prev == 8'hDD || op_prev == 8'hED || op_prev == 8'hFD;
wire int_now = ~int_n & cpu_reg[210];                           // IFF1
// the clock edge that takes the CPU from T1 to T2 of an opcode fetch
wire t2_edge = ce_p & m1_new & ~m1_n & ~mreq_n & ~rd_n;

//----------------------------------------------------------------------------
// Sequencer
//----------------------------------------------------------------------------
localparam [4:0]
	S_IDLE = 0, S_ARM = 1, S_SETTLE = 2, S_CNT = 3, S_MAGIC = 4, S_STATE = 5,
	S_MRD0 = 6, S_MRD1 = 7, S_MRD2 = 8, S_MWR = 9, S_HDR = 10, S_REL = 11,
	S_LCHK = 12, S_LRST = 13, S_LSTATE = 14, S_LMEM = 15, S_LMWR = 16,
	S_LAPPLY = 17, S_LDIR = 18, S_LREL = 19, S_DDRW = 20, S_DDRR = 21, S_DDRD = 22;

reg  [4:0] st = S_IDLE, ret;
reg [22:0] cnt;
reg [31:0] counter;
reg [63:0] word;
reg  [2:0] bsel;
reg        region;                 // 0 RAM, 1 VRAM
reg [13:0] mword;

assign busy = st != S_IDLE;

task ddr_write(input [15:0] w, input [63:0] d, input [4:0] next);
	widx    <= w;
	ddr_din <= d;
	ddr_we  <= 1;
	ret     <= next;
	st      <= S_DDRW;
endtask

task ddr_read(input [15:0] w, input [4:0] next);
	widx   <= w;
	ddr_rd <= 1;
	ret    <= next;
	st     <= S_DDRR;
endtask

always @(posedge clk) begin
	ss_ld      <= 0;
	cpu_dirset <= 0;
	ram_we     <= 0;
	vram_we    <= 0;

	if(reset) begin
		st      <= S_IDLE;
		freeze  <= 0;
		mrst    <= 0;
		cpu_rst <= 0;
		mem_en  <= 0;
		ddr_rd  <= 0;
		ddr_we  <= 0;
		mgr     <= 0;                      // also leaves the save manager
	end
	else case(st)
		S_IDLE: begin
			cnt <= 0;
			to_mgr <= 0;
			if(!mgr && (save || mgr_open)) begin
				cur    <= mgr_open ? 3'd4 : {1'b0, slot};
				to_mgr <= mgr_open;
				st     <= S_ARM;
			end
			else if(!mgr_copy && (load || (mgr && mgr_resume))) begin
				cur <= mgr_resume ? 3'd4 : {1'b0, slot};
				ddr_read(16'd1, S_LCHK);
			end
		end

		//--------------------------------------------------------------------
		// Take a state
		//--------------------------------------------------------------------
		S_ARM: begin
			if(~cnt[22]) cnt <= cnt + 1'd1;
			if(t2_edge && !prefix && !int_now && (!vdp_busy || cnt[22])) begin
				freeze <= 1;               // this edge still moves the CPU into T2
				cnt    <= 0;
				st     <= S_SETTLE;
			end
		end

		S_SETTLE: begin                    // a pending VDP access finishes
			cnt <= cnt + 1'd1;
			if(cnt[10]) begin
				sh <= TW'({ss_q, cpu_reg[211:80], cpu_reg[79:64] - {15'd0, ~halt_n}, cpu_reg[63:0]});
				mem_en <= 1;
				ddr_read(16'd0, S_CNT);
			end
		end

		S_CNT: begin
			counter <= word[31:0] + 1'd1;
			ddr_write(16'd1, MAGIC, S_STATE);
			cnt <= 0;
		end

		S_STATE:
			if(cnt == NB) begin
				region <= 0;
				mword  <= 0;
				st     <= S_MRD0;
			end
			else begin
				cnt <= cnt + 1'd1;
				sh  <= sh >> 64;
				ddr_write(16'd2 + 16'(cnt), sh[63:0], S_STATE);
			end

		// memories: 8 bytes per word, 3 clocks per byte
		S_MRD0: begin
			mem_a <= {mword, bsel};
			st    <= S_MRD1;
		end
		S_MRD1: st <= S_MRD2;
		S_MRD2: begin
			word <= {region ? vram_q : ram_q, word[63:8]};
			bsel <= bsel + 1'd1;
			st   <= (bsel == 3'd7) ? S_MWR : S_MRD0;
		end
		S_MWR: begin
			mword <= mword + 1'd1;
			if(mword == 14'h3FFF) region <= 1;
			ddr_write(16'd2 + 16'(NB) + {1'b0, region, mword}, word,
			          (region && mword == 14'h3FFF) ? S_HDR : S_MRD0);
		end

		S_HDR: begin
			mem_en <= 0;
			ddr_write(16'd0, {SIZE, counter}, S_REL);
			cnt <= 0;
		end

		S_REL: begin                       // RAM output back on the CPU's address
			cnt <= cnt + 1'd1;
			if(to_mgr) begin               // start the save manager: reset in manager mode
				mrst    <= cnt < 64;
				cpu_rst <= cnt < 64;
				mgr     <= 1;
			end
			if(cnt == (to_mgr ? 23'd72 : 23'd8)) begin
				freeze <= 0;
				st     <= S_IDLE;
			end
		end

		//--------------------------------------------------------------------
		// Put a state back
		//--------------------------------------------------------------------
		S_LCHK:
			if(word == MAGIC) begin
				freeze  <= 1;
				mrst    <= 1;
				cpu_rst <= 1;
				cnt     <= 0;
				st      <= S_LRST;
			end
			else st <= S_IDLE;

		S_LRST: begin
			cnt <= cnt + 1'd1;
			if(cnt == 64) begin
				mrst   <= 0;
				mem_en <= 1;
				cnt    <= 0;
				st     <= S_LSTATE;
			end
		end

		S_LSTATE:
			if(cnt == NB) begin
				region <= 0;
				mword  <= 0;
				ddr_read(16'd2 + 16'(NB), S_LMEM);
			end
			else begin
				cnt <= cnt + 1'd1;
				ddr_read(16'd2 + 16'(cnt), S_LSTATE);
			end

		S_LMEM: begin
			bsel <= 0;
			st   <= S_LMWR;
		end
		S_LMWR: begin
			mem_a   <= {mword, bsel};
			mem_d   <= word[8*bsel +: 8];
			ram_we  <= ~region;
			vram_we <= region;
			bsel    <= bsel + 1'd1;
			if(bsel == 3'd7) begin
				mword <= mword + 1'd1;
				if(mword == 14'h3FFF) region <= 1;
				if(region && mword == 14'h3FFF) st <= S_LAPPLY;
				else ddr_read(16'd2 + 16'(NB) + {1'b0, region, mword} + 16'd1, S_LMEM);
			end
		end

		S_LAPPLY: begin
			mgr     <= 0;
			mem_en  <= 0;
			ss_ld   <= 1;
			cpu_dir <= sh[211:0];
			cpu_rst <= 0;
			st      <= S_LDIR;
		end
		S_LDIR: begin
			cpu_dirset <= 1;
			cnt <= 0;
			st  <= S_LREL;
		end
		S_LREL: begin
			cnt <= cnt + 1'd1;
			if(cnt == 8) begin
				freeze <= 0;
				st     <= S_IDLE;
			end
		end

		//--------------------------------------------------------------------
		// DDR3 accesses
		//--------------------------------------------------------------------
		S_DDRW:
			if(~ddr_busy) begin
				ddr_we <= 0;
				st     <= ret;
			end

		S_DDRR:
			if(~ddr_busy) begin
				ddr_rd <= 0;
				st     <= S_DDRD;
			end

		S_DDRD:
			if(ddr_dout_ready) begin
				word <= ddr_dout;
				if(ret == S_LSTATE) sh <= {ddr_dout, sh[TW-1:64]};
				st <= ret;
			end

		default: st <= S_IDLE;
	endcase
end

`ifdef VERILATOR
// Simulation: what was taken and what came back
int nd;
always @(posedge clk) begin
	if(st == S_SETTLE && cnt[10])
		$display("SS take: PC=%04X SP=%04X AF=%04X HL=%04X IFF1=%0d IM=%0d halt=%0d prev op %02X",
		         cpu_reg[79:64], cpu_reg[63:48], {cpu_reg[7:0], cpu_reg[15:8]}, cpu_reg[127:112], cpu_reg[210], cpu_reg[209:208], ~halt_n, op_prev);
	if(st == S_LREL && cnt == 2) begin
		$display("SS back: PC=%04X SP=%04X AF=%04X HL=%04X IFF1=%0d IM=%0d (DIR PC=%04X)",
		         cpu_reg[79:64], cpu_reg[63:48], {cpu_reg[7:0], cpu_reg[15:8]}, cpu_reg[127:112], cpu_reg[210], cpu_reg[209:208], cpu_dir[79:64]);
		if(cpu_reg != cpu_dir) $display("SS back: CPU registers differ: %h / %h", cpu_reg, cpu_dir);
		nd = 0;
		for(int i = 0; i < SW; i++) if(ss_q[i] != ss_d[i]) begin
			if(nd < 12) $display("SS back: chip state bit %0d is %0d, saved %0d", i, ss_q[i], ss_d[i]);
			nd++;
		end
		$display("SS back: %0d chip state bits differ", nd);
	end
end
`endif

endmodule
