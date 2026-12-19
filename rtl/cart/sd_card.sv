//============================================================================
//  SD card (SDHC) in SPI mode, on a MiSTer disk image
//
//  The card side of the SPI bus, one byte per xfer pulse (cs_n, din: the
//  byte on DI; dout: the byte the card drives on DO meanwhile, valid one
//  clock later, FF when not selected). Follows the SD Physical Layer
//  Simplified Specification, chapter 7 (SPI mode):
//
//  - after insertion only CMD0 is answered
//  - R1 comes one byte after a command (N_CR = 1), then, for a register or
//    a block, the start token, the data and its CRC16
//  - the data response follows the CRC of a written block at once, then the
//    card is busy (00) until the block is in the image
//  - CMD 0 1 8 9 10 12 13 16 17 18 24 25 55 58 59, ACMD 23 41 42 51; the
//    others are illegal commands. CRCs of commands and written data are not
//    checked (off by default in SPI mode; CMD59 does not turn it on).
//  openMSX's SdCard.cc knows the same commands.
//
//  The image is read when the host polls for the data: the second FF in a
//  row, because drivers send one dummy byte before CMD12 and no more data is
//  wanted then.
//============================================================================

module sd_card
(
	input             clk,

	// SPI
	input             xfer,
	input             cs_n,
	input       [7:0] din,
	output reg  [7:0] dout,

	// image (hps_io block device)
	input             mounted,
	input             readonly,
	input      [63:0] img_size,
	output reg [31:0] sd_lba = 0,
	output reg        sd_rd = 0,
	output reg        sd_wr = 0,
	input             sd_ack,
	input      [13:0] sd_buff_addr,
	input       [7:0] sd_buff_dout,
	input             sd_buff_wr,
	output      [7:0] sd_buff_din
);

//----------------------------------------------------------------------------
// Block buffer: 0-511 read from the image, 512-1023 to be written
//----------------------------------------------------------------------------
reg  [7:0] buff[1024];
reg  [7:0] b_q;
reg  [9:0] pos;                    // byte in the block
reg        cw;                     // a byte from the host is to be stored
reg  [8:0] cw_a;
reg  [7:0] cw_d;

wire       hw  = sd_ack & sd_buff_wr;
always @(posedge clk) begin
	if(hw | cw) buff[hw ? {1'b0, sd_buff_addr[8:0]} : {1'b1, cw_a}] <= hw ? sd_buff_dout : cw_d;
	b_q <= buff[sd_ack ? {1'b1, sd_buff_addr[8:0]} : {1'b0, pos[8:0]}];
end
assign sd_buff_din = b_q;

//----------------------------------------------------------------------------
// Registers
//----------------------------------------------------------------------------
reg [31:0] sectors = 0;
reg        ro;
wire [21:0] c_size = (sectors[31:10] == 0) ? 22'd0 : sectors[31:10] - 22'd1;   // 512 KB units - 1

localparam [1:0] D_BLOCK = 0, D_CSD = 1, D_CID = 2, D_SCR = 3;

