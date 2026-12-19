//============================================================================
//  AMD-command-set flash chips, as on MSX flash cartridges
//
//  Follows openMSX AmdFlash.cc: command sequences, autoselect IDs, CFI
//  table, status bits (DQ7 data polling, DQ6 toggle, DQ5 error, DQ3 erase
//  timer, DQ2 erase toggle, DQ1 abort), the S29GL064S status register,
//  erase/program suspend, fast (2/4 byte) and buffered programming, and the
//  typical program and erase times of each chip. A program can only clear
//  bits; an erase sets a sector to FF.
//
//  chip  0 AM29F040B 512 KB    3 M29W640GB        8 MB
//        1 AM29F016D 2 MB      4 S29GL064N90TFI04 8 MB
//        2 M29W800DB 1 MB      5 S29GL064S70TFI040 8 MB
//
//  The cells are in SDRAM. Array reads go there directly (array = 1: the
//  address reads the cells now, at raddr); program and erase use the mem_*
//  port (one access at a time: req pulse, ready pulse). An erase rewrites
//  the sector while its erase time runs, which is far longer.
//
//  The part of the chip that the ROM image does not cover is filled with FF
//  after the download (init_busy, the machine is held in reset), like the
//  initial content in openMSX.
//
//  Differences from openMSX: erasing N sectors takes N sector times
//  (openMSX: N + 1 unless the last sector of the chip is among them).
//============================================================================

module amd_flash #(parameter CLK_HZ = 21328125)
(
	input             clk,
	input             reset,
	input             en,             // the cartridge has this chip
	input       [2:0] chip,
	input       [7:0] wp,             // write-protected 64 KB sectors (AM29F040B)
	input             wp_pin,         // Vpp/WP# pin low: the first two sectors are protected (M29W640GB)

	// bus
	input      [22:0] addr,
	input             wr,             // one clock per write
	input             rd,             // one clock per read (status side effects)
	input       [7:0] d,
	output            array,          // a read of addr gives the cells at raddr
	output     [22:0] raddr,
	output reg  [7:0] q,              // else this, valid after rd

	// cells
	output reg        mem_req,
	output reg        mem_we,
	output reg        mem_w16,        // write mem_din to both bytes of the word
	output reg [22:0] mem_addr,
	output reg  [7:0] mem_din,
	input             mem_ready,
	input       [7:0] mem_q,
	output            changed,        // mem_addr is being programmed or erased

	// image download
	input             dl,
	input      [23:0] img_size,
	output            init_busy
);

localparam [2:0] C_F016 = 1, C_W800 = 2, C_W640 = 3, C_GLN = 4, C_GLS = 5;

// times in clocks
localparam [24:0]
	MS300 = CLK_HZ / 1000 * 300,
	MS500 = CLK_HZ / 1000 * 500,
	MS800 = CLK_HZ / 1000 * 800,
	MS1000 = CLK_HZ / 1000 * 1000,
	US1 = CLK_HZ / 10000 * 1 / 100,
	US4 = CLK_HZ / 10000 * 4 / 100,
	US6 = CLK_HZ / 10000 * 6 / 100,
	US7 = CLK_HZ / 10000 * 7 / 100,
	US10 = CLK_HZ / 10000 * 10 / 100,
	US20 = CLK_HZ / 10000 * 20 / 100,
	US24 = CLK_HZ / 10000 * 24 / 100,
	US25 = CLK_HZ / 10000 * 25 / 100,
	US30 = CLK_HZ / 10000 * 30 / 100,
	US50 = CLK_HZ / 10000 * 50 / 100,
	US60 = CLK_HZ / 10000 * 60 / 100,
	US100 = CLK_HZ / 10000 * 100 / 100,
	US150 = CLK_HZ / 10000 * 150 / 100;
//----------------------------------------------------------------------------
// Chip data
//----------------------------------------------------------------------------
wire x16  = chip >= C_W800;                 // x8/x16 device: commands at address / 2
wire big  = chip >= C_W640;                 // 8 MB, 8 x 8 KB + 127 x 64 KB
wire boot = x16;                            // small sectors in the first 64 KB

