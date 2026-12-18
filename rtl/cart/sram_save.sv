//============================================================================
//  Cartridge SRAM or flash <-> MiSTer save file
//
//  The usual MiSTer arrangement: loading a cartridge ("FS" in CONF_STR)
//  makes Main mount saves/MSX-PHILIPS-NMS8245/<rom name>.sav as hps_io block
//  device 0. Main creates the file on the first write; until then it is
//  mounted with size 0.
//
//  SRAM cartridges:
//  - Mount: the SRAM (32 KB, the largest) is filled from the file, the part
//    the file does not cover with FFh (openMSX: "assuming blank SRAM
//    content", Ram::clear's FFh). The machine is held in reset meanwhile
//    (busy_load).
//  - load_req (OSD "Reload SRAM"): the same again.
//  - save_req (OSD "Save SRAM", or the OSD opening with Autosave on): if
//    the SRAM was written since it was loaded or saved and the owner's
//    mapper has SRAM, write its blocks to the file.
//
//  Flash cartridges: the file is the writable part of the chip from its
//  start (as openMSX's), cut off after the last block that was changed.
//  - Mount: the blocks of the file replace those of the ROM image.
//  - save_req: write the changed blocks, and those between the end of the
//    file and the last changed one.
//  - The mapper type is chosen in the OSD and may change at a reset: the
//    file is then loaded again, for the new type.
//
//  SRAM and flash cells live in SDRAM; this module uses SDRAM port B one
//  byte at a time (req pulse, ready pulse). A buffer sits between it and
//  hps_io, so hps_io never waits for SDRAM; flash files are read 8 KB at a
//  time.
//============================================================================

module sram_save
(
	input             clk,
	input             hold,           // a flash chip is being filled: load later
	input             dl,             // a cartridge is being downloaded

	input             mounted,        // img_mounted of device 0
	input             readonly,
	input      [63:0] img_size,
	input             load_req,
	input             save_req,
	input             written,        // the CPU wrote the SRAM
	input       [6:0] blocks,         // the owner's SRAM size in 512-byte blocks (0: none)

	input             flash,          // the owner has a flash chip instead
	input      [22:0] fl_base,        // its saved part
	input      [14:0] fl_blocks,
	input             fl_changed,     // the cells at fl_addr are changed
	input      [22:0] fl_addr,

	output            busy_load,
	output reg        have = 0,       // a save file is mounted

	output reg [31:0] sd_lba = 0,
	output      [5:0] sd_blk_cnt,
	output reg        sd_rd = 0,
	output reg        sd_wr = 0,
	input             sd_ack,
	input      [13:0] sd_buff_addr,
	input       [7:0] sd_buff_dout,
	input             sd_buff_wr,
	output      [7:0] sd_buff_din,

	output reg        req = 0,
	output reg        we,
	output            to_flash,       // addr is in the flash, else in the SRAM
	output     [22:0] addr,
	output      [7:0] din,
	input             ready,
	input       [7:0] q
);

reg big;                                // this transfer: 16 blocks
assign sd_blk_cnt = big ? 6'd15 : 6'd0;

//----------------------------------------------------------------------------
// Block buffer: hps_io's during a transfer (sd_ack), else the sequencer's.
// One port, so that Quartus makes it a RAM block (the true dual port version
// became flip-flops).
//----------------------------------------------------------------------------
reg  [7:0] buff[8192];
reg  [7:0] b_q;
reg [12:0] b_addr;
reg        b_we;
reg  [7:0] b_wdata;
wire [12:0] m_addr = sd_ack ? sd_buff_addr[12:0] : b_addr;
wire        m_we   = sd_ack ? sd_buff_wr : b_we;
wire  [7:0] m_din  = sd_ack ? sd_buff_dout : b_wdata;

always @(posedge clk) begin
	if(m_we) buff[m_addr] <= m_din;
	b_q <= buff[m_addr];
end

assign sd_buff_din = b_q;

//----------------------------------------------------------------------------
// Changed flash blocks
//----------------------------------------------------------------------------
reg        ch[16384];
reg        ch_q;
reg [13:0] ch_a;
reg        ch_clr;
wire [22:0] ch_rel = fl_addr - fl_base;
always @(posedge clk) if(fl_changed) ch[ch_rel[22:9]] <= 1'b1; else if(ch_clr) ch[ch_a] <= 1'b0;
always @(posedge clk) ch_q <= ch[ch_a];

//----------------------------------------------------------------------------
// Sequencer
//----------------------------------------------------------------------------
localparam [3:0] S_IDLE = 0, S_LD_BLK = 1, S_LD_SD = 2, S_LD_ACK = 3, S_LD_RD = 4,
                 S_LD_WR = 5, S_LD_WAIT = 6, S_SV_RD = 7, S_SV_WAIT = 8, S_SV_SD = 9,
                 S_SV_ACK = 10, S_CLR = 11, S_SV_BLK = 12, S_SV_CHK = 13, S_SV_CHK2 = 14;

reg  [3:0] state = S_IDLE;
reg [14:0] blk, nblk, fblk;      // block, blocks to do, blocks in the file
reg [14:0] mark = 0;             // flash: blocks up to the last changed one
reg [12:0] pos;
reg        zero, dirty = 0, ro, mnt = 0, dl_d = 0;
reg [63:0] msize;
reg        mro;
reg        fl = 0;               // what is loaded: SRAM or flash, and which part
reg [22:0] base = 0;

