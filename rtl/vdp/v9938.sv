//============================================================================
//  V9938 - BRING-UP VERSION
//
//  What this already does:
//    - CPU interface: ports 98-9B (mirrored to 9C-9F), register writes,
//      address setup, read-ahead buffer, status registers S#0-S#9,
//      palette (port 9A), indirect register write (port 9B)
//    - 128 KB VRAM in block RAM (logical/linear addressing)
//    - Frame timing from R#9: PAL 313 lines / NTSC 262 lines,
//      1368 master clocks per line, 192/212 active lines
//    - Vertical blank (F, IE0) and line (FH, IE1, R#19) interrupts
//    - TEXT1 (SCREEN 0, WIDTH 40) rendering so the BIOS prompt is visible;
//      every other mode only shows the border colour
//
//  What it does NOT do yet (this is where the accuracy work is):
//    - Exact horizontal timing, R#18 adjust, R#23 vertical scroll
//    - All other display modes, sprites, collision and 5th-sprite status
//    - VRAM access slots: CPU access currently always succeeds immediately,
//      the real chip delays it to the next free slot and too-fast writes
//      are lost (see openMSX VDPAccessSlots.cc)
//    - Command engine (S#2 CE always reads 0, TR always 1)
//    - Physical VRAM interleave in G6/G7, R#14 carry rules per mode
//    - Interlace / even-odd page, superimpose, light pen, mouse
//============================================================================

module v9938
(
	input            clk,          // 21.477270 MHz
	input            reset,

	// CPU interface
	input      [1:0] port,         // port number of the current access (A1:A0)
	input            wr,           // one-clock write strobe
	input            rd_end,       // one-clock strobe after a read completed
	input      [1:0] rd_port,      // port of the read that just completed
	input      [7:0] din,
	output reg [7:0] dout,
	output           int_n,
	output           irq,

	// Video
	output           ce_pix,       // 10.74 MHz (512 pixel resolution)
	output reg [7:0] r,
	output reg [7:0] g,
	output reg [7:0] b,
	output reg       hs,
	output reg       vs,
	output reg       hblank,
	output reg       vblank
);

//----------------------------------------------------------------------------
// Registers
//----------------------------------------------------------------------------
reg  [7:0] R[48];
reg [16:0] vaddr;           // R#14 is held in vaddr[16:14]
reg  [7:0] rd_ahead;
reg  [7:0] latch;
reg        first;           // first byte of a port 99 pair received
reg  [7:0] pal_latch;
reg        pal_first;
reg  [8:0] palette[16];     // {R[2:0], G[2:0], B[2:0]}

reg        F, FH;

// Standard MSX2 palette (V9938 power-on values are set by the BIOS anyway)
function [8:0] pal_init(input [3:0] i);
	case(i)
		 0: pal_init = 9'o000;  1: pal_init = 9'o000;  2: pal_init = 9'o161;  3: pal_init = 9'o373;
		 4: pal_init = 9'o117;  5: pal_init = 9'o237;  6: pal_init = 9'o511;  7: pal_init = 9'o267;
		 8: pal_init = 9'o711;  9: pal_init = 9'o733; 10: pal_init = 9'o661; 11: pal_init = 9'o664;
		12: pal_init = 9'o141; 13: pal_init = 9'o625; 14: pal_init = 9'o555; 15: pal_init = 9'o777;
	endcase
endfunction

//----------------------------------------------------------------------------
// VRAM: port A = CPU, port B = display
//----------------------------------------------------------------------------
reg  [7:0] vram[131072];
reg [16:0] cpu_va;
reg  [7:0] cpu_vd;
reg        cpu_vwe;
reg  [7:0] cpu_vq;

always @(posedge clk) begin
	if(cpu_vwe) vram[cpu_va] <= cpu_vd;
	cpu_vq <= vram[cpu_va];
end

reg [16:0] vid_a;
reg  [7:0] vid_q;
always @(posedge clk) vid_q <= vram[vid_a];

//----------------------------------------------------------------------------
// Timing
//----------------------------------------------------------------------------
localparam H_TOTAL      = 1368;
localparam H_SYNC_END   = 100;
localparam H_DISP_START = 200;        // left border starts
localparam H_DOT_START  = 252;        // first of 256 dots (13 border dots)
localparam H_DISP_END   = 1336;       // right border ends

