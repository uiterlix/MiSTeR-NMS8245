//============================================================================
//  PS/2 (MiSTer ps2_key) to MSX international keyboard matrix
//
//  NMS 8245: international layout, no numeric keypad.
//  Matrix rows (bit 0 .. bit 7):
//    0: 0 1 2 3 4 5 6 7
//    1: 8 9 - = \ [ ] ;
//    2: ' ` , . / DEAD A B
//    3: C D E F G H I J
//    4: K L M N O P Q R
//    5: S T U V W X Y Z
//    6: SHIFT CTRL GRAPH CAPS CODE F1 F2 F3
//    7: F4 F5 ESC TAB STOP BS SELECT RETURN
//    8: SPACE HOME INS DEL LEFT UP DOWN RIGHT
//
//  PC mapping: Left Alt = GRAPH, Right Alt = CODE, F8 = STOP, F7 = SELECT,
//  End = SELECT, Right Ctrl = DEAD.
//
//  Key ghosting as on the real keyboard (openMSX doKeyGhosting with
//  key_ghosting_sgc_protected, as configured for the NMS 8245): when two rows
//  share a pressed column, each also reads the other's pressed keys, except
//  that SHIFT, GRAPH and CODE (row 6, behind diodes) are not passed to other
//  rows. One step of this per clock from the pressed keys, repeated until
//  nothing changes (at most 9 clocks after a key event).
//============================================================================

module keyboard
(
	input         clk,
	input         reset,
	input  [10:0] ps2_key,
	input   [3:0] row,
	output  [7:0] data         // active low
);

reg [7:0] matrix[9];
reg       old_stb;

wire       pressed = ps2_key[9];
wire       ext     = ps2_key[8];
wire [7:0] code    = ps2_key[7:0];

reg  [3:0] k_row;
reg  [2:0] k_bit;
reg        k_valid;

