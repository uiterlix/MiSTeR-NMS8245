//============================================================================
//  Save manager: library controller and program ROM
//
//  Not part of the NMS 8245. In manager mode (see rtl/savestate.sv) slot 0
//  shows the manager program (rtl/ssmgr/ssmgr.asm, 8 KB, mirrored) in
//  0000-3FFF and the BIOS in 4000-7FFF; the program lists, names, stores,
//  loads and deletes save states in a library image mounted from the SD
//  card (savestate library, a file of the user's choosing).
//
//  I/O ports (manager mode only)
//    40h  W  command: 1 read sector to the buffer, 2 write the buffer to
//            the sector, 3 store the staging area at the sector (514
//            sectors), 4 fetch it from there, 5 resume (put the staging
//            area back, leave manager mode)
//         R  status: bit 0 busy, 1 library mounted, 2 error, 3 read-only
//    41h-43h W  sector number (LBA), low byte first
//    44h  RW sector buffer, the pointer advances after each access
//    45h  W  buffer pointer to 0
//    46h-48h R  library size in sectors, low byte first
//
//  A state is the staging area as MiSTer writes a .ss file (header, then
//  the data; 262912 bytes in 514 sectors).
//
//  This program is free software; you can redistribute it and/or modify it
//  under the terms of the GNU General Public License as published by the Free
//  Software Foundation; either version 2 of the License, or (at your option)
//  any later version.
//============================================================================

module ssmgr
(
	input             clk,
	input             reset,
	input             mgr,            // manager mode

	// CPU
	input      [15:0] a,
	input       [7:0] din,
	input             io_wr_s,        // first clock of an I/O write
	input             io_rd_end,      // clock after an I/O read ended
	input       [7:0] io_rd_port,     // its port
	output            oe,             // an I/O read of these ports
	output reg  [7:0] dout,
	output reg  [7:0] rom_q,          // program ROM at a[12:0]
	output reg        resume,

	// DDR3: the staging area (slot 4 of rtl/savestate.sv)
	output            ddr_act,
	output     [28:0] ddr_addr,
	output reg        ddr_rd,
	output reg        ddr_we,
	output reg [63:0] ddr_din,
	input      [63:0] ddr_dout,
	input             ddr_dout_ready,
	input             ddr_busy,

	// library image (hps_io block device)
	input             img_mounted,
	input             img_readonly,
	input      [63:0] img_size,
	output reg [31:0] sd_lba,
	output reg        sd_rd,
	output reg        sd_wr,
	input             sd_ack,
	input      [13:0] sd_buff_addr,
	input       [7:0] sd_buff_dout,
	output      [7:0] sd_buff_din,
	input             sd_buff_wr
);

