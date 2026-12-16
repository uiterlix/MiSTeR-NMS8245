//============================================================================
//  Philips-style WD2793 interface - PLACEHOLDER (no drive connected)
//
//  Register map (offset within 3FF8-3FFF of pages 1 and 2 in slot 3-3):
//    0  read: status        write: command
//    1  track
//    2  sector
//    3  data
//    4  side select (bit 0)
//    5  drive control (bit 0: drive, bit 6/7: motor)
//    7  read: bit 6 = /INTRQ, bit 7 = /DRQ
//
//  Every command completes immediately with "not ready", so the disk ROM
//  reports that no disk is present instead of hanging.
//
//  TODO: replace with a real WD2793 + 720 KB drive model (rotation, step
//        rate, index pulse, MFM timing). Candidate starting point:
//        MSX1_MiSTer rtl/peripheral/FDC/WD279x.
//============================================================================

module fdc_stub
(
	input            clk,
	input            reset,
	input            sel,
	input      [2:0] a,
	input            rd,
	input            wr,
	input      [7:0] din,
	output reg [7:0] dout,
	output           motor
);

reg [7:0] track, sector, data, status;
reg       side;
reg [7:0] drvctl;
reg       intrq;
reg       rd_d;

assign motor = drvctl[7];

always @(posedge clk) begin
	rd_d <= rd & sel;
	if(reset) begin
		track  <= 0;
		sector <= 1;
		data   <= 0;
		status <= 8'h80;  // not ready
		side   <= 0;
		drvctl <= 0;
		intrq  <= 0;
	end
	else begin
		if(wr & sel) begin
			case(a)
				3'd0: begin
					// Type I: not ready + track 0; type II/III/IV: not ready
					status <= din[7] ? 8'h80 : 8'h84;
					intrq  <= ~(din[7:4] == 4'hD);   // force interrupt clears INTRQ
				end
				3'd1: track  <= din;
				3'd2: sector <= din;
				3'd3: data   <= din;
				3'd4: side   <= din[0];
				3'd5: drvctl <= din;
				default: ;
			endcase
		end
		// reading the status register clears INTRQ (after the read)
		if(rd_d & ~(rd & sel) & (a == 3'd0)) intrq <= 0;
	end
end

always @* begin
	case(a)
		3'd0: dout = status;
		3'd1: dout = track;
		3'd2: dout = sector;
		3'd3: dout = data;
		3'd4: dout = {7'h7F, side};
		3'd5: dout = drvctl;
		3'd7: dout = {1'b1, ~intrq, 6'h3F};
		default: dout = 8'hFF;
	endcase
end

endmodule