wire       retype = have & (flash != fl | (flash & fl_base != base));
wire [12:0] plast = big ? 13'd8191 : 13'd511;

assign to_flash  = fl;
assign addr      = fl ? base + {blk[13:0], 9'd0} + {10'd0, pos} : {8'd0, blk[5:0], pos[8:0]};
assign din       = zero ? 8'hFF : b_q;
assign busy_load = mnt | mounted | retype | (state >= S_LD_BLK && state <= S_LD_WAIT) | state == S_CLR;

always @(posedge clk) begin
	req    <= 0;
	b_we   <= 0;
	ch_clr <= 0;
	dl_d   <= dl;
	if(written) dirty <= 1;
	if(fl_changed & fl) begin
		dirty <= 1;
		if({1'b0, ch_rel[22:9]} >= mark) mark <= {1'b0, ch_rel[22:9]} + 15'd1;
	end
	if(mounted) begin mnt <= 1; msize <= img_size; mro <= readonly; end

	case(state)
		S_IDLE:
			if(dl | hold) ;
			else if(mnt) begin
				mnt   <= 0;
				have  <= (msize != 0) | ~mro;
				ro    <= mro;
				fblk  <= (msize[63:23] != 0) ? 15'd16384 : {1'b0, msize[22:9]};
				state <= S_CLR;
				ch_a  <= 0;
			end
			else if((load_req | retype) & have) begin
				state <= S_CLR;
				ch_a  <= 0;
			end
			else if(save_req & have & ~ro & dirty & (flash | blocks != 0)) begin
				blk   <= 0;
				nblk  <= fl ? mark : {8'd0, blocks};
				dirty <= 0;
				state <= S_SV_BLK;
			end

		// forget the changes, then load
		S_CLR: begin
			ch_clr <= 1;
			if(ch_clr) ch_a <= ch_a + 14'd1;
			fl    <= flash;
			base  <= flash ? fl_base : 23'd0;
			blk   <= 0;
			nblk  <= !flash ? 15'd64 : (fblk > fl_blocks) ? fl_blocks : fblk;
			dirty <= 0;
			mark  <= 0;
			if(!flash || (ch_clr && ch_a == 14'h3FFF)) state <= S_LD_BLK;
		end

		// load: blocks from the file (or FFh) into the buffer, then into SDRAM
		S_LD_BLK:
			if(blk == nblk) state <= S_IDLE;
			else begin
				pos  <= 0;
				zero <= (blk >= fblk);
				big  <= fl && (nblk - blk >= 15'd16);
				if(blk >= fblk) state <= S_LD_RD;
				else begin sd_lba <= {17'd0, blk}; sd_rd <= 1; state <= S_LD_SD; end
			end
		S_LD_SD:  if(sd_ack) begin sd_rd <= 0; state <= S_LD_ACK; end
		S_LD_ACK: if(!sd_ack) state <= S_LD_RD;
		S_LD_RD:  begin b_addr <= pos; state <= S_LD_WR; end
		S_LD_WR:  begin req <= 1; we <= 1; state <= S_LD_WAIT; end   // b_q holds buff[pos] now
		S_LD_WAIT:
			if(ready) begin
				pos <= pos + 13'd1;
				if(pos == plast) begin blk <= blk + (big ? 15'd16 : 15'd1); state <= S_LD_BLK; end
				else state <= S_LD_RD;
			end

		// save: SDRAM into the buffer, then the buffer to the file
		S_SV_BLK:
			if(blk == nblk) begin
				if(fl && nblk > fblk) fblk <= nblk;
				state <= S_IDLE;
			end
			else begin
				pos <= 0; big <= 0;
				ch_a <= blk[13:0];
				state <= S_SV_CHK;
			end
		S_SV_CHK:  state <= S_SV_CHK2;                               // ch_q is read
		S_SV_CHK2:
			if(!fl || ch_q || blk >= fblk) begin
				ch_clr <= fl;                                        // changes from now on are for the next save
				state  <= S_SV_RD;
			end
			else begin blk <= blk + 15'd1; state <= S_SV_BLK; end
		S_SV_RD:   begin req <= 1; we <= 0; state <= S_SV_WAIT; end
		S_SV_WAIT:
			if(ready) begin
				b_addr <= pos; b_wdata <= q; b_we <= 1;
				pos <= pos + 13'd1;
				if(pos == plast) begin sd_lba <= {17'd0, blk}; sd_wr <= 1; state <= S_SV_SD; end
				else state <= S_SV_RD;
			end
		S_SV_SD:  if(sd_ack) begin sd_wr <= 0; state <= S_SV_ACK; end
		S_SV_ACK: if(!sd_ack) begin blk <= blk + 15'd1; state <= S_SV_BLK; end

		default: state <= S_IDLE;
	endcase

	// another cartridge comes in: the file belongs to the old one
	if(dl & ~dl_d) begin
		have <= 0; mnt <= mounted; dirty <= 0; sd_rd <= 0; sd_wr <= 0; state <= S_IDLE;
	end
end

endmodule
