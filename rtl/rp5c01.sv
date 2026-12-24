//============================================================================
//  RP5C01 real time clock
//
//  The chip has four address pins A0-A3 and a 4-bit data bus; on the NMS
//  8245 the gate array (m60003a.sv) latches the address written to port B4
//  and selects the chip for port B5 (RTC CS). The chip drives D0-D3 only;
//  the core reads D4-D7 as 1, as openMSX does.
//  Block 0 time, block 1 alarm / 12-24h / leap year, blocks 2 and 3 RAM,
//  plus mode (D), test (E) and reset (F) registers. Reads return the nibble
//  with the upper 4 bits set.
//
//  Follows openMSX RP5C01.cc: the time is kept in binary counters (seconds,
//  minutes, hours, day of week, day, month, year, leap year) that advance
//  with a 16384 Hz fraction counter; the BCD registers of block 0 are
//  derived from the counters, and a write to block 0 or 1 sets the counters
//  from the registers (so out-of-range digits carry like on the chip). The
//  test register bits make seconds/minutes/days/years count at 16384 Hz.
//  Alarm and the 1/16 Hz outputs are not connected on the MSX.
//
//  At power-up the time is set from the MiSTer's clock (hps_io RTC, sent
//  when the core starts), as openMSX takes it from the host, in 24-hour mode
//  (which the BIOS selects and the battery keeps). A reset of the machine
//  does not change the time.
//
//  TODO: battery-backed save of blocks 2 and 3 (settings of the NMS 8245).
//============================================================================

module rp5c01 #(parameter int CLK_HZ = 21328125)   // master clock (NMS 8245: 21.328125 MHz)
(
	input        clk,             // master clock, CLK_HZ
	input        reset,
	input  [3:0] a,               // A0-A3 (register address)
	input        wr,              // one-clock write strobe (CS and WR)
	input  [3:0] din,             // D0-D3
	output [3:0] dout,
	input [64:0] rtc,             // hps_io RTC: {toggle, BCD weekday, year, month, date, hour, min, sec}

	// Save states: mode, test, block 1 and the RAM blocks (the time stays
	// the MiSTer's)
	input          ss_ld,
	input  [163:0] ss_d,
	output [163:0] ss_q
);


wire [3:0] regsel = a;
reg  [3:0] mode;               // TE AE M1 M0
reg  [3:0] test;
reg  [3:0] alarm[13];          // block 1 (reg 11 is the leap year counter, kept below)
reg  [3:0] ram[2][13];         // blocks 2 and 3

// time counters (openMSX: fraction, seconds, ...)
reg [13:0] fraction;
reg  [6:0] seconds, minutes;
reg  [5:0] hours;
reg  [4:0] dayw;
reg signed [6:0] days, months;
reg  [7:0] years;
reg  [1:0] leap;

wire h12 = ~alarm[10][0];

initial begin
	for(int r = 0; r < 13; r++) begin alarm[r] = 0; ram[0][r] = 0; ram[1][r] = 0; end
	alarm[10] = 4'd1;          // 24-hour mode, as the BIOS leaves it (openMSX nms_8245.cmos)
	fraction = 0; seconds = 0; minutes = 0; hours = 0; dayw = 0; days = 0; months = 0; years = 0; leap = 0;
	mode = 4'h8; test = 0;
end

// read/write masks of blocks 0 and 1 (0-bits read as 0, writes ignored)
function [3:0] mask(input b1, input [3:0] r);
	case(r)
		4'd0:    mask = b1 ? 4'h0 : 4'hF;
		4'd1:    mask = b1 ? 4'h0 : 4'h7;
		4'd2:    mask = 4'hF;
		4'd3:    mask = 4'h7;
		4'd4:    mask = 4'hF;
		4'd5:    mask = 4'h3;
		4'd6:    mask = 4'h7;
		4'd7:    mask = 4'hF;
		4'd8:    mask = 4'h3;
		4'd9:    mask = b1 ? 4'h0 : 4'hF;
		4'd10:   mask = 4'h1;
		4'd11:   mask = b1 ? 4'h3 : 4'hF;
		default: mask = b1 ? 4'h0 : 4'hF;
	endcase
endfunction

function [7:0] bcd(input [7:0] v); bcd = {4'd0, v[7:4]} * 8'd10 + {4'd0, v[3:0]}; endfunction
function [3:0] div10(input [7:0] v); div10 = 4'(v / 8'd10); endfunction
function [3:0] mod10(input [7:0] v); mod10 = 4'(v % 8'd10); endfunction