//----------------------------------------------------------------------------
// Program ROM
//----------------------------------------------------------------------------
reg [7:0] rom[8192];
`ifdef VERILATOR
initial $readmemh("../rtl/ssmgr/ssmgr.hex", rom);
`else
initial $readmemh("rtl/ssmgr/ssmgr.hex", rom);
`endif
always @(posedge clk) rom_q <= rom[a[12:0]];

//----------------------------------------------------------------------------
// Library
//----------------------------------------------------------------------------
reg        mounted = 0, ro = 0;
reg [23:0] sectors = 0;
always @(posedge clk) if(img_mounted) begin
	mounted <= img_size != 0;
	ro      <= img_readonly;
	sectors <= (img_size[63:33] != 0) ? 24'hFFFFFF : img_size[32:9];
end

// sector buffer: for hps_io while it transfers a sector (sd_ack), else for the
// CPU and the copy engine. One port: Quartus makes flip-flops of a buffer that
// is written from two sides.
reg  [7:0] buff[512];
reg  [8:0] ba;                     // port A address
reg  [7:0] bq;
reg        bwe;
reg  [7:0] bwd;
wire [8:0] m_a  = sd_ack ? sd_buff_addr[8:0] : ba;
wire       m_we = sd_ack ? sd_buff_wr : bwe;
wire [7:0] m_d  = sd_ack ? sd_buff_dout : bwd;
always @(posedge clk) begin
	if(m_we) buff[m_a] <= m_d;
	bq <= buff[m_a];
end
assign sd_buff_din = bq;

//----------------------------------------------------------------------------
// Ports
//----------------------------------------------------------------------------
localparam [3:0] S_IDLE = 0, S_SDREQ = 1, S_SDACK = 2, S_FILL = 3, S_FILLR = 4, S_FILLW = 5,
                 S_DRAIN = 6, S_DRAINR = 7, S_DRAINW = 8, S_NEXT = 9, S_DDRR = 10, S_DDRD = 11, S_DDRW = 12;

reg  [3:0] st = S_IDLE, ret;
reg  [2:0] cmd;
reg        err;
reg [23:0] lba;
reg  [9:0] sec;                    // sector of a state (0-513)
reg  [5:0] w;                      // word of the sector
reg  [2:0] b;                      // byte of the word
reg [63:0] word;

wire busy = st != S_IDLE;
wire sel  = mgr && a[7:4] == 4'h4 && a[3:0] <= 4'h8;
wire rsel = mgr && io_rd_port[7:4] == 4'h4;

assign oe = sel;
always @* begin
	case(a[3:0])
		4'h0:    dout = {4'h0, ro, err, mounted, busy};
		4'h4:    dout = bq;
		4'h6:    dout = sectors[7:0];
		4'h7:    dout = sectors[15:8];
		4'h8:    dout = sectors[23:16];
		default: dout = 8'hFF;
	endcase
end

localparam [28:0] STAGE = 29'h07C40000;     // 3E200000 (bytes): slot 4
assign ddr_addr = STAGE + {9'd0, sec, w};
assign ddr_act  = st != S_IDLE;

always @(posedge clk) begin
	bwe    <= 0;
	resume <= 0;

	if(reset) begin
		st <= S_IDLE;
		err <= 0;
		ba <= 0;
		sd_rd <= 0; sd_wr <= 0;
		ddr_rd <= 0; ddr_we <= 0;
	end
	else case(st)
		S_IDLE: begin
			if(mgr && io_wr_s && a[7:4] == 4'h4) case(a[3:0])
				4'h0: begin
					cmd <= din[2:0];
					sec <= 0;
					err <= 0;
					case(din[2:0])
						3'd1, 3'd2, 3'd3, 3'd4:
							if(!mounted || (ro && (din[2:0] == 3'd2 || din[2:0] == 3'd3)) ||
							   lba + ((din[2:0] >= 3'd3) ? 24'd514 : 24'd1) > sectors) err <= 1;
							else if(din[2:0] == 3'd3) begin w <= 0; st <= S_FILL; end
							else st <= S_SDREQ;
						3'd5: resume <= 1;
						default: ;
					endcase
				end
				4'h1: lba[7:0]   <= din;
				4'h2: lba[15:8]  <= din;
				4'h3: lba[23:16] <= din;
				4'h4: begin bwe <= 1; bwd <= din; end
				4'h5: ba <= 0;
				default: ;
			endcase
			if(bwe) ba <= ba + 1'd1;                          // after a write
			if(rsel && io_rd_end && io_rd_port[3:0] == 4'h4) ba <= ba + 1'd1;
		end

		// one sector between the buffer and the library
		S_SDREQ: begin
			sd_lba <= {8'd0, lba + {14'd0, sec}};
			if(cmd == 3'd2 || cmd == 3'd3) sd_wr <= 1; else sd_rd <= 1;
			st <= S_SDACK;
		end
		S_SDACK:
			if(sd_ack) begin sd_rd <= 0; sd_wr <= 0; end
			else if(!sd_rd && !sd_wr) begin
				ba <= 0;
				if(cmd == 3'd4) begin w <= 0; b <= 0; st <= S_DRAIN; end
				else if(cmd == 3'd3) st <= S_NEXT;
				else st <= S_IDLE;
			end

		// store: 64 words from DDR3 into the buffer, then write the sector
		S_FILL: begin
			ddr_rd <= 1;
			ret    <= S_FILLR;
			st     <= S_DDRR;
		end
		S_FILLR: begin
			b  <= 0;
			st <= S_FILLW;
		end
		S_FILLW: begin
			ba  <= {w, b};
			bwd <= word[8*b +: 8];
			bwe <= 1;
			b   <= b + 1'd1;
			if(b == 3'd7) begin
				w <= w + 1'd1;
				st <= (w == 6'd63) ? S_SDREQ : S_FILL;
			end
		end

		// fetch: the buffer into 64 words of DDR3
		S_DRAIN: begin
			ba <= {w, b};
			st <= S_DRAINR;
		end
		S_DRAINR: st <= S_DRAINW;          // bq follows ba one clock later
		S_DRAINW: begin
			word <= {bq, word[63:8]};
			b    <= b + 1'd1;
			if(b == 3'd7) begin
				ddr_din <= {bq, word[63:8]};
				ddr_we  <= 1;
				ret     <= (w == 6'd63) ? S_NEXT : S_DRAIN;
				st      <= S_DDRW;
			end
			else st <= S_DRAIN;
		end

		S_NEXT: begin
			sec <= sec + 1'd1;
			w   <= 0;
			b   <= 0;
			if(sec == 10'd513) st <= S_IDLE;
			else st <= (cmd == 3'd3) ? S_FILL : S_SDREQ;
		end

		// DDR3 accesses
		S_DDRR:
			if(~ddr_busy) begin ddr_rd <= 0; st <= S_DDRD; end
		S_DDRD:
			if(ddr_dout_ready) begin word <= ddr_dout; st <= ret; end
		S_DDRW:
			if(~ddr_busy) begin
				ddr_we <= 0;
				if(ret == S_DRAIN) w <= w + 1'd1;
				st <= ret;
			end

		default: st <= S_IDLE;
	endcase
end

endmodule
