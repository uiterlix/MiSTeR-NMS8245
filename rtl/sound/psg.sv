//============================================================================
//  YM2149 PSG (the PSG function of the S-3527 MSX-ENGINE)
//
//  After openMSX AY8910.cc in YM2149 mode (which is based on measurements
//  of real chips):
//  - generators step at the PSG clock / 8 (step = one pulse every 16 CPU
//    clocks: the MSX PSG clock is 3.58 MHz / 2)
//  - tone: counts up until the count reaches the period (0 counts as 1); a
//    new period keeps the count, clamped below it; the output toggles
//  - noise: 17-bit LFSR, input bit0 XOR bit3, stepped every 2 * period
//    (0 counts as 1) steps
//  - envelope: 32 levels, one level per period (0 counts as 1) steps;
//    writing the shape restarts the level, not the period counter
//  - volume: 1.5 dB per level; a fixed volume v uses envelope level 2v+1
//  - registers read back all 8 bits (YM2149); R7 is stored with port A as
//    input and port B as output (the S-3527 ignores the direction bits)
//============================================================================

module psg
(
	input             clk,
	input             ce,           // CPU clock enable (3.58 MHz)
	input             reset,

	input             wr,           // register write strobe
	input       [3:0] addr,
	input       [7:0] din,
	output      [7:0] dout,         // register read (R14 is muxed outside)

	output     [11:0] ch_a,         // linear channel levels, 0..4095
	output     [11:0] ch_b,
	output     [11:0] ch_c,
	output      [7:0] iob,          // port B (output)
	output reg        step,         // one clock per generator step (for tests)

	// Save states: the registers and the envelope position
	input             ss_ld,
	input     [140:0] ss_d,
	output    [140:0] ss_q
);

reg [7:0] r[16];

assign dout = r[addr];
assign iob  = r[15];

// openMSX YM2149EnvelopeTab: level 31 = full scale, 1.5 dB per level, 0 = off
wire [11:0] vol_tab[32] = '{
	12'd0,    12'd23,   12'd27,   12'd32,   12'd38,   12'd45,   12'd54,   12'd64,
	12'd76,   12'd90,   12'd108,  12'd128,  12'd152,  12'd181,  12'd215,  12'd256,
	12'd304,  12'd362,  12'd430,  12'd512,  12'd609,  12'd724,  12'd861,  12'd1024,
	12'd1217, 12'd1448, 12'd1722, 12'd2047, 12'd2435, 12'd2896, 12'd3443, 12'd4095
};

