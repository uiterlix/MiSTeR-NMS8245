//============================================================================
//  SDRAM controller for the MiSTer SDRAM module (32 MB, 16M x 16)
//
//  Runs at the system clock (21.48 MHz), which is far below the chip's
//  minimum period, so every timing (tRCD, tRP, tRC, tRFC) is met in one or two
//  clocks. One byte per access: ACTIVE, READ/WRITE with auto-precharge, CAS
//  latency 2. SDRAM_CLK is the inverted system clock (see the top level),
//  so the chip samples commands half a clock after they are set up. With
//  CAS latency 2 and burst length 1 the chip drives read data from tAC
//  after its first clock edge following the READ (1.5 system clocks after
//  the controller issued it) to tOH after the second (2.5 clocks), then
//  floats the bus: the data is taken 2 clocks after the READ command, in
//  the middle of that window. (Taking it at 3 clocks read a floating bus:
//  cartridges failed on the MiSTer while the simulation, whose chip model
//  had the same one-clock error, passed.)
//
//  A request is a one-clock pulse of rd or wr with addr/din valid; ready
//  pulses when the access is done (dout valid for a read). A request that
//  arrives while busy is remembered and served next. Port B (ready_b) is served when port A has nothing pending; its user must only
//  request when no port A request can follow within 10 clocks. Auto refresh every
//  7.5 us (8192 rows per 64 ms needs 7.8 us).
//
//  Byte masks: some MiSTer SDRAM modules tie DQML/DQMH to address lines
//  A11/A12 instead of their own pins, so the masks are driven on both, as
//  other MiSTer cores do: A12 = DQMH, A11 = DQML with the READ/WRITE
//  command (unused column address bits). Without it every byte write hit
//  both bytes of the word on such a module and an even address read the
//  odd byte (seen on the MiSTer: the cartridge header "AB" read as "BB").
//
//  Worst case read latency from rd to ready: 2 clocks of a running refresh
//  plus 4 = 6 clocks (280 ns), well inside a Z80 memory read.
//============================================================================

module sdram
(
	input             clk,
	input             init,          // hold high until the clock is stable

	input      [24:0] addr,          // byte address
	input             rd,
	input             wr,
	input       [7:0] din,
	output reg  [7:0] dout,
	output reg        ready,
	output            busy,

	input      [24:0] addr_b,
	input             rd_b,
	input             wr_b,
	input             w16_b,         // wr_b: din_b to both bytes of the word
	input       [7:0] din_b,
	output reg        ready_b,

	output reg [12:0] SDRAM_A,
	output reg  [1:0] SDRAM_BA,
	input      [15:0] SDRAM_DQ_I,
	output reg [15:0] SDRAM_DQ_O,
	output reg        SDRAM_DQ_OE,
	output reg        SDRAM_DQML,
	output reg        SDRAM_DQMH,
	output            SDRAM_nCS,
	output reg        SDRAM_nRAS,
	output reg        SDRAM_nCAS,
	output reg        SDRAM_nWE,
	output            SDRAM_CKE
);

assign SDRAM_nCS = 1'b0;
assign SDRAM_CKE = 1'b1;

//                                RAS CAS WE
localparam [2:0] CMD_NOP       = 3'b111;
localparam [2:0] CMD_ACTIVE    = 3'b011;
localparam [2:0] CMD_READ      = 3'b101;
localparam [2:0] CMD_WRITE     = 3'b100;
localparam [2:0] CMD_PRECHARGE = 3'b010;
localparam [2:0] CMD_REFRESH   = 3'b001;
localparam [2:0] CMD_LOADMODE  = 3'b000;

// burst length 1, sequential, CAS latency 2, single writes
localparam [12:0] MODE = 13'b000_1_00_010_0_000;

localparam int REFRESH_CLKS = 160;   // 7.50 us at 21.328125 MHz

reg [2:0] cmd;
always @* {SDRAM_nRAS, SDRAM_nCAS, SDRAM_nWE} = cmd;

localparam [3:0] S_INIT = 0, S_IDLE = 1, S_RW = 2, S_WAIT = 3, S_DATA = 4, S_REF = 5;
reg  [3:0] state = S_INIT;
reg [15:0] init_cnt = 0;
reg  [7:0] ref_cnt = 0;
reg  [2:0] wcnt;

// pending request
reg        p_rd = 0, p_wr = 0;
reg [24:0] p_addr;
reg  [7:0] p_din;
reg        a0;
reg        p_rd_b = 0, p_wr_b = 0;
reg [24:0] p_addr_b;
reg  [7:0] p_din_b;
reg        p_w16_b, cur_w16;
reg [24:0] cur_addr;
reg  [7:0] cur_din;
reg        cur_wr, cur_b;

wire       m_l = cur_addr[0] & ~(cur_wr & cur_w16);       // byte masks
wire       m_h = ~cur_addr[0] & ~(cur_wr & cur_w16);

assign busy = (state != S_IDLE) | p_rd | p_wr;

