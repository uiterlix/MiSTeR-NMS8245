//============================================================================
//  Cassette player for .CAS images
//
//  Plays a .CAS image (in SDRAM) into the cassette input the way openMSX
//  does (CasImage.cc, MSX_CAS::convert): 3744 baud, 4 samples per bit at
//  14976 Hz; a 0 bit is one cycle (+ + - -), a 1 bit two (+ - + -); a byte
//  is a 0 start bit, 8 data bits (LSB first) and two 1 stop bits. Each CAS
//  header (1F A6 DE BA CC 13 7D 74) becomes 2 s of silence and 8000 header
//  bits; the data block after an ASCII / binary / BASIC file header gets 1 s
//  of silence and 2000 header bits, the way openMSX structures the files.
//  The BIOS measures the header tone, so it reads 3744 baud like 1200.
//
//  The tape moves only while the motor is on (PPI C bit 4 = 0); the input
//  bit is "sample >= 0" (silence and a stopped tape read 1), as in openMSX.
//
//  Segments are prepared one ahead from the image, which is read byte by
//  byte through a slow SDRAM port; a segment of output lasts at least one
//  sample (1434 clocks), preparing one takes far less.
//============================================================================

module cas_player #(parameter int CLK_HZ = 21328125)   // master clock (NMS 8245: 21.328125 MHz)
(
	input             clk,             // master clock, CLK_HZ
	input             dl,              // image download
	input             dl_wr,
	input      [20:0] dl_addr,
	input             rewind,
	input             motor,

	output reg        rd_req,          // image byte wanted
	output reg [20:0] rd_addr,
	input             rd_ready,
	input       [7:0] rd_data,

	output reg        cas_bit,
	output            active           // tape moving and not at its end
);

localparam int RATE     = 14976;            // 4 * 3744
localparam [15:0] LONG_SIL  = 16'd29952;    // 2 s
localparam [15:0] SHORT_SIL = 16'd14976;    // 1 s
localparam [15:0] LONG_HDR  = 16'd8000;
localparam [15:0] SHORT_HDR = 16'd2000;

localparam [1:0] G_SIL = 0, G_HDR = 1, G_BYTE = 2, G_END = 3;

reg [21:0] size = 0;
reg        loaded = 0;

//----------------------------------------------------------------------------
// Sample clock and output: current segment, next segment
//----------------------------------------------------------------------------
reg  [1:0] c_typ = G_END, n_typ;
reg [15:0] c_cnt;                 // samples (silence) / bits (header) left after the current one
reg  [7:0] c_byte;
reg  [3:0] c_bit;                 // byte: bit 0..10
reg  [1:0] c_smp;                 // sample within a bit
reg        c_valid = 0;
reg [15:0] n_cnt;
reg  [7:0] n_byte;
reg        n_valid = 0;
reg        n_take;

reg [24:0] acc = 0;
wire       rolling = motor & loaded & ~(c_valid && c_typ == G_END);
assign     active  = rolling;

// sample value of a bit: 0 -> + + - -, 1 -> + - + -
function smp(input b, input [1:0] i);
	smp = b ? ~i[0] : ~i[1];
endfunction

