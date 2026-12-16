//============================================================================
//  SDRAM controller for the MiSTer SDRAM module (32 MB, 16M x 16)
//
//  Runs at the system clock (21.48 MHz), which is far below the chip's
//  minimum period, so every timing (tRCD, tRP, tRC, tRFC) is met in one or two
//  clocks. One byte per access: ACTIVE, READ/WRITE with auto-precharge, CAS
//  latency 2. SDRAM_CLK is the inverted system clock (see the top level),
//  so the chip samples commands half a clock after they are set up and read
//  data is taken 3 clocks after the READ command.
//
//  A request is a one-clock pulse of rd or wr with addr/din valid; ready
//  pulses when the access is done (dout valid for a read). A request that
//  arrives while busy is remembered and served next. Auto refresh every
//  7.4 us (8192 rows per 64 ms needs 7.8 us).
//
//  Worst case read latency from rd to ready: 2 clocks of a running refresh
//  plus 5 = 7 clocks (330 ns), well inside a Z80 memory read.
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

localparam int REFRESH_CLKS = 160;   // 7.4 us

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

assign busy = (state != S_IDLE) | p_rd | p_wr;

always @(posedge clk) begin
	cmd         <= CMD_NOP;
	ready       <= 0;
	SDRAM_DQ_OE <= 0;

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
				state    <= S_RW;
			end

		S_RW: begin
			SDRAM_A    <= {4'b0010, p_addr[9:1]};   // A10: auto-precharge
			SDRAM_DQML <= p_addr[0];
			SDRAM_DQMH <= ~p_addr[0];
			a0         <= p_addr[0];
			if(p_wr) begin
				cmd         <= CMD_WRITE;
				SDRAM_DQ_O  <= {p_din, p_din};
				SDRAM_DQ_OE <= 1;
				wcnt        <= 3'd3;          // tWR (2 clocks) + tRP before the next ACTIVE
				state       <= S_REF;
				ready       <= 1;
			end
			else begin
				cmd   <= CMD_READ;
				wcnt  <= 3'd2;
				state <= S_WAIT;
			end
			if(!(rd | wr)) begin p_rd <= 0; p_wr <= 0; end
		end

		S_WAIT: begin
			wcnt <= wcnt - 3'd1;
			if(wcnt == 3'd1) state <= S_DATA;
		end

		S_DATA: begin
			dout  <= a0 ? SDRAM_DQ_I[15:8] : SDRAM_DQ_I[7:0];
			ready <= 1;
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