function [7:0] regs(input [1:0] r, input [3:0] i);
	case({r, i})
		// CSD version 2.0: 25 MHz, command classes 0 2 4 8
		{D_CSD, 4'd0}:  regs = 8'h40;
		{D_CSD, 4'd1}:  regs = 8'h0E;
		{D_CSD, 4'd3}:  regs = 8'h32;
		{D_CSD, 4'd4}:  regs = 8'h11;
		{D_CSD, 4'd5}:  regs = 8'h59;
		{D_CSD, 4'd7}:  regs = {2'b00, c_size[21:16]};
		{D_CSD, 4'd8}:  regs = c_size[15:8];
		{D_CSD, 4'd9}:  regs = c_size[7:0];
		{D_CSD, 4'd10}: regs = 8'h7F;
		{D_CSD, 4'd11}: regs = 8'h80;
		{D_CSD, 4'd12}: regs = 8'h0A;
		{D_CSD, 4'd13}: regs = 8'h40;
		// CID: OEM "MS", product "MiSTr", revision 1.0, serial 1, June 2026
		{D_CID, 4'd1}:  regs = "M";
		{D_CID, 4'd2}:  regs = "S";
		{D_CID, 4'd3}:  regs = "M";
		{D_CID, 4'd4}:  regs = "i";
		{D_CID, 4'd5}:  regs = "S";
		{D_CID, 4'd6}:  regs = "T";
		{D_CID, 4'd7}:  regs = "r";
		{D_CID, 4'd8}:  regs = 8'h10;
		{D_CID, 4'd12}: regs = 8'h01;
		{D_CID, 4'd13}: regs = 8'h01;
		{D_CID, 4'd14}: regs = 8'hA6;
		// SCR: specification 2.0, SDHC, 1 and 4 bit bus
		{D_SCR, 4'd0}:  regs = 8'h02;
		{D_SCR, 4'd1}:  regs = 8'h35;
		default:        regs = 8'h00;
	endcase
endfunction

function [15:0] crc16(input [15:0] c, input [7:0] d);
	reg [15:0] x;
	begin
		x = c;
		for(int i = 7; i >= 0; i--) x = {x[14:0], 1'b0} ^ ((x[15] ^ d[i]) ? 16'h1021 : 16'h0000);
		crc16 = x;
	end
endfunction

function [6:0] crc7(input [6:0] c, input [7:0] d);
	reg [6:0] x;
	begin
		x = c;
		for(int i = 7; i >= 0; i--) x = {x[5:0], 1'b0} ^ ((x[6] ^ d[i]) ? 7'h09 : 7'h00);
		crc7 = x;
	end
endfunction

//----------------------------------------------------------------------------
// The card
//----------------------------------------------------------------------------
localparam [2:0] M_IDLE = 0,
                 M_TOK  = 1, M_DATA = 2, M_CRC = 3,        // to the host
                 M_WTOK = 4, M_WDAT = 5, M_WCRC = 6;       // from the host

reg  [2:0] mode = M_IDLE;
reg  [1:0] src;                    // what is sent: D_*
reg        multi;
reg [31:0] lba;
reg [15:0] crc;
reg  [6:0] c7;
reg        sel_ok = 0;             // CMD0 was received
reg        idle;                   // idle state: not initialized yet
reg        acmd;                   // CMD55 came before
reg  [2:0] cn = 0;                 // command bytes received
reg  [5:0] cmd;
reg [31:0] arg;
reg        rdly;                   // FF before the response
reg  [2:0] rn = 0;                 // response bytes to send
reg [39:0] resp;
reg        polled;                 // an FF was received while waiting for data
reg        rd_want = 0, rd_have = 0, wr_want = 0;
reg  [1:0] hs = 0;                 // image transfer: 0 none, 1 requested, 2 running
reg        hs_wr, hs_drop;
wire       wr_busy = wr_want | (hs != 0 & hs_wr);

wire [7:0] r1   = {7'd0, idle};
wire       in_r = arg < sectors;
wire [9:0] dlen = (src == D_BLOCK) ? 10'd512 : (src == D_SCR) ? 10'd8 : 10'd16;
wire [7:0] dreg = (src != D_SCR && pos[3:0] == 4'd15) ? {c7, 1'b1} : regs(src, pos[3:0]);
wire [7:0] dbyt = (src == D_BLOCK) ? b_q : dreg;

task automatic reply(input [2:0] n, input [39:0] v);
	begin rn <= n; resp <= v; end
endtask

always @(posedge clk) begin
	if(!hw) cw <= 0;

	if(xfer) begin
		dout <= 8'hFF;
		if(cs_n || sectors == 0) cn <= 0;
		else begin
			//----------------------------------------------------------------
			// output
			//----------------------------------------------------------------
			if(rn != 0) begin
				if(rdly) rdly <= 0;
				else begin
					dout <= resp[39:32];
					resp <= {resp[31:0], 8'hFF};
					rn   <= rn - 3'd1;
				end
			end
			else if(wr_busy) dout <= 8'h00;
			else case(mode)
				M_TOK: begin
					polled <= (din == 8'hFF);
					crc <= 0; c7 <= 0; pos <= 0;
					if(src == D_BLOCK && lba >= sectors) begin
						dout <= 8'h08;                              // data error token: out of range
						mode <= M_IDLE;
					end
					else if(src != D_BLOCK || rd_have) begin dout <= 8'hFE; mode <= M_DATA; end
					else if(polled && din == 8'hFF) rd_want <= 1;
				end
				M_DATA: begin
					dout <= dbyt;
					crc  <= crc16(crc, dbyt);
					c7   <= crc7(c7, dbyt);
					pos  <= pos + 10'd1;
					if(pos + 10'd1 == dlen) begin mode <= M_CRC; pos <= 0; end
				end
				M_CRC: begin
					dout <= pos[0] ? crc[7:0] : crc[15:8];
					pos  <= 10'd1;
					if(pos[0]) begin
						rd_have <= 0; polled <= 0; pos <= 0;
						if(src == D_BLOCK && multi) begin lba <= lba + 32'd1; mode <= M_TOK; end
						else mode <= M_IDLE;
					end
				end
				default: ;
			endcase

			//----------------------------------------------------------------
			// input
			//----------------------------------------------------------------
			if(mode == M_WDAT) begin
				cw <= 1; cw_a <= pos[8:0]; cw_d <= din;
				pos <= pos + 10'd1;
				if(pos == 10'd511) begin mode <= M_WCRC; pos <= 0; end
			end
			else if(mode == M_WCRC) begin
				pos <= 10'd1;
				if(pos[0]) begin
					mode <= multi ? M_WTOK : M_IDLE;
					rdly <= 0;
					if(ro || lba >= sectors) reply(3'd1, {8'h0D, 32'd0});      // write error
					else begin reply(3'd1, {8'h05, 32'd0}); wr_want <= 1; end   // accepted
				end
			end
			else if(mode == M_WTOK && cn == 0 && rn == 0 && !wr_busy && din == (multi ? 8'hFC : 8'hFE)) begin
				mode <= M_WDAT; pos <= 0;
			end
			else if(mode == M_WTOK && cn == 0 && multi && din == 8'hFD) mode <= M_IDLE;
			else if(cn == 0) begin
				if(din[7:6] == 2'b01) begin cmd <= din[5:0]; cn <= 3'd1; end
			end
			else if(cn != 3'd5) begin arg <= {arg[23:0], din}; cn <= cn + 3'd1; end
			else begin
				cn   <= 0;
				acmd <= 0;
				if(sel_ok || cmd == 6'd0) begin
					rdly <= 1;
					reply(3'd1, {r1, 32'd0});
					case({acmd, cmd})
						{1'b0, 6'd0}, {1'b1, 6'd0}: begin
							sel_ok <= 1; idle <= 1; mode <= M_IDLE;
							reply(3'd1, {8'h01, 32'd0});
						end
						{1'b0, 6'd1}, {1'b1, 6'd41}:                // a host that knows SDHC: ready
							if(arg[30]) begin idle <= 0; reply(3'd1, 40'd0); end
						{1'b0, 6'd8}:  reply(3'd5, {r1, 16'h0000, 4'h0, arg[11:0]});
						{1'b0, 6'd9}, {1'b0, 6'd10}, {1'b1, 6'd51}: begin
							src <= acmd ? D_SCR : cmd[0] ? D_CSD : D_CID; mode <= M_TOK;
						end
						{1'b0, 6'd12}: mode <= M_IDLE;
						{1'b0, 6'd13}: reply(3'd2, {r1, 32'd0});
						{1'b0, 6'd16}, {1'b0, 6'd59}, {1'b1, 6'd23}, {1'b1, 6'd42}: ;
						{1'b0, 6'd55}, {1'b1, 6'd55}: acmd <= 1;
						{1'b0, 6'd58}, {1'b1, 6'd58}: reply(3'd5, {r1, ~idle, ~idle, 30'h00FF8000});
						{1'b0, 6'd17}, {1'b0, 6'd18}, {1'b0, 6'd24}, {1'b0, 6'd25}:
							if(idle) reply(3'd1, {8'h05, 32'd0});
							else if(!in_r) reply(3'd1, {8'h40, 32'd0});     // parameter error
							else begin
								lba   <= arg;
								multi <= (cmd == 6'd18) || (cmd == 6'd25);
								src   <= D_BLOCK;
								mode  <= cmd[3] ? M_WTOK : M_TOK;
								rd_have <= 0; polled <= 0;
							end
						default: reply(3'd1, {r1 | 8'h04, 32'd0});      // illegal command
					endcase
				end
			end
		end
	end

	//------------------------------------------------------------------------
	// image transfers
	//------------------------------------------------------------------------
	if(mode != M_TOK) rd_want <= 0;
	case(hs)
		2'd0:
			if(wr_want & ~cw) begin
				sd_lba <= lba; sd_wr <= 1; hs_wr <= 1; wr_want <= 0; hs <= 2'd1;
			end
			else if(rd_want & ~rd_have & mode == M_TOK) begin
				sd_lba <= lba; sd_rd <= 1; hs_wr <= 0; hs_drop <= 0; rd_want <= 0; hs <= 2'd1;
			end
		2'd1: if(sd_ack) begin sd_rd <= 0; sd_wr <= 0; hs <= 2'd2; end
		default:
			if(!sd_ack) begin
				hs <= 2'd0;
				if(hs_wr) begin if(multi) lba <= lba + 32'd1; end
				else if(!hs_drop && mode == M_TOK) rd_have <= 1;
			end
	endcase
	if(hs != 0 && mode != M_TOK) hs_drop <= 1;             // stopped meanwhile: not the block wanted next

	// another card, or none
	if(mounted) begin
		sectors <= img_size[40:9]; ro <= readonly;
		sel_ok <= 0; idle <= 1; mode <= M_IDLE; cn <= 0; rn <= 0; acmd <= 0;
		rd_want <= 0; rd_have <= 0; wr_want <= 0; polled <= 0;
		sd_rd <= 0; sd_wr <= 0; hs <= 2'd0;
	end
end

endmodule