wire        pal    = R[9][1];
wire        ln212  = R[9][7];
wire  [8:0] v_total  = pal ? 9'd313 : 9'd262;
wire  [8:0] v_active = ln212 ? 9'd212 : 9'd192;
wire  [8:0] v_top    = pal ? (ln212 ? 9'd49 : 9'd59) : (ln212 ? 9'd17 : 9'd27);
wire  [8:0] v_start  = 9'd16 + v_top;

reg [10:0] hcnt;
reg  [8:0] vcnt;

always @(posedge clk) begin
	if(reset) begin
		hcnt <= 0;
		vcnt <= 0;
	end
	else if(hcnt == H_TOTAL - 1) begin
		hcnt <= 0;
		vcnt <= (vcnt >= v_total - 1'd1) ? 9'd0 : vcnt + 1'd1;
	end
	else hcnt <= hcnt + 1'd1;
end

assign ce_pix = ~hcnt[0];

wire        in_lines = (vcnt >= v_start) && (vcnt < v_start + v_active);
wire  [8:0] line9    = vcnt - v_start;
wire  [7:0] line     = line9[7:0];
wire        h_disp   = (hcnt >= H_DISP_START) && (hcnt < H_DISP_END);
wire        h_dots   = (hcnt >= H_DOT_START) && (hcnt < H_DOT_START + 1024);

//----------------------------------------------------------------------------
// CPU interface
//----------------------------------------------------------------------------
reg [1:0] fetch_sr;

always @(posedge clk) begin
	cpu_vwe  <= 0;
	fetch_sr <= {fetch_sr[0], 1'b0};
	if(fetch_sr[1]) rd_ahead <= cpu_vq;

	if(reset) begin
		for(int i = 0; i < 48; i++) R[i] <= 8'h00;
		for(int i = 0; i < 16; i++) palette[i] <= pal_init(i);
		vaddr     <= 0;
		first     <= 0;
		pal_first <= 0;
		F         <= 0;
		FH        <= 0;
		fetch_sr  <= 0;
	end
	else begin
		// status flags from the display timing
		if(hcnt == 0 && vcnt == v_start + v_active) F <= 1;
		if(hcnt == 0 && in_lines && line == R[19])  FH <= 1;

		if(wr) begin
			case(port)
				2'd0: begin // VRAM data write
					cpu_va   <= vaddr;
					cpu_vd   <= din;
					cpu_vwe  <= 1;
					rd_ahead <= din;              // TODO: verify on V9938
					vaddr    <= vaddr + 1'd1;     // TODO: R#14 carry rules per mode
					first    <= 0;
				end
				2'd1: begin // control
					if(~first) begin
						latch <= din;
						first <= 1;
					end
					else begin
						first <= 0;
						if(din[7]) reg_write(din[5:0], latch);
						else begin
							vaddr[13:0] <= {din[5:0], latch};
							if(~din[6]) begin     // read setup: pre-fetch
								cpu_va   <= {vaddr[16:14], din[5:0], latch};
								fetch_sr <= 2'b01;
								vaddr    <= {vaddr[16:14], din[5:0], latch} + 1'd1;
							end
						end
					end
				end
				2'd2: begin // palette
					if(~pal_first) begin
						pal_latch <= din;
						pal_first <= 1;
					end
					else begin
						pal_first <= 0;
						palette[R[16][3:0]] <= {pal_latch[6:4], din[2:0], pal_latch[2:0]};
						R[16][3:0] <= R[16][3:0] + 1'd1;
					end
				end
				2'd3: begin // indirect register write
					if(R[17][5:0] != 6'd17) reg_write(R[17][5:0], din);
					if(~R[17][7]) R[17][5:0] <= R[17][5:0] + 1'd1;
				end
			endcase
		end

		if(rd_end) begin
			case(rd_port)
				2'd0: begin // VRAM read: next byte into the read-ahead buffer
					cpu_va   <= vaddr;
					fetch_sr <= 2'b01;
					vaddr    <= vaddr + 1'd1;
					first    <= 0;
				end
				2'd1: begin // status read
					first <= 0;
					if(R[15][3:0] == 4'd0) F  <= 0;
					if(R[15][3:0] == 4'd1) FH <= 0;
				end
				default: ;
			endcase
		end
	end
end

task reg_write(input [5:0] n, input [7:0] v);
	if(n < 6'd47) begin
		R[n] <= v;
		if(n == 6'd14) vaddr[16:14] <= v[2:0];
		if(n == 6'd16) pal_first <= 0;
	end
endtask

// Status registers
wire       VR = ~in_lines;
wire       HR = ~h_dots;
reg  [7:0] status;
always @* begin
	case(R[15][3:0])
		4'd0: status = {F, 1'b0, 1'b0, 5'h1F};
		4'd1: status = {1'b0, 1'b0, 5'b00000, FH};     // ID 0 = V9938
		4'd2: status = {1'b1, VR, HR, 1'b0, 2'b11, 1'b0, 1'b0};
		4'd4: status = 8'hFE;
		4'd6: status = 8'hFC;
		default: status = 8'h00;
	endcase
end

always @* begin
	case(port)
		2'd0: dout = rd_ahead;
		2'd1: dout = status;
		default: dout = 8'hFF;
	endcase
end

assign irq   = (F & R[1][5]) | (FH & R[0][4]);
assign int_n = ~irq;

//----------------------------------------------------------------------------
// Bring-up renderer: TEXT1 only
//----------------------------------------------------------------------------
wire mode_text1 = R[1][4] & ~R[1][3] & (R[0][3:1] == 3'b000);
wire screen_on  = R[1][6];

localparam H_TXT_FETCH = H_DOT_START + 8*4 - 24;   // one chr_cnt ahead of dot 8

reg  [4:0] sub;          // 0..23 clocks within a 6-dot character chr_cnt
reg  [5:0] chr_cnt;         // 0 = prefetch, 1..40 = displayed characters
reg        txt_run;
reg  [7:0] next_pat, cur_pat;
wire [4:0] row      = line[7:3];
wire [10:0] row40   = {row, 5'd0} + {row, 3'd0};

always @(posedge clk) begin
	if(hcnt == H_TXT_FETCH) begin
		txt_run <= 1;
		sub     <= 0;
		chr_cnt    <= 0;
	end
	else if(txt_run) begin
		if(sub == 5'd23) begin
			sub     <= 0;
			cur_pat <= next_pat;
			if(chr_cnt == 6'd40) txt_run <= 0;
			else chr_cnt <= chr_cnt + 1'd1;
		end
		else sub <= sub + 1'd1;
	end

	if(txt_run && chr_cnt < 6'd40) begin
		case(sub)
			5'd0: vid_a    <= {R[2][6:0], 10'd0} + row40 + chr_cnt;
			5'd2: vid_a    <= {R[4][5:0], vid_q, line[2:0]};
			5'd4: next_pat <= vid_q;
			default: ;
		endcase
	end
end

wire       txt_dot  = txt_run && chr_cnt != 0 && in_lines;
wire [2:0] dot      = sub[4:2];
wire       txt_bit  = cur_pat[3'd7 - dot];
wire [3:0] fg       = R[7][7:4];
wire [3:0] bg       = R[7][3:0];

wire [3:0] col_idx  = (screen_on && mode_text1 && txt_dot) ? (txt_bit ? fg : bg) : bg;
wire [3:0] col      = (col_idx == 4'd0) ? bg : col_idx;   // colour 0 = transparent
wire [8:0] rgb9     = palette[col];

always @(posedge clk) begin
	hs     <= hcnt < H_SYNC_END;
	vs     <= vcnt < 9'd3;
	hblank <= ~h_disp;
	vblank <= vcnt < 9'd16;
	if(h_disp && vcnt >= 9'd16) begin
		r <= {rgb9[8:6], rgb9[8:6], rgb9[8:7]};
		g <= {rgb9[5:3], rgb9[5:3], rgb9[5:4]};
		b <= {rgb9[2:0], rgb9[2:0], rgb9[2:1]};
	end
	else {r, g, b} <= 0;
end

endmodule