// time2Regs(): the BCD registers of block 0
reg [7:0] h_disp, d1, m1;
reg [3:0] treg[13];
always @* begin
	h_disp = (h12 && hours >= 6'd12) ? {2'd0, hours} - 8'd12 + 8'd20 : {2'd0, hours};
	d1 = 8'(days + 7'sd1);
	m1 = 8'(months + 7'sd1);
	treg[0]  = mod10({1'b0, seconds}); treg[1]  = div10({1'b0, seconds});
	treg[2]  = mod10({1'b0, minutes}); treg[3]  = div10({1'b0, minutes});
	treg[4]  = mod10(h_disp);          treg[5]  = div10(h_disp);
	treg[6]  = dayw[3:0];
	treg[7]  = mod10(d1);              treg[8]  = div10(d1);
	treg[9]  = mod10(m1);              treg[10] = div10(m1);
	treg[11] = mod10(years);           treg[12] = div10(years);
end

function [5:0] days_in_month(input signed [7:0] mo, input [1:0] lp);
	reg [3:0] m;
	begin
		m = (mo < 0) ? 4'd11 : 4'(mo % 8'sd12);
		case(m)
			4'd1:                     days_in_month = (lp == 0) ? 6'd29 : 6'd28;
			4'd3, 4'd5, 4'd8, 4'd10:  days_in_month = 6'd30;
			default:                  days_in_month = 6'd31;
		endcase
	end
endfunction

//----------------------------------------------------------------------------
// 16384 Hz, updateTimeRegs() one tick at a time
//----------------------------------------------------------------------------
reg [24:0] acc = 0;
reg        tick = 0, upd0 = 0;      // upd0: carries after a write (elapsed = 0)
reg        rtc_seen = 0, rtc_t = 0;

reg [14:0] f_n;
reg  [7:0] s_n, mi_n, h_n, dw_n, y_n;
reg signed [7:0] d_n, mo_n;
reg  [2:0] l_n;
reg        inc, cs, cm, ch, cd;
reg  [1:0] cy;
reg  [3:0] nib;
reg  [7:0] sec_w, min_w, hr_w, day_w, mon_w, yr_w;

always @(posedge clk) begin
	tick <= 0;
	if(acc >= 25'(CLK_HZ - 16384)) begin acc <= acc - 25'(CLK_HZ - 16384); tick <= 1; end
	else acc <= acc + 25'd16384;

	if(tick | upd0) begin
		upd0 <= 0;
		inc  = tick;
		f_n  = {1'b0, fraction} + ((mode[3] & inc) ? 15'd1 : 15'd0);
		cs   = test[0] ? inc : (f_n >= 15'd16384);
		s_n  = {1'b0, seconds} + {7'd0, cs};
		cm   = test[1] ? inc : (s_n >= 8'd60);
		mi_n = {1'b0, minutes} + {7'd0, cm};
		ch   = (mi_n >= 8'd60);
		h_n  = {2'b0, hours} + {7'd0, ch};
		cd   = test[2] ? inc : (h_n >= 8'd24);
		d_n  = 8'(days);
		mo_n = 8'(months);
		dw_n = {3'b0, dayw};
		if(cd) begin
			d_n  = d_n + 8'sd1;
			dw_n = dw_n + 8'd1;
			if(d_n >= $signed({2'b0, days_in_month(mo_n, leap)})) begin d_n = d_n - $signed({2'b0, days_in_month(mo_n, leap)}); mo_n = mo_n + 8'sd1; end
			if(d_n >= $signed({2'b0, days_in_month(mo_n, leap)})) begin d_n = d_n - $signed({2'b0, days_in_month(mo_n, leap)}); mo_n = mo_n + 8'sd1; end
		end
		cy   = test[3] ? {1'b0, inc} : (mo_n >= 8'sd24) ? 2'd2 : (mo_n >= 8'sd12) ? 2'd1 : 2'd0;
		y_n  = years + {6'd0, cy};
		l_n  = {1'b0, leap} + {1'b0, cy};

		fraction <= (f_n >= 15'd16384) ? 14'(f_n - 15'd16384) : f_n[13:0];
		seconds  <= 7'(s_n % 8'd60);
		minutes  <= 7'(mi_n % 8'd60);
		hours    <= 6'(h_n % 8'd24);
		dayw     <= 5'(dw_n % 8'd7);
		days     <= 7'(d_n);
		months   <= (mo_n < 0) ? 7'(mo_n) : 7'(mo_n % 8'sd12);
		years    <= 8'(y_n % 8'd100);
		leap     <= l_n[1:0];
	end

	if(reset) begin
		mode   <= 4'h8;                // timer enabled
		test   <= 0;
	end
	else begin
		if(wr) begin
			nib = din[3:0];
			case(regsel)
				4'd13: mode <= nib;
				4'd14: test <= nib;
				4'd15: begin
					if(nib[0]) for(int r = 2; r <= 8; r++) alarm[r] <= 0;
					if(nib[1]) fraction <= 0;
				end
				default:
					if(mode[1]) ram[mode[0]][regsel] <= nib;
					else begin
						// regs2Time(): the counters from the registers, with this write
						sec_w = {4'd0, treg[0]}  + 8'd10 * {4'd0, treg[1]};
						min_w = {4'd0, treg[2]}  + 8'd10 * {4'd0, treg[3]};
						hr_w  = {4'd0, treg[4]}  + 8'd10 * {4'd0, treg[5]};
						day_w = {4'd0, treg[7]}  + 8'd10 * {4'd0, treg[8]};
						mon_w = {4'd0, treg[9]}  + 8'd10 * {4'd0, treg[10]};
						yr_w  = {4'd0, treg[11]} + 8'd10 * {4'd0, treg[12]};
						if(!mode[0]) begin
							nib = nib & mask(1'b0, regsel);
							case(regsel)
								4'd0:  sec_w = {4'd0, nib}      + 8'd10 * {4'd0, treg[1]};
								4'd1:  sec_w = {4'd0, treg[0]}  + 8'd10 * {4'd0, nib};
								4'd2:  min_w = {4'd0, nib}      + 8'd10 * {4'd0, treg[3]};
								4'd3:  min_w = {4'd0, treg[2]}  + 8'd10 * {4'd0, nib};
								4'd4:  hr_w  = {4'd0, nib}      + 8'd10 * {4'd0, treg[5]};
								4'd5:  hr_w  = {4'd0, treg[4]}  + 8'd10 * {4'd0, nib};
								4'd6:  dayw  <= {1'b0, nib};
								4'd7:  day_w = {4'd0, nib}      + 8'd10 * {4'd0, treg[8]};
								4'd8:  day_w = {4'd0, treg[7]}  + 8'd10 * {4'd0, nib};
								4'd9:  mon_w = {4'd0, nib}      + 8'd10 * {4'd0, treg[10]};
								4'd10: mon_w = {4'd0, treg[9]}  + 8'd10 * {4'd0, nib};
								4'd11: yr_w  = {4'd0, nib}      + 8'd10 * {4'd0, treg[12]};
								4'd12: yr_w  = {4'd0, treg[11]} + 8'd10 * {4'd0, nib};
								default: ;
							endcase
							if(h12 && hr_w >= 8'd20) hr_w = hr_w - 8'd20 + 8'd12;     // 12-hour mode: 20+ is PM
						end
						else begin
							nib = nib & mask(1'b1, regsel);
							if(regsel == 4'd11) leap <= nib[1:0];
							else alarm[regsel] <= nib;
							// the hour registers are read with the (new) 12/24h flag
							if(((regsel == 4'd10) ? !nib[0] : h12) && hr_w >= 8'd20) hr_w = hr_w - 8'd20 + 8'd12;
						end
						seconds <= sec_w[6:0];
						minutes <= min_w[6:0];
						hours   <= hr_w[5:0];
						days    <= 7'(day_w) - 7'sd1;
						months  <= 7'(mon_w) - 7'sd1;
						years   <= yr_w;
						upd0    <= 1;
					end
			endcase
		end
	end

	// power-up: the MiSTer's clock (first RTC message after configuration)
	rtc_t <= rtc[64];
	if(rtc[64] != rtc_t && !rtc_seen) begin
		rtc_seen <= 1;
		fraction <= 0;
		seconds  <= 7'(bcd(rtc[7:0]));
		minutes  <= 7'(bcd(rtc[15:8]));
		hours    <= 6'(bcd(rtc[23:16]));
		days     <= 7'(bcd(rtc[31:24])) - 7'sd1;
		months   <= 7'(bcd(rtc[39:32])) - 7'sd1;
		years    <= bcd(rtc[47:40]) + 8'd20;                      // 1980 = 0
		leap     <= bcd(rtc[47:40]) % 8'd4;                       // 2000 was a leap year
		dayw     <= {2'b0, rtc[50:48]};
	end

	if(ss_ld) begin
		{test, mode} <= ss_d[7:0];
		for(int r = 0; r < 13; r++) begin
			alarm[r]  <= ss_d[8   + r*4 +: 4];
			ram[0][r] <= ss_d[60  + r*4 +: 4];
			ram[1][r] <= ss_d[112 + r*4 +: 4];
		end
	end
end

genvar gr;
generate for(gr = 0; gr < 13; gr++) begin : ssq
	assign ss_q[8   + gr*4 +: 4] = alarm[gr];
	assign ss_q[60  + gr*4 +: 4] = ram[0][gr];
	assign ss_q[112 + gr*4 +: 4] = ram[1][gr];
end endgenerate
assign ss_q[7:0] = {test, mode};

// reads (openMSX peekPort)
reg [3:0] rnib;
always @* begin
	case(regsel)
		4'd13:   rnib = mode;
		4'd14,
		4'd15:   rnib = 4'hF;
		default:
			case(mode[1:0])
				2'd0:    rnib = treg[regsel] & mask(1'b0, regsel);
				2'd1:    rnib = ((regsel == 4'd11) ? {2'b0, leap} : alarm[regsel]) & mask(1'b1, regsel);
				2'd2:    rnib = ram[0][regsel];
				default: rnib = ram[1][regsel];
			endcase
	endcase
end

assign dout = rnib;

endmodule