reg [23:0] csize;
reg [24:0] t_erase, t_esus, t_prog, t_add, t_psus;
reg  [7:0] mfr, dev, extra;                 // autoselect (low bytes)
always @* begin
	csize = 24'h800000; t_erase = MS500; t_esus = US20; t_prog = US10; t_add = US6; t_psus = US20;
	mfr = 8'h01; dev = 8'h7E; extra = 8'h0A;
	case(chip)
		C_F016:  begin csize = 24'h200000; t_erase = MS1000; t_prog = US7; dev = 8'hAD; extra = 8'h00; end
		C_W800:  begin csize = 24'h100000; t_erase = MS800; t_esus = US25; mfr = 8'h20; dev = 8'h5B; extra = 8'h00; end
		C_W640:  begin t_esus = US4; t_psus = US4; mfr = 8'h20; extra = 8'h08; end
		C_GLN:   t_prog = US60;
		C_GLS:   begin t_erase = MS300; t_esus = US30; t_prog = US150; t_add = US1; t_psus = US24; end
		default: begin csize = 24'h080000; t_erase = MS1000; t_prog = US7; dev = 8'hA4; extra = 8'h01; end
	endcase
end

wire       can_psus = big;                              // program suspend
wire [7:0] bufmask  = (chip == C_GLS) ? 8'hFF : 8'h1F;  // write buffer (big chips)
wire [2:0] fastmask = (chip == C_W640) ? 3'd7 : 3'd0;   // fast program page

