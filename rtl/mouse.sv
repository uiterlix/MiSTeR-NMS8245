//============================================================================
//  MSX mouse on a joystick port (from a MiSTer PS/2 mouse)
//
//  Follows openMSX Mouse.cc (mouse mode): the software toggles pin 8
//  (PSG port B bit 4 / 5) and reads the movement in four nibbles on pins
//  1-4: X high, X low, Y high, Y low. A strobe high in the last phase
//  latches the movement since the previous read (clamped to -127..127, the
//  rest is kept), a second sequence without a new latch reads zeros, and
//  1.5 ms without a write to port B restarts the sequence. Positive X is
//  left, positive Y is up. Buttons: left on pin 6 (trigger A), right on
//  pin 7 (trigger B), low when pressed.
//
//  Movement is taken 1:1 from the PS/2 counts.
//============================================================================

module mouse #(parameter int CLK_HZ = 21328125)   // master clock (NMS 8245: 21.328125 MHz)
(
	input             clk,
	input             reset,
	input      [24:0] ps2_mouse,      // hps_io: toggle, Y, X, flags
	input             pb_wr,          // PSG port B written
	input             strobe,         // pin 8 level in that write
	output      [5:0] port_n          // trigB trigA right left down up (pin levels)
);

localparam [15:0] TIMEOUT = 16'(CLK_HZ * 15 / 10000);   // 1.5 ms

localparam [2:0] XHIGH1 = 0, XLOW1 = 1, YHIGH1 = 2, YLOW1 = 3,
                 XHIGH2 = 4, XLOW2 = 5, YHIGH2 = 6, YLOW2 = 7;

reg  [2:0] phase = YLOW2;
reg [15:0] idle = 0;
reg signed [11:0] cur_x = 0, cur_y = 0;   // movement not yet read
reg signed  [7:0] rel_x = 0, rel_y = 0;   // movement being read
reg        btn_l = 0, btn_r = 0;
reg        tog = 0;

function signed [7:0] clamp127(input signed [11:0] v);
	clamp127 = (v > 12'sd127) ? 8'sd127 : (v < -12'sd127) ? -8'sd127 : 8'(v);
endfunction

wire signed [11:0] dx = {{4{ps2_mouse[4]}}, ps2_mouse[15:8]};
wire signed [11:0] dy = {{4{ps2_mouse[5]}}, ps2_mouse[23:16]};

function signed [11:0] sat(input signed [12:0] v);
	sat = (v > 13'sd2047) ? 12'sd2047 : (v < -13'sd2047) ? -12'sd2047 : 12'(v);
endfunction

reg  [2:0] ph;
reg signed [11:0] nx, ny;

always @(posedge clk) begin
	nx = cur_x;
	ny = cur_y;
	tog <= ps2_mouse[24];
	if(ps2_mouse[24] != tog) begin
		nx = sat(13'(nx) - 13'(dx));    // PS/2 X right -> MSX negative
		ny = sat(13'(ny) + 13'(dy));    // PS/2 Y up    -> MSX positive
		btn_l <= ps2_mouse[0];
		btn_r <= ps2_mouse[1];
	end

	if(idle != 16'hFFFF) idle <= idle + 16'd1;

	if(pb_wr) begin
		idle <= 0;
		ph = (idle > TIMEOUT) ? YLOW2 : phase;
		case(ph)
			XHIGH1, XHIGH2, YHIGH1, YHIGH2: if(!strobe) ph = ph + 3'd1;
			XLOW1, XLOW2:                   if(strobe)  ph = ph + 3'd1;
			YLOW1:
				if(strobe) begin ph = XHIGH2; rel_x <= 0; rel_y <= 0; end
			default: // YLOW2
				if(strobe) begin
					ph = XHIGH1;
					rel_x <= clamp127(nx);
					rel_y <= clamp127(ny);
					nx = nx - 12'(clamp127(nx));
					ny = ny - 12'(clamp127(ny));
				end
		endcase
		phase <= ph;
	end

	cur_x <= nx;
	cur_y <= ny;

	if(reset) begin
		phase <= YLOW2;
		cur_x <= 0; cur_y <= 0;
		rel_x <= 0; rel_y <= 0;
	end
end

reg [3:0] nib;
always @* case(phase)
	XHIGH1, XHIGH2: nib = rel_x[7:4];
	XLOW1,  XLOW2:  nib = rel_x[3:0];
	YHIGH1, YHIGH2: nib = rel_y[7:4];
	default:        nib = rel_y[3:0];
endcase

assign port_n = {~btn_r, ~btn_l, nib};

endmodule
