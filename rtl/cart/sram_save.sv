//============================================================================
//  Cartridge SRAM <-> MiSTer save file
//
//  The usual MiSTer arrangement: loading a cartridge ("FS" in CONF_STR)
//  makes Main mount saves/MSX-PHILIPS-NMS8245/<rom name>.sav as hps_io block
//  device 0. Main creates the file on the first write; until then it is
//  mounted with size 0.
//
//  - Mount: the SRAM (32 KB, the largest) is filled from the file, the part
//    the file does not cover with FFh (openMSX: "assuming blank SRAM
//    content", Ram::clear's FFh). The machine is held in reset meanwhile
//    (busy_load).
//  - load_req (OSD "Reload SRAM"): the same again.
//  - save_req (OSD "Save SRAM", or the OSD opening with Autosave on): if
//    the SRAM was written since it was loaded or saved and the owner's
//    mapper has SRAM, write its blocks to the file.
//
//  The SRAM lives in SDRAM; this module uses SDRAM port B one byte at a time
//  (req pulse, ready pulse). A 512-byte buffer sits between it and hps_io,
//  so hps_io never waits for SDRAM.
//============================================================================

module sram_save
(
	input             clk,

	input             mounted,        // img_mounted of device 0
	input             readonly,
	input      [63:0] img_size,
	input             load_req,
	input             save_req,
	input             written,        // the CPU wrote the SRAM
	input       [6:0] blocks,         // the owner's SRAM size in 512-byte blocks (0: none)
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
	output     [14:0] addr,
	output      [7:0] din,
	input             ready,
	input       [7:0] q
);

assign sd_blk_cnt = 0;

//----------------------------------------------------------------------------
// Block buffer (true dual port: hps_io / sequencer)
//----------------------------------------------------------------------------
reg  [7:0] buff[512];
reg  [7:0] a_q, b_q;
reg  [8:0] b_addr;
reg        b_we;
reg  [7:0] b_wdata;

always @(posedge clk) begin
	if(sd_ack & sd_buff_wr) begin buff[sd_buff_addr[8:0]] <= sd_buff_dout; a_q <= sd_buff_dout; end
	else a_q <= buff[sd_buff_addr[8:0]];
end

always @(posedge clk) begin
	if(b_we) begin buff[b_addr] <= b_wdata; b_q <= b_wdata; end
	else b_q <= buff[b_addr];
end

assign sd_buff_din = a_q;

//----------------------------------------------------------------------------
// Sequencer
//----------------------------------------------------------------------------
localparam [3:0] S_IDLE = 0, S_LD_BLK = 1, S_LD_SD = 2, S_LD_ACK = 3, S_LD_RD = 4,
                 S_LD_WR = 5, S_LD_WAIT = 6, S_SV_RD = 7, S_SV_WAIT = 8, S_SV_SD = 9,
                 S_SV_ACK = 10;

reg  [3:0] state = S_IDLE;
reg  [6:0] blk, nblk, fblk;      // block, blocks to do, blocks in the file
reg  [8:0] pos;
reg        zero, dirty = 0, ro, mnt = 0;
reg [63:0] msize;
reg        mro;

assign addr      = {blk[5:0], pos};
assign din       = zero ? 8'hFF : b_q;
assign busy_load = mnt | mounted | (state >= S_LD_BLK && state <= S_LD_WAIT);

always @(posedge clk) begin
	req  <= 0;
	b_we <= 0;
	if(written) dirty <= 1;
	if(mounted) begin mnt <= 1; msize <= img_size; mro <= readonly; end

	case(state)
		S_IDLE:
			if(mnt) begin
				mnt   <= 0;
				have  <= (msize != 0) | ~mro;
				ro    <= mro;
				fblk  <= (msize[63:15] != 0) ? 7'd64 : {1'b0, msize[14:9]};
				blk   <= 0;
				nblk  <= 7'd64;
				dirty <= 0;
				state <= S_LD_BLK;
			end
			else if(load_req & have) begin
				blk   <= 0;
				nblk  <= 7'd64;
				dirty <= 0;
				state <= S_LD_BLK;
			end
			else if(save_req & have & ~ro & dirty & (blocks != 0)) begin
				blk   <= 0;
				nblk  <= blocks;
				dirty <= 0;
				pos   <= 0;
				state <= S_SV_RD;
			end

		// load: block from the file (or zeros) into the buffer, then into SDRAM
		S_LD_BLK:
			if(blk == nblk) state <= S_IDLE;
			else begin
				pos  <= 0;
				zero <= (blk >= fblk);
				if(blk >= fblk) state <= S_LD_RD;
				else begin sd_lba <= {25'd0, blk}; sd_rd <= 1; state <= S_LD_SD; end
			end
		S_LD_SD:  if(sd_ack) begin sd_rd <= 0; state <= S_LD_ACK; end
		S_LD_ACK: if(!sd_ack) state <= S_LD_RD;
		S_LD_RD:  begin b_addr <= pos; state <= S_LD_WR; end
		S_LD_WR:  begin req <= 1; we <= 1; state <= S_LD_WAIT; end   // b_q holds buff[pos] now
		S_LD_WAIT:
			if(ready) begin
				pos <= pos + 9'd1;
				if(pos == 9'd511) begin blk <= blk + 7'd1; state <= S_LD_BLK; end
				else state <= S_LD_RD;
			end

		// save: SDRAM into the buffer, then the buffer to the file
		S_SV_RD:   begin req <= 1; we <= 0; state <= S_SV_WAIT; end
		S_SV_WAIT:
			if(ready) begin
				b_addr <= pos; b_wdata <= q; b_we <= 1;
				pos <= pos + 9'd1;
				if(pos == 9'd511) begin sd_lba <= {25'd0, blk}; sd_wr <= 1; state <= S_SV_SD; end
				else state <= S_SV_RD;
			end
		S_SV_SD:  if(sd_ack) begin sd_wr <= 0; state <= S_SV_ACK; end
		S_SV_ACK:
			if(!sd_ack) begin
				blk <= blk + 7'd1;
				if(blk + 7'd1 == nblk) state <= S_IDLE;
				else state <= S_SV_RD;
			end

		default: state <= S_IDLE;
	endcase
end

endmodule