//----------------------------------------------------------------------------
// Address decoding. Sector numbers: 0-7 the small sectors, 8 + n the 64 KB
// sectors (n = 0 only without small sectors).
//----------------------------------------------------------------------------
wire [22:0] ad  = addr & 23'(csize - 24'd1);
wire [22:0] ca  = x16 ? {1'b0, ad[22:1]} : ad;         // native address
wire        m5  = ca[10:0] == 11'h555;
wire        m2  = ca[10:0] == 11'h2AA;
wire  [2:0] sml = big ? ad[15:13] : ad[15] ? 3'd3 : ad[14] ? {1'b0, ad[13], ~ad[13]} : 3'd0;
wire  [7:0] sec = (boot && ad[22:16] == 0) ? {5'd0, sml} : 8'd8 + {1'b0, ad[22:16]};
wire        pin2 = wp_pin && chip == C_W640;
wire        prot = (!boot && sec[7:3] == 5'd1 && wp[sec[2:0]]) || (pin2 && sec[7:1] == 0);

reg [135:0] pend;                           // sectors waiting for their erase
wire        in_pend = pend[sec];

assign raddr = ad;

//----------------------------------------------------------------------------
// Status
//----------------------------------------------------------------------------
localparam [2:0] ST_READ = 0, ST_AUTO = 1, ST_CFI = 2, ST_STAT = 3, ST_ERR = 4,
                 ST_ERS = 5, ST_ERC = 6, ST_PRG = 7;
reg  [2:0] st;
reg        dq7, dq6, dq5, dq3, dq2, dq1;
reg        r_rdy, r_esus, r_prg, r_buf, r_psus, r_lock, r_cont;   // status register (S29GL064S)
wire [7:0] stat = {dq7, dq6, dq5, 1'b0, dq3, dq2, dq1, 1'b0};
wire [7:0] sreg = {r_rdy, r_esus, 1'b0, r_prg, r_buf, r_psus, r_lock, r_cont};

assign array = (st == ST_READ) && !in_pend;

// autoselect, 16 bits; n: native address
function [15:0] autosel(input [7:0] n, input lock);
	reg [15:0] undef;
	reg  [6:0] i;
	begin
		undef = (chip == C_W640) ? 16'h0000 : 16'hFFFF;
		i     = (chip == C_W640) ? n[6:0] : (chip >= C_GLN) ? {3'd0, n[3:0]} : {5'd0, n[1:0]};
		case(i)
			7'h00:   autosel = {8'h00, mfr};
			7'h01:   autosel = {8'h22, dev};
			7'h02:   autosel = n[6] ? undef : {15'd0, lock};
			7'h03:   autosel = {(chip >= C_GLN) ? 8'hFF : 8'h00, extra};
			7'h0E:   autosel = 16'h2210;
			7'h0F:   autosel = 16'h2200;
			default: autosel = undef;
		endcase
	end
endfunction

// CFI table, 16 bits; n: native address
function [15:0] cfi(input [7:0] n, input lock);
	reg  [7:0] i;
	reg        gl;
	begin
		i   = (chip == C_W640) ? n : {1'b0, n[6:0]};
		gl  = chip >= C_GLN;
		cfi = 16'h0000;
		case(i)
			8'h10: cfi = "Q";
			8'h11: cfi = "R";
			8'h12: cfi = "Y";
			8'h13: cfi = 16'h02;
			8'h15: cfi = 16'h40;
			8'h14, 8'h16, 8'h17, 8'h18, 8'h19, 8'h1A: cfi = 16'h00;
			8'h1B: cfi = x16 ? 16'h27 : 16'h45;
			8'h1C: cfi = x16 ? 16'h36 : 16'h55;
			8'h1D: cfi = (chip == C_W640) ? 16'hB5 : 16'h00;
			8'h1E: cfi = (chip == C_W640) ? 16'hC5 : 16'h00;
			8'h1F: cfi = (chip == C_GLS) ? 16'd8 : (chip == C_GLN) ? 16'd7 : x16 ? 16'd4 : 16'd3;
			8'h20: cfi = (chip == C_GLS) ? 16'd8 : (chip == C_GLN) ? 16'd7 : 16'd0;
			8'h21: cfi = (chip == C_GLS) ? 16'd9 : 16'd10;
			8'h22: cfi = (chip == C_GLS) ? 16'd16 : 16'd0;
			8'h23: cfi = gl ? 16'd3 : x16 ? 16'd4 : 16'd5;
			8'h24: cfi = (chip == C_GLS) ? 16'd3 : (chip == C_GLN) ? 16'd5 : 16'd0;
			8'h25: cfi = (chip == C_GLS) ? 16'd1 : (chip == C_W640 || chip == C_W800) ? 16'd3 : 16'd4;
			8'h26: cfi = 16'd0;
			8'h27: cfi = big ? 16'd23 : x16 ? 16'd20 : 16'd21;
			8'h28: cfi = x16 ? 16'd2 : 16'd0;
			8'h2A: cfi = (chip == C_GLS) ? 16'd8 : big ? 16'd5 : 16'd0;
			8'h29, 8'h2B, 8'h2E: cfi = 16'd0;
			8'h2C: cfi = big ? 16'd2 : x16 ? 16'd4 : 16'd1;
			// erase regions: count - 1 (2 bytes), size / 256 (2 bytes)
			8'h2D: cfi = big ? 16'h07 : x16 ? 16'h00 : 16'h1F;
			8'h2F: cfi = big ? 16'h20 : x16 ? 16'h40 : 16'h00;
			8'h30: cfi = x16 ? 16'h00 : 16'h01;
			8'h31: cfi = big ? 16'h7E : x16 ? 16'h01 : 16'h00;
			8'h33: cfi = (chip == C_W800) ? 16'h20 : 16'h00;
			8'h34: cfi = big ? 16'h01 : 16'h00;
			8'h37: cfi = (chip == C_W800) ? 16'h80 : 16'h00;
			8'h39: cfi = (chip == C_W800) ? 16'h0E : 16'h00;
			8'h3C: cfi = (chip == C_W800) ? 16'h01 : 16'h00;
			8'h32, 8'h35, 8'h36, 8'h38, 8'h3A, 8'h3B: cfi = 16'h00;
			8'h40: cfi = "P";
			8'h41: cfi = "R";
			8'h42: cfi = "I";
			8'h43: cfi = "1";
			8'h44: cfi = big ? "3" : x16 ? "0" : "1";
			8'h45: cfi = gl ? 16'h20 : 16'h00;
			8'h46: cfi = 16'd2;
			8'h47: cfi = (gl || chip == C_W800) ? 16'd1 : 16'd4;
			8'h48: cfi = gl ? 16'd0 : 16'd1;
			8'h49: cfi = gl ? 16'd8 : 16'd4;
			8'h4A, 8'h4B: cfi = 16'd0;
			8'h4C: cfi = gl ? 16'd2 : big ? 16'd1 : 16'd0;
			8'h4D: cfi = big ? 16'hB5 : x16 ? 16'hFFFF : 16'h00;
			8'h4E: cfi = big ? 16'hC5 : x16 ? 16'hFFFF : 16'h00;
			8'h4F: cfi = big ? 16'h02 : x16 ? 16'hFFFF : 16'h00;
			8'h50: cfi = big ? 16'h01 : 16'hFFFF;
			default: begin
				cfi = 16'hFFFF;
				if(i < 8'h10) begin
					if(chip == C_W640)
						case(i[3:0])
							4'd0: cfi = {8'h00, mfr};
							4'd1: cfi = {8'h22, dev};
							4'd2: cfi = 16'h2210;
							4'd3: cfi = 16'h2200;
							default: ;
						endcase
					else if(chip == C_GLS) cfi = autosel({1'b0, 1'b1, n[5:0]}, lock);
				end
			end
		endcase
	end
endfunction

wire [15:0] as16 = autosel(ca[7:0], prot);
wire [15:0] cf16 = cfi(ca[7:0], prot);

reg [7:0] peek;
always @*
	case(st)
		ST_AUTO: peek = (chip == C_W640 && ad[0]) ? 8'h00 : as16[7:0];
		ST_CFI:  peek = (x16 && ad[0]) ? cf16[15:8] : cf16[7:0];
		ST_STAT: peek = sreg;
		default: peek = stat;
	endcase

//----------------------------------------------------------------------------
// Write buffer: program data, sorted by address in the page
//----------------------------------------------------------------------------
reg   [7:0] buff[256];
reg [255:0] bvalid;
reg   [7:0] bidx, bq;
reg         bw1, bw2, bw_and;               // an entry on its way into the buffer
reg   [7:0] bw_d;
always @(posedge clk) begin
	if(bw2) buff[bidx] <= bw_and ? (bq & bw_d) : bw_d;
	bq <= buff[bidx];
end

//----------------------------------------------------------------------------
// Commands, program and erase
//----------------------------------------------------------------------------
localparam [3:0] Q_0 = 0, Q_AA = 1, Q_55 = 2, Q_80 = 3, Q_80AA = 4, Q_8055 = 5, Q_A0 = 6,
                 Q_FAST = 7, Q_CNT = 8, Q_DATA = 9, Q_CONF = 10, Q_CONT = 11;
localparam [2:0] O_WAIT = 0, O_SCAN = 1, O_CHK = 2, O_RD = 3, O_WR = 4, O_FILL = 5, O_END = 6;

reg  [3:0] cs;                              // command sequence
reg  [7:0] cnt;                             // data bytes to come, less one
reg  [7:0] bsec;                            // sector of a buffer program
reg        first, pbuf;                     // first data byte; page from the write buffer
reg [22:0] page;
reg  [2:0] op;
reg [24:0] tmr, stmr;
reg        sus, go_prg, go_ers;
reg  [7:0] scan;
reg [22:0] fa;                              // sector fill address
reg        filled_s;
reg        io = 0, ini = 0;                 // a memory access is running; it is the initial fill's
reg [23:0] filled = 0;                      // chip content known up to here

wire [7:0] pmask = pbuf ? bufmask : {5'd0, fastmask};
wire       s_boot8 = big;

// first and last word of sector 'scan'
reg [22:0] f_first, f_last;
always @* begin
	if(scan[7:3] == 0) begin
		if(s_boot8) begin f_first = {7'd0, scan[2:0], 13'd0}; f_last = {7'd0, scan[2:0], 13'h1FFE}; end
		else case(scan[1:0])
			2'd0: begin f_first = 23'h0000; f_last = 23'h3FFE; end
			2'd1: begin f_first = 23'h4000; f_last = 23'h5FFE; end
			2'd2: begin f_first = 23'h6000; f_last = 23'h7FFE; end
			default: begin f_first = 23'h8000; f_last = 23'hFFFE; end
		endcase
	end
	else begin
		f_first = {7'(scan - 8'd8), 16'h0000};
		f_last  = {7'(scan - 8'd8), 16'hFFFE};
	end
end

// all sectors of the chip that may be erased
reg [135:0] all_sec;
always @*
	case(chip)
		C_F016:  all_sec = {96'd0, 32'hFFFFFFFF, 8'h00};
		C_W800:  all_sec = {112'd0, 16'hFFFE, 8'h0F};
		C_W640, C_GLN, C_GLS: all_sec = {{127{1'b1}}, 1'b0, 6'h3F, {2{~pin2}}};
		default: all_sec = {120'd0, ~wp, 8'h00};
	endcase

assign init_busy = en & ~dl & ((filled < csize) | ini);
assign changed   = mem_req & mem_we & ~ini;

task automatic clear_status;
	begin
		dq7 <= 0; dq6 <= 0; dq5 <= 0; dq3 <= 0; dq2 <= 0; dq1 <= 0;
		r_prg <= 0; r_buf <= 0; r_lock <= 0; r_cont <= 0;
	end
endtask

task automatic put(input [7:0] i, input a);   // a program data byte into the buffer
	begin
		bidx   <= i;
		bw_d   <= d;
		bw_and <= a & bvalid[i];
		bw1    <= 1;
		bvalid[i] <= 1;
		dq7    <= ~d[7];
	end
endtask

// start programming, or finish at once when the sector is protected
task automatic start_prog(input ok, input p7);
	begin
		if(ok) begin go_prg <= 1; r_rdy <= 0; st <= ST_PRG; end
		else begin
			r_lock <= 1;
			dq7    <= ~p7 | r_esus;
			bvalid <= 0;
		end
	end
endtask

task automatic buf_abort;
	begin
		dq1 <= 1; r_prg <= 1; r_buf <= 1; st <= ST_ERR; bvalid <= 0;
	end
endtask

always @(posedge clk) begin
	mem_req <= 0;
	bw1     <= 0;
	bw2     <= bw1;
	if(mem_ready) begin io <= 0; ini <= 0; end

	//------------------------------------------------------------------------
	// initial content past the image: FF
	//------------------------------------------------------------------------
	if(dl) filled <= img_size;
	else if(en && filled < csize && !io) begin
		mem_req <= 1; mem_we <= 1; mem_din <= 8'hFF; io <= 1; ini <= 1;
		mem_addr <= filled[22:0];
		mem_w16  <= ~filled[0];
		filled   <= filled + (filled[0] ? 24'd1 : 24'd2);
	end

	if(reset | ~en) begin
		st <= ST_READ; cs <= Q_0; op <= O_WAIT; pend <= 0; bvalid <= 0;
		dq7 <= 0; dq6 <= 0; dq5 <= 0; dq3 <= 0; dq2 <= 0; dq1 <= 0;
		r_rdy <= 1; r_esus <= 0; r_prg <= 0; r_buf <= 0; r_psus <= 0; r_lock <= 0; r_cont <= 0;
		sus <= 0; go_prg <= 0; go_ers <= 0; filled_s <= 0;
	end
	else begin
		//--------------------------------------------------------------------
		// program and erase
		//--------------------------------------------------------------------
		if(go_prg) begin go_prg <= 0; op <= O_WAIT; tmr <= t_prog; end
		else if(go_ers) begin
			go_ers <= 0; op <= O_WAIT;
			tmr <= (st == ST_ERS && !dq3) ? US50 : (pend != 0) ? 25'd1 : US100;
		end
		else if(sus) begin
			// stop, and read the cells when the suspend time is over
			if(stmr != 0) stmr <= stmr - 25'd1;
			if((st == ST_ERS || op == O_WAIT) ? (stmr == 0 && !io) : 1'b0) begin
				sus <= 0; r_rdy <= 1; st <= ST_READ; op <= O_WAIT;
				if(st == ST_ERS) begin r_esus <= 1; dq7 <= 1; dq3 <= 1; end
				else r_psus <= 1;
			end
			else if(st == ST_PRG) prog_step();
		end
		else if(st == ST_PRG) prog_step();
		else if(st == ST_ERS || st == ST_ERC) begin
			if(tmr != 0) tmr <= tmr - 25'd1;
			case(op)
				O_WAIT:
					if(tmr == 0) begin
						if(st == ST_ERS && !dq3) begin
							dq3 <= 1;                // no more sectors accepted
							if(pend == 0) tmr <= US100;
						end
						else begin scan <= 0; op <= O_SCAN; end
					end
				O_SCAN:
					if(pend[scan]) begin tmr <= t_erase; filled_s <= 0; op <= O_FILL; fa <= f_first; end
					else if(scan == 8'd135) op <= O_END;
					else scan <= scan + 8'd1;
				O_FILL: begin
					if(!filled_s && !io) begin
						mem_req <= 1; mem_we <= 1; mem_w16 <= 1; mem_din <= 8'hFF; mem_addr <= fa; io <= 1;
						fa <= fa + 23'd2;
						if(fa == f_last) filled_s <= 1;
					end
					if(filled_s && !io && tmr == 0) begin pend[scan] <= 0; op <= O_SCAN; end
				end
				default: begin
					pend <= 0; r_rdy <= 1; dq7 <= 1; dq3 <= 0; st <= ST_READ; op <= O_WAIT; cs <= Q_0;
				end
			endcase
		end

		//--------------------------------------------------------------------
		// reads: latch the status, then its toggles
		//--------------------------------------------------------------------
		if(rd) begin
			q <= peek;
			case(st)
				ST_READ: if(r_esus && in_pend) dq2 <= ~dq2;
				ST_STAT: st <= ST_READ;
				ST_PRG, ST_ERR: dq6 <= ~dq6;
				ST_ERS:  begin dq6 <= ~dq6; if(in_pend) dq2 <= ~dq2; end
				ST_ERC:  begin dq6 <= ~dq6; dq2 <= ~dq2; end
				default: ;
			endcase
		end

		//--------------------------------------------------------------------
		// writes: command sequences
		//--------------------------------------------------------------------
		if(wr) begin
			cs <= Q_0;
			case(st)
				ST_READ, ST_AUTO, ST_CFI, ST_STAT, ST_ERR:
					case(cs)
						Q_0: begin
							if(d == 8'hAA && m5) cs <= Q_AA;
							if(d == 8'hF0 && (st != ST_ERR || !dq1 || chip == C_W640)) begin clear_status(); st <= ST_READ; end
							if(d == 8'h98 && (st == ST_READ || st == ST_AUTO) && chip != 3'd0 &&
							   ca[7:0] == 8'h55 && (chip != C_W640 || ca[10:8] == 0)) st <= ST_CFI;
							if(d == 8'hFF && st == ST_CFI && chip == C_GLS) begin clear_status(); st <= ST_READ; end
							if(st == ST_READ) begin
								if((d == 8'h50 || d == 8'h56) && m5 && chip == C_W640) begin
									clear_status(); bvalid <= 0; pbuf <= 0;
									cnt <= (d == 8'h50) ? 8'd1 : 8'd3; cs <= Q_FAST;
								end
								if(chip == C_GLS && m5 && d == 8'h70) st <= ST_STAT;
								if(chip == C_GLS && m5 && d == 8'h71) clear_status();
								if(chip == C_GLS && ad == 23'h5554AB && d == 8'hFF) cs <= Q_CONT;
								// resume
								if(r_psus) begin
									if(d == 8'h30 || (chip == C_GLS && d == 8'h50)) begin
										r_rdy <= 0; r_psus <= 0; st <= ST_PRG; go_prg <= 1;
									end
								end
								else if(r_esus && d == 8'h30) begin
									r_rdy <= 0; r_esus <= 0; dq7 <= 0; st <= ST_ERS; go_ers <= 1;
								end
							end
						end
						Q_AA: if(d == 8'h55 && m2) cs <= Q_55;
						Q_55:
							if(d == 8'hF0 && m5) begin clear_status(); st <= ST_READ; end
							else if(st == ST_READ) begin
								if(d == 8'h90 && m5) st <= ST_AUTO;
								if(d == 8'h80 && m5 && !r_esus && !r_psus) cs <= Q_80;
								if(d == 8'hA0 && m5) begin
									clear_status(); bvalid <= 0; pbuf <= 0; cnt <= 0; cs <= Q_FAST;
								end
								if(d == 8'h25 && big) begin
									clear_status(); bvalid <= 0; pbuf <= 1; bsec <= sec; first <= 1; cs <= Q_CNT;
								end
							end
						Q_80:   if(d == 8'hAA && m5) cs <= Q_80AA;
						Q_80AA: if(d == 8'h55 && m2) cs <= Q_8055;
						Q_8055:
							if(d == 8'h30 || d == 8'h10) begin
								clear_status();
								r_rdy <= 0; go_ers <= 1;
								if(d == 8'h30) begin
									st <= ST_ERS;
									if(prot) r_lock <= 1; else pend[sec] <= 1;
								end
								else begin
									st <= ST_ERC; pend <= all_sec;
									if(!boot && chip == 3'd0 && wp != 0) r_lock <= 1;
								end
							end
						Q_FAST: begin
							put({5'd0, ad[2:0] & fastmask}, 1'b1);
							page <= {ad[22:3], (fastmask != 0) ? 3'd0 : ad[2:0]};
							cnt  <= cnt - 8'd1;
							if(cnt != 0) cs <= Q_FAST;
							else start_prog(!prot && !in_pend, ~d[7]);
						end
						Q_CNT:
							if(d <= bufmask && sec == bsec) begin cnt <= d; cs <= Q_DATA; end
							else buf_abort();
						Q_DATA:
							if(first ? (sec == bsec) : (((ad ^ page) & ~{15'd0, bufmask}) == 0)) begin
								put(ad[7:0] & bufmask, 1'b0);
								page  <= ad & ~{15'd0, bufmask};
								first <= 0;
								cnt   <= cnt - 8'd1;
								cs    <= (cnt != 0) ? Q_DATA : Q_CONF;
							end
							else buf_abort();
						Q_CONF:
							if(d == 8'h29 && sec == bsec) start_prog(!prot && !in_pend, dq7);
							else buf_abort();
						Q_CONT: if(ad == 23'h2AAB54 && d == 8'h00) r_cont <= 1;
						default: ;
					endcase
				ST_ERS:
					if(d == 8'h30 && !dq3) begin
						if(prot) r_lock <= 1; else pend[sec] <= 1;
						go_ers <= 1;
					end
					else if(d == 8'hB0 && !sus) begin sus <= 1; stmr <= dq3 ? t_esus : 25'd0; end
				ST_PRG:
					if(can_psus && !sus && (d == 8'hB0 || (chip == C_GLS && d == 8'h51))) begin
						sus <= 1; stmr <= t_psus;
					end
				default: ;
			endcase
		end
	end
end

// one clock of a program operation: clear bits, byte by byte
task automatic prog_step;
	begin
		case(op)
			O_WAIT:                                          // a suspend stops here
				if(!sus) begin
					if(tmr != 0) tmr <= tmr - 25'd1;
					else begin
						if(bvalid == 0) op <= O_END;
						else begin bidx <= 0; op <= O_SCAN; end
					end
				end
			O_SCAN: op <= O_CHK;                             // buffer read
			O_CHK:
				if(bvalid[bidx] && !io) begin
					mem_req <= 1; mem_we <= 0; mem_w16 <= 0; io <= 1;
					mem_addr <= page | {15'd0, bidx};
					op <= O_RD;
				end
				else if(!bvalid[bidx]) begin bidx <= bidx + 8'd1; op <= O_SCAN; end
			O_RD:
				if(mem_ready) begin mem_din <= mem_q & bq; op <= O_WR; end
			O_WR: begin
				mem_req <= 1; mem_we <= 1; mem_w16 <= 0; io <= 1;
				bvalid[bidx] <= 0;
				if(mem_din != bq && chip != C_GLS) begin     // 0 -> 1 is not possible
					dq5 <= 1; bvalid <= 0; st <= ST_ERR; op <= O_WAIT; sus <= 0; cs <= Q_0;
				end
				else begin
					tmr <= (bidx == pmask) ? 25'd0 : t_add;
					op  <= O_WAIT;
				end
			end
			default: begin
				r_rdy <= 1; dq7 <= ~dq7 | r_esus; st <= ST_READ; op <= O_WAIT; cs <= Q_0; sus <= 0;
			end
		endcase
	end
endtask

endmodule