always @* begin
	k_valid = 1;
	k_row   = 0;
	k_bit   = 0;
	case({ext, code})
		// row 0
		9'h0_45: {k_row, k_bit} = {4'd0, 3'd0}; // 0
		9'h0_16: {k_row, k_bit} = {4'd0, 3'd1}; // 1
		9'h0_1E: {k_row, k_bit} = {4'd0, 3'd2}; // 2
		9'h0_26: {k_row, k_bit} = {4'd0, 3'd3}; // 3
		9'h0_25: {k_row, k_bit} = {4'd0, 3'd4}; // 4
		9'h0_2E: {k_row, k_bit} = {4'd0, 3'd5}; // 5
		9'h0_36: {k_row, k_bit} = {4'd0, 3'd6}; // 6
		9'h0_3D: {k_row, k_bit} = {4'd0, 3'd7}; // 7
		// row 1
		9'h0_3E: {k_row, k_bit} = {4'd1, 3'd0}; // 8
		9'h0_46: {k_row, k_bit} = {4'd1, 3'd1}; // 9
		9'h0_4E: {k_row, k_bit} = {4'd1, 3'd2}; // -
		9'h0_55: {k_row, k_bit} = {4'd1, 3'd3}; // =
		9'h0_5D: {k_row, k_bit} = {4'd1, 3'd4}; // backslash
		9'h0_54: {k_row, k_bit} = {4'd1, 3'd5}; // [
		9'h0_5B: {k_row, k_bit} = {4'd1, 3'd6}; // ]
		9'h0_4C: {k_row, k_bit} = {4'd1, 3'd7}; // ;
		// row 2
		9'h0_52: {k_row, k_bit} = {4'd2, 3'd0}; // '
		9'h0_0E: {k_row, k_bit} = {4'd2, 3'd1}; // `
		9'h0_41: {k_row, k_bit} = {4'd2, 3'd2}; // ,
		9'h0_49: {k_row, k_bit} = {4'd2, 3'd3}; // .
		9'h0_4A: {k_row, k_bit} = {4'd2, 3'd4}; // /
		9'h1_14: {k_row, k_bit} = {4'd2, 3'd5}; // DEAD (right ctrl)
		9'h0_1C: {k_row, k_bit} = {4'd2, 3'd6}; // A
		9'h0_32: {k_row, k_bit} = {4'd2, 3'd7}; // B
		// row 3
		9'h0_21: {k_row, k_bit} = {4'd3, 3'd0}; // C
		9'h0_23: {k_row, k_bit} = {4'd3, 3'd1}; // D
		9'h0_24: {k_row, k_bit} = {4'd3, 3'd2}; // E
		9'h0_2B: {k_row, k_bit} = {4'd3, 3'd3}; // F
		9'h0_34: {k_row, k_bit} = {4'd3, 3'd4}; // G
		9'h0_33: {k_row, k_bit} = {4'd3, 3'd5}; // H
		9'h0_43: {k_row, k_bit} = {4'd3, 3'd6}; // I
		9'h0_3B: {k_row, k_bit} = {4'd3, 3'd7}; // J
		// row 4
		9'h0_42: {k_row, k_bit} = {4'd4, 3'd0}; // K
		9'h0_4B: {k_row, k_bit} = {4'd4, 3'd1}; // L
		9'h0_3A: {k_row, k_bit} = {4'd4, 3'd2}; // M
		9'h0_31: {k_row, k_bit} = {4'd4, 3'd3}; // N
		9'h0_44: {k_row, k_bit} = {4'd4, 3'd4}; // O
		9'h0_4D: {k_row, k_bit} = {4'd4, 3'd5}; // P
		9'h0_15: {k_row, k_bit} = {4'd4, 3'd6}; // Q
		9'h0_2D: {k_row, k_bit} = {4'd4, 3'd7}; // R
		// row 5
		9'h0_1B: {k_row, k_bit} = {4'd5, 3'd0}; // S
		9'h0_2C: {k_row, k_bit} = {4'd5, 3'd1}; // T
		9'h0_3C: {k_row, k_bit} = {4'd5, 3'd2}; // U
		9'h0_2A: {k_row, k_bit} = {4'd5, 3'd3}; // V
		9'h0_1D: {k_row, k_bit} = {4'd5, 3'd4}; // W
		9'h0_22: {k_row, k_bit} = {4'd5, 3'd5}; // X
		9'h0_35: {k_row, k_bit} = {4'd5, 3'd6}; // Y
		9'h0_1A: {k_row, k_bit} = {4'd5, 3'd7}; // Z
		// row 6
		9'h0_12,
		9'h0_59: {k_row, k_bit} = {4'd6, 3'd0}; // SHIFT (left / right)
		9'h0_14: {k_row, k_bit} = {4'd6, 3'd1}; // CTRL (left)
		9'h0_11: {k_row, k_bit} = {4'd6, 3'd2}; // GRAPH (left alt)
		9'h0_58: {k_row, k_bit} = {4'd6, 3'd3}; // CAPS
		9'h1_11: {k_row, k_bit} = {4'd6, 3'd4}; // CODE (right alt)
		9'h0_05: {k_row, k_bit} = {4'd6, 3'd5}; // F1
		9'h0_06: {k_row, k_bit} = {4'd6, 3'd6}; // F2
		9'h0_04: {k_row, k_bit} = {4'd6, 3'd7}; // F3
		// row 7
		9'h0_0C: {k_row, k_bit} = {4'd7, 3'd0}; // F4
		9'h0_03: {k_row, k_bit} = {4'd7, 3'd1}; // F5
		9'h0_76: {k_row, k_bit} = {4'd7, 3'd2}; // ESC
		9'h0_0D: {k_row, k_bit} = {4'd7, 3'd3}; // TAB
		9'h0_0A: {k_row, k_bit} = {4'd7, 3'd4}; // STOP (F8)
		9'h0_66: {k_row, k_bit} = {4'd7, 3'd5}; // BS
		9'h0_83,
		9'h1_69: {k_row, k_bit} = {4'd7, 3'd6}; // SELECT (F7 / End)
		9'h0_5A,
		9'h1_5A: {k_row, k_bit} = {4'd7, 3'd7}; // RETURN (enter / keypad enter)
		// row 8
		9'h0_29: {k_row, k_bit} = {4'd8, 3'd0}; // SPACE
		9'h1_6C: {k_row, k_bit} = {4'd8, 3'd1}; // HOME
		9'h1_70: {k_row, k_bit} = {4'd8, 3'd2}; // INS
		9'h1_71: {k_row, k_bit} = {4'd8, 3'd3}; // DEL
		9'h1_6B: {k_row, k_bit} = {4'd8, 3'd4}; // LEFT
		9'h1_75: {k_row, k_bit} = {4'd8, 3'd5}; // UP
		9'h1_72: {k_row, k_bit} = {4'd8, 3'd6}; // DOWN
		9'h1_74: {k_row, k_bit} = {4'd8, 3'd7}; // RIGHT
		default: k_valid = 0;
	endcase
end

reg [7:0] ghost[9];               // what the rows read, 1 = pressed
reg       restart;

always @(posedge clk) begin
	old_stb <= ps2_key[10];
	restart <= 0;
	if(reset) begin
		for(int i = 0; i < 9; i++) matrix[i] <= 8'h00;
		restart <= 1;
	end
	else if(old_stb != ps2_key[10] && k_valid) begin
		matrix[k_row][k_bit] <= pressed;
		restart <= 1;
	end
end

reg [7:0] g;
always @(posedge clk) begin
	for(int i = 0; i < 9; i++) begin
		g = ghost[i];
		for(int j = 0; j < 9; j++)
			if(j != i && (ghost[i] & ghost[j]) != 0)
				g = g | ((j == 6) ? (ghost[j] & 8'hEA) : ghost[j]);
		ghost[i] <= restart ? matrix[i] : g;
	end
end

assign data = (row < 4'd9) ? ~ghost[row] : 8'hFF;

endmodule