wire c_bitval = (c_bit == 4'd0) ? 1'b0 : (c_bit >= 4'd9) ? 1'b1 : c_byte[c_bit - 4'd1];

always @(posedge clk) begin
	n_take <= 0;
	if(dl | rewind) begin
		acc     <= 0;
		c_valid <= 0;
		cas_bit <= 1;
	end
	else if(!rolling) cas_bit <= 1;
	else begin
		if(acc >= 25'(CLK_HZ - RATE)) begin
			acc <= acc - 25'(CLK_HZ - RATE);
			// next sample: advance the current segment, or take the next
			if(!c_valid || (c_typ == G_SIL && c_cnt == 0) ||
			   (c_typ == G_HDR && c_smp == 2'd0 && c_cnt == 0) ||
			   (c_typ == G_BYTE && c_bit == 4'd11)) begin
				if(n_valid) begin
					c_valid <= 1;
					c_typ   <= n_typ;
					c_byte  <= n_byte;
					c_bit   <= 0;
					c_smp   <= 0;
					n_take  <= 1;
					case(n_typ)
						G_SIL:  begin cas_bit <= 1; c_cnt <= n_cnt - 16'd1; end
						G_HDR:  begin cas_bit <= smp(1'b1, 2'd0); c_cnt <= n_cnt - 16'd1; c_smp <= 2'd1; end
						G_BYTE: begin cas_bit <= smp(1'b0, 2'd0); c_smp <= 2'd1; end
						default: cas_bit <= 1;
					endcase
				end
				else cas_bit <= 1;             // not ready (does not happen)
			end
			else case(c_typ)
				G_SIL: begin cas_bit <= 1; c_cnt <= c_cnt - 16'd1; end
				G_HDR: begin
					if(c_smp == 2'd0) c_cnt <= c_cnt - 16'd1;   // a new bit starts
					cas_bit <= smp(1'b1, c_smp);
					c_smp   <= c_smp + 2'd1;
				end
				G_BYTE: begin
					cas_bit <= smp(c_bitval, c_smp);
					c_smp   <= c_smp + 2'd1;
					if(c_smp == 2'd3) c_bit <= c_bit + 4'd1;
				end
				default: cas_bit <= 1;
			endcase
		end
		else acc <= acc + 25'(RATE);
	end
end

//----------------------------------------------------------------------------
// Decoder (openMSX MSX_CAS::convert)
//----------------------------------------------------------------------------
localparam [4:0] D_IDLE = 0, D_SCAN = 1, D_SCAN2 = 2, D_E1 = 3, D_TYPE = 4, D_TYPE2 = 5,
                 D_WD = 6, D_WD_LOOP = 7, D_WD_CHK = 8, D_WD_BYTE = 9, D_WD_TAIL = 10,
                 D_WD_TBYTE = 11, D_AFTER = 12, D_BIN2 = 13, D_ASC2 = 14, D_END = 15,
                 D_CMP = 16, D_CREAD = 17, D_READ = 18, D_EMIT = 19;

localparam [1:0] M_UNK = 0, M_BIN = 1, M_ASC = 2;

reg  [4:0] st = D_IDLE, ret, emit_ret;
reg [21:0] pos;
reg  [1:0] mode;
reg        phase, eof;
reg  [3:0] k, klen;
reg        m_hdr, m_asc, m_bin, m_bas;
reg  [7:0] rbyte;
reg  [1:0] e_typ;
reg [15:0] e_cnt;
reg  [7:0] e_byte;
reg        dl_d;
reg        rd_wait = 0;

function [7:0] hdr_byte(input [3:0] i);
	case(i[2:0])
		3'd0: hdr_byte = 8'h1F; 3'd1: hdr_byte = 8'hA6; 3'd2: hdr_byte = 8'hDE; 3'd3: hdr_byte = 8'hBA;
		3'd4: hdr_byte = 8'hCC; 3'd5: hdr_byte = 8'h13; 3'd6: hdr_byte = 8'h7D; default: hdr_byte = 8'h74;
	endcase
endfunction

wire fits8  = (pos + 22'd8)  <= size;
wire fits10 = (pos + 22'd10) <= size;

task emit(input [1:0] t, input [15:0] c, input [7:0] b, input [4:0] next);
	begin
		e_typ <= t; e_cnt <= c; e_byte <= b; emit_ret <= next; st <= D_EMIT;
	end
endtask

always @(posedge clk) begin
	dl_d   <= dl;
	rd_req <= 0;
	if(n_take) n_valid <= 0;

	if(dl) begin
		if(!dl_d) size <= 0;
		if(dl_wr) size <= {1'b0, dl_addr} + 22'd1;
		loaded  <= 0;
		st      <= D_IDLE;
		n_valid <= 0;
	end
	else if(dl_d | rewind) begin
		loaded  <= (size != 0);
		pos     <= 0;
		n_valid <= 0;
		st      <= (size != 0) ? D_SCAN : D_IDLE;
	end
	else case(st)
		D_IDLE: ;

		// look for a CAS header (skipping other bytes)
		D_SCAN:
			if(!fits8) st <= D_END;
			else begin k <= 0; klen <= 4'd8; m_hdr <= 1; m_asc <= 0; m_bin <= 0; m_bas <= 0; ret <= D_SCAN2; st <= D_CMP; end
		D_SCAN2:
			if(m_hdr) begin pos <= pos + 22'd8; emit(G_SIL, LONG_SIL, 8'd0, D_E1); end
			else begin pos <= pos + 22'd1; st <= D_SCAN; end
		D_E1: emit(G_HDR, LONG_HDR, 8'd0, D_TYPE);

		// file type from the 10 bytes after the header
		D_TYPE:
			if(fits10) begin k <= 0; klen <= 4'd10; m_hdr <= 0; m_asc <= 1; m_bin <= 1; m_bas <= 1; ret <= D_TYPE2; st <= D_CMP; end
			else begin mode <= M_UNK; phase <= 0; st <= D_WD; end
		D_TYPE2: begin
			mode  <= m_asc ? M_ASC : (m_bin | m_bas) ? M_BIN : M_UNK;
			phase <= 0;
			st    <= D_WD;
		end

		// writeData: bytes up to the next header (eof: a 1A was written)
		D_WD: begin eof <= 0; st <= D_WD_LOOP; end
		D_WD_LOOP:
			if(fits8) begin k <= 0; klen <= 4'd8; m_hdr <= 1; m_asc <= 0; m_bin <= 0; m_bas <= 0; ret <= D_WD_CHK; st <= D_CMP; end
			else st <= D_WD_TAIL;
		D_WD_CHK:
			if(m_hdr) st <= D_AFTER;
			else begin rd_addr <= pos[20:0]; ret <= D_WD_BYTE; st <= D_READ; end
		D_WD_BYTE: begin
			if(rbyte == 8'h1A) eof <= 1;
			pos <= pos + 22'd1;
			emit(G_BYTE, 16'd0, rbyte, D_WD_LOOP);
		end
		D_WD_TAIL:
			if(pos < size) begin rd_addr <= pos[20:0]; ret <= D_WD_TBYTE; st <= D_READ; end
			else begin eof <= 0; st <= D_AFTER; end
		D_WD_TBYTE: begin pos <= pos + 22'd1; emit(G_BYTE, 16'd0, rbyte, D_WD_TAIL); end

		// what follows a block, per file type
		D_AFTER:
			case(mode)
				M_BIN:
					if(!phase) emit(G_SIL, SHORT_SIL, 8'd0, D_BIN2);
					else st <= D_SCAN;
				M_ASC:
					if(!phase || (!eof && fits8)) begin
						pos   <= pos + 22'd8;
						phase <= 1;
						emit(G_SIL, SHORT_SIL, 8'd0, D_ASC2);
					end
					else st <= D_SCAN;
				default: st <= D_SCAN;
			endcase
		D_BIN2: begin pos <= pos + 22'd8; phase <= 1; emit(G_HDR, SHORT_HDR, 8'd0, D_WD); end
		D_ASC2: emit(G_HDR, SHORT_HDR, 8'd0, D_WD);

		D_END: emit(G_END, 16'd0, 8'd0, D_IDLE);

		// compare klen bytes at pos with the header / file type patterns
		D_CMP:
			if(k == klen || !(m_hdr | m_asc | m_bin | m_bas)) st <= ret;
			else begin rd_addr <= 21'(pos + {18'd0, k}); st <= D_CREAD; end
		D_CREAD: begin
			if(!rd_req && !rd_wait) rd_req <= 1;
			if(rd_ready) begin
				if(rd_data != hdr_byte(k)) m_hdr <= 0;
				if(rd_data != 8'hEA) m_asc <= 0;
				if(rd_data != 8'hD0) m_bin <= 0;
				if(rd_data != 8'hD3) m_bas <= 0;
				k  <= k + 4'd1;
				st <= D_CMP;
			end
		end

		// read one image byte
		D_READ: begin
			if(!rd_req && !rd_wait) rd_req <= 1;
			if(rd_ready) begin rbyte <= rd_data; st <= ret; end
		end

		// hand a segment to the player
		D_EMIT:
			if(!n_valid || n_take) begin
				n_typ   <= e_typ;
				n_cnt   <= e_cnt;
				n_byte  <= e_byte;
				n_valid <= 1;
				st      <= emit_ret;
			end

		default: st <= D_IDLE;
	endcase
end

// a read is outstanding from the request until rd_ready
always @(posedge clk) begin
	if(rd_req) rd_wait <= 1;
	if(rd_ready | dl | rewind) rd_wait <= 0;
end

endmodule