//----------------------------------------------------------------------------
// Step clock: PSG clock / 8 = CPU clock / 16
//----------------------------------------------------------------------------
reg [3:0] div;
always @(posedge clk) begin
	step <= 0;
	if(reset) div <= 0;
	else if(ce) begin
		div <= div + 1'd1;
		if(div == 4'd15) step <= 1;
	end
end

//----------------------------------------------------------------------------
// Periods (0 counts as 1)
//----------------------------------------------------------------------------
wire [11:0] tp_raw[3] = '{{r[1][3:0], r[0]}, {r[3][3:0], r[2]}, {r[5][3:0], r[4]}};
wire [11:0] tper[3]   = '{tp_raw[0] ? tp_raw[0] : 12'd1, tp_raw[1] ? tp_raw[1] : 12'd1, tp_raw[2] ? tp_raw[2] : 12'd1};
wire  [5:0] nper      = {(r[6][4:0] ? r[6][4:0] : 5'd1), 1'b0};          // 2 * period
wire [15:0] ep_raw    = {r[12], r[11]};
wire [16:0] eper      = {(ep_raw ? ep_raw : 16'd1), 1'b0};                // half steps

//----------------------------------------------------------------------------
// Generators
//----------------------------------------------------------------------------
reg [11:0] tcnt[3];
reg  [2:0] tout;
reg  [5:0] ncnt;
reg [16:0] lfsr;
reg [16:0] ecnt;
reg  [4:0] estep;
reg  [4:0] attack;
reg        hold, alternate, holding;

wire       wr_shape = wr && addr == 4'd13;

// Periods as they are after the current write
function [11:0] new_tper(input [3:0] a, input integer ch);
	reg [11:0] p;
	p = (a[0] == 1'b0) ? {r[2*ch+1][3:0], din} : {din[3:0], r[2*ch]};
	new_tper = p ? p : 12'd1;
endfunction
wire  [5:0] new_nper = {(din[4:0] ? din[4:0] : 5'd1), 1'b0};
wire [15:0] new_ep   = (addr == 4'd11) ? {r[12], din} : {din, r[11]};
wire [16:0] new_eper = {(new_ep ? new_ep : 16'd1), 1'b0};

// Counts after this clock's step, then clamped below a newly written period
// (a write in the same clock as a step comes after the step, as in openMSX)
reg [11:0] tcnt_s[3], tcnt_n[3];
reg  [5:0] ncnt_s, ncnt_n;
reg [16:0] ecnt_s, ecnt_n;
reg        estep_ev;
always_comb begin
	for(int i = 0; i < 3; i++) begin
		tcnt_s[i] = (step && tcnt[i] + 1'd1 < tper[i]) ? tcnt[i] + 1'd1 : (step ? 12'd0 : tcnt[i]);
		tcnt_n[i] = (wr && addr[3:1] == i[2:0] && tcnt_s[i] >= new_tper(addr, i)) ? new_tper(addr, i) - 1'd1 : tcnt_s[i];
	end
	ncnt_s   = (step && ncnt + 1'd1 < nper) ? ncnt + 1'd1 : (step ? 6'd0 : ncnt);
	ncnt_n   = (wr && addr == 4'd6 && ncnt_s >= new_nper) ? new_nper - 1'd1 : ncnt_s;
	estep_ev = step && ecnt + 2'd2 >= eper;
	ecnt_s   = estep_ev ? ecnt + 2'd2 - eper : (step ? ecnt + 2'd2 : ecnt);
	ecnt_n   = (wr && (addr == 4'd11 || addr == 4'd12) && ecnt_s >= new_eper) ? new_eper - 1'd1 : ecnt_s;
end

always @(posedge clk) begin
	if(reset) begin
		for(int i = 0; i < 16; i++) r[i] <= 8'h00;
		r[7] <= 8'h80;                     // direction bits as stored by openMSX
		for(int i = 0; i < 3; i++) tcnt[i] <= 0;
		tout   <= 0;
		ncnt   <= 0;
		lfsr   <= 17'd1;
		ecnt   <= 0;
		estep  <= 5'h1F;                   // shape 0: \___
		attack <= 0;
		hold   <= 1;
		alternate <= 0;
		holding <= 0;
	end
	else begin
		for(int i = 0; i < 3; i++) tcnt[i] <= tcnt_n[i];
		ncnt <= ncnt_n;
		ecnt <= ecnt_n;
		if(step) begin
			// tone: reaching the period toggles the output
			for(int i = 0; i < 3; i++) if(tcnt[i] + 1'd1 >= tper[i]) tout[i] <= ~tout[i];
			// noise: 17-bit LFSR, input bit0 XOR bit3
			if(ncnt + 1'd1 >= nper) lfsr <= {lfsr[0], lfsr[16:1]} ^ {3'b000, lfsr[0], 13'd0};
		end
		// envelope: one level per period
		if(estep_ev && !holding) begin
			if(estep == 0) begin
				if(alternate) attack <= ~attack;
				if(hold) holding <= 1;
				else estep <= 5'h1F;
			end
			else estep <= estep - 1'd1;
		end

		if(wr) r[addr] <= (addr == 4'd7) ? {2'b10, din[5:0]} : din;
		if(wr_shape) begin
			// the level restarts; the period counter keeps running
			attack    <= din[2] ? 5'h1F : 5'h00;
			hold      <= din[3] ? din[0] : 1'b1;
			alternate <= din[3] ? din[1] : din[2];
			estep     <= 5'h1F;
			holding   <= 0;
		end
	end
	if(ss_ld) begin
		for(int i = 0; i < 16; i++) r[i] <= ss_d[i*8 +: 8];
		{attack, estep, hold, alternate, holding} <= ss_d[140:128];
	end
end

genvar gi;
generate for(gi = 0; gi < 16; gi++) begin : ssq
	assign ss_q[gi*8 +: 8] = r[gi];
end endgenerate
assign ss_q[140:128] = {attack, estep, hold, alternate, holding};

//----------------------------------------------------------------------------
// Output
//----------------------------------------------------------------------------
wire [4:0] env_level = estep ^ attack;

function [11:0] level(input [7:0] vreg, input t, input dis_t, input dis_n);
	reg on;
	on = (t | dis_t) & (lfsr[0] | dis_n);
	if(!on) level = 0;
	else if(vreg[4]) level = vol_tab[env_level];
	else level = vreg[3:0] ? vol_tab[{vreg[3:0], 1'b1}] : 12'd0;
endfunction

assign ch_a = level(r[8],  tout[0], r[7][0], r[7][3]);
assign ch_b = level(r[9],  tout[1], r[7][1], r[7][4]);
assign ch_c = level(r[10], tout[2], r[7][2], r[7][5]);

endmodule