always @(posedge clk) begin
	cmd         <= CMD_NOP;
	ready       <= 0;
	ready_b     <= 0;
	SDRAM_DQ_OE <= 0;

	if(rd_b | wr_b) begin
		p_rd_b   <= rd_b;
		p_wr_b   <= wr_b;
		p_addr_b <= addr_b;
		p_din_b  <= din_b;
		p_w16_b  <= w16_b;
	end

	if(rd | wr) begin
		p_rd   <= rd;
		p_wr   <= wr;
		p_addr <= addr;
		p_din  <= din;
	end
	if(ref_cnt != 0) ref_cnt <= ref_cnt - 8'd1;

	if(init) begin
		state    <= S_INIT;
		init_cnt <= 0;
		p_rd     <= 0;
		p_wr     <= 0;
		p_rd_b   <= 0;
		p_wr_b   <= 0;
	end
	else case(state)
		// 100 us of NOPs, precharge all, 8 refreshes, mode register
		S_INIT: begin
			init_cnt <= init_cnt + 16'd1;
			SDRAM_DQML <= 1; SDRAM_DQMH <= 1;
			case(init_cnt)
				16'd2200: begin cmd <= CMD_PRECHARGE; SDRAM_A[10] <= 1; end
				16'd2204, 16'd2208, 16'd2212, 16'd2216,
				16'd2220, 16'd2224, 16'd2228, 16'd2232: cmd <= CMD_REFRESH;
				16'd2236: begin cmd <= CMD_LOADMODE; SDRAM_A <= MODE; SDRAM_BA <= 0; end
				16'd2240: begin state <= S_IDLE; ref_cnt <= REFRESH_CLKS[7:0]; end
				default: ;
			endcase
		end

		S_IDLE:
			if(ref_cnt == 0) begin
				cmd     <= CMD_REFRESH;
				ref_cnt <= REFRESH_CLKS[7:0];
				wcnt    <= 3'd1;
				state   <= S_REF;
			end
			else if(p_rd | p_wr | rd | wr) begin
				// row = addr[24:12], bank = addr[11:10], column = addr[9:1]
				cmd      <= CMD_ACTIVE;
				SDRAM_A  <= (rd | wr) ? addr[24:12] : p_addr[24:12];
				SDRAM_BA <= (rd | wr) ? addr[11:10] : p_addr[11:10];
				cur_addr <= (rd | wr) ? addr : p_addr;
				cur_din  <= (rd | wr) ? din  : p_din;
				cur_wr   <= (rd | wr) ? wr   : p_wr;
				cur_b    <= 0;
				cur_w16  <= 0;
				p_rd     <= 0;
				p_wr     <= 0;
				state    <= S_RW;
			end
			else if(p_rd_b | p_wr_b | rd_b | wr_b) begin
				cmd      <= CMD_ACTIVE;
				SDRAM_A  <= (rd_b | wr_b) ? addr_b[24:12] : p_addr_b[24:12];
				SDRAM_BA <= (rd_b | wr_b) ? addr_b[11:10] : p_addr_b[11:10];
				cur_addr <= (rd_b | wr_b) ? addr_b : p_addr_b;
				cur_din  <= (rd_b | wr_b) ? din_b  : p_din_b;
				cur_wr   <= (rd_b | wr_b) ? wr_b   : p_wr_b;
				cur_b    <= 1;
				cur_w16  <= (rd_b | wr_b) ? w16_b : p_w16_b;
				p_rd_b   <= 0;
				p_wr_b   <= 0;
				state    <= S_RW;
			end

		S_RW: begin
			SDRAM_A    <= {m_h, m_l, 2'b10, cur_addr[9:1]};   // A12/A11: DQMH/DQML, A10: auto-precharge
			SDRAM_DQML <= m_l;
			SDRAM_DQMH <= m_h;
			a0         <= cur_addr[0];
			if(cur_wr) begin
				cmd         <= CMD_WRITE;
				SDRAM_DQ_O  <= {cur_din, cur_din};
				SDRAM_DQ_OE <= 1;
				wcnt        <= 3'd3;          // tWR (2 clocks) + tRP before the next ACTIVE
				state       <= S_REF;
				ready       <= ~cur_b;
				ready_b     <= cur_b;
			end
			else begin
				cmd   <= CMD_READ;
				wcnt  <= 3'd1;
				state <= S_WAIT;
			end
		end

		S_WAIT: begin
			wcnt <= wcnt - 3'd1;
			if(wcnt == 3'd1) state <= S_DATA;
		end

		S_DATA: begin
			dout    <= a0 ? SDRAM_DQ_I[15:8] : SDRAM_DQ_I[7:0];
			ready   <= ~cur_b;
			ready_b <= cur_b;
			state <= S_IDLE;
		end

		// refresh (tRFC) or write recovery
		S_REF: begin
			wcnt <= wcnt - 3'd1;
			if(wcnt == 3'd1) state <= S_IDLE;
		end

		default: state <= S_IDLE;
	endcase
end

endmodule
