// GENERATED - do not edit. Regenerate with tools/gen_t80_verilog.sh.
//
// Verilog netlist of T80pa (rtl/cpu/*.vhd, generics Mode=0, R800_MULU=0),
// made with GHDL --synth for the Verilator simulation, so that the
// simulation runs the same CPU as the FPGA build. The T80 copyright notice:
//
// ****
// T80(c) core. Attempt to finish all undocumented features and provide
//              accurate timings.
// Version 350.
// Copyright (c) 2018 Sorgelig
//  Test passed: ZEXDOC, ZEXALL, Z80Full(*), Z80memptr
//  (*) Currently only SCF and CCF instructions aren't passed X/Y flags check as
//      correct implementation is still unclear.
//
// ****
// T80(b) core. In an effort to merge and maintain bug fixes ....
//
// Ver 303 add undocumented DDCB and FDCB opcodes by TobiFlex 20.04.2010
// Ver 301 parity flag is just parity for 8080, also overflow for Z80, by Sean Riddle
// Ver 300 started tidyup.
//
// MikeJ March 2005
// Latest version from www.fpgaarcade.com (original www.opencores.org)
//
// ****
// Z80 compatible microprocessor core
//
// Version : 0247
// Copyright (c) 2001-2002 Daniel Wallner (jesus@opencores.org)
// All rights reserved
//
// Redistribution and use in source and synthezised forms, with or without
// modification, are permitted provided that the following conditions are met:
//
// Redistributions of source code must retain the above copyright notice,
// this list of conditions and the following disclaimer.
//
// Redistributions in synthesized form must reproduce the above copyright
// notice, this list of conditions and the following disclaimer in the
// documentation and/or other materials provided with the distribution.
//
// Neither the name of the author nor the names of other contributors may
// be used to endorse or promote products derived from this software without
// specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
// THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
// PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE AUTHOR OR CONTRIBUTORS BE
// LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
// CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
// SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
// INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
// CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
// ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
// POSSIBILITY OF SUCH DAMAGE.
//
// Please report bugs to the author, but before you do so, please
// make sure that this is not a derivative work and that
// you have the latest version of this file.
//

module t80_reg_Brtl
  (input  clk,
   input  cen,
   input  weh,
   input  wel,
   input  [2:0] addra,
   input  [2:0] addrb,
   input  [2:0] addrc,
   input  [7:0] dih,
   input  [7:0] dil,
   output [7:0] doah,
   output [7:0] doal,
   output [7:0] dobh,
   output [7:0] dobl,
   output [7:0] doch,
   output [7:0] docl,
   output [127:0] dor,
   input  dirset,
   input  [127:0] dir);
  wire [63:0] regsh;
  wire [63:0] regsl;
  wire [7:0] n7610;
  wire [7:0] n7611;
  wire [7:0] n7612;
  wire [7:0] n7613;
  wire [7:0] n7614;
  wire [7:0] n7615;
  wire [7:0] n7616;
  wire [7:0] n7617;
  wire [7:0] n7618;
  wire [7:0] n7619;
  wire [7:0] n7620;
  wire [7:0] n7621;
  wire [7:0] n7622;
  wire [7:0] n7623;
  wire [7:0] n7624;
  wire [7:0] n7625;
  wire [2:0] n7628;
  wire [63:0] n7631;
  wire [2:0] n7634;
  wire [63:0] n7637;
  wire n7638;
  wire n7639;
  wire [63:0] n7640;
  wire [63:0] n7641;
  wire [63:0] n7642;
  wire [63:0] n7643;
  wire [2:0] n7649;
  wire [2:0] n7654;
  wire [2:0] n7659;
  wire [2:0] n7664;
  wire [2:0] n7669;
  wire [2:0] n7674;
  wire [7:0] n7677;
  wire [7:0] n7678;
  wire [15:0] n7679;
  wire [7:0] n7680;
  wire [23:0] n7681;
  wire [7:0] n7682;
  wire [31:0] n7683;
  wire [7:0] n7684;
  wire [39:0] n7685;
  wire [7:0] n7686;
  wire [47:0] n7687;
  wire [7:0] n7688;
  wire [55:0] n7689;
  wire [7:0] n7690;
  wire [63:0] n7691;
  wire [7:0] n7692;
  wire [71:0] n7693;
  wire [7:0] n7694;
  wire [79:0] n7695;
  wire [7:0] n7696;
  wire [87:0] n7697;
  wire [7:0] n7698;
  wire [95:0] n7699;
  wire [7:0] n7700;
  wire [103:0] n7701;
  wire [7:0] n7702;
  wire [111:0] n7703;
  wire [7:0] n7704;
  wire [119:0] n7705;
  wire [7:0] n7706;
  wire [127:0] n7707;
  reg [63:0] n7708;
  reg [63:0] n7709;
  wire n7710;
  wire n7711;
  wire n7712;
  wire n7713;
  wire n7714;
  wire n7715;
  wire n7716;
  wire n7717;
  wire n7718;
  wire n7719;
  wire n7720;
  wire n7721;
  wire n7722;
  wire n7723;
  wire n7724;
  wire n7725;
  wire n7726;
  wire n7727;
  wire [7:0] n7728;
  wire [7:0] n7729;
  wire [7:0] n7730;
  wire [7:0] n7731;
  wire [7:0] n7732;
  wire [7:0] n7733;
  wire [7:0] n7734;
  wire [7:0] n7735;
  wire [7:0] n7736;
  wire [7:0] n7737;
  wire [7:0] n7738;
  wire [7:0] n7739;
  wire [7:0] n7740;
  wire [7:0] n7741;
  wire [7:0] n7742;
  wire [7:0] n7743;
  wire [63:0] n7744;
  wire n7745;
  wire n7746;
  wire n7747;
  wire n7748;
  wire n7749;
  wire n7750;
  wire n7751;
  wire n7752;
  wire n7753;
  wire n7754;
  wire n7755;
  wire n7756;
  wire n7757;
  wire n7758;
  wire n7759;
  wire n7760;
  wire n7761;
  wire n7762;
  wire [7:0] n7763;
  wire [7:0] n7764;
  wire [7:0] n7765;
  wire [7:0] n7766;
  wire [7:0] n7767;
  wire [7:0] n7768;
  wire [7:0] n7769;
  wire [7:0] n7770;
  wire [7:0] n7771;
  wire [7:0] n7772;
  wire [7:0] n7773;
  wire [7:0] n7774;
  wire [7:0] n7775;
  wire [7:0] n7776;
  wire [7:0] n7777;
  wire [7:0] n7778;
  wire [63:0] n7779;
  wire [7:0] n7780;
  wire [7:0] n7781;
  wire [7:0] n7782;
  wire [7:0] n7783;
  wire [7:0] n7784;
  wire [7:0] n7785;
  assign doah = n7780; //(module output)
  assign doal = n7781; //(module output)
  assign dobh = n7782; //(module output)
  assign dobl = n7783; //(module output)
  assign doch = n7784; //(module output)
  assign docl = n7785; //(module output)
  assign dor = n7707; //(module output)
  /*# t80_reg.vhd:101:13 */
  assign regsh = n7708; // (signal)
  /*# t80_reg.vhd:102:13 */
  assign regsl = n7709; // (signal)
  /*# t80_reg.vhd:110:48 */
  assign n7610 = dir[7:0]; // extract
  /*# t80_reg.vhd:111:48 */
  assign n7611 = dir[15:8]; // extract
  /*# t80_reg.vhd:113:48 */
  assign n7612 = dir[23:16]; // extract
  /*# t80_reg.vhd:114:48 */
  assign n7613 = dir[31:24]; // extract
  /*# t80_reg.vhd:116:48 */
  assign n7614 = dir[39:32]; // extract
  /*# t80_reg.vhd:117:48 */
  assign n7615 = dir[47:40]; // extract
  /*# t80_reg.vhd:119:48 */
  assign n7616 = dir[55:48]; // extract
  /*# t80_reg.vhd:120:48 */
  assign n7617 = dir[63:56]; // extract
  /*# t80_reg.vhd:122:48 */
  assign n7618 = dir[71:64]; // extract
  /*# t80_reg.vhd:123:48 */
  assign n7619 = dir[79:72]; // extract
  /*# t80_reg.vhd:125:48 */
  assign n7620 = dir[87:80]; // extract
  /*# t80_reg.vhd:126:48 */
  assign n7621 = dir[95:88]; // extract
  /*# t80_reg.vhd:128:48 */
  assign n7622 = dir[103:96]; // extract
  /*# t80_reg.vhd:129:48 */
  assign n7623 = dir[111:104]; // extract
  /*# t80_reg.vhd:131:48 */
  assign n7624 = dir[119:112]; // extract
  /*# t80_reg.vhd:132:48 */
  assign n7625 = dir[127:120]; // extract
  /*# t80_reg.vhd:135:27 */
  assign n7628 = 3'b111 - addra;
  /*# t80_reg.vhd:133:25 */
  assign n7631 = n7638 ? n7744 : regsh;
  /*# t80_reg.vhd:138:27 */
  assign n7634 = 3'b111 - addra;
  /*# t80_reg.vhd:133:25 */
  assign n7637 = n7639 ? n7779 : regsl;
  /*# t80_reg.vhd:133:25 */
  assign n7638 = weh & cen;
  /*# t80_reg.vhd:133:25 */
  assign n7639 = wel & cen;
  /*# t80_reg.vhd:109:25 */
  assign n7640 = {n7611, n7613, n7615, n7617, n7619, n7621, n7623, n7625};
  /*# t80_reg.vhd:109:25 */
  assign n7641 = dirset ? n7640 : n7631;
  /*# t80_reg.vhd:109:25 */
  assign n7642 = {n7610, n7612, n7614, n7616, n7618, n7620, n7622, n7624};
  /*# t80_reg.vhd:109:25 */
  assign n7643 = dirset ? n7642 : n7637;
  /*# t80_reg.vhd:144:19 */
  assign n7649 = 3'b111 - addra;
  /*# t80_reg.vhd:145:19 */
  assign n7654 = 3'b111 - addra;
  /*# t80_reg.vhd:146:19 */
  assign n7659 = 3'b111 - addrb;
  /*# t80_reg.vhd:147:19 */
  assign n7664 = 3'b111 - addrb;
  /*# t80_reg.vhd:148:19 */
  assign n7669 = 3'b111 - addrc;
  /*# t80_reg.vhd:149:19 */
  assign n7674 = 3'b111 - addrc;
  /*# t80_reg.vhd:150:22 */
  assign n7677 = regsh[7:0]; // extract
  /*# t80_reg.vhd:150:33 */
  assign n7678 = regsl[7:0]; // extract
  /*# t80_reg.vhd:150:26 */
  assign n7679 = {n7677, n7678};
  /*# t80_reg.vhd:150:44 */
  assign n7680 = regsh[15:8]; // extract
  /*# t80_reg.vhd:150:37 */
  assign n7681 = {n7679, n7680};
  /*# t80_reg.vhd:150:55 */
  assign n7682 = regsl[15:8]; // extract
  /*# t80_reg.vhd:150:48 */
  assign n7683 = {n7681, n7682};
  /*# t80_reg.vhd:150:66 */
  assign n7684 = regsh[23:16]; // extract
  /*# t80_reg.vhd:150:59 */
  assign n7685 = {n7683, n7684};
  /*# t80_reg.vhd:150:77 */
  assign n7686 = regsl[23:16]; // extract
  /*# t80_reg.vhd:150:70 */
  assign n7687 = {n7685, n7686};
  /*# t80_reg.vhd:150:88 */
  assign n7688 = regsh[31:24]; // extract
  /*# t80_reg.vhd:150:81 */
  assign n7689 = {n7687, n7688};
  /*# t80_reg.vhd:150:99 */
  assign n7690 = regsl[31:24]; // extract
  /*# t80_reg.vhd:150:92 */
  assign n7691 = {n7689, n7690};
  /*# t80_reg.vhd:150:110 */
  assign n7692 = regsh[39:32]; // extract
  /*# t80_reg.vhd:150:103 */
  assign n7693 = {n7691, n7692};
  /*# t80_reg.vhd:150:121 */
  assign n7694 = regsl[39:32]; // extract
  /*# t80_reg.vhd:150:114 */
  assign n7695 = {n7693, n7694};
  /*# t80_reg.vhd:150:132 */
  assign n7696 = regsh[47:40]; // extract
  /*# t80_reg.vhd:150:125 */
  assign n7697 = {n7695, n7696};
  /*# t80_reg.vhd:150:143 */
  assign n7698 = regsl[47:40]; // extract
  /*# t80_reg.vhd:150:136 */
  assign n7699 = {n7697, n7698};
  /*# t80_reg.vhd:150:154 */
  assign n7700 = regsh[55:48]; // extract
  /*# t80_reg.vhd:150:147 */
  assign n7701 = {n7699, n7700};
  /*# t80_reg.vhd:150:165 */
  assign n7702 = regsl[55:48]; // extract
  /*# t80_reg.vhd:150:158 */
  assign n7703 = {n7701, n7702};
  /*# t80_reg.vhd:150:176 */
  assign n7704 = regsh[63:56]; // extract
  /*# t80_reg.vhd:150:169 */
  assign n7705 = {n7703, n7704};
  /*# t80_reg.vhd:150:187 */
  assign n7706 = regsl[63:56]; // extract
  /*# t80_reg.vhd:150:180 */
  assign n7707 = {n7705, n7706};
  /*# t80_reg.vhd:108:17 */
  always @(posedge clk)
    n7708 <= n7641;
  /*# t80_reg.vhd:108:17 */
  always @(posedge clk)
    n7709 <= n7643;
  /*# t80_reg.vhd:135:21 */
  assign n7710 = n7628[2]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7711 = ~n7710;
  /*# t80_reg.vhd:135:21 */
  assign n7712 = n7628[1]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7713 = ~n7712;
  /*# t80_reg.vhd:135:21 */
  assign n7714 = n7711 & n7713;
  /*# t80_reg.vhd:135:21 */
  assign n7715 = n7711 & n7712;
  /*# t80_reg.vhd:135:21 */
  assign n7716 = n7710 & n7713;
  /*# t80_reg.vhd:135:21 */
  assign n7717 = n7710 & n7712;
  /*# t80_reg.vhd:135:21 */
  assign n7718 = n7628[0]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7719 = ~n7718;
  /*# t80_reg.vhd:135:21 */
  assign n7720 = n7714 & n7719;
  /*# t80_reg.vhd:135:21 */
  assign n7721 = n7714 & n7718;
  /*# t80_reg.vhd:135:21 */
  assign n7722 = n7715 & n7719;
  /*# t80_reg.vhd:135:21 */
  assign n7723 = n7715 & n7718;
  /*# t80_reg.vhd:135:21 */
  assign n7724 = n7716 & n7719;
  /*# t80_reg.vhd:135:21 */
  assign n7725 = n7716 & n7718;
  /*# t80_reg.vhd:135:21 */
  assign n7726 = n7717 & n7719;
  /*# t80_reg.vhd:135:21 */
  assign n7727 = n7717 & n7718;
  /*# t80_reg.vhd:135:21 */
  assign n7728 = regsh[7:0]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7729 = n7720 ? dih : n7728;
  /*# t80_reg.vhd:135:21 */
  assign n7730 = regsh[15:8]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7731 = n7721 ? dih : n7730;
  /*# t80_reg.vhd:135:21 */
  assign n7732 = regsh[23:16]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7733 = n7722 ? dih : n7732;
  /*# t80_reg.vhd:135:21 */
  assign n7734 = regsh[31:24]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7735 = n7723 ? dih : n7734;
  /*# t80_reg.vhd:135:21 */
  assign n7736 = regsh[39:32]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7737 = n7724 ? dih : n7736;
  /*# t80_reg.vhd:135:21 */
  assign n7738 = regsh[47:40]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7739 = n7725 ? dih : n7738;
  /*# t80_reg.vhd:135:21 */
  assign n7740 = regsh[55:48]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7741 = n7726 ? dih : n7740;
  /*# t80_reg.vhd:135:21 */
  assign n7742 = regsh[63:56]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7743 = n7727 ? dih : n7742;
  /*# t80_reg.vhd:135:21 */
  assign n7744 = {n7743, n7741, n7739, n7737, n7735, n7733, n7731, n7729};
  /*# t80_reg.vhd:138:21 */
  assign n7745 = n7634[2]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7746 = ~n7745;
  /*# t80_reg.vhd:138:21 */
  assign n7747 = n7634[1]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7748 = ~n7747;
  /*# t80_reg.vhd:138:21 */
  assign n7749 = n7746 & n7748;
  /*# t80_reg.vhd:138:21 */
  assign n7750 = n7746 & n7747;
  /*# t80_reg.vhd:138:21 */
  assign n7751 = n7745 & n7748;
  /*# t80_reg.vhd:138:21 */
  assign n7752 = n7745 & n7747;
  /*# t80_reg.vhd:138:21 */
  assign n7753 = n7634[0]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7754 = ~n7753;
  /*# t80_reg.vhd:138:21 */
  assign n7755 = n7749 & n7754;
  /*# t80_reg.vhd:138:21 */
  assign n7756 = n7749 & n7753;
  /*# t80_reg.vhd:138:21 */
  assign n7757 = n7750 & n7754;
  /*# t80_reg.vhd:138:21 */
  assign n7758 = n7750 & n7753;
  /*# t80_reg.vhd:138:21 */
  assign n7759 = n7751 & n7754;
  /*# t80_reg.vhd:138:21 */
  assign n7760 = n7751 & n7753;
  /*# t80_reg.vhd:138:21 */
  assign n7761 = n7752 & n7754;
  /*# t80_reg.vhd:138:21 */
  assign n7762 = n7752 & n7753;
  /*# t80_reg.vhd:138:21 */
  assign n7763 = regsl[7:0]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7764 = n7755 ? dil : n7763;
  /*# t80_reg.vhd:138:21 */
  assign n7765 = regsl[15:8]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7766 = n7756 ? dil : n7765;
  /*# t80_reg.vhd:138:21 */
  assign n7767 = regsl[23:16]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7768 = n7757 ? dil : n7767;
  /*# t80_reg.vhd:138:21 */
  assign n7769 = regsl[31:24]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7770 = n7758 ? dil : n7769;
  /*# t80_reg.vhd:138:21 */
  assign n7771 = regsl[39:32]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7772 = n7759 ? dil : n7771;
  /*# t80_reg.vhd:138:21 */
  assign n7773 = regsl[47:40]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7774 = n7760 ? dil : n7773;
  /*# t80_reg.vhd:138:21 */
  assign n7775 = regsl[55:48]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7776 = n7761 ? dil : n7775;
  /*# t80_reg.vhd:138:21 */
  assign n7777 = regsl[63:56]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7778 = n7762 ? dil : n7777;
  /*# t80_reg.vhd:138:21 */
  assign n7779 = {n7778, n7776, n7774, n7772, n7770, n7768, n7766, n7764};
  /*# t80_reg.vhd:144:19 */
  assign n7780 = regsh[n7649 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:145:19 */
  assign n7781 = regsl[n7654 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:146:19 */
  assign n7782 = regsh[n7659 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:147:19 */
  assign n7783 = regsl[n7664 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:148:19 */
  assign n7784 = regsh[n7669 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:149:19 */
  assign n7785 = regsl[n7674 * 8 +: 8]; //(Bmux)
endmodule

module t80_alu_Brtl_0_0_1_2_3_4_5_6_7
  (input  arith16,
   input  z16,
   input  [15:0] wz,
   input  [1:0] xy_state,
   input  [3:0] alu_op,
   input  [5:0] ir,
   input  [1:0] iset,
   input  [7:0] busa,
   input  [7:0] busb,
   input  [7:0] f_in,
   output [7:0] q,
   output [7:0] f_out);
  wire usecarry;
  wire carry7_v;
  wire overflow_v;
  wire halfcarry_v;
  wire carry_v;
  wire [7:0] q_v;
  wire [7:0] bitmask;
  wire [2:0] n7016;
  wire n7019;
  wire n7022;
  wire n7025;
  wire n7028;
  wire n7031;
  wire n7034;
  wire n7037;
  wire [6:0] n7039;
  reg [7:0] n7040;
  wire n7041;
  wire n7042;
  wire n7043;
  wire n7044;
  wire [3:0] n7046;
  wire [3:0] n7047;
  wire n7048;
  wire n7049;
  wire n7050;
  wire n7051;
  wire n7052;
  wire [3:0] n7057;
  wire [3:0] n7058;
  wire [4:0] n7061;
  wire [5:0] n7062;
  wire [4:0] n7064;
  wire [5:0] n7066;
  wire [5:0] n7067;
  wire n7069;
  wire [3:0] n7070;
  wire [2:0] n7072;
  wire [2:0] n7073;
  wire n7074;
  wire [2:0] n7079;
  wire [2:0] n7080;
  wire [3:0] n7083;
  wire [4:0] n7084;
  wire [3:0] n7086;
  wire [4:0] n7088;
  wire [4:0] n7089;
  wire n7091;
  wire [2:0] n7092;
  wire n7094;
  wire n7095;
  wire n7096;
  wire n7101;
  wire n7102;
  wire [1:0] n7105;
  wire [2:0] n7106;
  wire [1:0] n7108;
  wire [2:0] n7110;
  wire [2:0] n7111;
  wire n7113;
  wire n7114;
  wire n7117;
  wire [2:0] n7125;
  wire n7127;
  wire n7129;
  wire n7130;
  wire n7132;
  wire n7133;
  wire n7135;
  wire n7137;
  wire n7138;
  wire n7140;
  wire n7141;
  wire [7:0] n7142;
  wire n7145;
  wire [7:0] n7146;
  wire n7149;
  wire [7:0] n7150;
  wire [3:0] n7152;
  reg n7153;
  reg n7154;
  wire n7155;
  reg n7156;
  reg n7157;
  reg [7:0] n7158;
  wire [2:0] n7159;
  wire n7161;
  wire n7162;
  wire n7163;
  wire n7164;
  wire n7165;
  wire n7166;
  wire n7167;
  wire n7169;
  wire n7171;
  wire n7172;
  wire n7174;
  wire n7175;
  wire [2:0] n7176;
  wire n7178;
  wire n7180;
  wire n7181;
  wire n7183;
  wire n7184;
  wire n7186;
  wire n7187;
  wire n7189;
  wire n7190;
  wire n7191;
  wire n7192;
  wire n7193;
  wire n7194;
  wire n7195;
  wire n7196;
  wire n7197;
  wire n7198;
  wire n7199;
  wire n7200;
  wire n7201;
  wire n7202;
  wire n7203;
  wire n7204;
  wire n7205;
  wire n7206;
  reg n7207;
  wire n7208;
  wire n7209;
  wire n7210;
  wire [1:0] n7211;
  wire n7212;
  wire [1:0] n7213;
  wire [1:0] n7214;
  wire n7216;
  wire n7218;
  wire n7219;
  wire n7221;
  wire n7222;
  wire n7224;
  wire n7225;
  wire n7227;
  wire n7228;
  wire n7230;
  wire n7231;
  wire n7233;
  wire n7234;
  wire n7236;
  wire n7237;
  wire n7238;
  wire n7241;
  wire n7242;
  wire [8:0] n7243;
  wire [3:0] n7244;
  wire [30:0] n7245;
  wire n7247;
  wire n7248;
  wire n7249;
  wire [8:0] n7250;
  wire [3:0] n7251;
  wire [30:0] n7252;
  wire n7254;
  wire n7257;
  wire [8:0] n7258;
  wire [8:0] n7260;
  wire n7261;
  wire [8:0] n7262;
  wire [8:0] n7263;
  wire [4:0] n7264;
  wire [30:0] n7265;
  wire n7267;
  wire n7268;
  wire n7269;
  wire [8:0] n7271;
  wire [8:0] n7272;
  wire [8:0] n7273;
  wire [3:0] n7274;
  wire [30:0] n7275;
  wire n7277;
  wire n7278;
  wire n7279;
  wire [8:0] n7280;
  wire [3:0] n7281;
  wire [30:0] n7282;
  wire n7284;
  wire n7286;
  wire [8:0] n7287;
  wire [7:0] n7288;
  wire [7:0] n7290;
  wire n7291;
  wire [7:0] n7292;
  wire [30:0] n7293;
  wire n7295;
  wire n7296;
  wire n7297;
  wire [8:0] n7298;
  wire [8:0] n7300;
  wire [8:0] n7301;
  wire [8:0] n7302;
  wire n7303;
  wire [8:0] n7304;
  wire n7305;
  wire n7306;
  wire n7307;
  wire n7308;
  wire n7309;
  wire [7:0] n7310;
  wire [7:0] n7311;
  wire n7313;
  wire n7316;
  wire n7317;
  wire n7318;
  wire n7319;
  wire n7320;
  wire n7321;
  wire n7322;
  wire n7323;
  wire n7324;
  wire n7325;
  wire n7326;
  wire n7327;
  wire n7328;
  wire n7329;
  wire n7330;
  wire n7331;
  wire n7332;
  wire n7333;
  wire n7335;
  wire [3:0] n7336;
  wire n7337;
  wire [3:0] n7338;
  wire [3:0] n7339;
  wire [3:0] n7340;
  wire [7:0] n7343;
  wire n7344;
  wire [7:0] n7345;
  wire n7346;
  wire [7:0] n7348;
  wire n7349;
  wire n7352;
  wire [7:0] n7353;
  wire n7354;
  wire [7:0] n7355;
  wire n7356;
  wire [7:0] n7357;
  wire n7358;
  wire n7359;
  wire [7:0] n7360;
  wire n7361;
  wire n7362;
  wire [7:0] n7363;
  wire n7364;
  wire n7365;
  wire [7:0] n7366;
  wire n7367;
  wire n7368;
  wire [7:0] n7369;
  wire n7370;
  wire n7371;
  wire [7:0] n7372;
  wire n7373;
  wire n7374;
  wire [7:0] n7375;
  wire n7376;
  wire n7377;
  wire n7378;
  wire n7380;
  wire n7382;
  wire n7383;
  wire [7:0] n7384;
  wire n7385;
  wire n7387;
  wire n7392;
  wire n7393;
  wire [2:0] n7396;
  wire n7398;
  wire n7400;
  wire n7401;
  wire n7402;
  wire n7403;
  wire n7404;
  wire n7405;
  wire n7406;
  wire n7407;
  wire n7409;
  wire [7:0] n7410;
  wire n7412;
  wire [7:0] n7413;
  wire [7:0] n7414;
  wire n7416;
  wire [2:0] n7417;
  wire [6:0] n7418;
  wire n7419;
  wire n7420;
  wire n7422;
  wire [6:0] n7423;
  wire n7424;
  wire n7425;
  wire n7427;
  wire [6:0] n7428;
  wire n7429;
  wire n7430;
  wire n7432;
  wire [6:0] n7433;
  wire n7434;
  wire n7435;
  wire n7437;
  wire [6:0] n7438;
  wire n7440;
  wire n7442;
  wire [6:0] n7443;
  wire n7445;
  wire n7447;
  wire [6:0] n7448;
  wire n7449;
  wire n7450;
  wire n7452;
  wire [6:0] n7453;
  wire n7455;
  wire [6:0] n7456;
  reg n7457;
  wire n7458;
  wire n7459;
  wire n7460;
  wire n7461;
  reg n7462;
  wire [5:0] n7463;
  wire [5:0] n7464;
  wire [5:0] n7465;
  wire [5:0] n7466;
  wire [5:0] n7467;
  wire [5:0] n7468;
  wire [5:0] n7469;
  wire [5:0] n7470;
  reg [5:0] n7471;
  wire n7472;
  wire n7473;
  wire n7474;
  wire n7475;
  reg n7476;
  wire [7:0] n7479;
  wire n7480;
  wire [7:0] n7481;
  wire n7482;
  wire [7:0] n7483;
  wire n7484;
  wire [7:0] n7486;
  wire n7487;
  wire n7490;
  wire [7:0] n7491;
  wire n7492;
  wire [7:0] n7493;
  wire n7494;
  wire n7495;
  wire [7:0] n7496;
  wire n7497;
  wire n7498;
  wire [7:0] n7499;
  wire n7500;
  wire n7501;
  wire [7:0] n7502;
  wire n7503;
  wire n7504;
  wire [7:0] n7505;
  wire n7506;
  wire n7507;
  wire [7:0] n7508;
  wire n7509;
  wire n7510;
  wire [7:0] n7511;
  wire n7512;
  wire n7513;
  wire n7514;
  wire n7516;
  wire n7517;
  wire n7518;
  wire n7519;
  wire [1:0] n7520;
  wire n7521;
  wire [1:0] n7522;
  wire [1:0] n7523;
  wire n7525;
  wire [6:0] n7526;
  wire n7527;
  reg n7528;
  wire n7529;
  reg n7530;
  wire n7531;
  reg n7532;
  wire n7533;
  reg n7534;
  wire n7535;
  reg n7536;
  wire n7537;
  reg n7538;
  wire n7539;
  wire n7540;
  wire n7541;
  reg n7542;
  wire n7543;
  wire n7544;
  wire n7545;
  reg n7546;
  wire n7554;
  wire n7555;
  wire n7556;
  wire n7557;
  wire n7558;
  wire n7559;
  reg n7561;
  wire [2:0] n7562;
  wire [2:0] n7563;
  wire [2:0] n7564;
  wire [2:0] n7565;
  wire [2:0] n7566;
  wire [2:0] n7567;
  wire [2:0] n7568;
  reg [2:0] n7570;
  wire [2:0] n7571;
  wire [2:0] n7572;
  wire [2:0] n7573;
  wire [2:0] n7574;
  wire [2:0] n7575;
  wire [2:0] n7576;
  wire [2:0] n7577;
  reg [2:0] n7579;
  wire n7580;
  wire n7581;
  wire n7582;
  wire n7583;
  wire n7584;
  wire n7585;
  reg n7587;
  wire [7:0] n7595;
  wire [7:0] n7598;
  wire [7:0] n7599;
  assign q = n7595; //(module output)
  assign f_out = n7599; //(module output)
  /*# t80_alu.vhd:124:13 */
  assign usecarry = n7044; // (signal)
  /*# t80_alu.vhd:125:13 */
  assign carry7_v = n7091; // (signal)
  /*# t80_alu.vhd:126:13 */
  assign overflow_v = n7117; // (signal)
  /*# t80_alu.vhd:127:13 */
  assign halfcarry_v = n7069; // (signal)
  /*# t80_alu.vhd:128:13 */
  assign carry_v = n7113; // (signal)
  /*# t80_alu.vhd:129:13 */
  assign q_v = n7598; // (signal)
  /*# t80_alu.vhd:131:13 */
  assign bitmask = n7040; // (signal)
  /*# t80_alu.vhd:135:12 */
  assign n7016 = ir[5:3]; // extract
  /*# t80_alu.vhd:135:54 */
  assign n7019 = n7016 == 3'b000;
  /*# t80_alu.vhd:136:48 */
  assign n7022 = n7016 == 3'b001;
  /*# t80_alu.vhd:137:48 */
  assign n7025 = n7016 == 3'b010;
  /*# t80_alu.vhd:138:48 */
  assign n7028 = n7016 == 3'b011;
  /*# t80_alu.vhd:139:48 */
  assign n7031 = n7016 == 3'b100;
  /*# t80_alu.vhd:140:48 */
  assign n7034 = n7016 == 3'b101;
  /*# t80_alu.vhd:141:48 */
  assign n7037 = n7016 == 3'b110;
  /*# t80_alu.vhd:135:5 */
  assign n7039 = {n7037, n7034, n7031, n7028, n7025, n7022, n7019};
  /*# t80_alu.vhd:135:5 */
  always @*
    case (n7039)
      7'b1000000: n7040 = 8'b01000000;
      7'b0100000: n7040 = 8'b00100000;
      7'b0010000: n7040 = 8'b00010000;
      7'b0001000: n7040 = 8'b00001000;
      7'b0000100: n7040 = 8'b00000100;
      7'b0000010: n7040 = 8'b00000010;
      7'b0000001: n7040 = 8'b00000001;
      default: n7040 = 8'b10000000;
    endcase
  /*# t80_alu.vhd:144:27 */
  assign n7041 = alu_op[2]; // extract
  /*# t80_alu.vhd:144:17 */
  assign n7042 = ~n7041;
  /*# t80_alu.vhd:144:41 */
  assign n7043 = alu_op[0]; // extract
  /*# t80_alu.vhd:144:31 */
  assign n7044 = n7042 & n7043;
  /*# t80_alu.vhd:145:16 */
  assign n7046 = busa[3:0]; // extract
  /*# t80_alu.vhd:145:34 */
  assign n7047 = busb[3:0]; // extract
  /*# t80_alu.vhd:145:54 */
  assign n7048 = alu_op[1]; // extract
  /*# t80_alu.vhd:145:65 */
  assign n7049 = alu_op[1]; // extract
  /*# t80_alu.vhd:145:91 */
  assign n7050 = f_in[0]; // extract
  /*# t80_alu.vhd:145:83 */
  assign n7051 = usecarry & n7050;
  /*# t80_alu.vhd:145:69 */
  assign n7052 = n7049 ^ n7051;
  /*# t80_alu.vhd:114:20 */
  assign n7057 = ~n7047;
  /*# t80_alu.vhd:113:9 */
  assign n7058 = n7048 ? n7057 : n7047;
  /*# t80_alu.vhd:118:31 */
  assign n7061 = {1'b0, n7046};
  /*# t80_alu.vhd:118:35 */
  assign n7062 = {n7061, n7052};
  /*# t80_alu.vhd:118:62 */
  assign n7064 = {1'b0, n7058};
  /*# t80_alu.vhd:118:68 */
  assign n7066 = {n7064, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7067 = n7062 + n7066;
  /*# t80_alu.vhd:119:23 */
  assign n7069 = n7067[5]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7070 = n7067[4:1]; // extract
  /*# t80_alu.vhd:146:16 */
  assign n7072 = busa[6:4]; // extract
  /*# t80_alu.vhd:146:34 */
  assign n7073 = busb[6:4]; // extract
  /*# t80_alu.vhd:146:54 */
  assign n7074 = alu_op[1]; // extract
  /*# t80_alu.vhd:114:20 */
  assign n7079 = ~n7073;
  /*# t80_alu.vhd:113:9 */
  assign n7080 = n7074 ? n7079 : n7073;
  /*# t80_alu.vhd:118:31 */
  assign n7083 = {1'b0, n7072};
  /*# t80_alu.vhd:118:35 */
  assign n7084 = {n7083, halfcarry_v};
  /*# t80_alu.vhd:118:62 */
  assign n7086 = {1'b0, n7080};
  /*# t80_alu.vhd:118:68 */
  assign n7088 = {n7086, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7089 = n7084 + n7088;
  /*# t80_alu.vhd:119:23 */
  assign n7091 = n7089[4]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7092 = n7089[3:1]; // extract
  /*# t80_alu.vhd:147:16 */
  assign n7094 = busa[7]; // extract
  /*# t80_alu.vhd:147:34 */
  assign n7095 = busb[7]; // extract
  /*# t80_alu.vhd:147:54 */
  assign n7096 = alu_op[1]; // extract
  /*# t80_alu.vhd:114:20 */
  assign n7101 = ~n7095;
  /*# t80_alu.vhd:113:9 */
  assign n7102 = n7096 ? n7101 : n7095;
  /*# t80_alu.vhd:118:31 */
  assign n7105 = {1'b0, n7094};
  /*# t80_alu.vhd:118:35 */
  assign n7106 = {n7105, carry7_v};
  /*# t80_alu.vhd:118:62 */
  assign n7108 = {1'b0, n7102};
  /*# t80_alu.vhd:118:68 */
  assign n7110 = {n7108, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7111 = n7106 + n7110;
  /*# t80_alu.vhd:119:23 */
  assign n7113 = n7111[2]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7114 = n7111[1]; // extract
  /*# t80_alu.vhd:155:47 */
  assign n7117 = carry_v ^ carry7_v;
  /*# t80_alu.vhd:170:24 */
  assign n7125 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:171:13 */
  assign n7127 = n7125 == 3'b000;
  /*# t80_alu.vhd:171:24 */
  assign n7129 = n7125 == 3'b001;
  /*# t80_alu.vhd:171:24 */
  assign n7130 = n7127 | n7129;
  /*# t80_alu.vhd:179:34 */
  assign n7132 = ~carry_v;
  /*# t80_alu.vhd:180:34 */
  assign n7133 = ~halfcarry_v;
  /*# t80_alu.vhd:176:13 */
  assign n7135 = n7125 == 3'b010;
  /*# t80_alu.vhd:176:24 */
  assign n7137 = n7125 == 3'b011;
  /*# t80_alu.vhd:176:24 */
  assign n7138 = n7135 | n7137;
  /*# t80_alu.vhd:176:32 */
  assign n7140 = n7125 == 3'b111;
  /*# t80_alu.vhd:176:32 */
  assign n7141 = n7138 | n7140;
  /*# t80_alu.vhd:183:41 */
  assign n7142 = busa & busb;
  /*# t80_alu.vhd:182:13 */
  assign n7145 = n7125 == 3'b100;
  /*# t80_alu.vhd:186:41 */
  assign n7146 = busa ^ busb;
  /*# t80_alu.vhd:185:13 */
  assign n7149 = n7125 == 3'b101;
  /*# t80_alu.vhd:189:41 */
  assign n7150 = busa | busb;
  /*# t80_alu.vhd:170:13 */
  assign n7152 = {n7149, n7145, n7141, n7130};
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7152)
      4'b1000: n7153 = 1'b0;
      4'b0100: n7153 = 1'b0;
      4'b0010: n7153 = n7132;
      4'b0001: n7153 = carry_v;
      default: n7153 = 1'b0;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7152)
      4'b1000: n7154 = 1'b0;
      4'b0100: n7154 = 1'b0;
      4'b0010: n7154 = 1'b1;
      4'b0001: n7154 = 1'b0;
      default: n7154 = 1'b0;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7155 = f_in[2]; // extract
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7152)
      4'b1000: n7156 = n7155;
      4'b0100: n7156 = n7155;
      4'b0010: n7156 = overflow_v;
      4'b0001: n7156 = overflow_v;
      default: n7156 = n7155;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7152)
      4'b1000: n7157 = 1'b0;
      4'b0100: n7157 = 1'b1;
      4'b0010: n7157 = n7133;
      4'b0001: n7157 = halfcarry_v;
      default: n7157 = 1'b0;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7152)
      4'b1000: n7158 = n7146;
      4'b0100: n7158 = n7142;
      4'b0010: n7158 = q_v;
      4'b0001: n7158 = q_v;
      default: n7158 = n7150;
    endcase
  /*# t80_alu.vhd:192:22 */
  assign n7159 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:192:35 */
  assign n7161 = n7159 == 3'b111;
  /*# t80_alu.vhd:193:42 */
  assign n7162 = busb[3]; // extract
  /*# t80_alu.vhd:194:42 */
  assign n7163 = busb[5]; // extract
  /*# t80_alu.vhd:196:37 */
  assign n7164 = n7158[3]; // extract
  /*# t80_alu.vhd:197:37 */
  assign n7165 = n7158[5]; // extract
  /*# t80_alu.vhd:192:13 */
  assign n7166 = n7161 ? n7162 : n7164;
  /*# t80_alu.vhd:192:13 */
  assign n7167 = n7161 ? n7163 : n7165;
  /*# t80_alu.vhd:199:32 */
  assign n7169 = n7158 == 8'b00000000;
  /*# t80_alu.vhd:202:42 */
  assign n7171 = f_in[6]; // extract
  /*# t80_alu.vhd:201:17 */
  assign n7172 = z16 ? n7171 : 1'b1;
  /*# t80_alu.vhd:199:13 */
  assign n7174 = n7169 ? n7172 : 1'b0;
  /*# t80_alu.vhd:207:33 */
  assign n7175 = n7158[7]; // extract
  /*# t80_alu.vhd:208:24 */
  assign n7176 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:209:13 */
  assign n7178 = n7176 == 3'b000;
  /*# t80_alu.vhd:209:24 */
  assign n7180 = n7176 == 3'b001;
  /*# t80_alu.vhd:209:24 */
  assign n7181 = n7178 | n7180;
  /*# t80_alu.vhd:209:32 */
  assign n7183 = n7176 == 3'b010;
  /*# t80_alu.vhd:209:32 */
  assign n7184 = n7181 | n7183;
  /*# t80_alu.vhd:209:40 */
  assign n7186 = n7176 == 3'b011;
  /*# t80_alu.vhd:209:40 */
  assign n7187 = n7184 | n7186;
  /*# t80_alu.vhd:209:48 */
  assign n7189 = n7176 == 3'b111;
  /*# t80_alu.vhd:209:48 */
  assign n7190 = n7187 | n7189;
  /*# t80_alu.vhd:211:42 */
  assign n7191 = n7158[0]; // extract
  /*# t80_alu.vhd:211:53 */
  assign n7192 = n7158[1]; // extract
  /*# t80_alu.vhd:211:46 */
  assign n7193 = n7191 ^ n7192;
  /*# t80_alu.vhd:211:64 */
  assign n7194 = n7158[2]; // extract
  /*# t80_alu.vhd:211:57 */
  assign n7195 = n7193 ^ n7194;
  /*# t80_alu.vhd:211:75 */
  assign n7196 = n7158[3]; // extract
  /*# t80_alu.vhd:211:68 */
  assign n7197 = n7195 ^ n7196;
  /*# t80_alu.vhd:212:24 */
  assign n7198 = n7158[4]; // extract
  /*# t80_alu.vhd:211:79 */
  assign n7199 = n7197 ^ n7198;
  /*# t80_alu.vhd:212:35 */
  assign n7200 = n7158[5]; // extract
  /*# t80_alu.vhd:212:28 */
  assign n7201 = n7199 ^ n7200;
  /*# t80_alu.vhd:212:46 */
  assign n7202 = n7158[6]; // extract
  /*# t80_alu.vhd:212:39 */
  assign n7203 = n7201 ^ n7202;
  /*# t80_alu.vhd:212:57 */
  assign n7204 = n7158[7]; // extract
  /*# t80_alu.vhd:212:50 */
  assign n7205 = n7203 ^ n7204;
  /*# t80_alu.vhd:211:34 */
  assign n7206 = ~n7205;
  /*# t80_alu.vhd:208:13 */
  always @*
    case (n7190)
      1'b1: n7207 = n7156;
      default: n7207 = n7206;
    endcase
  /*# t80_alu.vhd:215:38 */
  assign n7208 = f_in[7]; // extract
  /*# t80_alu.vhd:216:38 */
  assign n7209 = f_in[6]; // extract
  /*# t80_alu.vhd:217:38 */
  assign n7210 = f_in[2]; // extract
  /*# t80_alu.vhd:214:13 */
  assign n7211 = {n7208, n7209};
  /*# t80_alu.vhd:214:13 */
  assign n7212 = arith16 ? n7210 : n7207;
  /*# t80_alu.vhd:98:9 */
  assign n7213 = {n7175, n7174};
  /*# t80_alu.vhd:214:13 */
  assign n7214 = arith16 ? n7211 : n7213;
  /*# t80_alu.vhd:167:9 */
  assign n7216 = alu_op == 4'b0000;
  /*# t80_alu.vhd:167:21 */
  assign n7218 = alu_op == 4'b0001;
  /*# t80_alu.vhd:167:21 */
  assign n7219 = n7216 | n7218;
  /*# t80_alu.vhd:167:30 */
  assign n7221 = alu_op == 4'b0010;
  /*# t80_alu.vhd:167:30 */
  assign n7222 = n7219 | n7221;
  /*# t80_alu.vhd:167:40 */
  assign n7224 = alu_op == 4'b0011;
  /*# t80_alu.vhd:167:40 */
  assign n7225 = n7222 | n7224;
  /*# t80_alu.vhd:167:49 */
  assign n7227 = alu_op == 4'b0100;
  /*# t80_alu.vhd:167:49 */
  assign n7228 = n7225 | n7227;
  /*# t80_alu.vhd:167:58 */
  assign n7230 = alu_op == 4'b0101;
  /*# t80_alu.vhd:167:58 */
  assign n7231 = n7228 | n7230;
  /*# t80_alu.vhd:167:67 */
  assign n7233 = alu_op == 4'b0110;
  /*# t80_alu.vhd:167:67 */
  assign n7234 = n7231 | n7233;
  /*# t80_alu.vhd:167:76 */
  assign n7236 = alu_op == 4'b0111;
  /*# t80_alu.vhd:167:76 */
  assign n7237 = n7234 | n7236;
  /*# t80_alu.vhd:221:34 */
  assign n7238 = f_in[4]; // extract
  /*# t80_alu.vhd:225:20 */
  assign n7241 = f_in[1]; // extract
  /*# t80_alu.vhd:225:29 */
  assign n7242 = ~n7241;
  /*# t80_alu.vhd:161:18 */
  assign n7243 = {1'b0, busa};
  /*# t80_alu.vhd:228:25 */
  assign n7244 = n7243[3:0]; // extract
  /*# t80_alu.vhd:228:38 */
  assign n7245 = {27'b0, n7244};  // uext
  /*# t80_alu.vhd:228:38 */
  assign n7247 = $unsigned(n7245) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:228:49 */
  assign n7248 = f_in[4]; // extract
  /*# t80_alu.vhd:228:42 */
  assign n7249 = n7247 | n7248;
  /*# t80_alu.vhd:161:18 */
  assign n7250 = {1'b0, busa};
  /*# t80_alu.vhd:229:30 */
  assign n7251 = n7250[3:0]; // extract
  /*# t80_alu.vhd:229:43 */
  assign n7252 = {27'b0, n7251};  // uext
  /*# t80_alu.vhd:229:43 */
  assign n7254 = $unsigned(n7252) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:229:21 */
  assign n7257 = n7254 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:161:18 */
  assign n7258 = {1'b0, busa};
  /*# t80_alu.vhd:234:36 */
  assign n7260 = n7258 + 9'b000000110;
  /*# t80_alu.vhd:228:17 */
  assign n7261 = n7249 ? n7257 : n7238;
  /*# t80_alu.vhd:161:18 */
  assign n7262 = {1'b0, busa};
  /*# t80_alu.vhd:228:17 */
  assign n7263 = n7249 ? n7260 : n7262;
  /*# t80_alu.vhd:237:25 */
  assign n7264 = n7263[8:4]; // extract
  /*# t80_alu.vhd:237:38 */
  assign n7265 = {26'b0, n7264};  // uext
  /*# t80_alu.vhd:237:38 */
  assign n7267 = $unsigned(n7265) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:237:49 */
  assign n7268 = f_in[0]; // extract
  /*# t80_alu.vhd:237:42 */
  assign n7269 = n7267 | n7268;
  /*# t80_alu.vhd:238:36 */
  assign n7271 = n7263 + 9'b001100000;
  /*# t80_alu.vhd:237:17 */
  assign n7272 = n7269 ? n7271 : n7263;
  /*# t80_alu.vhd:161:18 */
  assign n7273 = {1'b0, busa};
  /*# t80_alu.vhd:242:25 */
  assign n7274 = n7273[3:0]; // extract
  /*# t80_alu.vhd:242:38 */
  assign n7275 = {27'b0, n7274};  // uext
  /*# t80_alu.vhd:242:38 */
  assign n7277 = $unsigned(n7275) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:242:49 */
  assign n7278 = f_in[4]; // extract
  /*# t80_alu.vhd:242:42 */
  assign n7279 = n7277 | n7278;
  /*# t80_alu.vhd:161:18 */
  assign n7280 = {1'b0, busa};
  /*# t80_alu.vhd:243:29 */
  assign n7281 = n7280[3:0]; // extract
  /*# t80_alu.vhd:243:42 */
  assign n7282 = {27'b0, n7281};  // uext
  /*# t80_alu.vhd:243:42 */
  assign n7284 = $unsigned(n7282) > $unsigned(31'b0000000000000000000000000000101);
  /*# t80_alu.vhd:242:17 */
  assign n7286 = n7291 ? 1'b0 : n7238;
  /*# t80_alu.vhd:161:18 */
  assign n7287 = {1'b0, busa};
  /*# t80_alu.vhd:246:47 */
  assign n7288 = n7287[7:0]; // extract
  /*# t80_alu.vhd:246:60 */
  assign n7290 = n7288 - 8'b00000110;
  /*# t80_alu.vhd:242:17 */
  assign n7291 = n7284 & n7279;
  /*# t80_alu.vhd:242:17 */
  assign n7292 = n7279 ? n7290 : busa;
  /*# t80_alu.vhd:248:35 */
  assign n7293 = {23'b0, busa};  // uext
  /*# t80_alu.vhd:248:35 */
  assign n7295 = $unsigned(n7293) > $unsigned(31'b0000000000000000000000010011001);
  /*# t80_alu.vhd:248:48 */
  assign n7296 = f_in[0]; // extract
  /*# t80_alu.vhd:248:41 */
  assign n7297 = n7295 | n7296;
  /*# t80_alu.vhd:161:18 */
  assign n7298 = {1'b0, n7292};
  /*# t80_alu.vhd:249:36 */
  assign n7300 = n7298 - 9'b101100000;
  /*# t80_alu.vhd:161:18 */
  assign n7301 = {1'b0, n7292};
  /*# t80_alu.vhd:248:17 */
  assign n7302 = n7297 ? n7300 : n7301;
  /*# t80_alu.vhd:225:13 */
  assign n7303 = n7242 ? n7261 : n7286;
  /*# t80_alu.vhd:225:13 */
  assign n7304 = n7242 ? n7272 : n7302;
  /*# t80_alu.vhd:252:35 */
  assign n7305 = n7304[3]; // extract
  /*# t80_alu.vhd:253:35 */
  assign n7306 = n7304[5]; // extract
  /*# t80_alu.vhd:254:34 */
  assign n7307 = f_in[0]; // extract
  /*# t80_alu.vhd:254:51 */
  assign n7308 = n7304[8]; // extract
  /*# t80_alu.vhd:254:43 */
  assign n7309 = n7307 | n7308;
  /*# t80_alu.vhd:255:42 */
  assign n7310 = n7304[7:0]; // extract
  /*# t80_alu.vhd:256:21 */
  assign n7311 = n7304[7:0]; // extract
  /*# t80_alu.vhd:256:34 */
  assign n7313 = n7311 == 8'b00000000;
  /*# t80_alu.vhd:256:13 */
  assign n7316 = n7313 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:261:35 */
  assign n7317 = n7304[7]; // extract
  /*# t80_alu.vhd:262:40 */
  assign n7318 = n7304[0]; // extract
  /*# t80_alu.vhd:262:53 */
  assign n7319 = n7304[1]; // extract
  /*# t80_alu.vhd:262:44 */
  assign n7320 = n7318 ^ n7319;
  /*# t80_alu.vhd:262:66 */
  assign n7321 = n7304[2]; // extract
  /*# t80_alu.vhd:262:57 */
  assign n7322 = n7320 ^ n7321;
  /*# t80_alu.vhd:262:79 */
  assign n7323 = n7304[3]; // extract
  /*# t80_alu.vhd:262:70 */
  assign n7324 = n7322 ^ n7323;
  /*# t80_alu.vhd:263:22 */
  assign n7325 = n7304[4]; // extract
  /*# t80_alu.vhd:262:83 */
  assign n7326 = n7324 ^ n7325;
  /*# t80_alu.vhd:263:35 */
  assign n7327 = n7304[5]; // extract
  /*# t80_alu.vhd:263:26 */
  assign n7328 = n7326 ^ n7327;
  /*# t80_alu.vhd:263:48 */
  assign n7329 = n7304[6]; // extract
  /*# t80_alu.vhd:263:39 */
  assign n7330 = n7328 ^ n7329;
  /*# t80_alu.vhd:263:61 */
  assign n7331 = n7304[7]; // extract
  /*# t80_alu.vhd:263:52 */
  assign n7332 = n7330 ^ n7331;
  /*# t80_alu.vhd:262:30 */
  assign n7333 = ~n7332;
  /*# t80_alu.vhd:219:9 */
  assign n7335 = alu_op == 4'b1100;
  /*# t80_alu.vhd:266:36 */
  assign n7336 = busa[7:4]; // extract
  /*# t80_alu.vhd:267:22 */
  assign n7337 = alu_op[0]; // extract
  /*# t80_alu.vhd:268:40 */
  assign n7338 = busb[7:4]; // extract
  /*# t80_alu.vhd:270:40 */
  assign n7339 = busb[3:0]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7340 = n7337 ? n7338 : n7339;
  /*# t80_alu.vhd:160:18 */
  assign n7343 = {n7336, n7340};
  /*# t80_alu.vhd:274:33 */
  assign n7344 = n7343[3]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7345 = {n7336, n7340};
  /*# t80_alu.vhd:275:33 */
  assign n7346 = n7345[5]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7348 = {n7336, n7340};
  /*# t80_alu.vhd:276:32 */
  assign n7349 = n7348 == 8'b00000000;
  /*# t80_alu.vhd:276:13 */
  assign n7352 = n7349 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:160:18 */
  assign n7353 = {n7336, n7340};
  /*# t80_alu.vhd:281:33 */
  assign n7354 = n7353[7]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7355 = {n7336, n7340};
  /*# t80_alu.vhd:282:38 */
  assign n7356 = n7355[0]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7357 = {n7336, n7340};
  /*# t80_alu.vhd:282:49 */
  assign n7358 = n7357[1]; // extract
  /*# t80_alu.vhd:282:42 */
  assign n7359 = n7356 ^ n7358;
  /*# t80_alu.vhd:160:18 */
  assign n7360 = {n7336, n7340};
  /*# t80_alu.vhd:282:60 */
  assign n7361 = n7360[2]; // extract
  /*# t80_alu.vhd:282:53 */
  assign n7362 = n7359 ^ n7361;
  /*# t80_alu.vhd:160:18 */
  assign n7363 = {n7336, n7340};
  /*# t80_alu.vhd:282:71 */
  assign n7364 = n7363[3]; // extract
  /*# t80_alu.vhd:282:64 */
  assign n7365 = n7362 ^ n7364;
  /*# t80_alu.vhd:160:18 */
  assign n7366 = {n7336, n7340};
  /*# t80_alu.vhd:283:20 */
  assign n7367 = n7366[4]; // extract
  /*# t80_alu.vhd:282:75 */
  assign n7368 = n7365 ^ n7367;
  /*# t80_alu.vhd:160:18 */
  assign n7369 = {n7336, n7340};
  /*# t80_alu.vhd:283:31 */
  assign n7370 = n7369[5]; // extract
  /*# t80_alu.vhd:283:24 */
  assign n7371 = n7368 ^ n7370;
  /*# t80_alu.vhd:160:18 */
  assign n7372 = {n7336, n7340};
  /*# t80_alu.vhd:283:42 */
  assign n7373 = n7372[6]; // extract
  /*# t80_alu.vhd:283:35 */
  assign n7374 = n7371 ^ n7373;
  /*# t80_alu.vhd:160:18 */
  assign n7375 = {n7336, n7340};
  /*# t80_alu.vhd:283:53 */
  assign n7376 = n7375[7]; // extract
  /*# t80_alu.vhd:283:46 */
  assign n7377 = n7374 ^ n7376;
  /*# t80_alu.vhd:282:30 */
  assign n7378 = ~n7377;
  /*# t80_alu.vhd:264:9 */
  assign n7380 = alu_op == 4'b1101;
  /*# t80_alu.vhd:264:21 */
  assign n7382 = alu_op == 4'b1110;
  /*# t80_alu.vhd:264:21 */
  assign n7383 = n7380 | n7382;
  /*# t80_alu.vhd:286:37 */
  assign n7384 = busb & bitmask;
  /*# t80_alu.vhd:287:33 */
  assign n7385 = n7384[7]; // extract
  /*# t80_alu.vhd:288:32 */
  assign n7387 = n7384 == 8'b00000000;
  /*# t80_alu.vhd:288:13 */
  assign n7392 = n7387 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:288:13 */
  assign n7393 = n7387 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:297:30 */
  assign n7396 = ir[2:0]; // extract
  /*# t80_alu.vhd:297:43 */
  assign n7398 = n7396 == 3'b110;
  /*# t80_alu.vhd:297:63 */
  assign n7400 = xy_state != 2'b00;
  /*# t80_alu.vhd:297:51 */
  assign n7401 = n7398 | n7400;
  /*# t80_alu.vhd:298:52 */
  assign n7402 = wz[11]; // extract
  /*# t80_alu.vhd:299:52 */
  assign n7403 = wz[13]; // extract
  /*# t80_alu.vhd:301:38 */
  assign n7404 = busb[3]; // extract
  /*# t80_alu.vhd:302:38 */
  assign n7405 = busb[5]; // extract
  /*# t80_alu.vhd:297:25 */
  assign n7406 = n7401 ? n7402 : n7404;
  /*# t80_alu.vhd:297:25 */
  assign n7407 = n7401 ? n7403 : n7405;
  /*# t80_alu.vhd:284:9 */
  assign n7409 = alu_op == 4'b1001;
  /*# t80_alu.vhd:306:37 */
  assign n7410 = busb | bitmask;
  /*# t80_alu.vhd:304:9 */
  assign n7412 = alu_op == 4'b1010;
  /*# t80_alu.vhd:309:41 */
  assign n7413 = ~bitmask;
  /*# t80_alu.vhd:309:37 */
  assign n7414 = busb & n7413;
  /*# t80_alu.vhd:307:9 */
  assign n7416 = alu_op == 4'b1011;
  /*# t80_alu.vhd:312:20 */
  assign n7417 = ir[5:3]; // extract
  /*# t80_alu.vhd:314:40 */
  assign n7418 = busa[6:0]; // extract
  /*# t80_alu.vhd:315:31 */
  assign n7419 = busa[7]; // extract
  /*# t80_alu.vhd:316:38 */
  assign n7420 = busa[7]; // extract
  /*# t80_alu.vhd:313:13 */
  assign n7422 = n7417 == 3'b000;
  /*# t80_alu.vhd:318:40 */
  assign n7423 = busa[6:0]; // extract
  /*# t80_alu.vhd:319:31 */
  assign n7424 = f_in[0]; // extract
  /*# t80_alu.vhd:320:38 */
  assign n7425 = busa[7]; // extract
  /*# t80_alu.vhd:317:13 */
  assign n7427 = n7417 == 3'b010;
  /*# t80_alu.vhd:322:40 */
  assign n7428 = busa[7:1]; // extract
  /*# t80_alu.vhd:323:31 */
  assign n7429 = busa[0]; // extract
  /*# t80_alu.vhd:324:38 */
  assign n7430 = busa[0]; // extract
  /*# t80_alu.vhd:321:13 */
  assign n7432 = n7417 == 3'b001;
  /*# t80_alu.vhd:326:40 */
  assign n7433 = busa[7:1]; // extract
  /*# t80_alu.vhd:327:31 */
  assign n7434 = f_in[0]; // extract
  /*# t80_alu.vhd:328:38 */
  assign n7435 = busa[0]; // extract
  /*# t80_alu.vhd:325:13 */
  assign n7437 = n7417 == 3'b011;
  /*# t80_alu.vhd:330:40 */
  assign n7438 = busa[6:0]; // extract
  /*# t80_alu.vhd:332:38 */
  assign n7440 = busa[7]; // extract
  /*# t80_alu.vhd:329:13 */
  assign n7442 = n7417 == 3'b100;
  /*# t80_alu.vhd:339:44 */
  assign n7443 = busa[6:0]; // extract
  /*# t80_alu.vhd:341:42 */
  assign n7445 = busa[7]; // extract
  /*# t80_alu.vhd:333:13 */
  assign n7447 = n7417 == 3'b110;
  /*# t80_alu.vhd:344:40 */
  assign n7448 = busa[7:1]; // extract
  /*# t80_alu.vhd:345:31 */
  assign n7449 = busa[7]; // extract
  /*# t80_alu.vhd:346:38 */
  assign n7450 = busa[0]; // extract
  /*# t80_alu.vhd:343:13 */
  assign n7452 = n7417 == 3'b101;
  /*# t80_alu.vhd:348:40 */
  assign n7453 = busa[7:1]; // extract
  /*# t80_alu.vhd:350:38 */
  assign n7455 = busa[0]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7456 = {n7452, n7447, n7442, n7437, n7432, n7427, n7422};
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7456)
      7'b1000000: n7457 = n7450;
      7'b0100000: n7457 = n7445;
      7'b0010000: n7457 = n7440;
      7'b0001000: n7457 = n7435;
      7'b0000100: n7457 = n7430;
      7'b0000010: n7457 = n7425;
      7'b0000001: n7457 = n7420;
      default: n7457 = n7455;
    endcase
  /*# t80_alu.vhd:322:40 */
  assign n7458 = n7428[0]; // extract
  /*# t80_alu.vhd:326:40 */
  assign n7459 = n7433[0]; // extract
  /*# t80_alu.vhd:344:40 */
  assign n7460 = n7448[0]; // extract
  /*# t80_alu.vhd:348:40 */
  assign n7461 = n7453[0]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7456)
      7'b1000000: n7462 = n7460;
      7'b0100000: n7462 = 1'b1;
      7'b0010000: n7462 = 1'b0;
      7'b0001000: n7462 = n7459;
      7'b0000100: n7462 = n7458;
      7'b0000010: n7462 = n7424;
      7'b0000001: n7462 = n7419;
      default: n7462 = n7461;
    endcase
  /*# t80_alu.vhd:314:40 */
  assign n7463 = n7418[5:0]; // extract
  /*# t80_alu.vhd:318:40 */
  assign n7464 = n7423[5:0]; // extract
  /*# t80_alu.vhd:322:40 */
  assign n7465 = n7428[6:1]; // extract
  /*# t80_alu.vhd:326:40 */
  assign n7466 = n7433[6:1]; // extract
  /*# t80_alu.vhd:330:40 */
  assign n7467 = n7438[5:0]; // extract
  /*# t80_alu.vhd:339:44 */
  assign n7468 = n7443[5:0]; // extract
  /*# t80_alu.vhd:344:40 */
  assign n7469 = n7448[6:1]; // extract
  /*# t80_alu.vhd:348:40 */
  assign n7470 = n7453[6:1]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7456)
      7'b1000000: n7471 = n7469;
      7'b0100000: n7471 = n7468;
      7'b0010000: n7471 = n7467;
      7'b0001000: n7471 = n7466;
      7'b0000100: n7471 = n7465;
      7'b0000010: n7471 = n7464;
      7'b0000001: n7471 = n7463;
      default: n7471 = n7470;
    endcase
  /*# t80_alu.vhd:314:40 */
  assign n7472 = n7418[6]; // extract
  /*# t80_alu.vhd:318:40 */
  assign n7473 = n7423[6]; // extract
  /*# t80_alu.vhd:330:40 */
  assign n7474 = n7438[6]; // extract
  /*# t80_alu.vhd:339:44 */
  assign n7475 = n7443[6]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7456)
      7'b1000000: n7476 = n7449;
      7'b0100000: n7476 = n7475;
      7'b0010000: n7476 = n7474;
      7'b0001000: n7476 = n7434;
      7'b0000100: n7476 = n7429;
      7'b0000010: n7476 = n7473;
      7'b0000001: n7476 = n7472;
      default: n7476 = 1'b0;
    endcase
  /*# t80_alu.vhd:160:18 */
  assign n7479 = {n7476, n7471, n7462};
  /*# t80_alu.vhd:354:33 */
  assign n7480 = n7479[3]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7481 = {n7476, n7471, n7462};
  /*# t80_alu.vhd:355:33 */
  assign n7482 = n7481[5]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7483 = {n7476, n7471, n7462};
  /*# t80_alu.vhd:356:33 */
  assign n7484 = n7483[7]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7486 = {n7476, n7471, n7462};
  /*# t80_alu.vhd:357:32 */
  assign n7487 = n7486 == 8'b00000000;
  /*# t80_alu.vhd:357:13 */
  assign n7490 = n7487 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:160:18 */
  assign n7491 = {n7476, n7471, n7462};
  /*# t80_alu.vhd:362:38 */
  assign n7492 = n7491[0]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7493 = {n7476, n7471, n7462};
  /*# t80_alu.vhd:362:49 */
  assign n7494 = n7493[1]; // extract
  /*# t80_alu.vhd:362:42 */
  assign n7495 = n7492 ^ n7494;
  /*# t80_alu.vhd:160:18 */
  assign n7496 = {n7476, n7471, n7462};
  /*# t80_alu.vhd:362:60 */
  assign n7497 = n7496[2]; // extract
  /*# t80_alu.vhd:362:53 */
  assign n7498 = n7495 ^ n7497;
  /*# t80_alu.vhd:160:18 */
  assign n7499 = {n7476, n7471, n7462};
  /*# t80_alu.vhd:362:71 */
  assign n7500 = n7499[3]; // extract
  /*# t80_alu.vhd:362:64 */
  assign n7501 = n7498 ^ n7500;
  /*# t80_alu.vhd:160:18 */
  assign n7502 = {n7476, n7471, n7462};
  /*# t80_alu.vhd:363:20 */
  assign n7503 = n7502[4]; // extract
  /*# t80_alu.vhd:362:75 */
  assign n7504 = n7501 ^ n7503;
  /*# t80_alu.vhd:160:18 */
  assign n7505 = {n7476, n7471, n7462};
  /*# t80_alu.vhd:363:31 */
  assign n7506 = n7505[5]; // extract
  /*# t80_alu.vhd:363:24 */
  assign n7507 = n7504 ^ n7506;
  /*# t80_alu.vhd:160:18 */
  assign n7508 = {n7476, n7471, n7462};
  /*# t80_alu.vhd:363:42 */
  assign n7509 = n7508[6]; // extract
  /*# t80_alu.vhd:363:35 */
  assign n7510 = n7507 ^ n7509;
  /*# t80_alu.vhd:160:18 */
  assign n7511 = {n7476, n7471, n7462};
  /*# t80_alu.vhd:363:53 */
  assign n7512 = n7511[7]; // extract
  /*# t80_alu.vhd:363:46 */
  assign n7513 = n7510 ^ n7512;
  /*# t80_alu.vhd:362:30 */
  assign n7514 = ~n7513;
  /*# t80_alu.vhd:364:21 */
  assign n7516 = iset == 2'b00;
  /*# t80_alu.vhd:365:38 */
  assign n7517 = f_in[2]; // extract
  /*# t80_alu.vhd:366:38 */
  assign n7518 = f_in[7]; // extract
  /*# t80_alu.vhd:367:38 */
  assign n7519 = f_in[6]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7520 = {n7518, n7519};
  /*# t80_alu.vhd:364:13 */
  assign n7521 = n7516 ? n7517 : n7514;
  /*# t80_alu.vhd:98:9 */
  assign n7522 = {n7484, n7490};
  /*# t80_alu.vhd:364:13 */
  assign n7523 = n7516 ? n7520 : n7522;
  /*# t80_alu.vhd:310:9 */
  assign n7525 = alu_op == 4'b1000;
  /*# t80_alu.vhd:166:9 */
  assign n7526 = {n7525, n7416, n7412, n7409, n7383, n7335, n7237};
  /*# t80_alu.vhd:98:9 */
  assign n7527 = f_in[0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7526)
      7'b1000000: n7528 = n7457;
      7'b0100000: n7528 = n7527;
      7'b0010000: n7528 = n7527;
      7'b0001000: n7528 = n7527;
      7'b0000100: n7528 = n7527;
      7'b0000010: n7528 = n7309;
      7'b0000001: n7528 = n7153;
      default: n7528 = n7527;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7529 = f_in[1]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7526)
      7'b1000000: n7530 = 1'b0;
      7'b0100000: n7530 = n7529;
      7'b0010000: n7530 = n7529;
      7'b0001000: n7530 = 1'b0;
      7'b0000100: n7530 = 1'b0;
      7'b0000010: n7530 = n7529;
      7'b0000001: n7530 = n7154;
      default: n7530 = n7529;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7531 = f_in[2]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7526)
      7'b1000000: n7532 = n7521;
      7'b0100000: n7532 = n7531;
      7'b0010000: n7532 = n7531;
      7'b0001000: n7532 = n7392;
      7'b0000100: n7532 = n7378;
      7'b0000010: n7532 = n7333;
      7'b0000001: n7532 = n7212;
      default: n7532 = n7531;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7533 = f_in[3]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7526)
      7'b1000000: n7534 = n7480;
      7'b0100000: n7534 = n7533;
      7'b0010000: n7534 = n7533;
      7'b0001000: n7534 = n7406;
      7'b0000100: n7534 = n7344;
      7'b0000010: n7534 = n7305;
      7'b0000001: n7534 = n7166;
      default: n7534 = n7533;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7535 = f_in[4]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7526)
      7'b1000000: n7536 = 1'b0;
      7'b0100000: n7536 = n7535;
      7'b0010000: n7536 = n7535;
      7'b0001000: n7536 = 1'b1;
      7'b0000100: n7536 = 1'b0;
      7'b0000010: n7536 = n7303;
      7'b0000001: n7536 = n7157;
      default: n7536 = n7535;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7537 = f_in[5]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7526)
      7'b1000000: n7538 = n7482;
      7'b0100000: n7538 = n7537;
      7'b0010000: n7538 = n7537;
      7'b0001000: n7538 = n7407;
      7'b0000100: n7538 = n7346;
      7'b0000010: n7538 = n7306;
      7'b0000001: n7538 = n7167;
      default: n7538 = n7537;
    endcase
  /*# t80_alu.vhd:214:13 */
  assign n7539 = n7214[0]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7540 = n7523[0]; // extract
  /*# t80_alu.vhd:98:9 */
  assign n7541 = f_in[6]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7526)
      7'b1000000: n7542 = n7540;
      7'b0100000: n7542 = n7541;
      7'b0010000: n7542 = n7541;
      7'b0001000: n7542 = n7393;
      7'b0000100: n7542 = n7352;
      7'b0000010: n7542 = n7316;
      7'b0000001: n7542 = n7539;
      default: n7542 = n7541;
    endcase
  /*# t80_alu.vhd:214:13 */
  assign n7543 = n7214[1]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7544 = n7523[1]; // extract
  /*# t80_alu.vhd:98:9 */
  assign n7545 = f_in[7]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7526)
      7'b1000000: n7546 = n7544;
      7'b0100000: n7546 = n7545;
      7'b0010000: n7546 = n7545;
      7'b0001000: n7546 = n7385;
      7'b0000100: n7546 = n7354;
      7'b0000010: n7546 = n7317;
      7'b0000001: n7546 = n7543;
      default: n7546 = n7545;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7554 = n7158[0]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7555 = n7310[0]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7556 = n7340[0]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7557 = n7384[0]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7558 = n7410[0]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7559 = n7414[0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7526)
      7'b1000000: n7561 = n7462;
      7'b0100000: n7561 = n7559;
      7'b0010000: n7561 = n7558;
      7'b0001000: n7561 = n7557;
      7'b0000100: n7561 = n7556;
      7'b0000010: n7561 = n7555;
      7'b0000001: n7561 = n7554;
      default: n7561 = 1'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7562 = n7158[3:1]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7563 = n7310[3:1]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7564 = n7340[3:1]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7565 = n7384[3:1]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7566 = n7410[3:1]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7567 = n7414[3:1]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7568 = n7471[2:0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7526)
      7'b1000000: n7570 = n7568;
      7'b0100000: n7570 = n7567;
      7'b0010000: n7570 = n7566;
      7'b0001000: n7570 = n7565;
      7'b0000100: n7570 = n7564;
      7'b0000010: n7570 = n7563;
      7'b0000001: n7570 = n7562;
      default: n7570 = 3'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7571 = n7158[6:4]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7572 = n7310[6:4]; // extract
  /*# t80_alu.vhd:266:36 */
  assign n7573 = n7336[2:0]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7574 = n7384[6:4]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7575 = n7410[6:4]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7576 = n7414[6:4]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7577 = n7471[5:3]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7526)
      7'b1000000: n7579 = n7577;
      7'b0100000: n7579 = n7576;
      7'b0010000: n7579 = n7575;
      7'b0001000: n7579 = n7574;
      7'b0000100: n7579 = n7573;
      7'b0000010: n7579 = n7572;
      7'b0000001: n7579 = n7571;
      default: n7579 = 3'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7580 = n7158[7]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7581 = n7310[7]; // extract
  /*# t80_alu.vhd:266:36 */
  assign n7582 = n7336[3]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7583 = n7384[7]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7584 = n7410[7]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7585 = n7414[7]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7526)
      7'b1000000: n7587 = n7476;
      7'b0100000: n7587 = n7585;
      7'b0010000: n7587 = n7584;
      7'b0001000: n7587 = n7583;
      7'b0000100: n7587 = n7582;
      7'b0000010: n7587 = n7581;
      7'b0000001: n7587 = n7580;
      default: n7587 = 1'bX;
    endcase
  /*# t80_alu.vhd:160:18 */
  assign n7595 = {n7587, n7579, n7570, n7561};
  /*# t80_alu.vhd:129:13 */
  assign n7598 = {n7114, n7092, n7070};
  /*# t80_alu.vhd:98:9 */
  assign n7599 = {n7546, n7542, n7538, n7536, n7534, n7532, n7530, n7528};
endmodule

module t80_mcode_Brtl_0_0_0_1_2_3_4_5_6_7
  (input  [7:0] ir,
   input  [1:0] iset,
   input  [2:0] mcycle,
   input  [7:0] f,
   input  nmicycle,
   input  intcycle,
   input  [1:0] xy_state,
   output [2:0] mcycles,
   output [2:0] tstates,
   output [1:0] prefix,
   output inc_pc,
   output inc_wz,
   output [3:0] incdec_16,
   output read_to_reg,
   output read_to_acc,
   output [3:0] set_busa_to,
   output [3:0] set_busb_to,
   output [3:0] alu_op,
   output save_alu,
   output preservec,
   output arith16,
   output [2:0] set_addr_to,
   output iorq,
   output jump,
   output jumpe,
   output jumpxy,
   output call,
   output rstp,
   output ldz,
   output ldw,
   output ldsphl,
   output [2:0] special_ld,
   output exchangedh,
   output exchangerp,
   output exchangeaf,
   output exchangers,
   output i_djnz,
   output i_cpl,
   output i_ccf,
   output i_scf,
   output i_retn,
   output i_bt,
   output i_bc,
   output i_btr,
   output i_rld,
   output i_rrd,
   output i_inrc,
   output i_mulub,
   output i_mulu,
   output [1:0] setwz,
   output setdi,
   output setei,
   output [1:0] imode,
   output halt,
   output noread,
   output write,
   output xybit_undoc,
   input  r800_mode);
  wire [2:0] n1993;
  wire [2:0] n1994;
  wire [1:0] n1995;
  wire n1997;
  wire [2:0] n2000;
  wire [2:0] n2001;
  wire [3:0] n2003;
  wire n2005;
  wire n2007;
  wire n2008;
  wire n2010;
  wire n2011;
  wire n2013;
  wire n2014;
  wire n2016;
  wire n2017;
  wire n2019;
  wire n2020;
  wire n2022;
  wire n2023;
  wire n2025;
  wire n2026;
  wire n2028;
  wire n2029;
  wire n2031;
  wire n2032;
  wire n2034;
  wire n2035;
  wire n2037;
  wire n2038;
  wire n2040;
  wire n2041;
  wire n2043;
  wire n2044;
  wire n2046;
  wire n2047;
  wire n2049;
  wire n2050;
  wire n2052;
  wire n2053;
  wire n2055;
  wire n2056;
  wire n2058;
  wire n2059;
  wire n2061;
  wire n2062;
  wire n2064;
  wire n2065;
  wire n2067;
  wire n2068;
  wire n2070;
  wire n2071;
  wire n2073;
  wire n2074;
  wire n2076;
  wire n2077;
  wire n2079;
  wire n2080;
  wire n2082;
  wire n2083;
  wire n2085;
  wire n2086;
  wire n2088;
  wire n2089;
  wire n2091;
  wire n2092;
  wire n2094;
  wire n2095;
  wire n2097;
  wire n2098;
  wire n2100;
  wire n2101;
  wire n2103;
  wire n2104;
  wire n2106;
  wire n2107;
  wire n2109;
  wire n2110;
  wire n2112;
  wire n2113;
  wire n2115;
  wire n2116;
  wire n2118;
  wire n2119;
  wire n2121;
  wire n2122;
  wire n2124;
  wire n2125;
  wire n2127;
  wire n2128;
  wire n2130;
  wire n2131;
  wire n2133;
  wire n2134;
  wire n2136;
  wire n2137;
  wire n2139;
  wire n2140;
  wire n2142;
  wire n2143;
  wire n2145;
  wire n2146;
  wire n2148;
  wire n2149;
  wire [30:0] n2150;
  wire n2152;
  reg n2155;
  reg n2158;
  reg [2:0] n2160;
  wire n2162;
  wire n2164;
  wire n2165;
  wire n2167;
  wire n2168;
  wire n2170;
  wire n2171;
  wire n2173;
  wire n2174;
  wire n2176;
  wire n2177;
  wire n2179;
  wire n2180;
  wire [30:0] n2181;
  wire n2183;
  wire n2185;
  wire [1:0] n2186;
  reg n2189;
  reg [2:0] n2191;
  reg [2:0] n2194;
  wire n2196;
  wire n2198;
  wire n2199;
  wire n2201;
  wire n2202;
  wire n2204;
  wire n2205;
  wire n2207;
  wire n2208;
  wire n2210;
  wire n2211;
  wire n2213;
  wire n2214;
  wire [30:0] n2215;
  wire n2218;
  wire n2220;
  wire [1:0] n2221;
  reg [2:0] n2223;
  reg n2225;
  reg [2:0] n2228;
  reg n2231;
  wire n2233;
  wire n2235;
  wire n2236;
  wire n2238;
  wire n2239;
  wire n2241;
  wire n2242;
  wire n2244;
  wire n2245;
  wire n2247;
  wire n2248;
  wire n2250;
  wire n2251;
  wire [30:0] n2252;
  wire n2255;
  wire n2257;
  wire [1:0] n2258;
  reg n2261;
  reg [2:0] n2263;
  reg n2265;
  reg [2:0] n2268;
  reg n2271;
  wire n2273;
  wire [30:0] n2274;
  wire n2276;
  wire n2278;
  wire [1:0] n2279;
  reg n2282;
  reg [2:0] n2285;
  wire n2287;
  wire [30:0] n2288;
  wire n2290;
  wire n2292;
  wire [1:0] n2293;
  reg n2296;
  reg [2:0] n2299;
  wire n2301;
  wire [30:0] n2302;
  wire n2304;
  wire n2306;
  wire n2308;
  wire [2:0] n2309;
  reg n2313;
  reg n2316;
  reg [2:0] n2319;
  reg n2322;
  wire n2324;
  wire [30:0] n2325;
  wire n2327;
  wire n2329;
  wire [1:0] n2330;
  reg [3:0] n2333;
  reg [2:0] n2336;
  reg [1:0] n2339;
  reg n2342;
  wire n2344;
  wire [30:0] n2345;
  wire n2347;
  wire n2349;
  wire [1:0] n2350;
  reg [3:0] n2353;
  reg [2:0] n2356;
  reg [1:0] n2359;
  reg n2362;
  wire n2364;
  wire [30:0] n2365;
  wire n2367;
  wire n2369;
  wire n2371;
  wire [2:0] n2372;
  reg n2376;
  reg [3:0] n2379;
  reg [2:0] n2382;
  reg n2385;
  reg [1:0] n2388;
  reg n2391;
  wire n2393;
  wire [30:0] n2394;
  wire n2396;
  wire [2:0] n2398;
  wire [2:0] n2400;
  wire n2403;
  wire n2405;
  wire n2407;
  wire [2:0] n2409;
  wire [2:0] n2411;
  wire n2414;
  wire n2416;
  wire [1:0] n2417;
  reg n2421;
  reg n2425;
  reg [2:0] n2427;
  reg n2429;
  wire n2431;
  wire n2433;
  wire n2434;
  wire n2436;
  wire n2437;
  wire n2439;
  wire n2440;
  wire [30:0] n2441;
  wire n2443;
  wire n2445;
  wire n2448;
  wire n2451;
  wire [3:0] n2452;
  reg n2456;
  reg n2459;
  reg n2463;
  reg [2:0] n2465;
  reg [2:0] n2469;
  reg n2472;
  reg n2475;
  wire n2477;
  wire [30:0] n2478;
  wire n2480;
  wire n2482;
  wire n2484;
  wire n2486;
  wire [3:0] n2487;
  reg n2491;
  reg n2494;
  reg [3:0] n2498;
  reg [2:0] n2502;
  reg n2505;
  reg n2508;
  reg n2512;
  wire n2514;
  wire n2516;
  wire [30:0] n2517;
  wire n2519;
  wire [3:0] n2522;
  wire [3:0] n2524;
  wire n2526;
  wire n2528;
  wire [3:0] n2531;
  wire [3:0] n2533;
  wire n2535;
  wire n2537;
  wire [2:0] n2538;
  reg [2:0] n2540;
  reg [3:0] n2544;
  reg [3:0] n2546;
  reg [2:0] n2550;
  reg n2554;
  wire n2556;
  wire n2558;
  wire n2559;
  wire n2561;
  wire n2562;
  wire n2564;
  wire n2565;
  wire [30:0] n2566;
  wire n2568;
  wire n2570;
  wire [2:0] n2572;
  wire [2:0] n2574;
  wire n2577;
  wire n2579;
  wire n2581;
  wire [2:0] n2583;
  wire [2:0] n2585;
  wire n2588;
  wire n2590;
  wire [2:0] n2591;
  reg [3:0] n2595;
  reg n2599;
  reg [2:0] n2601;
  reg n2603;
  reg [2:0] n2607;
  wire n2609;
  wire n2611;
  wire n2612;
  wire n2614;
  wire n2615;
  wire n2617;
  wire n2618;
  wire n2620;
  wire n2622;
  wire n2624;
  wire [30:0] n2625;
  wire n2627;
  wire n2629;
  wire n2631;
  wire n2633;
  wire n2635;
  wire [4:0] n2636;
  reg [2:0] n2639;
  reg [3:0] n2643;
  reg n2647;
  reg [3:0] n2651;
  reg [3:0] n2655;
  reg [2:0] n2661;
  reg n2664;
  reg n2667;
  reg n2671;
  wire n2673;
  wire n2676;
  wire n2678;
  wire n2679;
  wire n2681;
  wire n2682;
  wire n2684;
  wire n2685;
  wire n2687;
  wire n2688;
  wire n2690;
  wire n2691;
  wire n2693;
  wire n2694;
  wire n2696;
  wire n2697;
  wire n2699;
  wire n2700;
  wire n2702;
  wire n2703;
  wire n2705;
  wire n2706;
  wire n2708;
  wire n2709;
  wire n2711;
  wire n2712;
  wire n2714;
  wire n2715;
  wire n2717;
  wire n2718;
  wire n2720;
  wire n2721;
  wire n2723;
  wire n2724;
  wire n2726;
  wire n2727;
  wire n2729;
  wire n2730;
  wire n2732;
  wire n2733;
  wire n2735;
  wire n2736;
  wire n2738;
  wire n2739;
  wire n2741;
  wire n2742;
  wire n2744;
  wire n2745;
  wire n2747;
  wire n2748;
  wire n2750;
  wire n2751;
  wire n2753;
  wire n2754;
  wire n2756;
  wire n2757;
  wire n2759;
  wire n2760;
  wire n2762;
  wire n2763;
  wire n2765;
  wire n2766;
  wire n2768;
  wire n2769;
  wire n2771;
  wire n2772;
  wire n2774;
  wire n2775;
  wire n2777;
  wire n2778;
  wire n2780;
  wire n2781;
  wire n2783;
  wire n2784;
  wire n2786;
  wire n2787;
  wire n2789;
  wire n2790;
  wire n2792;
  wire n2793;
  wire n2795;
  wire n2796;
  wire n2798;
  wire n2799;
  wire n2801;
  wire n2802;
  wire n2804;
  wire n2805;
  wire n2807;
  wire n2808;
  wire n2810;
  wire n2811;
  wire n2813;
  wire n2814;
  wire n2816;
  wire n2817;
  wire n2819;
  wire n2820;
  wire n2822;
  wire n2823;
  wire n2825;
  wire n2826;
  wire n2828;
  wire n2829;
  wire n2831;
  wire n2832;
  wire n2834;
  wire n2835;
  wire n2837;
  wire n2838;
  wire n2840;
  wire n2841;
  wire [30:0] n2842;
  wire n2844;
  wire n2847;
  wire [1:0] n2848;
  reg n2851;
  reg [2:0] n2853;
  reg [2:0] n2855;
  reg n2858;
  reg [2:0] n2861;
  wire n2863;
  wire n2865;
  wire n2866;
  wire n2868;
  wire n2869;
  wire n2871;
  wire n2872;
  wire n2874;
  wire n2875;
  wire n2877;
  wire n2878;
  wire n2880;
  wire n2881;
  wire n2883;
  wire n2884;
  wire n2886;
  wire n2890;
  wire n2893;
  wire [2:0] n2895;
  wire [2:0] n2897;
  wire n2900;
  wire n2902;
  wire n2904;
  wire n2905;
  wire n2907;
  wire n2908;
  wire n2910;
  wire n2911;
  wire n2913;
  wire n2914;
  wire n2916;
  wire n2917;
  wire n2919;
  wire n2920;
  wire n2922;
  wire n2923;
  wire n2925;
  wire n2927;
  wire n2928;
  wire n2930;
  wire n2931;
  wire n2933;
  wire n2934;
  wire n2936;
  wire n2937;
  wire n2939;
  wire n2940;
  wire n2942;
  wire n2943;
  wire [30:0] n2944;
  wire n2946;
  wire n2948;
  wire n2950;
  wire [2:0] n2951;
  reg [2:0] n2953;
  reg n2956;
  reg [2:0] n2958;
  reg [3:0] n2961;
  reg [3:0] n2963;
  reg n2966;
  reg n2969;
  reg [2:0] n2973;
  reg n2976;
  wire n2978;
  wire n2980;
  wire n2982;
  wire n2983;
  wire n2985;
  wire n2986;
  wire n2988;
  wire n2989;
  wire n2991;
  wire n2992;
  wire n2994;
  wire n2995;
  wire n2997;
  wire n2998;
  wire [30:0] n2999;
  wire n3001;
  wire n3003;
  wire n3005;
  wire [2:0] n3006;
  reg [2:0] n3008;
  reg n3011;
  reg [2:0] n3013;
  reg [3:0] n3016;
  reg [3:0] n3018;
  reg n3021;
  reg n3024;
  reg [2:0] n3028;
  reg n3031;
  wire n3033;
  wire n3036;
  wire n3038;
  wire n3040;
  wire n3042;
  wire [30:0] n3043;
  wire n3045;
  wire n3047;
  wire n3049;
  wire [2:0] n3050;
  reg [2:0] n3052;
  reg [3:0] n3056;
  reg [3:0] n3060;
  reg [2:0] n3064;
  reg n3068;
  wire [30:0] n3069;
  wire n3071;
  wire n3073;
  wire n3075;
  wire n3077;
  wire n3079;
  wire [4:0] n3080;
  reg [2:0] n3082;
  reg n3085;
  reg [3:0] n3089;
  reg [3:0] n3093;
  reg [2:0] n3097;
  reg n3100;
  reg n3104;
  reg n3108;
  wire [2:0] n3111;
  wire [2:0] n3112;
  wire n3114;
  wire [3:0] n3116;
  wire [3:0] n3118;
  wire [2:0] n3120;
  wire n3122;
  wire n3124;
  wire n3126;
  wire [2:0] n3128;
  wire [2:0] n3129;
  wire n3131;
  wire [3:0] n3132;
  wire [3:0] n3133;
  wire [2:0] n3134;
  wire n3136;
  wire n3138;
  wire n3139;
  wire n3141;
  wire n3143;
  wire n3145;
  wire n3147;
  wire [30:0] n3148;
  wire [1:0] n3150;
  wire [30:0] n3151;
  wire [1:0] n3152;
  wire n3155;
  wire n3157;
  wire n3158;
  wire n3160;
  wire n3161;
  reg n3163;
  reg [1:0] n3165;
  reg n3168;
  wire n3170;
  wire [1:0] n3172;
  wire [30:0] n3173;
  wire [1:0] n3174;
  wire n3176;
  wire n3178;
  wire n3179;
  wire n3181;
  wire n3182;
  reg n3185;
  reg [1:0] n3187;
  reg n3190;
  wire n3192;
  wire [1:0] n3193;
  reg [2:0] n3195;
  reg n3199;
  reg [2:0] n3201;
  reg n3203;
  reg [1:0] n3205;
  reg n3207;
  reg [3:0] n3210;
  reg n3214;
  reg n3218;
  reg [1:0] n3221;
  reg n3225;
  wire n3227;
  wire n3229;
  wire n3230;
  wire n3232;
  wire n3233;
  wire n3235;
  wire n3236;
  wire n3239;
  wire n3241;
  wire n3242;
  wire n3244;
  wire n3245;
  wire n3247;
  wire n3248;
  wire n3251;
  wire n3253;
  wire n3254;
  wire n3256;
  wire n3257;
  wire n3259;
  wire n3260;
  wire n3263;
  wire n3265;
  wire n3266;
  wire n3268;
  wire n3269;
  wire n3271;
  wire n3272;
  wire [30:0] n3273;
  wire n3275;
  wire n3277;
  wire [1:0] n3278;
  reg n3282;
  reg n3285;
  reg n3288;
  reg n3291;
  wire n3293;
  wire [30:0] n3295;
  wire n3297;
  wire [2:0] n3299;
  wire n3304;
  wire n3305;
  wire n3307;
  wire n3308;
  wire n3310;
  wire n3311;
  wire n3312;
  wire n3314;
  wire n3315;
  wire n3317;
  wire n3318;
  wire n3319;
  wire n3321;
  wire n3322;
  wire n3324;
  wire n3325;
  wire n3326;
  wire n3328;
  wire n3329;
  wire n3331;
  wire [7:0] n3332;
  reg n3334;
  wire n3337;
  wire n3339;
  wire [1:0] n3340;
  reg n3344;
  reg n3346;
  reg n3349;
  reg n3352;
  wire n3354;
  wire n3356;
  wire n3357;
  wire n3359;
  wire n3360;
  wire n3362;
  wire n3363;
  wire n3365;
  wire n3366;
  wire n3368;
  wire n3369;
  wire n3371;
  wire n3372;
  wire n3374;
  wire n3375;
  wire [30:0] n3376;
  wire n3378;
  wire n3380;
  wire [1:0] n3381;
  reg [2:0] n3383;
  reg n3386;
  reg n3389;
  reg n3392;
  wire n3394;
  wire [30:0] n3395;
  wire n3396;
  wire n3397;
  wire [2:0] n3400;
  wire n3402;
  wire n3404;
  wire [1:0] n3405;
  reg [2:0] n3407;
  reg [2:0] n3410;
  reg n3413;
  reg n3416;
  reg n3419;
  wire n3421;
  wire [30:0] n3422;
  wire n3423;
  wire [2:0] n3426;
  wire n3428;
  wire n3430;
  wire [1:0] n3431;
  reg [2:0] n3433;
  reg [2:0] n3436;
  reg n3439;
  reg n3442;
  reg n3445;
  wire n3447;
  wire [30:0] n3448;
  wire n3449;
  wire n3450;
  wire [2:0] n3453;
  wire n3455;
  wire n3457;
  wire [1:0] n3458;
  reg [2:0] n3460;
  reg [2:0] n3463;
  reg n3466;
  reg n3469;
  reg n3472;
  wire n3474;
  wire [30:0] n3475;
  wire n3476;
  wire [2:0] n3479;
  wire n3481;
  wire n3483;
  wire [1:0] n3484;
  reg [2:0] n3486;
  reg [2:0] n3489;
  reg n3492;
  reg n3495;
  reg n3498;
  wire n3500;
  wire n3502;
  wire [30:0] n3503;
  wire n3506;
  wire n3508;
  wire n3510;
  wire [2:0] n3511;
  reg [2:0] n3514;
  reg n3517;
  reg n3520;
  reg [2:0] n3522;
  reg [3:0] n3525;
  reg [3:0] n3527;
  reg n3530;
  reg n3533;
  reg n3537;
  reg n3540;
  wire n3542;
  wire [30:0] n3543;
  wire n3545;
  wire n3547;
  wire n3549;
  wire n3551;
  wire [3:0] n3552;
  reg [2:0] n3554;
  reg n3558;
  reg [3:0] n3562;
  reg [3:0] n3566;
  reg [2:0] n3570;
  reg n3573;
  reg n3576;
  reg n3579;
  reg n3583;
  wire n3585;
  wire [30:0] n3588;
  wire n3590;
  wire [2:0] n3592;
  wire n3597;
  wire n3598;
  wire n3600;
  wire n3601;
  wire n3603;
  wire n3604;
  wire n3605;
  wire n3607;
  wire n3608;
  wire n3610;
  wire n3611;
  wire n3612;
  wire n3614;
  wire n3615;
  wire n3617;
  wire n3618;
  wire n3619;
  wire n3621;
  wire n3622;
  wire n3624;
  wire [7:0] n3625;
  reg n3627;
  wire [2:0] n3630;
  wire [2:0] n3632;
  wire [3:0] n3635;
  wire [3:0] n3638;
  wire [2:0] n3641;
  wire n3643;
  wire n3645;
  wire n3647;
  wire [3:0] n3648;
  reg [2:0] n3650;
  reg [2:0] n3652;
  reg n3656;
  reg [3:0] n3659;
  reg [3:0] n3662;
  reg [2:0] n3665;
  reg n3668;
  reg n3671;
  reg n3674;
  reg n3678;
  wire n3680;
  wire n3682;
  wire n3683;
  wire n3685;
  wire n3686;
  wire n3688;
  wire n3689;
  wire n3691;
  wire n3692;
  wire n3694;
  wire n3695;
  wire n3697;
  wire n3698;
  wire n3700;
  wire n3701;
  wire [30:0] n3702;
  wire n3704;
  wire n3706;
  wire n3708;
  wire [2:0] n3709;
  reg [3:0] n3713;
  reg [2:0] n3717;
  reg n3720;
  reg n3723;
  wire n3725;
  wire [30:0] n3727;
  wire [2:0] n3729;
  wire n3734;
  wire n3735;
  wire n3737;
  wire n3738;
  wire n3740;
  wire n3741;
  wire n3742;
  wire n3744;
  wire n3745;
  wire n3747;
  wire n3748;
  wire n3749;
  wire n3751;
  wire n3752;
  wire n3754;
  wire n3755;
  wire n3756;
  wire n3758;
  wire n3759;
  wire n3761;
  wire [7:0] n3762;
  reg n3764;
  wire [2:0] n3767;
  wire [2:0] n3770;
  wire n3772;
  wire n3774;
  wire n3776;
  wire [2:0] n3777;
  reg [2:0] n3779;
  reg [2:0] n3782;
  reg [3:0] n3786;
  reg [2:0] n3789;
  reg n3792;
  reg n3795;
  wire n3797;
  wire n3799;
  wire n3800;
  wire n3802;
  wire n3803;
  wire n3805;
  wire n3806;
  wire n3808;
  wire n3809;
  wire n3811;
  wire n3812;
  wire n3814;
  wire n3815;
  wire n3817;
  wire n3818;
  wire [30:0] n3819;
  wire n3821;
  wire n3823;
  wire n3825;
  wire [2:0] n3826;
  reg [2:0] n3828;
  reg [3:0] n3832;
  reg [3:0] n3836;
  reg [2:0] n3840;
  reg n3843;
  reg n3847;
  wire n3849;
  wire n3851;
  wire n3852;
  wire n3854;
  wire n3855;
  wire n3857;
  wire n3858;
  wire n3860;
  wire n3861;
  wire n3863;
  wire n3864;
  wire n3866;
  wire n3867;
  wire n3869;
  wire n3870;
  wire [30:0] n3871;
  wire n3873;
  wire n3875;
  wire [1:0] n3876;
  reg n3879;
  reg n3882;
  reg [2:0] n3885;
  reg n3888;
  wire n3890;
  wire [30:0] n3891;
  wire n3893;
  wire n3895;
  wire [1:0] n3896;
  reg n3899;
  reg [3:0] n3902;
  reg [2:0] n3905;
  reg n3908;
  reg n3911;
  wire n3913;
  wire n3915;
  wire n3917;
  wire n3919;
  wire n3921;
  wire n3922;
  wire [58:0] n3923;
  reg [2:0] n3956;
  reg [2:0] n3961;
  reg [1:0] n3967;
  reg n3970;
  reg n3973;
  wire [1:0] n3974;
  wire [1:0] n3975;
  wire [1:0] n3976;
  wire [1:0] n3977;
  wire [1:0] n3978;
  wire [1:0] n3979;
  wire [1:0] n3980;
  wire [1:0] n3981;
  wire [1:0] n3982;
  reg [1:0] n3985;
  wire [1:0] n3986;
  wire [1:0] n3987;
  wire [1:0] n3988;
  wire [1:0] n3989;
  wire [1:0] n3990;
  wire [1:0] n3991;
  wire [1:0] n3992;
  wire [1:0] n3993;
  wire [1:0] n3994;
  reg [1:0] n3997;
  reg n4006;
  reg n4009;
  wire [2:0] n4010;
  reg [2:0] n4013;
  wire n4014;
  reg n4017;
  wire n4018;
  wire n4019;
  wire n4020;
  wire n4021;
  wire n4022;
  wire n4023;
  wire n4024;
  wire n4025;
  wire n4026;
  wire n4027;
  wire n4028;
  wire n4029;
  wire n4031;
  wire n4033;
  wire n4034;
  wire n4035;
  wire n4036;
  wire n4037;
  wire n4038;
  wire n4039;
  reg n4042;
  wire [1:0] n4043;
  wire [1:0] n4044;
  wire [1:0] n4045;
  wire [1:0] n4046;
  wire [1:0] n4047;
  wire [1:0] n4048;
  wire [1:0] n4049;
  wire [1:0] n4050;
  wire [1:0] n4051;
  wire [1:0] n4052;
  wire [1:0] n4053;
  wire [1:0] n4054;
  wire [1:0] n4056;
  wire [1:0] n4058;
  wire [1:0] n4059;
  wire [1:0] n4060;
  wire [1:0] n4061;
  wire [1:0] n4062;
  wire [1:0] n4063;
  wire [1:0] n4064;
  reg [1:0] n4067;
  wire n4068;
  wire n4069;
  wire n4070;
  wire n4071;
  wire n4072;
  wire n4073;
  wire n4075;
  wire n4077;
  wire n4078;
  wire n4079;
  wire n4080;
  wire n4081;
  wire n4082;
  wire n4083;
  reg n4086;
  reg [3:0] n4092;
  reg n4100;
  reg n4105;
  reg n4108;
  reg [2:0] n4111;
  reg n4114;
  reg n4117;
  reg n4120;
  reg n4124;
  reg n4127;
  reg n4130;
  reg n4133;
  reg n4136;
  reg n4140;
  reg n4144;
  reg n4148;
  reg n4152;
  reg n4156;
  reg n4159;
  reg n4163;
  reg n4167;
  reg n4171;
  reg [1:0] n4174;
  reg n4178;
  reg n4182;
  reg n4186;
  reg n4189;
  reg n4192;
  wire n4194;
  wire [2:0] n4195;
  wire [2:0] n4196;
  wire n4198;
  wire n4200;
  wire n4203;
  wire [3:0] n4205;
  wire n4208;
  wire [30:0] n4209;
  wire n4211;
  wire n4213;
  wire n4214;
  wire n4216;
  wire n4218;
  wire [2:0] n4219;
  reg [2:0] n4221;
  reg n4224;
  reg [3:0] n4226;
  reg n4229;
  reg [2:0] n4233;
  reg n4236;
  wire [2:0] n4239;
  wire [2:0] n4240;
  wire n4241;
  wire [3:0] n4242;
  wire n4243;
  wire [2:0] n4245;
  wire n4247;
  wire n4250;
  wire n4252;
  wire n4254;
  wire n4255;
  wire n4257;
  wire n4258;
  wire n4260;
  wire n4261;
  wire n4263;
  wire n4264;
  wire n4266;
  wire n4267;
  wire n4269;
  wire n4270;
  wire n4272;
  wire n4273;
  wire n4275;
  wire n4276;
  wire n4278;
  wire n4279;
  wire n4281;
  wire n4282;
  wire n4284;
  wire n4285;
  wire n4287;
  wire n4288;
  wire n4290;
  wire n4291;
  wire n4293;
  wire n4294;
  wire n4296;
  wire n4297;
  wire n4299;
  wire n4300;
  wire n4302;
  wire n4303;
  wire n4305;
  wire n4306;
  wire n4308;
  wire n4309;
  wire n4311;
  wire n4312;
  wire n4314;
  wire n4315;
  wire n4317;
  wire n4318;
  wire n4320;
  wire n4321;
  wire n4323;
  wire n4324;
  wire n4326;
  wire n4327;
  wire n4329;
  wire n4330;
  wire n4332;
  wire n4333;
  wire n4335;
  wire n4336;
  wire n4338;
  wire n4339;
  wire n4341;
  wire n4342;
  wire n4344;
  wire n4345;
  wire n4347;
  wire n4348;
  wire n4350;
  wire n4351;
  wire n4353;
  wire n4354;
  wire n4356;
  wire n4357;
  wire n4359;
  wire n4360;
  wire n4362;
  wire n4363;
  wire n4365;
  wire n4366;
  wire n4368;
  wire n4369;
  wire n4371;
  wire n4372;
  wire n4374;
  wire n4375;
  wire n4377;
  wire n4378;
  wire n4380;
  wire n4381;
  wire n4383;
  wire n4384;
  wire n4386;
  wire n4387;
  wire n4389;
  wire n4390;
  wire n4392;
  wire n4393;
  wire n4395;
  wire n4396;
  wire n4398;
  wire n4399;
  wire n4401;
  wire n4402;
  wire n4404;
  wire n4405;
  wire n4407;
  wire n4408;
  wire n4410;
  wire n4411;
  wire n4413;
  wire n4414;
  wire n4416;
  wire n4417;
  wire [30:0] n4418;
  wire n4420;
  wire n4422;
  wire n4423;
  wire n4425;
  wire n4427;
  wire [2:0] n4428;
  reg [2:0] n4430;
  reg n4433;
  reg [3:0] n4435;
  reg n4438;
  reg [2:0] n4442;
  reg n4445;
  wire n4447;
  wire n4449;
  wire n4450;
  wire n4452;
  wire n4453;
  wire n4455;
  wire n4456;
  wire n4458;
  wire n4459;
  wire n4461;
  wire n4462;
  wire n4464;
  wire n4465;
  wire n4467;
  wire n4468;
  wire n4470;
  wire n4472;
  wire [2:0] n4473;
  wire [2:0] n4474;
  wire [3:0] n4476;
  wire [30:0] n4477;
  wire n4479;
  wire n4481;
  wire n4482;
  wire n4484;
  wire [1:0] n4485;
  reg [2:0] n4487;
  reg [3:0] n4489;
  reg [2:0] n4492;
  wire [2:0] n4495;
  wire [2:0] n4496;
  wire n4497;
  wire [3:0] n4498;
  wire [2:0] n4500;
  wire n4503;
  wire n4505;
  wire n4507;
  wire n4508;
  wire n4510;
  wire n4511;
  wire n4513;
  wire n4514;
  wire n4516;
  wire n4517;
  wire n4519;
  wire n4520;
  wire n4522;
  wire n4523;
  wire n4525;
  wire n4526;
  wire n4528;
  wire n4529;
  wire n4531;
  wire n4532;
  wire n4534;
  wire n4535;
  wire n4537;
  wire n4538;
  wire n4540;
  wire n4541;
  wire n4543;
  wire n4544;
  wire n4546;
  wire n4547;
  wire n4549;
  wire n4550;
  wire n4552;
  wire n4553;
  wire n4555;
  wire n4556;
  wire n4558;
  wire n4559;
  wire n4561;
  wire n4562;
  wire n4564;
  wire n4565;
  wire n4567;
  wire n4568;
  wire n4570;
  wire n4571;
  wire n4573;
  wire n4574;
  wire n4576;
  wire n4577;
  wire n4579;
  wire n4580;
  wire n4582;
  wire n4583;
  wire n4585;
  wire n4586;
  wire n4588;
  wire n4589;
  wire n4591;
  wire n4592;
  wire n4594;
  wire n4595;
  wire n4597;
  wire n4598;
  wire n4600;
  wire n4601;
  wire n4603;
  wire n4604;
  wire n4606;
  wire n4607;
  wire n4609;
  wire n4610;
  wire n4612;
  wire n4613;
  wire n4615;
  wire n4616;
  wire n4618;
  wire n4619;
  wire n4621;
  wire n4622;
  wire n4624;
  wire n4625;
  wire n4627;
  wire n4628;
  wire n4630;
  wire n4631;
  wire n4633;
  wire n4634;
  wire n4636;
  wire n4637;
  wire n4639;
  wire n4640;
  wire n4642;
  wire n4643;
  wire n4645;
  wire n4646;
  wire n4648;
  wire n4649;
  wire n4651;
  wire n4652;
  wire n4654;
  wire n4655;
  wire n4657;
  wire n4658;
  wire n4660;
  wire n4661;
  wire n4663;
  wire n4664;
  wire n4666;
  wire n4667;
  wire n4669;
  wire n4670;
  wire [30:0] n4671;
  wire n4673;
  wire n4675;
  wire n4676;
  wire n4678;
  wire [1:0] n4679;
  reg [2:0] n4681;
  reg [3:0] n4683;
  reg [2:0] n4686;
  wire n4688;
  wire n4690;
  wire n4691;
  wire n4693;
  wire n4694;
  wire n4696;
  wire n4697;
  wire n4699;
  wire n4700;
  wire n4702;
  wire n4703;
  wire n4705;
  wire n4706;
  wire n4708;
  wire n4709;
  wire n4711;
  wire n4713;
  wire n4716;
  wire [3:0] n4718;
  wire n4721;
  wire [30:0] n4722;
  wire n4724;
  wire n4726;
  wire n4727;
  wire n4729;
  wire n4731;
  wire [2:0] n4732;
  reg [2:0] n4734;
  reg n4737;
  reg [3:0] n4739;
  reg n4742;
  reg [2:0] n4746;
  reg n4749;
  wire [2:0] n4752;
  wire [2:0] n4753;
  wire n4754;
  wire [3:0] n4755;
  wire n4756;
  wire [2:0] n4758;
  wire n4760;
  wire n4763;
  wire n4765;
  wire n4767;
  wire n4768;
  wire n4770;
  wire n4771;
  wire n4773;
  wire n4774;
  wire n4776;
  wire n4777;
  wire n4779;
  wire n4780;
  wire n4782;
  wire n4783;
  wire n4785;
  wire n4786;
  wire n4788;
  wire n4789;
  wire n4791;
  wire n4792;
  wire n4794;
  wire n4795;
  wire n4797;
  wire n4798;
  wire n4800;
  wire n4801;
  wire n4803;
  wire n4804;
  wire n4806;
  wire n4807;
  wire n4809;
  wire n4810;
  wire n4812;
  wire n4813;
  wire n4815;
  wire n4816;
  wire n4818;
  wire n4819;
  wire n4821;
  wire n4822;
  wire n4824;
  wire n4825;
  wire n4827;
  wire n4828;
  wire n4830;
  wire n4831;
  wire n4833;
  wire n4834;
  wire n4836;
  wire n4837;
  wire n4839;
  wire n4840;
  wire n4842;
  wire n4843;
  wire n4845;
  wire n4846;
  wire n4848;
  wire n4849;
  wire n4851;
  wire n4852;
  wire n4854;
  wire n4855;
  wire n4857;
  wire n4858;
  wire n4860;
  wire n4861;
  wire n4863;
  wire n4864;
  wire n4866;
  wire n4867;
  wire n4869;
  wire n4870;
  wire n4872;
  wire n4873;
  wire n4875;
  wire n4876;
  wire n4878;
  wire n4879;
  wire n4881;
  wire n4882;
  wire n4884;
  wire n4885;
  wire n4887;
  wire n4888;
  wire n4890;
  wire n4891;
  wire n4893;
  wire n4894;
  wire n4896;
  wire n4897;
  wire n4899;
  wire n4900;
  wire n4902;
  wire n4903;
  wire n4905;
  wire n4906;
  wire n4908;
  wire n4909;
  wire n4911;
  wire n4912;
  wire n4914;
  wire n4915;
  wire n4917;
  wire n4918;
  wire n4920;
  wire n4921;
  wire n4923;
  wire n4924;
  wire n4926;
  wire n4927;
  wire n4929;
  wire n4930;
  wire [30:0] n4931;
  wire n4933;
  wire n4935;
  wire n4936;
  wire n4938;
  wire n4940;
  wire [2:0] n4941;
  reg [2:0] n4943;
  reg n4946;
  reg [3:0] n4948;
  reg n4951;
  reg [2:0] n4955;
  reg n4958;
  wire n4960;
  wire n4962;
  wire n4963;
  wire n4965;
  wire n4966;
  wire n4968;
  wire n4969;
  wire n4971;
  wire n4972;
  wire n4974;
  wire n4975;
  wire n4977;
  wire n4978;
  wire n4980;
  wire n4981;
  wire n4983;
  wire n4985;
  wire n4988;
  wire [3:0] n4990;
  wire n4993;
  wire [30:0] n4994;
  wire n4996;
  wire n4998;
  wire n4999;
  wire n5001;
  wire n5003;
  wire [2:0] n5004;
  reg [2:0] n5006;
  reg n5009;
  reg [3:0] n5011;
  reg n5014;
  reg [2:0] n5018;
  reg n5021;
  wire [2:0] n5024;
  wire [2:0] n5025;
  wire n5026;
  wire [3:0] n5027;
  wire n5028;
  wire [2:0] n5030;
  wire n5032;
  wire n5035;
  wire n5037;
  wire n5039;
  wire n5040;
  wire n5042;
  wire n5043;
  wire n5045;
  wire n5046;
  wire n5048;
  wire n5049;
  wire n5051;
  wire n5052;
  wire n5054;
  wire n5055;
  wire n5057;
  wire n5058;
  wire n5060;
  wire n5061;
  wire n5063;
  wire n5064;
  wire n5066;
  wire n5067;
  wire n5069;
  wire n5070;
  wire n5072;
  wire n5073;
  wire n5075;
  wire n5076;
  wire n5078;
  wire n5079;
  wire n5081;
  wire n5082;
  wire n5084;
  wire n5085;
  wire n5087;
  wire n5088;
  wire n5090;
  wire n5091;
  wire n5093;
  wire n5094;
  wire n5096;
  wire n5097;
  wire n5099;
  wire n5100;
  wire n5102;
  wire n5103;
  wire n5105;
  wire n5106;
  wire n5108;
  wire n5109;
  wire n5111;
  wire n5112;
  wire n5114;
  wire n5115;
  wire n5117;
  wire n5118;
  wire n5120;
  wire n5121;
  wire n5123;
  wire n5124;
  wire n5126;
  wire n5127;
  wire n5129;
  wire n5130;
  wire n5132;
  wire n5133;
  wire n5135;
  wire n5136;
  wire n5138;
  wire n5139;
  wire n5141;
  wire n5142;
  wire n5144;
  wire n5145;
  wire n5147;
  wire n5148;
  wire n5150;
  wire n5151;
  wire n5153;
  wire n5154;
  wire n5156;
  wire n5157;
  wire n5159;
  wire n5160;
  wire n5162;
  wire n5163;
  wire n5165;
  wire n5166;
  wire n5168;
  wire n5169;
  wire n5171;
  wire n5172;
  wire n5174;
  wire n5175;
  wire n5177;
  wire n5178;
  wire n5180;
  wire n5181;
  wire n5183;
  wire n5184;
  wire n5186;
  wire n5187;
  wire n5189;
  wire n5190;
  wire n5192;
  wire n5193;
  wire n5195;
  wire n5196;
  wire n5198;
  wire n5199;
  wire n5201;
  wire n5202;
  wire [30:0] n5203;
  wire n5205;
  wire n5207;
  wire n5208;
  wire n5210;
  wire n5212;
  wire [2:0] n5213;
  reg [2:0] n5215;
  reg n5218;
  reg [3:0] n5220;
  reg n5223;
  reg [2:0] n5227;
  reg n5230;
  wire n5232;
  wire n5234;
  wire n5235;
  wire n5237;
  wire n5238;
  wire n5240;
  wire n5241;
  wire n5243;
  wire n5244;
  wire n5246;
  wire n5247;
  wire n5249;
  wire n5250;
  wire n5252;
  wire n5253;
  wire [7:0] n5254;
  reg [2:0] n5260;
  reg [2:0] n5262;
  reg n5265;
  reg [2:0] n5267;
  reg [3:0] n5269;
  reg n5272;
  reg [2:0] n5274;
  reg n5277;
  reg n5280;
  wire n5282;
  wire n5284;
  wire n5286;
  wire n5287;
  wire n5289;
  wire n5290;
  wire n5292;
  wire n5293;
  wire n5295;
  wire n5296;
  wire n5298;
  wire n5299;
  wire n5301;
  wire n5302;
  wire n5304;
  wire n5305;
  wire n5307;
  wire n5308;
  wire n5310;
  wire n5311;
  wire n5313;
  wire n5314;
  wire n5316;
  wire n5317;
  wire n5319;
  wire n5320;
  wire n5322;
  wire n5323;
  wire n5325;
  wire n5326;
  wire n5328;
  wire n5329;
  wire n5331;
  wire n5332;
  wire n5334;
  wire n5335;
  wire n5337;
  wire n5338;
  wire n5340;
  wire n5341;
  wire n5343;
  wire n5344;
  wire n5346;
  wire n5347;
  wire n5349;
  wire n5350;
  wire n5352;
  wire n5353;
  wire n5355;
  wire n5356;
  wire n5358;
  wire n5359;
  wire n5361;
  wire n5362;
  wire n5364;
  wire n5365;
  wire n5367;
  wire n5368;
  wire n5370;
  wire n5371;
  wire n5373;
  wire n5374;
  wire n5376;
  wire n5377;
  wire n5379;
  wire n5380;
  wire n5382;
  wire n5383;
  wire n5385;
  wire n5386;
  wire n5388;
  wire n5389;
  wire n5391;
  wire n5392;
  wire n5394;
  wire n5395;
  wire n5397;
  wire n5398;
  wire n5400;
  wire n5401;
  wire n5403;
  wire n5404;
  wire n5406;
  wire n5407;
  wire n5409;
  wire n5410;
  wire n5412;
  wire n5413;
  wire n5415;
  wire n5416;
  wire n5418;
  wire n5419;
  wire n5421;
  wire n5422;
  wire n5424;
  wire n5425;
  wire n5427;
  wire n5428;
  wire n5430;
  wire n5431;
  wire n5433;
  wire n5434;
  wire n5436;
  wire n5437;
  wire n5439;
  wire n5440;
  wire n5442;
  wire n5443;
  wire n5445;
  wire n5446;
  wire n5448;
  wire n5449;
  wire n5451;
  wire n5452;
  wire n5454;
  wire n5455;
  wire n5457;
  wire n5458;
  wire n5460;
  wire n5461;
  wire n5463;
  wire n5464;
  wire n5466;
  wire n5467;
  wire n5469;
  wire n5470;
  wire n5472;
  wire n5473;
  wire n5475;
  wire n5476;
  wire n5478;
  wire n5479;
  wire n5481;
  wire n5482;
  wire n5484;
  wire n5485;
  wire n5487;
  wire n5488;
  wire n5490;
  wire n5491;
  wire n5493;
  wire n5494;
  wire n5496;
  wire n5497;
  wire n5499;
  wire n5500;
  wire n5502;
  wire n5503;
  wire n5505;
  wire n5506;
  wire n5508;
  wire n5509;
  wire n5511;
  wire n5512;
  wire n5514;
  wire n5515;
  wire n5517;
  wire n5518;
  wire n5520;
  wire n5521;
  wire n5523;
  wire n5524;
  wire n5526;
  wire n5527;
  wire n5529;
  wire n5530;
  wire n5532;
  wire n5533;
  wire n5535;
  wire n5536;
  wire n5538;
  wire n5539;
  wire n5541;
  wire n5542;
  wire n5544;
  wire n5545;
  wire n5547;
  wire n5548;
  wire n5550;
  wire n5551;
  wire n5553;
  wire n5554;
  wire n5556;
  wire n5557;
  wire n5559;
  wire n5560;
  wire n5562;
  wire n5563;
  wire n5565;
  wire n5566;
  wire n5568;
  wire n5569;
  wire n5571;
  wire n5572;
  wire n5574;
  wire n5575;
  wire n5577;
  wire n5578;
  wire n5580;
  wire n5581;
  wire n5583;
  wire n5584;
  wire n5586;
  wire n5587;
  wire n5589;
  wire n5590;
  wire n5592;
  wire n5593;
  wire n5595;
  wire n5596;
  wire n5598;
  wire n5599;
  wire n5601;
  wire n5602;
  wire n5604;
  wire n5605;
  wire n5607;
  wire n5608;
  wire n5610;
  wire n5611;
  wire n5613;
  wire n5614;
  wire n5616;
  wire n5617;
  wire n5619;
  wire n5620;
  wire n5622;
  wire n5623;
  wire n5625;
  wire n5626;
  wire n5628;
  wire n5629;
  wire n5631;
  wire n5632;
  wire n5634;
  wire n5635;
  wire n5637;
  wire n5638;
  wire n5640;
  wire n5641;
  wire n5643;
  wire n5644;
  wire n5646;
  wire n5647;
  wire n5649;
  wire n5650;
  wire n5652;
  wire n5653;
  wire n5655;
  wire n5656;
  wire n5658;
  wire n5659;
  wire n5661;
  wire n5662;
  wire n5664;
  wire n5665;
  wire n5667;
  wire n5668;
  wire n5670;
  wire n5671;
  wire n5673;
  wire n5674;
  wire n5676;
  wire n5677;
  wire n5679;
  wire n5680;
  wire n5682;
  wire n5683;
  wire n5685;
  wire n5686;
  wire n5688;
  wire n5689;
  wire n5691;
  wire n5692;
  wire n5694;
  wire n5695;
  wire n5697;
  wire n5698;
  wire n5700;
  wire n5701;
  wire n5703;
  wire n5704;
  wire n5706;
  wire n5707;
  wire n5709;
  wire n5710;
  wire n5712;
  wire n5713;
  wire n5715;
  wire n5716;
  wire n5718;
  wire n5719;
  wire n5721;
  wire n5722;
  wire n5724;
  wire n5725;
  wire n5727;
  wire n5728;
  wire n5730;
  wire n5731;
  wire n5733;
  wire n5734;
  wire n5736;
  wire n5737;
  wire n5739;
  wire n5740;
  wire n5742;
  wire n5743;
  wire n5745;
  wire n5746;
  wire n5748;
  wire n5749;
  wire n5751;
  wire n5752;
  wire n5754;
  wire n5755;
  wire n5757;
  wire n5758;
  wire n5760;
  wire n5761;
  wire n5763;
  wire n5764;
  wire n5766;
  wire n5767;
  wire n5769;
  wire n5770;
  wire n5772;
  wire n5773;
  wire n5775;
  wire n5776;
  wire n5778;
  wire n5779;
  wire n5781;
  wire n5782;
  wire n5784;
  wire n5785;
  wire n5787;
  wire n5788;
  wire n5790;
  wire n5791;
  wire n5793;
  wire n5795;
  wire n5796;
  wire n5798;
  wire n5800;
  wire n5802;
  wire n5804;
  wire [30:0] n5805;
  wire n5807;
  wire n5809;
  wire [1:0] n5810;
  wire n5812;
  wire [1:0] n5813;
  wire [2:0] n5815;
  wire [2:0] n5817;
  wire n5820;
  wire n5822;
  wire [1:0] n5823;
  wire n5825;
  wire [1:0] n5826;
  wire [2:0] n5828;
  wire [2:0] n5830;
  wire n5833;
  wire n5835;
  wire [3:0] n5836;
  reg n5840;
  reg n5843;
  reg n5847;
  reg [2:0] n5849;
  reg n5851;
  reg [2:0] n5855;
  reg n5858;
  reg n5861;
  wire n5863;
  wire n5865;
  wire n5866;
  wire n5868;
  wire n5869;
  wire n5871;
  wire n5872;
  wire [30:0] n5873;
  wire n5875;
  wire [1:0] n5876;
  wire n5878;
  wire [1:0] n5879;
  wire [3:0] n5882;
  wire [3:0] n5884;
  wire n5886;
  wire [1:0] n5887;
  wire n5889;
  wire [1:0] n5890;
  wire [3:0] n5893;
  wire [3:0] n5895;
  wire n5897;
  wire n5899;
  wire [3:0] n5900;
  reg n5904;
  reg n5907;
  reg [3:0] n5909;
  reg [2:0] n5913;
  reg n5916;
  reg n5919;
  reg n5923;
  wire n5925;
  wire n5927;
  wire n5928;
  wire n5930;
  wire n5931;
  wire n5933;
  wire n5934;
  wire [30:0] n5935;
  wire n5937;
  wire n5939;
  wire n5940;
  wire [3:0] n5943;
  wire n5945;
  wire n5946;
  wire n5947;
  wire [3:0] n5950;
  wire n5952;
  wire n5954;
  wire [3:0] n5955;
  reg [2:0] n5958;
  reg [3:0] n5961;
  reg [2:0] n5963;
  reg [3:0] n5966;
  reg [3:0] n5968;
  reg [2:0] n5972;
  reg n5975;
  reg n5978;
  reg n5981;
  wire n5983;
  wire n5985;
  wire n5986;
  wire n5988;
  wire n5989;
  wire n5991;
  wire n5992;
  wire [30:0] n5993;
  wire n5995;
  wire n5997;
  wire n5998;
  wire [3:0] n6001;
  wire n6003;
  wire n6005;
  wire n6007;
  wire [3:0] n6008;
  reg [2:0] n6011;
  reg [3:0] n6014;
  reg [2:0] n6016;
  reg [3:0] n6019;
  reg [3:0] n6021;
  reg n6024;
  reg n6027;
  reg [2:0] n6030;
  reg n6033;
  reg n6037;
  wire n6039;
  wire n6041;
  wire n6042;
  wire n6044;
  wire n6045;
  wire n6047;
  wire n6048;
  wire n6050;
  wire n6052;
  wire n6053;
  wire n6055;
  wire n6056;
  wire n6058;
  wire n6059;
  wire n6061;
  wire n6062;
  wire n6064;
  wire n6065;
  wire n6067;
  wire n6068;
  wire n6070;
  wire n6071;
  wire n6073;
  wire n6075;
  wire n6076;
  wire n6078;
  wire n6079;
  wire n6081;
  wire n6082;
  wire n6084;
  wire n6086;
  wire n6087;
  wire n6089;
  wire n6091;
  wire n6092;
  wire [30:0] n6093;
  wire [1:0] n6095;
  wire [30:0] n6096;
  wire [1:0] n6097;
  wire n6100;
  wire n6102;
  wire n6103;
  wire n6105;
  wire n6106;
  reg n6108;
  reg [1:0] n6110;
  reg n6113;
  wire n6115;
  wire [1:0] n6117;
  wire [30:0] n6118;
  wire [1:0] n6119;
  wire n6122;
  wire n6124;
  wire n6125;
  wire n6127;
  wire n6128;
  reg n6130;
  reg [1:0] n6132;
  reg n6135;
  wire n6137;
  wire [1:0] n6138;
  reg [2:0] n6140;
  reg n6144;
  reg [2:0] n6146;
  reg n6148;
  reg [1:0] n6150;
  reg n6152;
  reg [3:0] n6155;
  reg n6159;
  reg [1:0] n6162;
  reg n6166;
  wire n6168;
  wire n6170;
  wire n6171;
  wire n6173;
  wire n6174;
  wire n6176;
  wire n6177;
  wire [30:0] n6178;
  wire [1:0] n6180;
  wire [30:0] n6181;
  wire [1:0] n6182;
  wire n6185;
  wire n6187;
  wire n6188;
  wire n6190;
  wire n6191;
  reg n6193;
  reg [1:0] n6195;
  reg n6198;
  wire n6200;
  wire [1:0] n6202;
  wire [30:0] n6203;
  wire [1:0] n6204;
  wire n6206;
  wire n6208;
  wire n6209;
  wire n6211;
  wire n6212;
  reg n6215;
  reg [1:0] n6217;
  reg n6220;
  wire n6222;
  wire [1:0] n6223;
  reg [2:0] n6225;
  reg n6229;
  reg [2:0] n6231;
  reg n6233;
  reg [1:0] n6235;
  reg n6237;
  reg [3:0] n6240;
  reg n6244;
  reg [1:0] n6247;
  reg n6251;
  wire n6253;
  wire n6255;
  wire n6256;
  wire n6258;
  wire n6259;
  wire n6261;
  wire n6262;
  wire [30:0] n6263;
  wire n6265;
  wire n6269;
  wire n6271;
  wire n6273;
  wire [3:0] n6274;
  reg [2:0] n6276;
  reg n6279;
  reg [2:0] n6281;
  reg [2:0] n6283;
  reg [3:0] n6285;
  reg n6288;
  reg [2:0] n6292;
  reg n6295;
  reg n6298;
  reg n6301;
  wire n6303;
  wire [30:0] n6304;
  wire n6306;
  wire n6310;
  wire n6312;
  wire n6314;
  wire [3:0] n6315;
  reg [2:0] n6317;
  reg n6320;
  reg [2:0] n6322;
  reg [2:0] n6324;
  reg [3:0] n6326;
  reg n6329;
  reg [2:0] n6333;
  reg n6336;
  reg n6339;
  reg n6342;
  wire n6344;
  wire [30:0] n6345;
  wire n6347;
  wire n6349;
  wire n6351;
  wire [2:0] n6352;
  reg [3:0] n6356;
  reg [2:0] n6360;
  reg n6363;
  reg n6366;
  reg n6369;
  reg n6372;
  wire n6374;
  wire n6376;
  wire n6377;
  wire n6379;
  wire n6380;
  wire n6382;
  wire n6383;
  wire n6385;
  wire n6386;
  wire n6388;
  wire n6389;
  wire n6391;
  wire n6392;
  wire n6394;
  wire n6395;
  wire [30:0] n6396;
  wire n6398;
  wire [2:0] n6399;
  wire n6401;
  wire [2:0] n6402;
  wire n6405;
  wire [2:0] n6407;
  wire n6409;
  wire [1:0] n6410;
  reg n6412;
  reg [2:0] n6414;
  reg [2:0] n6417;
  reg n6420;
  reg n6423;
  reg [1:0] n6426;
  wire n6428;
  wire n6430;
  wire n6431;
  wire n6433;
  wire n6434;
  wire n6436;
  wire n6437;
  wire n6439;
  wire n6440;
  wire n6442;
  wire n6443;
  wire n6445;
  wire n6446;
  wire n6448;
  wire n6449;
  wire [30:0] n6450;
  wire [2:0] n6451;
  wire [2:0] n6452;
  wire n6454;
  wire n6457;
  wire n6459;
  wire n6461;
  wire [1:0] n6462;
  reg [2:0] n6464;
  reg n6466;
  reg [2:0] n6469;
  reg n6472;
  reg [1:0] n6475;
  reg n6478;
  wire n6480;
  wire n6482;
  wire n6483;
  wire n6485;
  wire n6486;
  wire n6488;
  wire n6489;
  wire n6491;
  wire n6492;
  wire n6494;
  wire n6495;
  wire n6497;
  wire n6498;
  wire n6500;
  wire n6501;
  wire [30:0] n6502;
  wire n6503;
  wire n6505;
  wire n6507;
  wire n6508;
  wire n6509;
  wire [3:0] n6512;
  wire n6514;
  wire n6516;
  wire [3:0] n6517;
  reg [2:0] n6520;
  wire [2:0] n6521;
  reg [2:0] n6523;
  wire n6524;
  reg n6526;
  reg n6529;
  reg [3:0] n6532;
  reg [3:0] n6536;
  reg [3:0] n6538;
  reg n6541;
  reg [2:0] n6545;
  reg n6548;
  reg n6551;
  reg [1:0] n6554;
  reg n6557;
  reg n6560;
  wire n6562;
  wire n6564;
  wire n6565;
  wire n6567;
  wire n6568;
  wire n6570;
  wire n6571;
  wire [30:0] n6572;
  wire n6574;
  wire n6575;
  wire n6577;
  wire n6578;
  wire n6579;
  wire [3:0] n6582;
  wire n6584;
  wire n6586;
  wire [3:0] n6587;
  reg [2:0] n6590;
  wire [2:0] n6591;
  reg [2:0] n6593;
  wire n6594;
  reg n6596;
  reg n6599;
  reg [3:0] n6602;
  reg [3:0] n6606;
  reg [3:0] n6608;
  reg n6611;
  reg [2:0] n6615;
  reg n6618;
  reg n6621;
  reg [1:0] n6624;
  reg n6627;
  reg n6630;
  wire n6632;
  wire n6634;
  wire n6635;
  wire n6637;
  wire n6638;
  wire n6640;
  wire n6641;
  wire n6643;
  wire n6645;
  wire n6646;
  wire n6648;
  wire n6649;
  wire n6651;
  wire n6652;
  wire n6654;
  wire n6656;
  wire n6657;
  wire [24:0] n6658;
  reg [2:0] n6674;
  reg [2:0] n6680;
  reg n6683;
  reg n6686;
  wire [2:0] n6687;
  wire [2:0] n6688;
  wire [2:0] n6689;
  reg [2:0] n6692;
  wire n6693;
  wire n6694;
  wire n6695;
  reg n6698;
  reg n6701;
  reg n6705;
  wire [2:0] n6707;
  wire [2:0] n6708;
  reg [2:0] n6711;
  wire n6713;
  wire n6714;
  reg n6717;
  wire n6718;
  wire n6719;
  wire n6720;
  wire n6722;
  wire n6723;
  wire n6724;
  wire n6725;
  wire n6726;
  reg n6729;
  wire [1:0] n6730;
  wire [1:0] n6731;
  wire [1:0] n6732;
  wire [1:0] n6734;
  wire [1:0] n6735;
  wire [1:0] n6736;
  wire [1:0] n6737;
  wire [1:0] n6738;
  reg [1:0] n6741;
  wire n6742;
  wire n6743;
  wire n6744;
  wire n6746;
  wire n6747;
  reg n6750;
  reg [3:0] n6753;
  reg n6757;
  reg n6760;
  reg [2:0] n6763;
  reg n6766;
  reg n6769;
  reg n6772;
  reg n6775;
  reg [2:0] n6782;
  reg n6785;
  reg n6788;
  reg n6791;
  reg n6794;
  reg n6797;
  reg n6800;
  reg n6803;
  reg [1:0] n6806;
  reg [1:0] n6812;
  reg n6815;
  reg n6818;
  wire [1:0] n6819;
  reg [2:0] n6820;
  reg [2:0] n6822;
  reg [1:0] n6824;
  reg n6827;
  reg n6830;
  wire [1:0] n6832;
  reg [1:0] n6834;
  wire n6835;
  wire n6836;
  reg n6838;
  wire n6839;
  reg n6841;
  reg n6845;
  reg n6848;
  reg [2:0] n6850;
  reg n6852;
  wire n6855;
  reg n6856;
  wire [1:0] n6857;
  reg [1:0] n6858;
  reg n6860;
  reg [3:0] n6864;
  reg n6865;
  reg n6868;
  reg n6871;
  reg [2:0] n6873;
  reg n6876;
  reg n6879;
  reg n6882;
  reg n6885;
  reg n6888;
  reg n6891;
  reg n6894;
  reg n6897;
  reg n6900;
  reg [2:0] n6903;
  reg n6906;
  reg n6909;
  reg n6912;
  reg n6915;
  reg n6918;
  reg n6921;
  reg n6924;
  reg n6927;
  reg n6930;
  reg n6933;
  reg n6936;
  reg n6939;
  reg n6942;
  reg n6945;
  reg n6948;
  reg [1:0] n6951;
  reg n6954;
  reg n6957;
  reg [1:0] n6960;
  reg n6963;
  reg n6966;
  reg n6968;
  reg n6971;
  wire n6974;
  wire n6976;
  wire n6978;
  wire n6979;
  wire [2:0] n6981;
  wire n6983;
  wire n6984;
  wire n6986;
  wire n6988;
  wire [2:0] n6990;
  wire n6993;
  wire n6995;
  wire n6996;
  wire n6998;
  wire n7000;
  wire [2:0] n7002;
  wire n7003;
  wire [3:0] n7004;
  wire [3:0] n7005;
  wire [3:0] n7006;
  wire n7007;
  wire n7008;
  localparam n7010 = 1'b0;
  localparam n7011 = 1'b0;
  wire [3:0] n7012;
  wire [3:0] n7013;
  assign mcycles = n6820; //(module output)
  assign tstates = n7002; //(module output)
  assign prefix = n6824; //(module output)
  assign inc_pc = n6998; //(module output)
  assign inc_wz = n6830; //(module output)
  assign incdec_16 = n7012; //(module output)
  assign read_to_reg = n6845; //(module output)
  assign read_to_acc = n6848; //(module output)
  assign set_busa_to = n7013; //(module output)
  assign set_busb_to = n7006; //(module output)
  assign alu_op = n6864; //(module output)
  assign save_alu = n6865; //(module output)
  assign preservec = n6868; //(module output)
  assign arith16 = n6871; //(module output)
  assign set_addr_to = n6990; //(module output)
  assign iorq = n6876; //(module output)
  assign jump = n6879; //(module output)
  assign jumpe = n6882; //(module output)
  assign jumpxy = n6885; //(module output)
  assign call = n6888; //(module output)
  assign rstp = n6891; //(module output)
  assign ldz = n6894; //(module output)
  assign ldw = n6897; //(module output)
  assign ldsphl = n6900; //(module output)
  assign special_ld = n6903; //(module output)
  assign exchangedh = n6906; //(module output)
  assign exchangerp = n6909; //(module output)
  assign exchangeaf = n6912; //(module output)
  assign exchangers = n6915; //(module output)
  assign i_djnz = n6918; //(module output)
  assign i_cpl = n6921; //(module output)
  assign i_ccf = n6924; //(module output)
  assign i_scf = n6927; //(module output)
  assign i_retn = n6930; //(module output)
  assign i_bt = n6933; //(module output)
  assign i_bc = n6936; //(module output)
  assign i_btr = n6939; //(module output)
  assign i_rld = n6942; //(module output)
  assign i_rrd = n6945; //(module output)
  assign i_inrc = n6948; //(module output)
  assign i_mulub = n7010; //(module output)
  assign i_mulu = n7011; //(module output)
  assign setwz = n6951; //(module output)
  assign setdi = n6954; //(module output)
  assign setei = n6957; //(module output)
  assign imode = n6960; //(module output)
  assign halt = n6963; //(module output)
  assign noread = n7008; //(module output)
  assign write = n6968; //(module output)
  assign xybit_undoc = n6971; //(module output)
  /*# t80_mcode.vhd:202:26 */
  assign n1993 = ir[5:3]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n1994 = ir[2:0]; // extract
  /*# t80_mcode.vhd:204:28 */
  assign n1995 = ir[5:4]; // extract
  /*# t80_mcode.vhd:208:27 */
  assign n1997 = mcycle == 3'b001;
  /*# t80_mcode.vhd:208:17 */
  assign n2000 = n1997 ? 3'b100 : 3'b011;
  /*# t80_mcode.vhd:221:35 */
  assign n2001 = ir[5:3]; // extract
  /*# t80_mcode.vhd:221:31 */
  assign n2003 = {1'b0, n2001};
  /*# t80_mcode.vhd:273:17 */
  assign n2005 = ir == 8'b01000000;
  /*# t80_mcode.vhd:273:32 */
  assign n2007 = ir == 8'b01000001;
  /*# t80_mcode.vhd:273:32 */
  assign n2008 = n2005 | n2007;
  /*# t80_mcode.vhd:273:43 */
  assign n2010 = ir == 8'b01000010;
  /*# t80_mcode.vhd:273:43 */
  assign n2011 = n2008 | n2010;
  /*# t80_mcode.vhd:273:54 */
  assign n2013 = ir == 8'b01000011;
  /*# t80_mcode.vhd:273:54 */
  assign n2014 = n2011 | n2013;
  /*# t80_mcode.vhd:273:65 */
  assign n2016 = ir == 8'b01000100;
  /*# t80_mcode.vhd:273:65 */
  assign n2017 = n2014 | n2016;
  /*# t80_mcode.vhd:273:76 */
  assign n2019 = ir == 8'b01000101;
  /*# t80_mcode.vhd:273:76 */
  assign n2020 = n2017 | n2019;
  /*# t80_mcode.vhd:273:87 */
  assign n2022 = ir == 8'b01000111;
  /*# t80_mcode.vhd:273:87 */
  assign n2023 = n2020 | n2022;
  /*# t80_mcode.vhd:274:25 */
  assign n2025 = ir == 8'b01001000;
  /*# t80_mcode.vhd:274:25 */
  assign n2026 = n2023 | n2025;
  /*# t80_mcode.vhd:274:36 */
  assign n2028 = ir == 8'b01001001;
  /*# t80_mcode.vhd:274:36 */
  assign n2029 = n2026 | n2028;
  /*# t80_mcode.vhd:274:47 */
  assign n2031 = ir == 8'b01001010;
  /*# t80_mcode.vhd:274:47 */
  assign n2032 = n2029 | n2031;
  /*# t80_mcode.vhd:274:58 */
  assign n2034 = ir == 8'b01001011;
  /*# t80_mcode.vhd:274:58 */
  assign n2035 = n2032 | n2034;
  /*# t80_mcode.vhd:274:69 */
  assign n2037 = ir == 8'b01001100;
  /*# t80_mcode.vhd:274:69 */
  assign n2038 = n2035 | n2037;
  /*# t80_mcode.vhd:274:80 */
  assign n2040 = ir == 8'b01001101;
  /*# t80_mcode.vhd:274:80 */
  assign n2041 = n2038 | n2040;
  /*# t80_mcode.vhd:274:91 */
  assign n2043 = ir == 8'b01001111;
  /*# t80_mcode.vhd:274:91 */
  assign n2044 = n2041 | n2043;
  /*# t80_mcode.vhd:275:25 */
  assign n2046 = ir == 8'b01010000;
  /*# t80_mcode.vhd:275:25 */
  assign n2047 = n2044 | n2046;
  /*# t80_mcode.vhd:275:36 */
  assign n2049 = ir == 8'b01010001;
  /*# t80_mcode.vhd:275:36 */
  assign n2050 = n2047 | n2049;
  /*# t80_mcode.vhd:275:47 */
  assign n2052 = ir == 8'b01010010;
  /*# t80_mcode.vhd:275:47 */
  assign n2053 = n2050 | n2052;
  /*# t80_mcode.vhd:275:58 */
  assign n2055 = ir == 8'b01010011;
  /*# t80_mcode.vhd:275:58 */
  assign n2056 = n2053 | n2055;
  /*# t80_mcode.vhd:275:69 */
  assign n2058 = ir == 8'b01010100;
  /*# t80_mcode.vhd:275:69 */
  assign n2059 = n2056 | n2058;
  /*# t80_mcode.vhd:275:80 */
  assign n2061 = ir == 8'b01010101;
  /*# t80_mcode.vhd:275:80 */
  assign n2062 = n2059 | n2061;
  /*# t80_mcode.vhd:275:91 */
  assign n2064 = ir == 8'b01010111;
  /*# t80_mcode.vhd:275:91 */
  assign n2065 = n2062 | n2064;
  /*# t80_mcode.vhd:276:25 */
  assign n2067 = ir == 8'b01011000;
  /*# t80_mcode.vhd:276:25 */
  assign n2068 = n2065 | n2067;
  /*# t80_mcode.vhd:276:36 */
  assign n2070 = ir == 8'b01011001;
  /*# t80_mcode.vhd:276:36 */
  assign n2071 = n2068 | n2070;
  /*# t80_mcode.vhd:276:47 */
  assign n2073 = ir == 8'b01011010;
  /*# t80_mcode.vhd:276:47 */
  assign n2074 = n2071 | n2073;
  /*# t80_mcode.vhd:276:58 */
  assign n2076 = ir == 8'b01011011;
  /*# t80_mcode.vhd:276:58 */
  assign n2077 = n2074 | n2076;
  /*# t80_mcode.vhd:276:69 */
  assign n2079 = ir == 8'b01011100;
  /*# t80_mcode.vhd:276:69 */
  assign n2080 = n2077 | n2079;
  /*# t80_mcode.vhd:276:80 */
  assign n2082 = ir == 8'b01011101;
  /*# t80_mcode.vhd:276:80 */
  assign n2083 = n2080 | n2082;
  /*# t80_mcode.vhd:276:91 */
  assign n2085 = ir == 8'b01011111;
  /*# t80_mcode.vhd:276:91 */
  assign n2086 = n2083 | n2085;
  /*# t80_mcode.vhd:277:25 */
  assign n2088 = ir == 8'b01100000;
  /*# t80_mcode.vhd:277:25 */
  assign n2089 = n2086 | n2088;
  /*# t80_mcode.vhd:277:36 */
  assign n2091 = ir == 8'b01100001;
  /*# t80_mcode.vhd:277:36 */
  assign n2092 = n2089 | n2091;
  /*# t80_mcode.vhd:277:47 */
  assign n2094 = ir == 8'b01100010;
  /*# t80_mcode.vhd:277:47 */
  assign n2095 = n2092 | n2094;
  /*# t80_mcode.vhd:277:58 */
  assign n2097 = ir == 8'b01100011;
  /*# t80_mcode.vhd:277:58 */
  assign n2098 = n2095 | n2097;
  /*# t80_mcode.vhd:277:69 */
  assign n2100 = ir == 8'b01100100;
  /*# t80_mcode.vhd:277:69 */
  assign n2101 = n2098 | n2100;
  /*# t80_mcode.vhd:277:80 */
  assign n2103 = ir == 8'b01100101;
  /*# t80_mcode.vhd:277:80 */
  assign n2104 = n2101 | n2103;
  /*# t80_mcode.vhd:277:91 */
  assign n2106 = ir == 8'b01100111;
  /*# t80_mcode.vhd:277:91 */
  assign n2107 = n2104 | n2106;
  /*# t80_mcode.vhd:278:25 */
  assign n2109 = ir == 8'b01101000;
  /*# t80_mcode.vhd:278:25 */
  assign n2110 = n2107 | n2109;
  /*# t80_mcode.vhd:278:36 */
  assign n2112 = ir == 8'b01101001;
  /*# t80_mcode.vhd:278:36 */
  assign n2113 = n2110 | n2112;
  /*# t80_mcode.vhd:278:47 */
  assign n2115 = ir == 8'b01101010;
  /*# t80_mcode.vhd:278:47 */
  assign n2116 = n2113 | n2115;
  /*# t80_mcode.vhd:278:58 */
  assign n2118 = ir == 8'b01101011;
  /*# t80_mcode.vhd:278:58 */
  assign n2119 = n2116 | n2118;
  /*# t80_mcode.vhd:278:69 */
  assign n2121 = ir == 8'b01101100;
  /*# t80_mcode.vhd:278:69 */
  assign n2122 = n2119 | n2121;
  /*# t80_mcode.vhd:278:80 */
  assign n2124 = ir == 8'b01101101;
  /*# t80_mcode.vhd:278:80 */
  assign n2125 = n2122 | n2124;
  /*# t80_mcode.vhd:278:91 */
  assign n2127 = ir == 8'b01101111;
  /*# t80_mcode.vhd:278:91 */
  assign n2128 = n2125 | n2127;
  /*# t80_mcode.vhd:279:25 */
  assign n2130 = ir == 8'b01111000;
  /*# t80_mcode.vhd:279:25 */
  assign n2131 = n2128 | n2130;
  /*# t80_mcode.vhd:279:36 */
  assign n2133 = ir == 8'b01111001;
  /*# t80_mcode.vhd:279:36 */
  assign n2134 = n2131 | n2133;
  /*# t80_mcode.vhd:279:47 */
  assign n2136 = ir == 8'b01111010;
  /*# t80_mcode.vhd:279:47 */
  assign n2137 = n2134 | n2136;
  /*# t80_mcode.vhd:279:58 */
  assign n2139 = ir == 8'b01111011;
  /*# t80_mcode.vhd:279:58 */
  assign n2140 = n2137 | n2139;
  /*# t80_mcode.vhd:279:69 */
  assign n2142 = ir == 8'b01111100;
  /*# t80_mcode.vhd:279:69 */
  assign n2143 = n2140 | n2142;
  /*# t80_mcode.vhd:279:80 */
  assign n2145 = ir == 8'b01111101;
  /*# t80_mcode.vhd:279:80 */
  assign n2146 = n2143 | n2145;
  /*# t80_mcode.vhd:279:91 */
  assign n2148 = ir == 8'b01111111;
  /*# t80_mcode.vhd:279:91 */
  assign n2149 = n2146 | n2148;
  /*# t80_mcode.vhd:288:30 */
  assign n2150 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:289:25 */
  assign n2152 = n2150 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2152)
      1'b1: n2155 = 1'b1;
      default: n2155 = 1'b0;
    endcase
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2152)
      1'b1: n2158 = 1'b1;
      default: n2158 = 1'b0;
    endcase
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2152)
      1'b1: n2160 = n1993;
      default: n2160 = 3'b000;
    endcase
  /*# t80_mcode.vhd:285:17 */
  assign n2162 = ir == 8'b00000110;
  /*# t80_mcode.vhd:285:32 */
  assign n2164 = ir == 8'b00001110;
  /*# t80_mcode.vhd:285:32 */
  assign n2165 = n2162 | n2164;
  /*# t80_mcode.vhd:285:43 */
  assign n2167 = ir == 8'b00010110;
  /*# t80_mcode.vhd:285:43 */
  assign n2168 = n2165 | n2167;
  /*# t80_mcode.vhd:285:54 */
  assign n2170 = ir == 8'b00011110;
  /*# t80_mcode.vhd:285:54 */
  assign n2171 = n2168 | n2170;
  /*# t80_mcode.vhd:285:65 */
  assign n2173 = ir == 8'b00100110;
  /*# t80_mcode.vhd:285:65 */
  assign n2174 = n2171 | n2173;
  /*# t80_mcode.vhd:285:76 */
  assign n2176 = ir == 8'b00101110;
  /*# t80_mcode.vhd:285:76 */
  assign n2177 = n2174 | n2176;
  /*# t80_mcode.vhd:285:87 */
  assign n2179 = ir == 8'b00111110;
  /*# t80_mcode.vhd:285:87 */
  assign n2180 = n2177 | n2179;
  /*# t80_mcode.vhd:298:30 */
  assign n2181 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:299:25 */
  assign n2183 = n2181 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:301:25 */
  assign n2185 = n2181 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:298:25 */
  assign n2186 = {n2185, n2183};
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2186)
      2'b10: n2189 = 1'b1;
      2'b01: n2189 = 1'b0;
      default: n2189 = 1'b0;
    endcase
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2186)
      2'b10: n2191 = n1993;
      2'b01: n2191 = 3'b000;
      default: n2191 = 3'b000;
    endcase
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2186)
      2'b10: n2194 = 3'b111;
      2'b01: n2194 = 3'b010;
      default: n2194 = 3'b111;
    endcase
  /*# t80_mcode.vhd:295:17 */
  assign n2196 = ir == 8'b01000110;
  /*# t80_mcode.vhd:295:32 */
  assign n2198 = ir == 8'b01001110;
  /*# t80_mcode.vhd:295:32 */
  assign n2199 = n2196 | n2198;
  /*# t80_mcode.vhd:295:43 */
  assign n2201 = ir == 8'b01010110;
  /*# t80_mcode.vhd:295:43 */
  assign n2202 = n2199 | n2201;
  /*# t80_mcode.vhd:295:54 */
  assign n2204 = ir == 8'b01011110;
  /*# t80_mcode.vhd:295:54 */
  assign n2205 = n2202 | n2204;
  /*# t80_mcode.vhd:295:65 */
  assign n2207 = ir == 8'b01100110;
  /*# t80_mcode.vhd:295:65 */
  assign n2208 = n2205 | n2207;
  /*# t80_mcode.vhd:295:76 */
  assign n2210 = ir == 8'b01101110;
  /*# t80_mcode.vhd:295:76 */
  assign n2211 = n2208 | n2210;
  /*# t80_mcode.vhd:295:87 */
  assign n2213 = ir == 8'b01111110;
  /*# t80_mcode.vhd:295:87 */
  assign n2214 = n2211 | n2213;
  /*# t80_mcode.vhd:309:30 */
  assign n2215 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:310:25 */
  assign n2218 = n2215 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:314:25 */
  assign n2220 = n2215 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:309:25 */
  assign n2221 = {n2220, n2218};
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2221)
      2'b10: n2223 = 3'b000;
      2'b01: n2223 = n1994;
      default: n2223 = 3'b000;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2221)
      2'b10: n2225 = 1'b0;
      2'b01: n2225 = 1'b0;
      default: n2225 = 1'b0;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2221)
      2'b10: n2228 = 3'b111;
      2'b01: n2228 = 3'b010;
      default: n2228 = 3'b111;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2221)
      2'b10: n2231 = 1'b1;
      2'b01: n2231 = 1'b0;
      default: n2231 = 1'b0;
    endcase
  /*# t80_mcode.vhd:306:17 */
  assign n2233 = ir == 8'b01110000;
  /*# t80_mcode.vhd:306:32 */
  assign n2235 = ir == 8'b01110001;
  /*# t80_mcode.vhd:306:32 */
  assign n2236 = n2233 | n2235;
  /*# t80_mcode.vhd:306:43 */
  assign n2238 = ir == 8'b01110010;
  /*# t80_mcode.vhd:306:43 */
  assign n2239 = n2236 | n2238;
  /*# t80_mcode.vhd:306:54 */
  assign n2241 = ir == 8'b01110011;
  /*# t80_mcode.vhd:306:54 */
  assign n2242 = n2239 | n2241;
  /*# t80_mcode.vhd:306:65 */
  assign n2244 = ir == 8'b01110100;
  /*# t80_mcode.vhd:306:65 */
  assign n2245 = n2242 | n2244;
  /*# t80_mcode.vhd:306:76 */
  assign n2247 = ir == 8'b01110101;
  /*# t80_mcode.vhd:306:76 */
  assign n2248 = n2245 | n2247;
  /*# t80_mcode.vhd:306:87 */
  assign n2250 = ir == 8'b01110111;
  /*# t80_mcode.vhd:306:87 */
  assign n2251 = n2248 | n2250;
  /*# t80_mcode.vhd:321:30 */
  assign n2252 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:322:25 */
  assign n2255 = n2252 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:327:25 */
  assign n2257 = n2252 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:321:25 */
  assign n2258 = {n2257, n2255};
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2258)
      2'b10: n2261 = 1'b0;
      2'b01: n2261 = 1'b1;
      default: n2261 = 1'b0;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2258)
      2'b10: n2263 = 3'b000;
      2'b01: n2263 = n1994;
      default: n2263 = 3'b000;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2258)
      2'b10: n2265 = 1'b0;
      2'b01: n2265 = 1'b0;
      default: n2265 = 1'b0;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2258)
      2'b10: n2268 = 3'b111;
      2'b01: n2268 = 3'b010;
      default: n2268 = 3'b111;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2258)
      2'b10: n2271 = 1'b1;
      2'b01: n2271 = 1'b0;
      default: n2271 = 1'b0;
    endcase
  /*# t80_mcode.vhd:318:17 */
  assign n2273 = ir == 8'b00110110;
  /*# t80_mcode.vhd:334:30 */
  assign n2274 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:335:25 */
  assign n2276 = n2274 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:337:25 */
  assign n2278 = n2274 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:334:25 */
  assign n2279 = {n2278, n2276};
  /*# t80_mcode.vhd:334:25 */
  always @*
    case (n2279)
      2'b10: n2282 = 1'b1;
      2'b01: n2282 = 1'b0;
      default: n2282 = 1'b0;
    endcase
  /*# t80_mcode.vhd:334:25 */
  always @*
    case (n2279)
      2'b10: n2285 = 3'b111;
      2'b01: n2285 = 3'b000;
      default: n2285 = 3'b111;
    endcase
  /*# t80_mcode.vhd:331:17 */
  assign n2287 = ir == 8'b00001010;
  /*# t80_mcode.vhd:344:30 */
  assign n2288 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:345:25 */
  assign n2290 = n2288 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:347:25 */
  assign n2292 = n2288 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:344:25 */
  assign n2293 = {n2292, n2290};
  /*# t80_mcode.vhd:344:25 */
  always @*
    case (n2293)
      2'b10: n2296 = 1'b1;
      2'b01: n2296 = 1'b0;
      default: n2296 = 1'b0;
    endcase
  /*# t80_mcode.vhd:344:25 */
  always @*
    case (n2293)
      2'b10: n2299 = 3'b111;
      2'b01: n2299 = 3'b001;
      default: n2299 = 3'b111;
    endcase
  /*# t80_mcode.vhd:341:17 */
  assign n2301 = ir == 8'b00011010;
  /*# t80_mcode.vhd:366:38 */
  assign n2302 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:367:33 */
  assign n2304 = n2302 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:370:33 */
  assign n2306 = n2302 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:373:33 */
  assign n2308 = n2302 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:366:33 */
  assign n2309 = {n2308, n2306, n2304};
  /*# t80_mcode.vhd:366:33 */
  always @*
    case (n2309)
      3'b100: n2313 = 1'b0;
      3'b010: n2313 = 1'b1;
      3'b001: n2313 = 1'b1;
      default: n2313 = 1'b0;
    endcase
  /*# t80_mcode.vhd:366:33 */
  always @*
    case (n2309)
      3'b100: n2316 = 1'b1;
      3'b010: n2316 = 1'b0;
      3'b001: n2316 = 1'b0;
      default: n2316 = 1'b0;
    endcase
  /*# t80_mcode.vhd:366:33 */
  always @*
    case (n2309)
      3'b100: n2319 = 3'b111;
      3'b010: n2319 = 3'b110;
      3'b001: n2319 = 3'b111;
      default: n2319 = 3'b111;
    endcase
  /*# t80_mcode.vhd:366:33 */
  always @*
    case (n2309)
      3'b100: n2322 = 1'b0;
      3'b010: n2322 = 1'b0;
      3'b001: n2322 = 1'b1;
      default: n2322 = 1'b0;
    endcase
  /*# t80_mcode.vhd:351:17 */
  assign n2324 = ir == 8'b00111010;
  /*# t80_mcode.vhd:381:30 */
  assign n2325 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:382:25 */
  assign n2327 = n2325 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:386:25 */
  assign n2329 = n2325 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:381:25 */
  assign n2330 = {n2329, n2327};
  /*# t80_mcode.vhd:381:25 */
  always @*
    case (n2330)
      2'b10: n2333 = 4'b0000;
      2'b01: n2333 = 4'b0111;
      default: n2333 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:381:25 */
  always @*
    case (n2330)
      2'b10: n2336 = 3'b111;
      2'b01: n2336 = 3'b000;
      default: n2336 = 3'b111;
    endcase
  /*# t80_mcode.vhd:381:25 */
  always @*
    case (n2330)
      2'b10: n2339 = 2'b00;
      2'b01: n2339 = 2'b10;
      default: n2339 = 2'b00;
    endcase
  /*# t80_mcode.vhd:381:25 */
  always @*
    case (n2330)
      2'b10: n2342 = 1'b1;
      2'b01: n2342 = 1'b0;
      default: n2342 = 1'b0;
    endcase
  /*# t80_mcode.vhd:378:17 */
  assign n2344 = ir == 8'b00000010;
  /*# t80_mcode.vhd:393:30 */
  assign n2345 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:394:25 */
  assign n2347 = n2345 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:398:25 */
  assign n2349 = n2345 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:393:25 */
  assign n2350 = {n2349, n2347};
  /*# t80_mcode.vhd:393:25 */
  always @*
    case (n2350)
      2'b10: n2353 = 4'b0000;
      2'b01: n2353 = 4'b0111;
      default: n2353 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:393:25 */
  always @*
    case (n2350)
      2'b10: n2356 = 3'b111;
      2'b01: n2356 = 3'b001;
      default: n2356 = 3'b111;
    endcase
  /*# t80_mcode.vhd:393:25 */
  always @*
    case (n2350)
      2'b10: n2359 = 2'b00;
      2'b01: n2359 = 2'b10;
      default: n2359 = 2'b00;
    endcase
  /*# t80_mcode.vhd:393:25 */
  always @*
    case (n2350)
      2'b10: n2362 = 1'b1;
      2'b01: n2362 = 1'b0;
      default: n2362 = 1'b0;
    endcase
  /*# t80_mcode.vhd:390:17 */
  assign n2364 = ir == 8'b00010010;
  /*# t80_mcode.vhd:418:38 */
  assign n2365 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:419:33 */
  assign n2367 = n2365 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:422:33 */
  assign n2369 = n2365 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:427:33 */
  assign n2371 = n2365 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:418:33 */
  assign n2372 = {n2371, n2369, n2367};
  /*# t80_mcode.vhd:418:33 */
  always @*
    case (n2372)
      3'b100: n2376 = 1'b0;
      3'b010: n2376 = 1'b1;
      3'b001: n2376 = 1'b1;
      default: n2376 = 1'b0;
    endcase
  /*# t80_mcode.vhd:418:33 */
  always @*
    case (n2372)
      3'b100: n2379 = 4'b0000;
      3'b010: n2379 = 4'b0111;
      3'b001: n2379 = 4'b0000;
      default: n2379 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:418:33 */
  always @*
    case (n2372)
      3'b100: n2382 = 3'b111;
      3'b010: n2382 = 3'b110;
      3'b001: n2382 = 3'b111;
      default: n2382 = 3'b111;
    endcase
  /*# t80_mcode.vhd:418:33 */
  always @*
    case (n2372)
      3'b100: n2385 = 1'b0;
      3'b010: n2385 = 1'b0;
      3'b001: n2385 = 1'b1;
      default: n2385 = 1'b0;
    endcase
  /*# t80_mcode.vhd:418:33 */
  always @*
    case (n2372)
      3'b100: n2388 = 2'b00;
      3'b010: n2388 = 2'b10;
      3'b001: n2388 = 2'b00;
      default: n2388 = 2'b00;
    endcase
  /*# t80_mcode.vhd:418:33 */
  always @*
    case (n2372)
      3'b100: n2391 = 1'b1;
      3'b010: n2391 = 1'b0;
      3'b001: n2391 = 1'b0;
      default: n2391 = 1'b0;
    endcase
  /*# t80_mcode.vhd:402:17 */
  assign n2393 = ir == 8'b00110010;
  /*# t80_mcode.vhd:437:30 */
  assign n2394 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:441:42 */
  assign n2396 = n1995 == 2'b11;
  /*# t80_mcode.vhd:441:33 */
  assign n2398 = {n1995, 1'b1};
  /*# t80_mcode.vhd:441:33 */
  assign n2400 = n2396 ? 3'b000 : n2398;
  /*# t80_mcode.vhd:441:33 */
  assign n2403 = n2396 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:438:25 */
  assign n2405 = n2394 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:450:42 */
  assign n2407 = n1995 == 2'b11;
  /*# t80_mcode.vhd:450:33 */
  assign n2409 = {n1995, 1'b0};
  /*# t80_mcode.vhd:450:33 */
  assign n2411 = n2407 ? 3'b001 : n2409;
  /*# t80_mcode.vhd:450:33 */
  assign n2414 = n2407 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:447:25 */
  assign n2416 = n2394 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:437:25 */
  assign n2417 = {n2416, n2405};
  /*# t80_mcode.vhd:437:25 */
  always @*
    case (n2417)
      2'b10: n2421 = 1'b1;
      2'b01: n2421 = 1'b1;
      default: n2421 = 1'b0;
    endcase
  /*# t80_mcode.vhd:437:25 */
  always @*
    case (n2417)
      2'b10: n2425 = 1'b1;
      2'b01: n2425 = 1'b1;
      default: n2425 = 1'b0;
    endcase
  /*# t80_mcode.vhd:437:25 */
  always @*
    case (n2417)
      2'b10: n2427 = n2411;
      2'b01: n2427 = n2400;
      default: n2427 = 3'b000;
    endcase
  /*# t80_mcode.vhd:437:25 */
  always @*
    case (n2417)
      2'b10: n2429 = n2414;
      2'b01: n2429 = n2403;
      default: n2429 = 1'b0;
    endcase
  /*# t80_mcode.vhd:434:17 */
  assign n2431 = ir == 8'b00000001;
  /*# t80_mcode.vhd:434:32 */
  assign n2433 = ir == 8'b00010001;
  /*# t80_mcode.vhd:434:32 */
  assign n2434 = n2431 | n2433;
  /*# t80_mcode.vhd:434:43 */
  assign n2436 = ir == 8'b00100001;
  /*# t80_mcode.vhd:434:43 */
  assign n2437 = n2434 | n2436;
  /*# t80_mcode.vhd:434:54 */
  assign n2439 = ir == 8'b00110001;
  /*# t80_mcode.vhd:434:54 */
  assign n2440 = n2437 | n2439;
  /*# t80_mcode.vhd:473:38 */
  assign n2441 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:474:33 */
  assign n2443 = n2441 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:477:33 */
  assign n2445 = n2441 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:481:33 */
  assign n2448 = n2441 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:486:33 */
  assign n2451 = n2441 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:473:33 */
  assign n2452 = {n2451, n2448, n2445, n2443};
  /*# t80_mcode.vhd:473:33 */
  always @*
    case (n2452)
      4'b1000: n2456 = 1'b0;
      4'b0100: n2456 = 1'b0;
      4'b0010: n2456 = 1'b1;
      4'b0001: n2456 = 1'b1;
      default: n2456 = 1'b0;
    endcase
  /*# t80_mcode.vhd:473:33 */
  always @*
    case (n2452)
      4'b1000: n2459 = 1'b0;
      4'b0100: n2459 = 1'b1;
      4'b0010: n2459 = 1'b0;
      4'b0001: n2459 = 1'b0;
      default: n2459 = 1'b0;
    endcase
  /*# t80_mcode.vhd:473:33 */
  always @*
    case (n2452)
      4'b1000: n2463 = 1'b1;
      4'b0100: n2463 = 1'b1;
      4'b0010: n2463 = 1'b0;
      4'b0001: n2463 = 1'b0;
      default: n2463 = 1'b0;
    endcase
  /*# t80_mcode.vhd:473:33 */
  always @*
    case (n2452)
      4'b1000: n2465 = 3'b100;
      4'b0100: n2465 = 3'b101;
      4'b0010: n2465 = 3'b000;
      4'b0001: n2465 = 3'b000;
      default: n2465 = 3'b000;
    endcase
  /*# t80_mcode.vhd:473:33 */
  always @*
    case (n2452)
      4'b1000: n2469 = 3'b111;
      4'b0100: n2469 = 3'b110;
      4'b0010: n2469 = 3'b110;
      4'b0001: n2469 = 3'b111;
      default: n2469 = 3'b111;
    endcase
  /*# t80_mcode.vhd:473:33 */
  always @*
    case (n2452)
      4'b1000: n2472 = 1'b0;
      4'b0100: n2472 = 1'b0;
      4'b0010: n2472 = 1'b0;
      4'b0001: n2472 = 1'b1;
      default: n2472 = 1'b0;
    endcase
  /*# t80_mcode.vhd:473:33 */
  always @*
    case (n2452)
      4'b1000: n2475 = 1'b0;
      4'b0100: n2475 = 1'b0;
      4'b0010: n2475 = 1'b1;
      4'b0001: n2475 = 1'b0;
      default: n2475 = 1'b0;
    endcase
  /*# t80_mcode.vhd:458:17 */
  assign n2477 = ir == 8'b00101010;
  /*# t80_mcode.vhd:508:38 */
  assign n2478 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:509:33 */
  assign n2480 = n2478 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:512:33 */
  assign n2482 = n2478 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:517:33 */
  assign n2484 = n2478 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:522:33 */
  assign n2486 = n2478 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:508:33 */
  assign n2487 = {n2486, n2484, n2482, n2480};
  /*# t80_mcode.vhd:508:33 */
  always @*
    case (n2487)
      4'b1000: n2491 = 1'b0;
      4'b0100: n2491 = 1'b0;
      4'b0010: n2491 = 1'b1;
      4'b0001: n2491 = 1'b1;
      default: n2491 = 1'b0;
    endcase
  /*# t80_mcode.vhd:508:33 */
  always @*
    case (n2487)
      4'b1000: n2494 = 1'b0;
      4'b0100: n2494 = 1'b1;
      4'b0010: n2494 = 1'b0;
      4'b0001: n2494 = 1'b0;
      default: n2494 = 1'b0;
    endcase
  /*# t80_mcode.vhd:508:33 */
  always @*
    case (n2487)
      4'b1000: n2498 = 4'b0000;
      4'b0100: n2498 = 4'b0100;
      4'b0010: n2498 = 4'b0101;
      4'b0001: n2498 = 4'b0000;
      default: n2498 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:508:33 */
  always @*
    case (n2487)
      4'b1000: n2502 = 3'b111;
      4'b0100: n2502 = 3'b110;
      4'b0010: n2502 = 3'b110;
      4'b0001: n2502 = 3'b111;
      default: n2502 = 3'b111;
    endcase
  /*# t80_mcode.vhd:508:33 */
  always @*
    case (n2487)
      4'b1000: n2505 = 1'b0;
      4'b0100: n2505 = 1'b0;
      4'b0010: n2505 = 1'b0;
      4'b0001: n2505 = 1'b1;
      default: n2505 = 1'b0;
    endcase
  /*# t80_mcode.vhd:508:33 */
  always @*
    case (n2487)
      4'b1000: n2508 = 1'b0;
      4'b0100: n2508 = 1'b0;
      4'b0010: n2508 = 1'b1;
      4'b0001: n2508 = 1'b0;
      default: n2508 = 1'b0;
    endcase
  /*# t80_mcode.vhd:508:33 */
  always @*
    case (n2487)
      4'b1000: n2512 = 1'b1;
      4'b0100: n2512 = 1'b1;
      4'b0010: n2512 = 1'b0;
      4'b0001: n2512 = 1'b0;
      default: n2512 = 1'b0;
    endcase
  /*# t80_mcode.vhd:492:17 */
  assign n2514 = ir == 8'b00100010;
  /*# t80_mcode.vhd:527:17 */
  assign n2516 = ir == 8'b11111001;
  /*# t80_mcode.vhd:534:30 */
  assign n2517 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:539:42 */
  assign n2519 = n1995 == 2'b11;
  /*# t80_mcode.vhd:539:33 */
  assign n2522 = {1'b0, n1995, 1'b0};
  /*# t80_mcode.vhd:539:33 */
  assign n2524 = n2519 ? 4'b0111 : n2522;
  /*# t80_mcode.vhd:535:25 */
  assign n2526 = n2517 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:549:42 */
  assign n2528 = n1995 == 2'b11;
  /*# t80_mcode.vhd:549:33 */
  assign n2531 = {1'b0, n1995, 1'b1};
  /*# t80_mcode.vhd:549:33 */
  assign n2533 = n2528 ? 4'b1011 : n2531;
  /*# t80_mcode.vhd:546:25 */
  assign n2535 = n2517 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:557:25 */
  assign n2537 = n2517 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:534:25 */
  assign n2538 = {n2537, n2535, n2526};
  /*# t80_mcode.vhd:534:25 */
  always @*
    case (n2538)
      3'b100: n2540 = n2000;
      3'b010: n2540 = n2000;
      3'b001: n2540 = 3'b101;
      default: n2540 = n2000;
    endcase
  /*# t80_mcode.vhd:534:25 */
  always @*
    case (n2538)
      3'b100: n2544 = 4'b0000;
      3'b010: n2544 = 4'b1111;
      3'b001: n2544 = 4'b1111;
      default: n2544 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:534:25 */
  always @*
    case (n2538)
      3'b100: n2546 = 4'b0000;
      3'b010: n2546 = n2533;
      3'b001: n2546 = n2524;
      default: n2546 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:534:25 */
  always @*
    case (n2538)
      3'b100: n2550 = 3'b111;
      3'b010: n2550 = 3'b101;
      3'b001: n2550 = 3'b101;
      default: n2550 = 3'b111;
    endcase
  /*# t80_mcode.vhd:534:25 */
  always @*
    case (n2538)
      3'b100: n2554 = 1'b1;
      3'b010: n2554 = 1'b1;
      3'b001: n2554 = 1'b0;
      default: n2554 = 1'b0;
    endcase
  /*# t80_mcode.vhd:531:17 */
  assign n2556 = ir == 8'b11000101;
  /*# t80_mcode.vhd:531:32 */
  assign n2558 = ir == 8'b11010101;
  /*# t80_mcode.vhd:531:32 */
  assign n2559 = n2556 | n2558;
  /*# t80_mcode.vhd:531:43 */
  assign n2561 = ir == 8'b11100101;
  /*# t80_mcode.vhd:531:43 */
  assign n2562 = n2559 | n2561;
  /*# t80_mcode.vhd:531:54 */
  assign n2564 = ir == 8'b11110101;
  /*# t80_mcode.vhd:531:54 */
  assign n2565 = n2562 | n2564;
  /*# t80_mcode.vhd:564:30 */
  assign n2566 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:565:25 */
  assign n2568 = n2566 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:571:42 */
  assign n2570 = n1995 == 2'b11;
  /*# t80_mcode.vhd:571:33 */
  assign n2572 = {n1995, 1'b1};
  /*# t80_mcode.vhd:571:33 */
  assign n2574 = n2570 ? 3'b011 : n2572;
  /*# t80_mcode.vhd:571:33 */
  assign n2577 = n2570 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:567:25 */
  assign n2579 = n2566 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:580:42 */
  assign n2581 = n1995 == 2'b11;
  /*# t80_mcode.vhd:580:33 */
  assign n2583 = {n1995, 1'b0};
  /*# t80_mcode.vhd:580:33 */
  assign n2585 = n2581 ? 3'b111 : n2583;
  /*# t80_mcode.vhd:580:33 */
  assign n2588 = n2581 ? 1'b0 : 1'b0;
  /*# t80_mcode.vhd:577:25 */
  assign n2590 = n2566 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:564:25 */
  assign n2591 = {n2590, n2579, n2568};
  /*# t80_mcode.vhd:564:25 */
  always @*
    case (n2591)
      3'b100: n2595 = 4'b0111;
      3'b010: n2595 = 4'b0111;
      3'b001: n2595 = 4'b0000;
      default: n2595 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:564:25 */
  always @*
    case (n2591)
      3'b100: n2599 = 1'b1;
      3'b010: n2599 = 1'b1;
      3'b001: n2599 = 1'b0;
      default: n2599 = 1'b0;
    endcase
  /*# t80_mcode.vhd:564:25 */
  always @*
    case (n2591)
      3'b100: n2601 = n2585;
      3'b010: n2601 = n2574;
      3'b001: n2601 = 3'b000;
      default: n2601 = 3'b000;
    endcase
  /*# t80_mcode.vhd:564:25 */
  always @*
    case (n2591)
      3'b100: n2603 = n2588;
      3'b010: n2603 = n2577;
      3'b001: n2603 = 1'b0;
      default: n2603 = 1'b0;
    endcase
  /*# t80_mcode.vhd:564:25 */
  always @*
    case (n2591)
      3'b100: n2607 = 3'b111;
      3'b010: n2607 = 3'b101;
      3'b001: n2607 = 3'b101;
      default: n2607 = 3'b111;
    endcase
  /*# t80_mcode.vhd:561:17 */
  assign n2609 = ir == 8'b11000001;
  /*# t80_mcode.vhd:561:32 */
  assign n2611 = ir == 8'b11010001;
  /*# t80_mcode.vhd:561:32 */
  assign n2612 = n2609 | n2611;
  /*# t80_mcode.vhd:561:43 */
  assign n2614 = ir == 8'b11100001;
  /*# t80_mcode.vhd:561:43 */
  assign n2615 = n2612 | n2614;
  /*# t80_mcode.vhd:561:54 */
  assign n2617 = ir == 8'b11110001;
  /*# t80_mcode.vhd:561:54 */
  assign n2618 = n2615 | n2617;
  /*# t80_mcode.vhd:590:17 */
  assign n2620 = ir == 8'b11101011;
  /*# t80_mcode.vhd:595:17 */
  assign n2622 = ir == 8'b00001000;
  /*# t80_mcode.vhd:621:17 */
  assign n2624 = ir == 8'b11011001;
  /*# t80_mcode.vhd:647:38 */
  assign n2625 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:648:33 */
  assign n2627 = n2625 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:650:33 */
  assign n2629 = n2625 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:656:33 */
  assign n2631 = n2625 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:661:33 */
  assign n2633 = n2625 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:667:33 */
  assign n2635 = n2625 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:647:33 */
  assign n2636 = {n2635, n2633, n2631, n2629, n2627};
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2636)
      5'b10000: n2639 = 3'b101;
      5'b01000: n2639 = n2000;
      5'b00100: n2639 = 3'b100;
      5'b00010: n2639 = n2000;
      5'b00001: n2639 = n2000;
      default: n2639 = n2000;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2636)
      5'b10000: n2643 = 4'b1111;
      5'b01000: n2643 = 4'b0000;
      5'b00100: n2643 = 4'b0111;
      5'b00010: n2643 = 4'b0000;
      5'b00001: n2643 = 4'b0000;
      default: n2643 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2636)
      5'b10000: n2647 = 1'b0;
      5'b01000: n2647 = 1'b1;
      5'b00100: n2647 = 1'b0;
      5'b00010: n2647 = 1'b1;
      5'b00001: n2647 = 1'b0;
      default: n2647 = 1'b0;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2636)
      5'b10000: n2651 = 4'b0000;
      5'b01000: n2651 = 4'b0100;
      5'b00100: n2651 = 4'b0000;
      5'b00010: n2651 = 4'b0101;
      5'b00001: n2651 = 4'b0000;
      default: n2651 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2636)
      5'b10000: n2655 = 4'b0000;
      5'b01000: n2655 = 4'b0100;
      5'b00100: n2655 = 4'b0000;
      5'b00010: n2655 = 4'b0101;
      5'b00001: n2655 = 4'b0000;
      default: n2655 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2636)
      5'b10000: n2661 = 3'b111;
      5'b01000: n2661 = 3'b101;
      5'b00100: n2661 = 3'b101;
      5'b00010: n2661 = 3'b101;
      5'b00001: n2661 = 3'b101;
      default: n2661 = 3'b111;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2636)
      5'b10000: n2664 = 1'b0;
      5'b01000: n2664 = 1'b0;
      5'b00100: n2664 = 1'b0;
      5'b00010: n2664 = 1'b1;
      5'b00001: n2664 = 1'b0;
      default: n2664 = 1'b0;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2636)
      5'b10000: n2667 = 1'b0;
      5'b01000: n2667 = 1'b1;
      5'b00100: n2667 = 1'b0;
      5'b00010: n2667 = 1'b0;
      5'b00001: n2667 = 1'b0;
      default: n2667 = 1'b0;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2636)
      5'b10000: n2671 = 1'b1;
      5'b01000: n2671 = 1'b0;
      5'b00100: n2671 = 1'b1;
      5'b00010: n2671 = 1'b0;
      5'b00001: n2671 = 1'b0;
      default: n2671 = 1'b0;
    endcase
  /*# t80_mcode.vhd:643:17 */
  assign n2673 = ir == 8'b11100011;
  /*# t80_mcode.vhd:676:17 */
  assign n2676 = ir == 8'b10000000;
  /*# t80_mcode.vhd:676:32 */
  assign n2678 = ir == 8'b10000001;
  /*# t80_mcode.vhd:676:32 */
  assign n2679 = n2676 | n2678;
  /*# t80_mcode.vhd:676:43 */
  assign n2681 = ir == 8'b10000010;
  /*# t80_mcode.vhd:676:43 */
  assign n2682 = n2679 | n2681;
  /*# t80_mcode.vhd:676:54 */
  assign n2684 = ir == 8'b10000011;
  /*# t80_mcode.vhd:676:54 */
  assign n2685 = n2682 | n2684;
  /*# t80_mcode.vhd:676:65 */
  assign n2687 = ir == 8'b10000100;
  /*# t80_mcode.vhd:676:65 */
  assign n2688 = n2685 | n2687;
  /*# t80_mcode.vhd:676:76 */
  assign n2690 = ir == 8'b10000101;
  /*# t80_mcode.vhd:676:76 */
  assign n2691 = n2688 | n2690;
  /*# t80_mcode.vhd:676:87 */
  assign n2693 = ir == 8'b10000111;
  /*# t80_mcode.vhd:676:87 */
  assign n2694 = n2691 | n2693;
  /*# t80_mcode.vhd:677:25 */
  assign n2696 = ir == 8'b10001000;
  /*# t80_mcode.vhd:677:25 */
  assign n2697 = n2694 | n2696;
  /*# t80_mcode.vhd:677:36 */
  assign n2699 = ir == 8'b10001001;
  /*# t80_mcode.vhd:677:36 */
  assign n2700 = n2697 | n2699;
  /*# t80_mcode.vhd:677:47 */
  assign n2702 = ir == 8'b10001010;
  /*# t80_mcode.vhd:677:47 */
  assign n2703 = n2700 | n2702;
  /*# t80_mcode.vhd:677:58 */
  assign n2705 = ir == 8'b10001011;
  /*# t80_mcode.vhd:677:58 */
  assign n2706 = n2703 | n2705;
  /*# t80_mcode.vhd:677:69 */
  assign n2708 = ir == 8'b10001100;
  /*# t80_mcode.vhd:677:69 */
  assign n2709 = n2706 | n2708;
  /*# t80_mcode.vhd:677:80 */
  assign n2711 = ir == 8'b10001101;
  /*# t80_mcode.vhd:677:80 */
  assign n2712 = n2709 | n2711;
  /*# t80_mcode.vhd:677:91 */
  assign n2714 = ir == 8'b10001111;
  /*# t80_mcode.vhd:677:91 */
  assign n2715 = n2712 | n2714;
  /*# t80_mcode.vhd:678:25 */
  assign n2717 = ir == 8'b10010000;
  /*# t80_mcode.vhd:678:25 */
  assign n2718 = n2715 | n2717;
  /*# t80_mcode.vhd:678:36 */
  assign n2720 = ir == 8'b10010001;
  /*# t80_mcode.vhd:678:36 */
  assign n2721 = n2718 | n2720;
  /*# t80_mcode.vhd:678:47 */
  assign n2723 = ir == 8'b10010010;
  /*# t80_mcode.vhd:678:47 */
  assign n2724 = n2721 | n2723;
  /*# t80_mcode.vhd:678:58 */
  assign n2726 = ir == 8'b10010011;
  /*# t80_mcode.vhd:678:58 */
  assign n2727 = n2724 | n2726;
  /*# t80_mcode.vhd:678:69 */
  assign n2729 = ir == 8'b10010100;
  /*# t80_mcode.vhd:678:69 */
  assign n2730 = n2727 | n2729;
  /*# t80_mcode.vhd:678:80 */
  assign n2732 = ir == 8'b10010101;
  /*# t80_mcode.vhd:678:80 */
  assign n2733 = n2730 | n2732;
  /*# t80_mcode.vhd:678:91 */
  assign n2735 = ir == 8'b10010111;
  /*# t80_mcode.vhd:678:91 */
  assign n2736 = n2733 | n2735;
  /*# t80_mcode.vhd:679:25 */
  assign n2738 = ir == 8'b10011000;
  /*# t80_mcode.vhd:679:25 */
  assign n2739 = n2736 | n2738;
  /*# t80_mcode.vhd:679:36 */
  assign n2741 = ir == 8'b10011001;
  /*# t80_mcode.vhd:679:36 */
  assign n2742 = n2739 | n2741;
  /*# t80_mcode.vhd:679:47 */
  assign n2744 = ir == 8'b10011010;
  /*# t80_mcode.vhd:679:47 */
  assign n2745 = n2742 | n2744;
  /*# t80_mcode.vhd:679:58 */
  assign n2747 = ir == 8'b10011011;
  /*# t80_mcode.vhd:679:58 */
  assign n2748 = n2745 | n2747;
  /*# t80_mcode.vhd:679:69 */
  assign n2750 = ir == 8'b10011100;
  /*# t80_mcode.vhd:679:69 */
  assign n2751 = n2748 | n2750;
  /*# t80_mcode.vhd:679:80 */
  assign n2753 = ir == 8'b10011101;
  /*# t80_mcode.vhd:679:80 */
  assign n2754 = n2751 | n2753;
  /*# t80_mcode.vhd:679:91 */
  assign n2756 = ir == 8'b10011111;
  /*# t80_mcode.vhd:679:91 */
  assign n2757 = n2754 | n2756;
  /*# t80_mcode.vhd:680:25 */
  assign n2759 = ir == 8'b10100000;
  /*# t80_mcode.vhd:680:25 */
  assign n2760 = n2757 | n2759;
  /*# t80_mcode.vhd:680:36 */
  assign n2762 = ir == 8'b10100001;
  /*# t80_mcode.vhd:680:36 */
  assign n2763 = n2760 | n2762;
  /*# t80_mcode.vhd:680:47 */
  assign n2765 = ir == 8'b10100010;
  /*# t80_mcode.vhd:680:47 */
  assign n2766 = n2763 | n2765;
  /*# t80_mcode.vhd:680:58 */
  assign n2768 = ir == 8'b10100011;
  /*# t80_mcode.vhd:680:58 */
  assign n2769 = n2766 | n2768;
  /*# t80_mcode.vhd:680:69 */
  assign n2771 = ir == 8'b10100100;
  /*# t80_mcode.vhd:680:69 */
  assign n2772 = n2769 | n2771;
  /*# t80_mcode.vhd:680:80 */
  assign n2774 = ir == 8'b10100101;
  /*# t80_mcode.vhd:680:80 */
  assign n2775 = n2772 | n2774;
  /*# t80_mcode.vhd:680:91 */
  assign n2777 = ir == 8'b10100111;
  /*# t80_mcode.vhd:680:91 */
  assign n2778 = n2775 | n2777;
  /*# t80_mcode.vhd:681:25 */
  assign n2780 = ir == 8'b10101000;
  /*# t80_mcode.vhd:681:25 */
  assign n2781 = n2778 | n2780;
  /*# t80_mcode.vhd:681:36 */
  assign n2783 = ir == 8'b10101001;
  /*# t80_mcode.vhd:681:36 */
  assign n2784 = n2781 | n2783;
  /*# t80_mcode.vhd:681:47 */
  assign n2786 = ir == 8'b10101010;
  /*# t80_mcode.vhd:681:47 */
  assign n2787 = n2784 | n2786;
  /*# t80_mcode.vhd:681:58 */
  assign n2789 = ir == 8'b10101011;
  /*# t80_mcode.vhd:681:58 */
  assign n2790 = n2787 | n2789;
  /*# t80_mcode.vhd:681:69 */
  assign n2792 = ir == 8'b10101100;
  /*# t80_mcode.vhd:681:69 */
  assign n2793 = n2790 | n2792;
  /*# t80_mcode.vhd:681:80 */
  assign n2795 = ir == 8'b10101101;
  /*# t80_mcode.vhd:681:80 */
  assign n2796 = n2793 | n2795;
  /*# t80_mcode.vhd:681:91 */
  assign n2798 = ir == 8'b10101111;
  /*# t80_mcode.vhd:681:91 */
  assign n2799 = n2796 | n2798;
  /*# t80_mcode.vhd:682:25 */
  assign n2801 = ir == 8'b10110000;
  /*# t80_mcode.vhd:682:25 */
  assign n2802 = n2799 | n2801;
  /*# t80_mcode.vhd:682:36 */
  assign n2804 = ir == 8'b10110001;
  /*# t80_mcode.vhd:682:36 */
  assign n2805 = n2802 | n2804;
  /*# t80_mcode.vhd:682:47 */
  assign n2807 = ir == 8'b10110010;
  /*# t80_mcode.vhd:682:47 */
  assign n2808 = n2805 | n2807;
  /*# t80_mcode.vhd:682:58 */
  assign n2810 = ir == 8'b10110011;
  /*# t80_mcode.vhd:682:58 */
  assign n2811 = n2808 | n2810;
  /*# t80_mcode.vhd:682:69 */
  assign n2813 = ir == 8'b10110100;
  /*# t80_mcode.vhd:682:69 */
  assign n2814 = n2811 | n2813;
  /*# t80_mcode.vhd:682:80 */
  assign n2816 = ir == 8'b10110101;
  /*# t80_mcode.vhd:682:80 */
  assign n2817 = n2814 | n2816;
  /*# t80_mcode.vhd:682:91 */
  assign n2819 = ir == 8'b10110111;
  /*# t80_mcode.vhd:682:91 */
  assign n2820 = n2817 | n2819;
  /*# t80_mcode.vhd:683:25 */
  assign n2822 = ir == 8'b10111000;
  /*# t80_mcode.vhd:683:25 */
  assign n2823 = n2820 | n2822;
  /*# t80_mcode.vhd:683:36 */
  assign n2825 = ir == 8'b10111001;
  /*# t80_mcode.vhd:683:36 */
  assign n2826 = n2823 | n2825;
  /*# t80_mcode.vhd:683:47 */
  assign n2828 = ir == 8'b10111010;
  /*# t80_mcode.vhd:683:47 */
  assign n2829 = n2826 | n2828;
  /*# t80_mcode.vhd:683:58 */
  assign n2831 = ir == 8'b10111011;
  /*# t80_mcode.vhd:683:58 */
  assign n2832 = n2829 | n2831;
  /*# t80_mcode.vhd:683:69 */
  assign n2834 = ir == 8'b10111100;
  /*# t80_mcode.vhd:683:69 */
  assign n2835 = n2832 | n2834;
  /*# t80_mcode.vhd:683:80 */
  assign n2837 = ir == 8'b10111101;
  /*# t80_mcode.vhd:683:80 */
  assign n2838 = n2835 | n2837;
  /*# t80_mcode.vhd:683:91 */
  assign n2840 = ir == 8'b10111111;
  /*# t80_mcode.vhd:683:91 */
  assign n2841 = n2838 | n2840;
  /*# t80_mcode.vhd:706:30 */
  assign n2842 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:707:25 */
  assign n2844 = n2842 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:709:25 */
  assign n2847 = n2842 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:706:25 */
  assign n2848 = {n2847, n2844};
  /*# t80_mcode.vhd:706:25 */
  always @*
    case (n2848)
      2'b10: n2851 = 1'b1;
      2'b01: n2851 = 1'b0;
      default: n2851 = 1'b0;
    endcase
  /*# t80_mcode.vhd:706:25 */
  always @*
    case (n2848)
      2'b10: n2853 = 3'b111;
      2'b01: n2853 = 3'b000;
      default: n2853 = 3'b000;
    endcase
  /*# t80_mcode.vhd:706:25 */
  always @*
    case (n2848)
      2'b10: n2855 = n1994;
      2'b01: n2855 = 3'b000;
      default: n2855 = 3'b000;
    endcase
  /*# t80_mcode.vhd:706:25 */
  always @*
    case (n2848)
      2'b10: n2858 = 1'b1;
      2'b01: n2858 = 1'b0;
      default: n2858 = 1'b0;
    endcase
  /*# t80_mcode.vhd:706:25 */
  always @*
    case (n2848)
      2'b10: n2861 = 3'b111;
      2'b01: n2861 = 3'b010;
      default: n2861 = 3'b111;
    endcase
  /*# t80_mcode.vhd:696:17 */
  assign n2863 = ir == 8'b10000110;
  /*# t80_mcode.vhd:696:32 */
  assign n2865 = ir == 8'b10001110;
  /*# t80_mcode.vhd:696:32 */
  assign n2866 = n2863 | n2865;
  /*# t80_mcode.vhd:696:43 */
  assign n2868 = ir == 8'b10010110;
  /*# t80_mcode.vhd:696:43 */
  assign n2869 = n2866 | n2868;
  /*# t80_mcode.vhd:696:54 */
  assign n2871 = ir == 8'b10011110;
  /*# t80_mcode.vhd:696:54 */
  assign n2872 = n2869 | n2871;
  /*# t80_mcode.vhd:696:65 */
  assign n2874 = ir == 8'b10100110;
  /*# t80_mcode.vhd:696:65 */
  assign n2875 = n2872 | n2874;
  /*# t80_mcode.vhd:696:76 */
  assign n2877 = ir == 8'b10101110;
  /*# t80_mcode.vhd:696:76 */
  assign n2878 = n2875 | n2877;
  /*# t80_mcode.vhd:696:87 */
  assign n2880 = ir == 8'b10110110;
  /*# t80_mcode.vhd:696:87 */
  assign n2881 = n2878 | n2880;
  /*# t80_mcode.vhd:696:98 */
  assign n2883 = ir == 8'b10111110;
  /*# t80_mcode.vhd:696:98 */
  assign n2884 = n2881 | n2883;
  /*# t80_mcode.vhd:726:35 */
  assign n2886 = mcycle == 3'b010;
  /*# t80_mcode.vhd:726:25 */
  assign n2890 = n2886 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:726:25 */
  assign n2893 = n2886 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:726:25 */
  assign n2895 = n2886 ? 3'b111 : 3'b000;
  /*# t80_mcode.vhd:726:25 */
  assign n2897 = n2886 ? n1994 : 3'b000;
  /*# t80_mcode.vhd:726:25 */
  assign n2900 = n2886 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:716:17 */
  assign n2902 = ir == 8'b11000110;
  /*# t80_mcode.vhd:716:32 */
  assign n2904 = ir == 8'b11001110;
  /*# t80_mcode.vhd:716:32 */
  assign n2905 = n2902 | n2904;
  /*# t80_mcode.vhd:716:43 */
  assign n2907 = ir == 8'b11010110;
  /*# t80_mcode.vhd:716:43 */
  assign n2908 = n2905 | n2907;
  /*# t80_mcode.vhd:716:54 */
  assign n2910 = ir == 8'b11011110;
  /*# t80_mcode.vhd:716:54 */
  assign n2911 = n2908 | n2910;
  /*# t80_mcode.vhd:716:65 */
  assign n2913 = ir == 8'b11100110;
  /*# t80_mcode.vhd:716:65 */
  assign n2914 = n2911 | n2913;
  /*# t80_mcode.vhd:716:76 */
  assign n2916 = ir == 8'b11101110;
  /*# t80_mcode.vhd:716:76 */
  assign n2917 = n2914 | n2916;
  /*# t80_mcode.vhd:716:87 */
  assign n2919 = ir == 8'b11110110;
  /*# t80_mcode.vhd:716:87 */
  assign n2920 = n2917 | n2919;
  /*# t80_mcode.vhd:716:98 */
  assign n2922 = ir == 8'b11111110;
  /*# t80_mcode.vhd:716:98 */
  assign n2923 = n2920 | n2922;
  /*# t80_mcode.vhd:733:17 */
  assign n2925 = ir == 8'b00000100;
  /*# t80_mcode.vhd:733:32 */
  assign n2927 = ir == 8'b00001100;
  /*# t80_mcode.vhd:733:32 */
  assign n2928 = n2925 | n2927;
  /*# t80_mcode.vhd:733:43 */
  assign n2930 = ir == 8'b00010100;
  /*# t80_mcode.vhd:733:43 */
  assign n2931 = n2928 | n2930;
  /*# t80_mcode.vhd:733:54 */
  assign n2933 = ir == 8'b00011100;
  /*# t80_mcode.vhd:733:54 */
  assign n2934 = n2931 | n2933;
  /*# t80_mcode.vhd:733:65 */
  assign n2936 = ir == 8'b00100100;
  /*# t80_mcode.vhd:733:65 */
  assign n2937 = n2934 | n2936;
  /*# t80_mcode.vhd:733:76 */
  assign n2939 = ir == 8'b00101100;
  /*# t80_mcode.vhd:733:76 */
  assign n2940 = n2937 | n2939;
  /*# t80_mcode.vhd:733:87 */
  assign n2942 = ir == 8'b00111100;
  /*# t80_mcode.vhd:733:87 */
  assign n2943 = n2940 | n2942;
  /*# t80_mcode.vhd:744:30 */
  assign n2944 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:745:25 */
  assign n2946 = n2944 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:747:25 */
  assign n2948 = n2944 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:756:25 */
  assign n2950 = n2944 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:744:25 */
  assign n2951 = {n2950, n2948, n2946};
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2951)
      3'b100: n2953 = n2000;
      3'b010: n2953 = 3'b100;
      3'b001: n2953 = n2000;
      default: n2953 = n2000;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2951)
      3'b100: n2956 = 1'b0;
      3'b010: n2956 = 1'b1;
      3'b001: n2956 = 1'b0;
      default: n2956 = 1'b0;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2951)
      3'b100: n2958 = 3'b000;
      3'b010: n2958 = n1993;
      3'b001: n2958 = 3'b000;
      default: n2958 = 3'b000;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2951)
      3'b100: n2961 = 4'b0000;
      3'b010: n2961 = 4'b1010;
      3'b001: n2961 = 4'b0000;
      default: n2961 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2951)
      3'b100: n2963 = n2003;
      3'b010: n2963 = 4'b0000;
      3'b001: n2963 = n2003;
      default: n2963 = n2003;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2951)
      3'b100: n2966 = 1'b0;
      3'b010: n2966 = 1'b1;
      3'b001: n2966 = 1'b0;
      default: n2966 = 1'b0;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2951)
      3'b100: n2969 = 1'b0;
      3'b010: n2969 = 1'b1;
      3'b001: n2969 = 1'b0;
      default: n2969 = 1'b0;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2951)
      3'b100: n2973 = 3'b111;
      3'b010: n2973 = 3'b010;
      3'b001: n2973 = 3'b010;
      default: n2973 = 3'b111;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2951)
      3'b100: n2976 = 1'b1;
      3'b010: n2976 = 1'b0;
      3'b001: n2976 = 1'b0;
      default: n2976 = 1'b0;
    endcase
  /*# t80_mcode.vhd:741:17 */
  assign n2978 = ir == 8'b00110100;
  /*# t80_mcode.vhd:760:17 */
  assign n2980 = ir == 8'b00000101;
  /*# t80_mcode.vhd:760:32 */
  assign n2982 = ir == 8'b00001101;
  /*# t80_mcode.vhd:760:32 */
  assign n2983 = n2980 | n2982;
  /*# t80_mcode.vhd:760:43 */
  assign n2985 = ir == 8'b00010101;
  /*# t80_mcode.vhd:760:43 */
  assign n2986 = n2983 | n2985;
  /*# t80_mcode.vhd:760:54 */
  assign n2988 = ir == 8'b00011101;
  /*# t80_mcode.vhd:760:54 */
  assign n2989 = n2986 | n2988;
  /*# t80_mcode.vhd:760:65 */
  assign n2991 = ir == 8'b00100101;
  /*# t80_mcode.vhd:760:65 */
  assign n2992 = n2989 | n2991;
  /*# t80_mcode.vhd:760:76 */
  assign n2994 = ir == 8'b00101101;
  /*# t80_mcode.vhd:760:76 */
  assign n2995 = n2992 | n2994;
  /*# t80_mcode.vhd:760:87 */
  assign n2997 = ir == 8'b00111101;
  /*# t80_mcode.vhd:760:87 */
  assign n2998 = n2995 | n2997;
  /*# t80_mcode.vhd:771:30 */
  assign n2999 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:772:25 */
  assign n3001 = n2999 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:774:25 */
  assign n3003 = n2999 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:783:25 */
  assign n3005 = n2999 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:771:25 */
  assign n3006 = {n3005, n3003, n3001};
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n3006)
      3'b100: n3008 = n2000;
      3'b010: n3008 = 3'b100;
      3'b001: n3008 = n2000;
      default: n3008 = n2000;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n3006)
      3'b100: n3011 = 1'b0;
      3'b010: n3011 = 1'b1;
      3'b001: n3011 = 1'b0;
      default: n3011 = 1'b0;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n3006)
      3'b100: n3013 = 3'b000;
      3'b010: n3013 = n1993;
      3'b001: n3013 = 3'b000;
      default: n3013 = 3'b000;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n3006)
      3'b100: n3016 = 4'b0000;
      3'b010: n3016 = 4'b1010;
      3'b001: n3016 = 4'b0000;
      default: n3016 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n3006)
      3'b100: n3018 = n2003;
      3'b010: n3018 = 4'b0010;
      3'b001: n3018 = n2003;
      default: n3018 = n2003;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n3006)
      3'b100: n3021 = 1'b0;
      3'b010: n3021 = 1'b1;
      3'b001: n3021 = 1'b0;
      default: n3021 = 1'b0;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n3006)
      3'b100: n3024 = 1'b0;
      3'b010: n3024 = 1'b1;
      3'b001: n3024 = 1'b0;
      default: n3024 = 1'b0;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n3006)
      3'b100: n3028 = 3'b111;
      3'b010: n3028 = 3'b010;
      3'b001: n3028 = 3'b010;
      default: n3028 = 3'b111;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n3006)
      3'b100: n3031 = 1'b1;
      3'b010: n3031 = 1'b0;
      3'b001: n3031 = 1'b0;
      default: n3031 = 1'b0;
    endcase
  /*# t80_mcode.vhd:768:17 */
  assign n3033 = ir == 8'b00110101;
  /*# t80_mcode.vhd:789:17 */
  assign n3036 = ir == 8'b00100111;
  /*# t80_mcode.vhd:795:17 */
  assign n3038 = ir == 8'b00101111;
  /*# t80_mcode.vhd:798:17 */
  assign n3040 = ir == 8'b00111111;
  /*# t80_mcode.vhd:801:17 */
  assign n3042 = ir == 8'b00110111;
  /*# t80_mcode.vhd:808:38 */
  assign n3043 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:809:33 */
  assign n3045 = n3043 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:814:33 */
  assign n3047 = n3043 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:819:33 */
  assign n3049 = n3043 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:808:33 */
  assign n3050 = {n3049, n3047, n3045};
  /*# t80_mcode.vhd:808:33 */
  always @*
    case (n3050)
      3'b100: n3052 = n2000;
      3'b010: n3052 = n2000;
      3'b001: n3052 = 3'b101;
      default: n3052 = n2000;
    endcase
  /*# t80_mcode.vhd:808:33 */
  always @*
    case (n3050)
      3'b100: n3056 = 4'b0000;
      3'b010: n3056 = 4'b1111;
      3'b001: n3056 = 4'b1111;
      default: n3056 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:808:33 */
  always @*
    case (n3050)
      3'b100: n3060 = 4'b0000;
      3'b010: n3060 = 4'b1100;
      3'b001: n3060 = 4'b1101;
      default: n3060 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:808:33 */
  always @*
    case (n3050)
      3'b100: n3064 = 3'b111;
      3'b010: n3064 = 3'b101;
      3'b001: n3064 = 3'b101;
      default: n3064 = 3'b111;
    endcase
  /*# t80_mcode.vhd:808:33 */
  always @*
    case (n3050)
      3'b100: n3068 = 1'b1;
      3'b010: n3068 = 1'b1;
      3'b001: n3068 = 1'b0;
      default: n3068 = 1'b0;
    endcase
  /*# t80_mcode.vhd:826:38 */
  assign n3069 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:827:33 */
  assign n3071 = n3069 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:833:33 */
  assign n3073 = n3069 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:839:33 */
  assign n3075 = n3069 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:842:33 */
  assign n3077 = n3069 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:845:33 */
  assign n3079 = n3069 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:826:33 */
  assign n3080 = {n3079, n3077, n3075, n3073, n3071};
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3080)
      5'b10000: n3082 = n2000;
      5'b01000: n3082 = n2000;
      5'b00100: n3082 = n2000;
      5'b00010: n3082 = n2000;
      5'b00001: n3082 = 3'b101;
      default: n3082 = n2000;
    endcase
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3080)
      5'b10000: n3085 = 1'b0;
      5'b01000: n3085 = 1'b1;
      5'b00100: n3085 = 1'b0;
      5'b00010: n3085 = 1'b0;
      5'b00001: n3085 = 1'b0;
      default: n3085 = 1'b0;
    endcase
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3080)
      5'b10000: n3089 = 4'b0000;
      5'b01000: n3089 = 4'b0000;
      5'b00100: n3089 = 4'b0000;
      5'b00010: n3089 = 4'b1111;
      5'b00001: n3089 = 4'b1111;
      default: n3089 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3080)
      5'b10000: n3093 = 4'b0000;
      5'b01000: n3093 = 4'b0000;
      5'b00100: n3093 = 4'b0000;
      5'b00010: n3093 = 4'b1100;
      5'b00001: n3093 = 4'b1101;
      default: n3093 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3080)
      5'b10000: n3097 = 3'b111;
      5'b01000: n3097 = 3'b111;
      5'b00100: n3097 = 3'b111;
      5'b00010: n3097 = 3'b101;
      5'b00001: n3097 = 3'b101;
      default: n3097 = 3'b111;
    endcase
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3080)
      5'b10000: n3100 = 1'b1;
      5'b01000: n3100 = 1'b0;
      5'b00100: n3100 = 1'b0;
      5'b00010: n3100 = 1'b0;
      5'b00001: n3100 = 1'b0;
      default: n3100 = 1'b0;
    endcase
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3080)
      5'b10000: n3104 = 1'b0;
      5'b01000: n3104 = 1'b1;
      5'b00100: n3104 = 1'b0;
      5'b00010: n3104 = 1'b0;
      5'b00001: n3104 = 1'b1;
      default: n3104 = 1'b0;
    endcase
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3080)
      5'b10000: n3108 = 1'b0;
      5'b01000: n3108 = 1'b0;
      5'b00100: n3108 = 1'b1;
      5'b00010: n3108 = 1'b1;
      5'b00001: n3108 = 1'b0;
      default: n3108 = 1'b0;
    endcase
  /*# t80_mcode.vhd:823:25 */
  assign n3111 = intcycle ? 3'b101 : 3'b001;
  /*# t80_mcode.vhd:823:25 */
  assign n3112 = intcycle ? n3082 : n2000;
  /*# t80_mcode.vhd:823:25 */
  assign n3114 = intcycle ? n3085 : 1'b0;
  /*# t80_mcode.vhd:823:25 */
  assign n3116 = intcycle ? n3089 : 4'b0000;
  /*# t80_mcode.vhd:823:25 */
  assign n3118 = intcycle ? n3093 : 4'b0000;
  /*# t80_mcode.vhd:823:25 */
  assign n3120 = intcycle ? n3097 : 3'b111;
  /*# t80_mcode.vhd:823:25 */
  assign n3122 = intcycle ? n3100 : 1'b0;
  /*# t80_mcode.vhd:823:25 */
  assign n3124 = intcycle ? n3104 : 1'b0;
  /*# t80_mcode.vhd:823:25 */
  assign n3126 = intcycle ? n3108 : 1'b0;
  /*# t80_mcode.vhd:805:25 */
  assign n3128 = nmicycle ? 3'b011 : n3111;
  /*# t80_mcode.vhd:805:25 */
  assign n3129 = nmicycle ? n3052 : n3112;
  /*# t80_mcode.vhd:805:25 */
  assign n3131 = nmicycle ? 1'b0 : n3114;
  /*# t80_mcode.vhd:805:25 */
  assign n3132 = nmicycle ? n3056 : n3116;
  /*# t80_mcode.vhd:805:25 */
  assign n3133 = nmicycle ? n3060 : n3118;
  /*# t80_mcode.vhd:805:25 */
  assign n3134 = nmicycle ? n3064 : n3120;
  /*# t80_mcode.vhd:805:25 */
  assign n3136 = nmicycle ? 1'b0 : n3122;
  /*# t80_mcode.vhd:805:25 */
  assign n3138 = nmicycle ? 1'b0 : n3124;
  /*# t80_mcode.vhd:805:25 */
  assign n3139 = nmicycle ? n3068 : n3126;
  /*# t80_mcode.vhd:804:17 */
  assign n3141 = ir == 8'b00000000;
  /*# t80_mcode.vhd:852:17 */
  assign n3143 = ir == 8'b01110110;
  /*# t80_mcode.vhd:855:17 */
  assign n3145 = ir == 8'b11110011;
  /*# t80_mcode.vhd:858:17 */
  assign n3147 = ir == 8'b11111011;
  /*# t80_mcode.vhd:866:30 */
  assign n3148 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:873:60 */
  assign n3150 = ir[5:4]; // extract
  /*# t80_mcode.vhd:873:38 */
  assign n3151 = {29'b0, n3150};  // uext
  /*# t80_mcode.vhd:875:70 */
  assign n3152 = ir[5:4]; // extract
  /*# t80_mcode.vhd:874:33 */
  assign n3155 = n3151 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:874:39 */
  assign n3157 = n3151 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:874:39 */
  assign n3158 = n3155 | n3157;
  /*# t80_mcode.vhd:874:41 */
  assign n3160 = n3151 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:874:41 */
  assign n3161 = n3158 | n3160;
  /*# t80_mcode.vhd:873:33 */
  always @*
    case (n3161)
      1'b1: n3163 = 1'b1;
      default: n3163 = 1'b0;
    endcase
  /*# t80_mcode.vhd:873:33 */
  always @*
    case (n3161)
      1'b1: n3165 = n3152;
      default: n3165 = 2'b00;
    endcase
  /*# t80_mcode.vhd:873:33 */
  always @*
    case (n3161)
      1'b1: n3168 = 1'b0;
      default: n3168 = 1'b1;
    endcase
  /*# t80_mcode.vhd:867:25 */
  assign n3170 = n3148 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:889:60 */
  assign n3172 = ir[5:4]; // extract
  /*# t80_mcode.vhd:889:38 */
  assign n3173 = {29'b0, n3172};  // uext
  /*# t80_mcode.vhd:891:70 */
  assign n3174 = ir[5:4]; // extract
  /*# t80_mcode.vhd:890:33 */
  assign n3176 = n3173 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:890:39 */
  assign n3178 = n3173 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:890:39 */
  assign n3179 = n3176 | n3178;
  /*# t80_mcode.vhd:890:41 */
  assign n3181 = n3173 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:890:41 */
  assign n3182 = n3179 | n3181;
  /*# t80_mcode.vhd:889:33 */
  always @*
    case (n3182)
      1'b1: n3185 = 1'b0;
      default: n3185 = 1'b1;
    endcase
  /*# t80_mcode.vhd:889:33 */
  always @*
    case (n3182)
      1'b1: n3187 = n3174;
      default: n3187 = 2'b00;
    endcase
  /*# t80_mcode.vhd:889:33 */
  always @*
    case (n3182)
      1'b1: n3190 = 1'b0;
      default: n3190 = 1'b1;
    endcase
  /*# t80_mcode.vhd:883:25 */
  assign n3192 = n3148 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:866:25 */
  assign n3193 = {n3192, n3170};
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3193)
      2'b10: n3195 = n2000;
      2'b01: n3195 = 3'b100;
      default: n3195 = n2000;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3193)
      2'b10: n3199 = 1'b1;
      2'b01: n3199 = 1'b1;
      default: n3199 = 1'b0;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3193)
      2'b10: n3201 = 3'b100;
      2'b01: n3201 = 3'b101;
      default: n3201 = 3'b000;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3193)
      2'b10: n3203 = n3185;
      2'b01: n3203 = n3163;
      default: n3203 = 1'b0;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3193)
      2'b10: n3205 = n3187;
      2'b01: n3205 = n3165;
      default: n3205 = 2'b00;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3193)
      2'b10: n3207 = n3190;
      2'b01: n3207 = n3168;
      default: n3207 = 1'b0;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3193)
      2'b10: n3210 = 4'b0001;
      2'b01: n3210 = 4'b0000;
      default: n3210 = n2003;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3193)
      2'b10: n3214 = 1'b1;
      2'b01: n3214 = 1'b1;
      default: n3214 = 1'b0;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3193)
      2'b10: n3218 = 1'b1;
      2'b01: n3218 = 1'b1;
      default: n3218 = 1'b0;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3193)
      2'b10: n3221 = 2'b00;
      2'b01: n3221 = 2'b11;
      default: n3221 = 2'b00;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3193)
      2'b10: n3225 = 1'b1;
      2'b01: n3225 = 1'b1;
      default: n3225 = 1'b0;
    endcase
  /*# t80_mcode.vhd:863:17 */
  assign n3227 = ir == 8'b00001001;
  /*# t80_mcode.vhd:863:32 */
  assign n3229 = ir == 8'b00011001;
  /*# t80_mcode.vhd:863:32 */
  assign n3230 = n3227 | n3229;
  /*# t80_mcode.vhd:863:43 */
  assign n3232 = ir == 8'b00101001;
  /*# t80_mcode.vhd:863:43 */
  assign n3233 = n3230 | n3232;
  /*# t80_mcode.vhd:863:54 */
  assign n3235 = ir == 8'b00111001;
  /*# t80_mcode.vhd:863:54 */
  assign n3236 = n3233 | n3235;
  /*# t80_mcode.vhd:898:17 */
  assign n3239 = ir == 8'b00000011;
  /*# t80_mcode.vhd:898:32 */
  assign n3241 = ir == 8'b00010011;
  /*# t80_mcode.vhd:898:32 */
  assign n3242 = n3239 | n3241;
  /*# t80_mcode.vhd:898:43 */
  assign n3244 = ir == 8'b00100011;
  /*# t80_mcode.vhd:898:43 */
  assign n3245 = n3242 | n3244;
  /*# t80_mcode.vhd:898:54 */
  assign n3247 = ir == 8'b00110011;
  /*# t80_mcode.vhd:898:54 */
  assign n3248 = n3245 | n3247;
  /*# t80_mcode.vhd:903:17 */
  assign n3251 = ir == 8'b00001011;
  /*# t80_mcode.vhd:903:32 */
  assign n3253 = ir == 8'b00011011;
  /*# t80_mcode.vhd:903:32 */
  assign n3254 = n3251 | n3253;
  /*# t80_mcode.vhd:903:43 */
  assign n3256 = ir == 8'b00101011;
  /*# t80_mcode.vhd:903:43 */
  assign n3257 = n3254 | n3256;
  /*# t80_mcode.vhd:903:54 */
  assign n3259 = ir == 8'b00111011;
  /*# t80_mcode.vhd:903:54 */
  assign n3260 = n3257 | n3259;
  /*# t80_mcode.vhd:910:17 */
  assign n3263 = ir == 8'b00000111;
  /*# t80_mcode.vhd:912:25 */
  assign n3265 = ir == 8'b00010111;
  /*# t80_mcode.vhd:912:25 */
  assign n3266 = n3263 | n3265;
  /*# t80_mcode.vhd:914:25 */
  assign n3268 = ir == 8'b00001111;
  /*# t80_mcode.vhd:914:25 */
  assign n3269 = n3266 | n3268;
  /*# t80_mcode.vhd:916:25 */
  assign n3271 = ir == 8'b00011111;
  /*# t80_mcode.vhd:916:25 */
  assign n3272 = n3269 | n3271;
  /*# t80_mcode.vhd:927:30 */
  assign n3273 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:928:25 */
  assign n3275 = n3273 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:931:25 */
  assign n3277 = n3273 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:927:25 */
  assign n3278 = {n3277, n3275};
  /*# t80_mcode.vhd:927:25 */
  always @*
    case (n3278)
      2'b10: n3282 = 1'b1;
      2'b01: n3282 = 1'b1;
      default: n3282 = 1'b0;
    endcase
  /*# t80_mcode.vhd:927:25 */
  always @*
    case (n3278)
      2'b10: n3285 = 1'b1;
      2'b01: n3285 = 1'b0;
      default: n3285 = 1'b0;
    endcase
  /*# t80_mcode.vhd:927:25 */
  always @*
    case (n3278)
      2'b10: n3288 = 1'b0;
      2'b01: n3288 = 1'b1;
      default: n3288 = 1'b0;
    endcase
  /*# t80_mcode.vhd:927:25 */
  always @*
    case (n3278)
      2'b10: n3291 = 1'b1;
      2'b01: n3291 = 1'b0;
      default: n3291 = 1'b0;
    endcase
  /*# t80_mcode.vhd:924:17 */
  assign n3293 = ir == 8'b11000011;
  /*# t80_mcode.vhd:996:38 */
  assign n3295 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:997:33 */
  assign n3297 = n3295 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1003:73 */
  assign n3299 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3304 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3305 = ~n3304;
  /*# t80_mcode.vhd:182:25 */
  assign n3307 = n3299 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3308 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3310 = n3299 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3311 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3312 = ~n3311;
  /*# t80_mcode.vhd:184:25 */
  assign n3314 = n3299 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3315 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3317 = n3299 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3318 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3319 = ~n3318;
  /*# t80_mcode.vhd:186:25 */
  assign n3321 = n3299 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3322 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3324 = n3299 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3325 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3326 = ~n3325;
  /*# t80_mcode.vhd:188:25 */
  assign n3328 = n3299 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3329 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3331 = n3299 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3332 = {n3331, n3328, n3324, n3321, n3317, n3314, n3310, n3307};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3332)
      8'b10000000: n3334 = n3329;
      8'b01000000: n3334 = n3326;
      8'b00100000: n3334 = n3322;
      8'b00010000: n3334 = n3319;
      8'b00001000: n3334 = n3315;
      8'b00000100: n3334 = n3312;
      8'b00000010: n3334 = n3308;
      8'b00000001: n3334 = n3305;
      default: n3334 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1003:41 */
  assign n3337 = n3334 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1000:33 */
  assign n3339 = n3295 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:996:33 */
  assign n3340 = {n3339, n3297};
  /*# t80_mcode.vhd:996:33 */
  always @*
    case (n3340)
      2'b10: n3344 = 1'b1;
      2'b01: n3344 = 1'b1;
      default: n3344 = 1'b0;
    endcase
  /*# t80_mcode.vhd:996:33 */
  always @*
    case (n3340)
      2'b10: n3346 = n3337;
      2'b01: n3346 = 1'b0;
      default: n3346 = 1'b0;
    endcase
  /*# t80_mcode.vhd:996:33 */
  always @*
    case (n3340)
      2'b10: n3349 = 1'b0;
      2'b01: n3349 = 1'b1;
      default: n3349 = 1'b0;
    endcase
  /*# t80_mcode.vhd:996:33 */
  always @*
    case (n3340)
      2'b10: n3352 = 1'b1;
      2'b01: n3352 = 1'b0;
      default: n3352 = 1'b0;
    endcase
  /*# t80_mcode.vhd:937:17 */
  assign n3354 = ir == 8'b11000010;
  /*# t80_mcode.vhd:937:32 */
  assign n3356 = ir == 8'b11001010;
  /*# t80_mcode.vhd:937:32 */
  assign n3357 = n3354 | n3356;
  /*# t80_mcode.vhd:937:43 */
  assign n3359 = ir == 8'b11010010;
  /*# t80_mcode.vhd:937:43 */
  assign n3360 = n3357 | n3359;
  /*# t80_mcode.vhd:937:54 */
  assign n3362 = ir == 8'b11011010;
  /*# t80_mcode.vhd:937:54 */
  assign n3363 = n3360 | n3362;
  /*# t80_mcode.vhd:937:65 */
  assign n3365 = ir == 8'b11100010;
  /*# t80_mcode.vhd:937:65 */
  assign n3366 = n3363 | n3365;
  /*# t80_mcode.vhd:937:76 */
  assign n3368 = ir == 8'b11101010;
  /*# t80_mcode.vhd:937:76 */
  assign n3369 = n3366 | n3368;
  /*# t80_mcode.vhd:937:87 */
  assign n3371 = ir == 8'b11110010;
  /*# t80_mcode.vhd:937:87 */
  assign n3372 = n3369 | n3371;
  /*# t80_mcode.vhd:937:98 */
  assign n3374 = ir == 8'b11111010;
  /*# t80_mcode.vhd:937:98 */
  assign n3375 = n3372 | n3374;
  /*# t80_mcode.vhd:1013:38 */
  assign n3376 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1014:33 */
  assign n3378 = n3376 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1016:33 */
  assign n3380 = n3376 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1013:33 */
  assign n3381 = {n3380, n3378};
  /*# t80_mcode.vhd:1013:33 */
  always @*
    case (n3381)
      2'b10: n3383 = 3'b101;
      2'b01: n3383 = n2000;
      default: n3383 = n2000;
    endcase
  /*# t80_mcode.vhd:1013:33 */
  always @*
    case (n3381)
      2'b10: n3386 = 1'b0;
      2'b01: n3386 = 1'b1;
      default: n3386 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1013:33 */
  always @*
    case (n3381)
      2'b10: n3389 = 1'b1;
      2'b01: n3389 = 1'b0;
      default: n3389 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1013:33 */
  always @*
    case (n3381)
      2'b10: n3392 = 1'b1;
      2'b01: n3392 = 1'b0;
      default: n3392 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1009:17 */
  assign n3394 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1027:38 */
  assign n3395 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1030:45 */
  assign n3396 = f[0]; // extract
  /*# t80_mcode.vhd:1030:54 */
  assign n3397 = ~n3396;
  /*# t80_mcode.vhd:1030:41 */
  assign n3400 = n3397 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1028:33 */
  assign n3402 = n3395 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1033:33 */
  assign n3404 = n3395 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1027:33 */
  assign n3405 = {n3404, n3402};
  /*# t80_mcode.vhd:1027:33 */
  always @*
    case (n3405)
      2'b10: n3407 = 3'b011;
      2'b01: n3407 = n3400;
      default: n3407 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1027:33 */
  always @*
    case (n3405)
      2'b10: n3410 = 3'b101;
      2'b01: n3410 = n2000;
      default: n3410 = n2000;
    endcase
  /*# t80_mcode.vhd:1027:33 */
  always @*
    case (n3405)
      2'b10: n3413 = 1'b0;
      2'b01: n3413 = 1'b1;
      default: n3413 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1027:33 */
  always @*
    case (n3405)
      2'b10: n3416 = 1'b1;
      2'b01: n3416 = 1'b0;
      default: n3416 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1027:33 */
  always @*
    case (n3405)
      2'b10: n3419 = 1'b1;
      2'b01: n3419 = 1'b0;
      default: n3419 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1023:17 */
  assign n3421 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1044:38 */
  assign n3422 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1047:45 */
  assign n3423 = f[0]; // extract
  /*# t80_mcode.vhd:1047:41 */
  assign n3426 = n3423 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1045:33 */
  assign n3428 = n3422 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1050:33 */
  assign n3430 = n3422 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1044:33 */
  assign n3431 = {n3430, n3428};
  /*# t80_mcode.vhd:1044:33 */
  always @*
    case (n3431)
      2'b10: n3433 = 3'b011;
      2'b01: n3433 = n3426;
      default: n3433 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1044:33 */
  always @*
    case (n3431)
      2'b10: n3436 = 3'b101;
      2'b01: n3436 = n2000;
      default: n3436 = n2000;
    endcase
  /*# t80_mcode.vhd:1044:33 */
  always @*
    case (n3431)
      2'b10: n3439 = 1'b0;
      2'b01: n3439 = 1'b1;
      default: n3439 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1044:33 */
  always @*
    case (n3431)
      2'b10: n3442 = 1'b1;
      2'b01: n3442 = 1'b0;
      default: n3442 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1044:33 */
  always @*
    case (n3431)
      2'b10: n3445 = 1'b1;
      2'b01: n3445 = 1'b0;
      default: n3445 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1040:17 */
  assign n3447 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1061:38 */
  assign n3448 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1064:45 */
  assign n3449 = f[6]; // extract
  /*# t80_mcode.vhd:1064:54 */
  assign n3450 = ~n3449;
  /*# t80_mcode.vhd:1064:41 */
  assign n3453 = n3450 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1062:33 */
  assign n3455 = n3448 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1067:33 */
  assign n3457 = n3448 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1061:33 */
  assign n3458 = {n3457, n3455};
  /*# t80_mcode.vhd:1061:33 */
  always @*
    case (n3458)
      2'b10: n3460 = 3'b011;
      2'b01: n3460 = n3453;
      default: n3460 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1061:33 */
  always @*
    case (n3458)
      2'b10: n3463 = 3'b101;
      2'b01: n3463 = n2000;
      default: n3463 = n2000;
    endcase
  /*# t80_mcode.vhd:1061:33 */
  always @*
    case (n3458)
      2'b10: n3466 = 1'b0;
      2'b01: n3466 = 1'b1;
      default: n3466 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1061:33 */
  always @*
    case (n3458)
      2'b10: n3469 = 1'b1;
      2'b01: n3469 = 1'b0;
      default: n3469 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1061:33 */
  always @*
    case (n3458)
      2'b10: n3472 = 1'b1;
      2'b01: n3472 = 1'b0;
      default: n3472 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1057:17 */
  assign n3474 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1078:38 */
  assign n3475 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1081:45 */
  assign n3476 = f[6]; // extract
  /*# t80_mcode.vhd:1081:41 */
  assign n3479 = n3476 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1079:33 */
  assign n3481 = n3475 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1084:33 */
  assign n3483 = n3475 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1078:33 */
  assign n3484 = {n3483, n3481};
  /*# t80_mcode.vhd:1078:33 */
  always @*
    case (n3484)
      2'b10: n3486 = 3'b011;
      2'b01: n3486 = n3479;
      default: n3486 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1078:33 */
  always @*
    case (n3484)
      2'b10: n3489 = 3'b101;
      2'b01: n3489 = n2000;
      default: n3489 = n2000;
    endcase
  /*# t80_mcode.vhd:1078:33 */
  always @*
    case (n3484)
      2'b10: n3492 = 1'b0;
      2'b01: n3492 = 1'b1;
      default: n3492 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1078:33 */
  always @*
    case (n3484)
      2'b10: n3495 = 1'b1;
      2'b01: n3495 = 1'b0;
      default: n3495 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1078:33 */
  always @*
    case (n3484)
      2'b10: n3498 = 1'b1;
      2'b01: n3498 = 1'b0;
      default: n3498 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1074:17 */
  assign n3500 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1091:17 */
  assign n3502 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1100:38 */
  assign n3503 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1101:33 */
  assign n3506 = n3503 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1109:33 */
  assign n3508 = n3503 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1112:33 */
  assign n3510 = n3503 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1100:33 */
  assign n3511 = {n3510, n3508, n3506};
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3511)
      3'b100: n3514 = 3'b101;
      3'b010: n3514 = n2000;
      3'b001: n3514 = 3'b101;
      default: n3514 = n2000;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3511)
      3'b100: n3517 = 1'b0;
      3'b010: n3517 = 1'b1;
      3'b001: n3517 = 1'b0;
      default: n3517 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3511)
      3'b100: n3520 = 1'b0;
      3'b010: n3520 = 1'b0;
      3'b001: n3520 = 1'b1;
      default: n3520 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3511)
      3'b100: n3522 = 3'b000;
      3'b010: n3522 = 3'b000;
      3'b001: n3522 = 3'b000;
      default: n3522 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3511)
      3'b100: n3525 = 4'b0000;
      3'b010: n3525 = 4'b0000;
      3'b001: n3525 = 4'b1010;
      default: n3525 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3511)
      3'b100: n3527 = n2003;
      3'b010: n3527 = n2003;
      3'b001: n3527 = 4'b0010;
      default: n3527 = n2003;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3511)
      3'b100: n3530 = 1'b0;
      3'b010: n3530 = 1'b0;
      3'b001: n3530 = 1'b1;
      default: n3530 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3511)
      3'b100: n3533 = 1'b1;
      3'b010: n3533 = 1'b0;
      3'b001: n3533 = 1'b0;
      default: n3533 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3511)
      3'b100: n3537 = 1'b0;
      3'b010: n3537 = 1'b1;
      3'b001: n3537 = 1'b1;
      default: n3537 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3511)
      3'b100: n3540 = 1'b1;
      3'b010: n3540 = 1'b0;
      3'b001: n3540 = 1'b0;
      default: n3540 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1094:17 */
  assign n3542 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1124:30 */
  assign n3543 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1125:25 */
  assign n3545 = n3543 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1128:25 */
  assign n3547 = n3543 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1135:25 */
  assign n3549 = n3543 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1140:25 */
  assign n3551 = n3543 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1124:25 */
  assign n3552 = {n3551, n3549, n3547, n3545};
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3552)
      4'b1000: n3554 = n2000;
      4'b0100: n3554 = n2000;
      4'b0010: n3554 = 3'b100;
      4'b0001: n3554 = n2000;
      default: n3554 = n2000;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3552)
      4'b1000: n3558 = 1'b0;
      4'b0100: n3558 = 1'b0;
      4'b0010: n3558 = 1'b1;
      4'b0001: n3558 = 1'b1;
      default: n3558 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3552)
      4'b1000: n3562 = 4'b0000;
      4'b0100: n3562 = 4'b1111;
      4'b0010: n3562 = 4'b1111;
      4'b0001: n3562 = 4'b0000;
      default: n3562 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3552)
      4'b1000: n3566 = 4'b0000;
      4'b0100: n3566 = 4'b1100;
      4'b0010: n3566 = 4'b1101;
      4'b0001: n3566 = 4'b0000;
      default: n3566 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3552)
      4'b1000: n3570 = 3'b111;
      4'b0100: n3570 = 3'b101;
      4'b0010: n3570 = 3'b101;
      4'b0001: n3570 = 3'b111;
      default: n3570 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3552)
      4'b1000: n3573 = 1'b1;
      4'b0100: n3573 = 1'b0;
      4'b0010: n3573 = 1'b0;
      4'b0001: n3573 = 1'b0;
      default: n3573 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3552)
      4'b1000: n3576 = 1'b0;
      4'b0100: n3576 = 1'b0;
      4'b0010: n3576 = 1'b0;
      4'b0001: n3576 = 1'b1;
      default: n3576 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3552)
      4'b1000: n3579 = 1'b0;
      4'b0100: n3579 = 1'b0;
      4'b0010: n3579 = 1'b1;
      4'b0001: n3579 = 1'b0;
      default: n3579 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3552)
      4'b1000: n3583 = 1'b1;
      4'b0100: n3583 = 1'b1;
      4'b0010: n3583 = 1'b0;
      4'b0001: n3583 = 1'b0;
      default: n3583 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1121:17 */
  assign n3585 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1149:38 */
  assign n3588 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1150:33 */
  assign n3590 = n3588 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1156:73 */
  assign n3592 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3597 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3598 = ~n3597;
  /*# t80_mcode.vhd:182:25 */
  assign n3600 = n3592 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3601 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3603 = n3592 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3604 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3605 = ~n3604;
  /*# t80_mcode.vhd:184:25 */
  assign n3607 = n3592 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3608 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3610 = n3592 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3611 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3612 = ~n3611;
  /*# t80_mcode.vhd:186:25 */
  assign n3614 = n3592 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3615 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3617 = n3592 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3618 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3619 = ~n3618;
  /*# t80_mcode.vhd:188:25 */
  assign n3621 = n3592 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3622 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3624 = n3592 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3625 = {n3624, n3621, n3617, n3614, n3610, n3607, n3603, n3600};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3625)
      8'b10000000: n3627 = n3622;
      8'b01000000: n3627 = n3619;
      8'b00100000: n3627 = n3615;
      8'b00010000: n3627 = n3612;
      8'b00001000: n3627 = n3608;
      8'b00000100: n3627 = n3605;
      8'b00000010: n3627 = n3601;
      8'b00000001: n3627 = n3598;
      default: n3627 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1156:41 */
  assign n3630 = n3627 ? 3'b101 : 3'b011;
  /*# t80_mcode.vhd:1156:41 */
  assign n3632 = n3627 ? 3'b100 : n2000;
  /*# t80_mcode.vhd:1156:41 */
  assign n3635 = n3627 ? 4'b1111 : 4'b0000;
  /*# t80_mcode.vhd:1156:41 */
  assign n3638 = n3627 ? 4'b1101 : 4'b0000;
  /*# t80_mcode.vhd:1156:41 */
  assign n3641 = n3627 ? 3'b101 : 3'b111;
  /*# t80_mcode.vhd:1153:33 */
  assign n3643 = n3588 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1164:33 */
  assign n3645 = n3588 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1169:33 */
  assign n3647 = n3588 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1149:33 */
  assign n3648 = {n3647, n3645, n3643, n3590};
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3648)
      4'b1000: n3650 = 3'b101;
      4'b0100: n3650 = 3'b101;
      4'b0010: n3650 = n3630;
      4'b0001: n3650 = 3'b101;
      default: n3650 = 3'b101;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3648)
      4'b1000: n3652 = n2000;
      4'b0100: n3652 = n2000;
      4'b0010: n3652 = n3632;
      4'b0001: n3652 = n2000;
      default: n3652 = n2000;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3648)
      4'b1000: n3656 = 1'b0;
      4'b0100: n3656 = 1'b0;
      4'b0010: n3656 = 1'b1;
      4'b0001: n3656 = 1'b1;
      default: n3656 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3648)
      4'b1000: n3659 = 4'b0000;
      4'b0100: n3659 = 4'b1111;
      4'b0010: n3659 = n3635;
      4'b0001: n3659 = 4'b0000;
      default: n3659 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3648)
      4'b1000: n3662 = 4'b0000;
      4'b0100: n3662 = 4'b1100;
      4'b0010: n3662 = n3638;
      4'b0001: n3662 = 4'b0000;
      default: n3662 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3648)
      4'b1000: n3665 = 3'b111;
      4'b0100: n3665 = 3'b101;
      4'b0010: n3665 = n3641;
      4'b0001: n3665 = 3'b111;
      default: n3665 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3648)
      4'b1000: n3668 = 1'b1;
      4'b0100: n3668 = 1'b0;
      4'b0010: n3668 = 1'b0;
      4'b0001: n3668 = 1'b0;
      default: n3668 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3648)
      4'b1000: n3671 = 1'b0;
      4'b0100: n3671 = 1'b0;
      4'b0010: n3671 = 1'b0;
      4'b0001: n3671 = 1'b1;
      default: n3671 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3648)
      4'b1000: n3674 = 1'b0;
      4'b0100: n3674 = 1'b0;
      4'b0010: n3674 = 1'b1;
      4'b0001: n3674 = 1'b0;
      default: n3674 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3648)
      4'b1000: n3678 = 1'b1;
      4'b0100: n3678 = 1'b1;
      4'b0010: n3678 = 1'b0;
      4'b0001: n3678 = 1'b0;
      default: n3678 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1145:17 */
  assign n3680 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1145:32 */
  assign n3682 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1145:32 */
  assign n3683 = n3680 | n3682;
  /*# t80_mcode.vhd:1145:43 */
  assign n3685 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1145:43 */
  assign n3686 = n3683 | n3685;
  /*# t80_mcode.vhd:1145:54 */
  assign n3688 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1145:54 */
  assign n3689 = n3686 | n3688;
  /*# t80_mcode.vhd:1145:65 */
  assign n3691 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1145:65 */
  assign n3692 = n3689 | n3691;
  /*# t80_mcode.vhd:1145:76 */
  assign n3694 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1145:76 */
  assign n3695 = n3692 | n3694;
  /*# t80_mcode.vhd:1145:87 */
  assign n3697 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1145:87 */
  assign n3698 = n3695 | n3697;
  /*# t80_mcode.vhd:1145:98 */
  assign n3700 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1145:98 */
  assign n3701 = n3698 | n3700;
  /*# t80_mcode.vhd:1178:30 */
  assign n3702 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1179:25 */
  assign n3704 = n3702 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1182:25 */
  assign n3706 = n3702 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1186:25 */
  assign n3708 = n3702 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1178:25 */
  assign n3709 = {n3708, n3706, n3704};
  /*# t80_mcode.vhd:1178:25 */
  always @*
    case (n3709)
      3'b100: n3713 = 4'b0111;
      3'b010: n3713 = 4'b0111;
      3'b001: n3713 = 4'b0000;
      default: n3713 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1178:25 */
  always @*
    case (n3709)
      3'b100: n3717 = 3'b111;
      3'b010: n3717 = 3'b101;
      3'b001: n3717 = 3'b101;
      default: n3717 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1178:25 */
  always @*
    case (n3709)
      3'b100: n3720 = 1'b1;
      3'b010: n3720 = 1'b0;
      3'b001: n3720 = 1'b0;
      default: n3720 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1178:25 */
  always @*
    case (n3709)
      3'b100: n3723 = 1'b0;
      3'b010: n3723 = 1'b1;
      3'b001: n3723 = 1'b0;
      default: n3723 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1175:17 */
  assign n3725 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1262:38 */
  assign n3727 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1264:73 */
  assign n3729 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3734 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3735 = ~n3734;
  /*# t80_mcode.vhd:182:25 */
  assign n3737 = n3729 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3738 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3740 = n3729 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3741 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3742 = ~n3741;
  /*# t80_mcode.vhd:184:25 */
  assign n3744 = n3729 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3745 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3747 = n3729 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3748 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3749 = ~n3748;
  /*# t80_mcode.vhd:186:25 */
  assign n3751 = n3729 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3752 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3754 = n3729 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3755 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3756 = ~n3755;
  /*# t80_mcode.vhd:188:25 */
  assign n3758 = n3729 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3759 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3761 = n3729 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3762 = {n3761, n3758, n3754, n3751, n3747, n3744, n3740, n3737};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3762)
      8'b10000000: n3764 = n3759;
      8'b01000000: n3764 = n3756;
      8'b00100000: n3764 = n3752;
      8'b00010000: n3764 = n3749;
      8'b00001000: n3764 = n3745;
      8'b00000100: n3764 = n3742;
      8'b00000010: n3764 = n3738;
      8'b00000001: n3764 = n3735;
      default: n3764 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1264:41 */
  assign n3767 = n3764 ? 3'b011 : 3'b001;
  /*# t80_mcode.vhd:1264:41 */
  assign n3770 = n3764 ? 3'b101 : 3'b111;
  /*# t80_mcode.vhd:1263:33 */
  assign n3772 = n3727 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1270:33 */
  assign n3774 = n3727 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1274:33 */
  assign n3776 = n3727 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1262:33 */
  assign n3777 = {n3776, n3774, n3772};
  /*# t80_mcode.vhd:1262:33 */
  always @*
    case (n3777)
      3'b100: n3779 = 3'b011;
      3'b010: n3779 = 3'b011;
      3'b001: n3779 = n3767;
      default: n3779 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1262:33 */
  always @*
    case (n3777)
      3'b100: n3782 = n2000;
      3'b010: n3782 = n2000;
      3'b001: n3782 = 3'b101;
      default: n3782 = n2000;
    endcase
  /*# t80_mcode.vhd:1262:33 */
  always @*
    case (n3777)
      3'b100: n3786 = 4'b0111;
      3'b010: n3786 = 4'b0111;
      3'b001: n3786 = 4'b0000;
      default: n3786 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1262:33 */
  always @*
    case (n3777)
      3'b100: n3789 = 3'b111;
      3'b010: n3789 = 3'b101;
      3'b001: n3789 = n3770;
      default: n3789 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1262:33 */
  always @*
    case (n3777)
      3'b100: n3792 = 1'b1;
      3'b010: n3792 = 1'b0;
      3'b001: n3792 = 1'b0;
      default: n3792 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1262:33 */
  always @*
    case (n3777)
      3'b100: n3795 = 1'b0;
      3'b010: n3795 = 1'b1;
      3'b001: n3795 = 1'b0;
      default: n3795 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1191:17 */
  assign n3797 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1191:32 */
  assign n3799 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1191:32 */
  assign n3800 = n3797 | n3799;
  /*# t80_mcode.vhd:1191:43 */
  assign n3802 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1191:43 */
  assign n3803 = n3800 | n3802;
  /*# t80_mcode.vhd:1191:54 */
  assign n3805 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1191:54 */
  assign n3806 = n3803 | n3805;
  /*# t80_mcode.vhd:1191:65 */
  assign n3808 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1191:65 */
  assign n3809 = n3806 | n3808;
  /*# t80_mcode.vhd:1191:76 */
  assign n3811 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1191:76 */
  assign n3812 = n3809 | n3811;
  /*# t80_mcode.vhd:1191:87 */
  assign n3814 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1191:87 */
  assign n3815 = n3812 | n3814;
  /*# t80_mcode.vhd:1191:98 */
  assign n3817 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1191:98 */
  assign n3818 = n3815 | n3817;
  /*# t80_mcode.vhd:1283:30 */
  assign n3819 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1284:25 */
  assign n3821 = n3819 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1289:25 */
  assign n3823 = n3819 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1294:25 */
  assign n3825 = n3819 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1283:25 */
  assign n3826 = {n3825, n3823, n3821};
  /*# t80_mcode.vhd:1283:25 */
  always @*
    case (n3826)
      3'b100: n3828 = n2000;
      3'b010: n3828 = n2000;
      3'b001: n3828 = 3'b101;
      default: n3828 = n2000;
    endcase
  /*# t80_mcode.vhd:1283:25 */
  always @*
    case (n3826)
      3'b100: n3832 = 4'b0000;
      3'b010: n3832 = 4'b1111;
      3'b001: n3832 = 4'b1111;
      default: n3832 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1283:25 */
  always @*
    case (n3826)
      3'b100: n3836 = 4'b0000;
      3'b010: n3836 = 4'b1100;
      3'b001: n3836 = 4'b1101;
      default: n3836 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1283:25 */
  always @*
    case (n3826)
      3'b100: n3840 = 3'b111;
      3'b010: n3840 = 3'b101;
      3'b001: n3840 = 3'b101;
      default: n3840 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1283:25 */
  always @*
    case (n3826)
      3'b100: n3843 = 1'b1;
      3'b010: n3843 = 1'b0;
      3'b001: n3843 = 1'b0;
      default: n3843 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1283:25 */
  always @*
    case (n3826)
      3'b100: n3847 = 1'b1;
      3'b010: n3847 = 1'b1;
      3'b001: n3847 = 1'b0;
      default: n3847 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1280:17 */
  assign n3849 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1280:32 */
  assign n3851 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1280:32 */
  assign n3852 = n3849 | n3851;
  /*# t80_mcode.vhd:1280:43 */
  assign n3854 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1280:43 */
  assign n3855 = n3852 | n3854;
  /*# t80_mcode.vhd:1280:54 */
  assign n3857 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1280:54 */
  assign n3858 = n3855 | n3857;
  /*# t80_mcode.vhd:1280:65 */
  assign n3860 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1280:65 */
  assign n3861 = n3858 | n3860;
  /*# t80_mcode.vhd:1280:76 */
  assign n3863 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1280:76 */
  assign n3864 = n3861 | n3863;
  /*# t80_mcode.vhd:1280:87 */
  assign n3866 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1280:87 */
  assign n3867 = n3864 | n3866;
  /*# t80_mcode.vhd:1280:98 */
  assign n3869 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1280:98 */
  assign n3870 = n3867 | n3869;
  /*# t80_mcode.vhd:1305:38 */
  assign n3871 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1306:33 */
  assign n3873 = n3871 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1309:33 */
  assign n3875 = n3871 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1305:33 */
  assign n3876 = {n3875, n3873};
  /*# t80_mcode.vhd:1305:33 */
  always @*
    case (n3876)
      2'b10: n3879 = 1'b0;
      2'b01: n3879 = 1'b1;
      default: n3879 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1305:33 */
  always @*
    case (n3876)
      2'b10: n3882 = 1'b1;
      2'b01: n3882 = 1'b0;
      default: n3882 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1305:33 */
  always @*
    case (n3876)
      2'b10: n3885 = 3'b111;
      2'b01: n3885 = 3'b100;
      default: n3885 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1305:33 */
  always @*
    case (n3876)
      2'b10: n3888 = 1'b1;
      2'b01: n3888 = 1'b0;
      default: n3888 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1301:17 */
  assign n3890 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1319:38 */
  assign n3891 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1320:33 */
  assign n3893 = n3891 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1324:33 */
  assign n3895 = n3891 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1319:33 */
  assign n3896 = {n3895, n3893};
  /*# t80_mcode.vhd:1319:33 */
  always @*
    case (n3896)
      2'b10: n3899 = 1'b0;
      2'b01: n3899 = 1'b1;
      default: n3899 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1319:33 */
  always @*
    case (n3896)
      2'b10: n3902 = 4'b0000;
      2'b01: n3902 = 4'b0111;
      default: n3902 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1319:33 */
  always @*
    case (n3896)
      2'b10: n3905 = 3'b111;
      2'b01: n3905 = 3'b100;
      default: n3905 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1319:33 */
  always @*
    case (n3896)
      2'b10: n3908 = 1'b1;
      2'b01: n3908 = 1'b0;
      default: n3908 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1319:33 */
  always @*
    case (n3896)
      2'b10: n3911 = 1'b1;
      2'b01: n3911 = 1'b0;
      default: n3911 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1315:17 */
  assign n3913 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1337:17 */
  assign n3915 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1342:17 */
  assign n3917 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1347:17 */
  assign n3919 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1347:32 */
  assign n3921 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1347:32 */
  assign n3922 = n3919 | n3921;
  /*# t80_mcode.vhd:271:17 */
  assign n3923 = {n3922, n3917, n3915, n3913, n3890, n3870, n3818, n3725, n3701, n3585, n3542, n3502, n3500, n3474, n3447, n3421, n3394, n3375, n3293, n3272, n3260, n3248, n3236, n3147, n3145, n3143, n3141, n3042, n3040, n3038, n3036, n3033, n2998, n2978, n2943, n2923, n2884, n2841, n2673, n2624, n2622, n2620, n2618, n2565, n2516, n2514, n2477, n2440, n2393, n2364, n2344, n2324, n2301, n2287, n2273, n2251, n2214, n2180, n2149};
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n3956 = 3'b001;
      59'b01000000000000000000000000000000000000000000000000000000000: n3956 = 3'b001;
      59'b00100000000000000000000000000000000000000000000000000000000: n3956 = 3'b001;
      59'b00010000000000000000000000000000000000000000000000000000000: n3956 = 3'b011;
      59'b00001000000000000000000000000000000000000000000000000000000: n3956 = 3'b011;
      59'b00000100000000000000000000000000000000000000000000000000000: n3956 = 3'b011;
      59'b00000010000000000000000000000000000000000000000000000000000: n3956 = n3779;
      59'b00000001000000000000000000000000000000000000000000000000000: n3956 = 3'b011;
      59'b00000000100000000000000000000000000000000000000000000000000: n3956 = n3650;
      59'b00000000010000000000000000000000000000000000000000000000000: n3956 = 3'b101;
      59'b00000000001000000000000000000000000000000000000000000000000: n3956 = 3'b011;
      59'b00000000000100000000000000000000000000000000000000000000000: n3956 = 3'b001;
      59'b00000000000010000000000000000000000000000000000000000000000: n3956 = n3486;
      59'b00000000000001000000000000000000000000000000000000000000000: n3956 = n3460;
      59'b00000000000000100000000000000000000000000000000000000000000: n3956 = n3433;
      59'b00000000000000010000000000000000000000000000000000000000000: n3956 = n3407;
      59'b00000000000000001000000000000000000000000000000000000000000: n3956 = 3'b011;
      59'b00000000000000000100000000000000000000000000000000000000000: n3956 = 3'b011;
      59'b00000000000000000010000000000000000000000000000000000000000: n3956 = 3'b011;
      59'b00000000000000000001000000000000000000000000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000100000000000000000000000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000010000000000000000000000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000001000000000000000000000000000000000000: n3956 = 3'b011;
      59'b00000000000000000000000100000000000000000000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000000010000000000000000000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000000001000000000000000000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000000000100000000000000000000000000000000: n3956 = n3128;
      59'b00000000000000000000000000010000000000000000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000000000001000000000000000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000000000000100000000000000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000000000000010000000000000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000000000000001000000000000000000000000000: n3956 = 3'b011;
      59'b00000000000000000000000000000000100000000000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000000000000000010000000000000000000000000: n3956 = 3'b011;
      59'b00000000000000000000000000000000001000000000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000000000000000000100000000000000000000000: n3956 = 3'b010;
      59'b00000000000000000000000000000000000010000000000000000000000: n3956 = 3'b010;
      59'b00000000000000000000000000000000000001000000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000000000000000000000100000000000000000000: n3956 = 3'b101;
      59'b00000000000000000000000000000000000000010000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000000000000000000000001000000000000000000: n3956 = 3'b001;
      59'b00000000000000000000000000000000000000000100000000000000000: n3956 = 3'b001;
      59'b00000000000000000000000000000000000000000010000000000000000: n3956 = 3'b011;
      59'b00000000000000000000000000000000000000000001000000000000000: n3956 = 3'b011;
      59'b00000000000000000000000000000000000000000000100000000000000: n3956 = 3'b001;
      59'b00000000000000000000000000000000000000000000010000000000000: n3956 = 3'b101;
      59'b00000000000000000000000000000000000000000000001000000000000: n3956 = 3'b101;
      59'b00000000000000000000000000000000000000000000000100000000000: n3956 = 3'b011;
      59'b00000000000000000000000000000000000000000000000010000000000: n3956 = 3'b100;
      59'b00000000000000000000000000000000000000000000000001000000000: n3956 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000100000000: n3956 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000010000000: n3956 = 3'b100;
      59'b00000000000000000000000000000000000000000000000000001000000: n3956 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000100000: n3956 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000010000: n3956 = 3'b011;
      59'b00000000000000000000000000000000000000000000000000000001000: n3956 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000100: n3956 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000010: n3956 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000001: n3956 = 3'b001;
      default: n3956 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n3961 = n2000;
      59'b01000000000000000000000000000000000000000000000000000000000: n3961 = n2000;
      59'b00100000000000000000000000000000000000000000000000000000000: n3961 = n2000;
      59'b00010000000000000000000000000000000000000000000000000000000: n3961 = n2000;
      59'b00001000000000000000000000000000000000000000000000000000000: n3961 = n2000;
      59'b00000100000000000000000000000000000000000000000000000000000: n3961 = n3828;
      59'b00000010000000000000000000000000000000000000000000000000000: n3961 = n3782;
      59'b00000001000000000000000000000000000000000000000000000000000: n3961 = n2000;
      59'b00000000100000000000000000000000000000000000000000000000000: n3961 = n3652;
      59'b00000000010000000000000000000000000000000000000000000000000: n3961 = n3554;
      59'b00000000001000000000000000000000000000000000000000000000000: n3961 = n3514;
      59'b00000000000100000000000000000000000000000000000000000000000: n3961 = n2000;
      59'b00000000000010000000000000000000000000000000000000000000000: n3961 = n3489;
      59'b00000000000001000000000000000000000000000000000000000000000: n3961 = n3463;
      59'b00000000000000100000000000000000000000000000000000000000000: n3961 = n3436;
      59'b00000000000000010000000000000000000000000000000000000000000: n3961 = n3410;
      59'b00000000000000001000000000000000000000000000000000000000000: n3961 = n3383;
      59'b00000000000000000100000000000000000000000000000000000000000: n3961 = n2000;
      59'b00000000000000000010000000000000000000000000000000000000000: n3961 = n2000;
      59'b00000000000000000001000000000000000000000000000000000000000: n3961 = n2000;
      59'b00000000000000000000100000000000000000000000000000000000000: n3961 = 3'b110;
      59'b00000000000000000000010000000000000000000000000000000000000: n3961 = 3'b110;
      59'b00000000000000000000001000000000000000000000000000000000000: n3961 = n3195;
      59'b00000000000000000000000100000000000000000000000000000000000: n3961 = n2000;
      59'b00000000000000000000000010000000000000000000000000000000000: n3961 = n2000;
      59'b00000000000000000000000001000000000000000000000000000000000: n3961 = n2000;
      59'b00000000000000000000000000100000000000000000000000000000000: n3961 = n3129;
      59'b00000000000000000000000000010000000000000000000000000000000: n3961 = n2000;
      59'b00000000000000000000000000001000000000000000000000000000000: n3961 = n2000;
      59'b00000000000000000000000000000100000000000000000000000000000: n3961 = n2000;
      59'b00000000000000000000000000000010000000000000000000000000000: n3961 = n2000;
      59'b00000000000000000000000000000001000000000000000000000000000: n3961 = n3008;
      59'b00000000000000000000000000000000100000000000000000000000000: n3961 = n2000;
      59'b00000000000000000000000000000000010000000000000000000000000: n3961 = n2953;
      59'b00000000000000000000000000000000001000000000000000000000000: n3961 = n2000;
      59'b00000000000000000000000000000000000100000000000000000000000: n3961 = n2000;
      59'b00000000000000000000000000000000000010000000000000000000000: n3961 = n2000;
      59'b00000000000000000000000000000000000001000000000000000000000: n3961 = n2000;
      59'b00000000000000000000000000000000000000100000000000000000000: n3961 = n2639;
      59'b00000000000000000000000000000000000000010000000000000000000: n3961 = n2000;
      59'b00000000000000000000000000000000000000001000000000000000000: n3961 = n2000;
      59'b00000000000000000000000000000000000000000100000000000000000: n3961 = n2000;
      59'b00000000000000000000000000000000000000000010000000000000000: n3961 = n2000;
      59'b00000000000000000000000000000000000000000001000000000000000: n3961 = n2540;
      59'b00000000000000000000000000000000000000000000100000000000000: n3961 = 3'b110;
      59'b00000000000000000000000000000000000000000000010000000000000: n3961 = n2000;
      59'b00000000000000000000000000000000000000000000001000000000000: n3961 = n2000;
      59'b00000000000000000000000000000000000000000000000100000000000: n3961 = n2000;
      59'b00000000000000000000000000000000000000000000000010000000000: n3961 = n2000;
      59'b00000000000000000000000000000000000000000000000001000000000: n3961 = n2000;
      59'b00000000000000000000000000000000000000000000000000100000000: n3961 = n2000;
      59'b00000000000000000000000000000000000000000000000000010000000: n3961 = n2000;
      59'b00000000000000000000000000000000000000000000000000001000000: n3961 = n2000;
      59'b00000000000000000000000000000000000000000000000000000100000: n3961 = n2000;
      59'b00000000000000000000000000000000000000000000000000000010000: n3961 = n2000;
      59'b00000000000000000000000000000000000000000000000000000001000: n3961 = n2000;
      59'b00000000000000000000000000000000000000000000000000000000100: n3961 = n2000;
      59'b00000000000000000000000000000000000000000000000000000000010: n3961 = n2000;
      59'b00000000000000000000000000000000000000000000000000000000001: n3961 = n2000;
      default: n3961 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n3967 = 2'b11;
      59'b01000000000000000000000000000000000000000000000000000000000: n3967 = 2'b10;
      59'b00100000000000000000000000000000000000000000000000000000000: n3967 = 2'b01;
      59'b00010000000000000000000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000010000000000000000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000010000000000000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000001000000000000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000010000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000010000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000100000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n3967 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n3967 = 2'b00;
      default: n3967 = 2'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3970 = n3899;
      59'b00001000000000000000000000000000000000000000000000000000000: n3970 = n3879;
      59'b00000100000000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3970 = n3656;
      59'b00000000010000000000000000000000000000000000000000000000000: n3970 = n3558;
      59'b00000000001000000000000000000000000000000000000000000000000: n3970 = n3517;
      59'b00000000000100000000000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3970 = n3492;
      59'b00000000000001000000000000000000000000000000000000000000000: n3970 = n3466;
      59'b00000000000000100000000000000000000000000000000000000000000: n3970 = n3439;
      59'b00000000000000010000000000000000000000000000000000000000000: n3970 = n3413;
      59'b00000000000000001000000000000000000000000000000000000000000: n3970 = n3386;
      59'b00000000000000000100000000000000000000000000000000000000000: n3970 = n3344;
      59'b00000000000000000010000000000000000000000000000000000000000: n3970 = n3282;
      59'b00000000000000000001000000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3970 = n3131;
      59'b00000000000000000000000000010000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3970 = n2890;
      59'b00000000000000000000000000000000000010000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3970 = n2491;
      59'b00000000000000000000000000000000000000000000001000000000000: n3970 = n2456;
      59'b00000000000000000000000000000000000000000000000100000000000: n3970 = n2421;
      59'b00000000000000000000000000000000000000000000000010000000000: n3970 = n2376;
      59'b00000000000000000000000000000000000000000000000001000000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3970 = n2313;
      59'b00000000000000000000000000000000000000000000000000001000000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3970 = n2261;
      59'b00000000000000000000000000000000000000000000000000000001000: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3970 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3970 = n2155;
      59'b00000000000000000000000000000000000000000000000000000000001: n3970 = 1'b0;
      default: n3970 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3973 = n2494;
      59'b00000000000000000000000000000000000000000000001000000000000: n3973 = n2459;
      59'b00000000000000000000000000000000000000000000000100000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3973 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3973 = 1'b0;
      default: n3973 = 1'bX;
    endcase
  /*# t80_mcode.vhd:534:25 */
  assign n3974 = n2544[1:0]; // extract
  /*# t80_mcode.vhd:564:25 */
  assign n3975 = n2595[1:0]; // extract
  /*# t80_mcode.vhd:647:33 */
  assign n3976 = n2643[1:0]; // extract
  /*# t80_mcode.vhd:805:25 */
  assign n3977 = n3132[1:0]; // extract
  /*# t80_mcode.vhd:1124:25 */
  assign n3978 = n3562[1:0]; // extract
  /*# t80_mcode.vhd:1149:33 */
  assign n3979 = n3659[1:0]; // extract
  /*# t80_mcode.vhd:1178:25 */
  assign n3980 = n3713[1:0]; // extract
  /*# t80_mcode.vhd:1262:33 */
  assign n3981 = n3786[1:0]; // extract
  /*# t80_mcode.vhd:1283:25 */
  assign n3982 = n3832[1:0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n3985 = n3982;
      59'b00000010000000000000000000000000000000000000000000000000000: n3985 = n3981;
      59'b00000001000000000000000000000000000000000000000000000000000: n3985 = n3980;
      59'b00000000100000000000000000000000000000000000000000000000000: n3985 = n3979;
      59'b00000000010000000000000000000000000000000000000000000000000: n3985 = n3978;
      59'b00000000001000000000000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n3985 = n1995;
      59'b00000000000000000000010000000000000000000000000000000000000: n3985 = n1995;
      59'b00000000000000000000001000000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n3985 = n3977;
      59'b00000000000000000000000000010000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n3985 = n3976;
      59'b00000000000000000000000000000000000000010000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n3985 = n3975;
      59'b00000000000000000000000000000000000000000001000000000000000: n3985 = n3974;
      59'b00000000000000000000000000000000000000000000100000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n3985 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n3985 = 2'b00;
      default: n3985 = 2'bX;
    endcase
  /*# t80_mcode.vhd:534:25 */
  assign n3986 = n2544[3:2]; // extract
  /*# t80_mcode.vhd:564:25 */
  assign n3987 = n2595[3:2]; // extract
  /*# t80_mcode.vhd:647:33 */
  assign n3988 = n2643[3:2]; // extract
  /*# t80_mcode.vhd:805:25 */
  assign n3989 = n3132[3:2]; // extract
  /*# t80_mcode.vhd:1124:25 */
  assign n3990 = n3562[3:2]; // extract
  /*# t80_mcode.vhd:1149:33 */
  assign n3991 = n3659[3:2]; // extract
  /*# t80_mcode.vhd:1178:25 */
  assign n3992 = n3713[3:2]; // extract
  /*# t80_mcode.vhd:1262:33 */
  assign n3993 = n3786[3:2]; // extract
  /*# t80_mcode.vhd:1283:25 */
  assign n3994 = n3832[3:2]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n3997 = n3994;
      59'b00000010000000000000000000000000000000000000000000000000000: n3997 = n3993;
      59'b00000001000000000000000000000000000000000000000000000000000: n3997 = n3992;
      59'b00000000100000000000000000000000000000000000000000000000000: n3997 = n3991;
      59'b00000000010000000000000000000000000000000000000000000000000: n3997 = n3990;
      59'b00000000001000000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n3997 = 2'b11;
      59'b00000000000000000000010000000000000000000000000000000000000: n3997 = 2'b01;
      59'b00000000000000000000001000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n3997 = n3989;
      59'b00000000000000000000000000010000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n3997 = n3988;
      59'b00000000000000000000000000000000000000010000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n3997 = n3987;
      59'b00000000000000000000000000000000000000000001000000000000000: n3997 = n3986;
      59'b00000000000000000000000000000000000000000000100000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n3997 = 2'b00;
      default: n3997 = 2'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4006 = n3520;
      59'b00000000000100000000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4006 = 1'b1;
      59'b00000000000000000000100000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4006 = n3199;
      59'b00000000000000000000000100000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4006 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4006 = 1'b1;
      59'b00000000000000000000000000000001000000000000000000000000000: n4006 = n3011;
      59'b00000000000000000000000000000000100000000000000000000000000: n4006 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4006 = n2956;
      59'b00000000000000000000000000000000001000000000000000000000000: n4006 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4006 = n2893;
      59'b00000000000000000000000000000000000010000000000000000000000: n4006 = n2851;
      59'b00000000000000000000000000000000000001000000000000000000000: n4006 = 1'b1;
      59'b00000000000000000000000000000000000000100000000000000000000: n4006 = n2647;
      59'b00000000000000000000000000000000000000010000000000000000000: n4006 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4006 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4006 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4006 = n2599;
      59'b00000000000000000000000000000000000000000001000000000000000: n4006 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4006 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4006 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4006 = n2463;
      59'b00000000000000000000000000000000000000000000000100000000000: n4006 = n2425;
      59'b00000000000000000000000000000000000000000000000010000000000: n4006 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4006 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4006 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4006 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4006 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4006 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4006 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4006 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4006 = n2189;
      59'b00000000000000000000000000000000000000000000000000000000010: n4006 = n2158;
      59'b00000000000000000000000000000000000000000000000000000000001: n4006 = 1'b1;
      default: n4006 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4009 = n3882;
      59'b00000100000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4009 = n2316;
      59'b00000000000000000000000000000000000000000000000000001000000: n4009 = n2296;
      59'b00000000000000000000000000000000000000000000000000000100000: n4009 = n2282;
      59'b00000000000000000000000000000000000000000000000000000010000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4009 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4009 = 1'b0;
      default: n4009 = 1'bX;
    endcase
  /*# t80_mcode.vhd:647:33 */
  assign n4010 = n2651[2:0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b01000000000000000000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00100000000000000000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00010000000000000000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00001000000000000000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000100000000000000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000010000000000000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000001000000000000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000100000000000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000010000000000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000001000000000000000000000000000000000000000000000000: n4013 = n3522;
      59'b00000000000100000000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000010000000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000001000000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000100000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000010000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000001000000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000000100000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000000010000000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000000001000000000000000000000000000000000000000: n4013 = 3'b111;
      59'b00000000000000000000100000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000000000010000000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000000000001000000000000000000000000000000000000: n4013 = n3201;
      59'b00000000000000000000000100000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000000000000010000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000000000000001000000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000000000000000100000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000000000000000010000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000000000000000001000000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000000000000000000100000000000000000000000000000: n4013 = 3'b000;
      59'b00000000000000000000000000000010000000000000000000000000000: n4013 = 3'b111;
      59'b00000000000000000000000000000001000000000000000000000000000: n4013 = n3013;
      59'b00000000000000000000000000000000100000000000000000000000000: n4013 = n1993;
      59'b00000000000000000000000000000000010000000000000000000000000: n4013 = n2958;
      59'b00000000000000000000000000000000001000000000000000000000000: n4013 = n1993;
      59'b00000000000000000000000000000000000100000000000000000000000: n4013 = n2895;
      59'b00000000000000000000000000000000000010000000000000000000000: n4013 = n2853;
      59'b00000000000000000000000000000000000001000000000000000000000: n4013 = 3'b111;
      59'b00000000000000000000000000000000000000100000000000000000000: n4013 = n4010;
      59'b00000000000000000000000000000000000000010000000000000000000: n4013 = 3'b000;
      59'b00000000000000000000000000000000000000001000000000000000000: n4013 = 3'b000;
      59'b00000000000000000000000000000000000000000100000000000000000: n4013 = 3'b000;
      59'b00000000000000000000000000000000000000000010000000000000000: n4013 = n2601;
      59'b00000000000000000000000000000000000000000001000000000000000: n4013 = 3'b000;
      59'b00000000000000000000000000000000000000000000100000000000000: n4013 = 3'b000;
      59'b00000000000000000000000000000000000000000000010000000000000: n4013 = 3'b000;
      59'b00000000000000000000000000000000000000000000001000000000000: n4013 = n2465;
      59'b00000000000000000000000000000000000000000000000100000000000: n4013 = n2427;
      59'b00000000000000000000000000000000000000000000000010000000000: n4013 = 3'b000;
      59'b00000000000000000000000000000000000000000000000001000000000: n4013 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000100000000: n4013 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000010000000: n4013 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000001000000: n4013 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000100000: n4013 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000010000: n4013 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000001000: n4013 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000000100: n4013 = n2191;
      59'b00000000000000000000000000000000000000000000000000000000010: n4013 = n2160;
      59'b00000000000000000000000000000000000000000000000000000000001: n4013 = n1993;
      default: n4013 = 3'bX;
    endcase
  /*# t80_mcode.vhd:647:33 */
  assign n4014 = n2651[3]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4017 = n4014;
      59'b00000000000000000000000000000000000000010000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4017 = n2603;
      59'b00000000000000000000000000000000000000000001000000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4017 = n2429;
      59'b00000000000000000000000000000000000000000000000010000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4017 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4017 = 1'b0;
      default: n4017 = 1'bX;
    endcase
  /*# t80_mcode.vhd:203:26 */
  assign n4018 = n1994[0]; // extract
  /*# t80_mcode.vhd:309:25 */
  assign n4019 = n2223[0]; // extract
  /*# t80_mcode.vhd:321:25 */
  assign n4020 = n2263[0]; // extract
  /*# t80_mcode.vhd:381:25 */
  assign n4021 = n2333[0]; // extract
  /*# t80_mcode.vhd:393:25 */
  assign n4022 = n2353[0]; // extract
  /*# t80_mcode.vhd:418:33 */
  assign n4023 = n2379[0]; // extract
  /*# t80_mcode.vhd:508:33 */
  assign n4024 = n2498[0]; // extract
  /*# t80_mcode.vhd:534:25 */
  assign n4025 = n2546[0]; // extract
  /*# t80_mcode.vhd:647:33 */
  assign n4026 = n2655[0]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n4027 = n1994[0]; // extract
  /*# t80_mcode.vhd:706:25 */
  assign n4028 = n2855[0]; // extract
  /*# t80_mcode.vhd:726:25 */
  assign n4029 = n2897[0]; // extract
  /*# t80_mcode.vhd:744:25 */
  assign n4031 = n2961[0]; // extract
  /*# t80_mcode.vhd:771:25 */
  assign n4033 = n3016[0]; // extract
  /*# t80_mcode.vhd:805:25 */
  assign n4034 = n3133[0]; // extract
  /*# t80_mcode.vhd:1100:33 */
  assign n4035 = n3525[0]; // extract
  /*# t80_mcode.vhd:1124:25 */
  assign n4036 = n3566[0]; // extract
  /*# t80_mcode.vhd:1149:33 */
  assign n4037 = n3662[0]; // extract
  /*# t80_mcode.vhd:1283:25 */
  assign n4038 = n3836[0]; // extract
  /*# t80_mcode.vhd:1319:33 */
  assign n4039 = n3902[0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4042 = n4039;
      59'b00001000000000000000000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4042 = n4038;
      59'b00000010000000000000000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4042 = n4037;
      59'b00000000010000000000000000000000000000000000000000000000000: n4042 = n4036;
      59'b00000000001000000000000000000000000000000000000000000000000: n4042 = n4035;
      59'b00000000000100000000000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4042 = n3203;
      59'b00000000000000000000000100000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4042 = n4034;
      59'b00000000000000000000000000010000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4042 = n4033;
      59'b00000000000000000000000000000000100000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4042 = n4031;
      59'b00000000000000000000000000000000001000000000000000000000000: n4042 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4042 = n4029;
      59'b00000000000000000000000000000000000010000000000000000000000: n4042 = n4028;
      59'b00000000000000000000000000000000000001000000000000000000000: n4042 = n4027;
      59'b00000000000000000000000000000000000000100000000000000000000: n4042 = n4026;
      59'b00000000000000000000000000000000000000010000000000000000000: n4042 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4042 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4042 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4042 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4042 = n4025;
      59'b00000000000000000000000000000000000000000000100000000000000: n4042 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4042 = n4024;
      59'b00000000000000000000000000000000000000000000001000000000000: n4042 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4042 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4042 = n4023;
      59'b00000000000000000000000000000000000000000000000001000000000: n4042 = n4022;
      59'b00000000000000000000000000000000000000000000000000100000000: n4042 = n4021;
      59'b00000000000000000000000000000000000000000000000000010000000: n4042 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4042 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4042 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4042 = n4020;
      59'b00000000000000000000000000000000000000000000000000000001000: n4042 = n4019;
      59'b00000000000000000000000000000000000000000000000000000000100: n4042 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4042 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4042 = n4018;
      default: n4042 = 1'bX;
    endcase
  /*# t80_mcode.vhd:203:26 */
  assign n4043 = n1994[2:1]; // extract
  /*# t80_mcode.vhd:309:25 */
  assign n4044 = n2223[2:1]; // extract
  /*# t80_mcode.vhd:321:25 */
  assign n4045 = n2263[2:1]; // extract
  /*# t80_mcode.vhd:381:25 */
  assign n4046 = n2333[2:1]; // extract
  /*# t80_mcode.vhd:393:25 */
  assign n4047 = n2353[2:1]; // extract
  /*# t80_mcode.vhd:418:33 */
  assign n4048 = n2379[2:1]; // extract
  /*# t80_mcode.vhd:508:33 */
  assign n4049 = n2498[2:1]; // extract
  /*# t80_mcode.vhd:534:25 */
  assign n4050 = n2546[2:1]; // extract
  /*# t80_mcode.vhd:647:33 */
  assign n4051 = n2655[2:1]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n4052 = n1994[2:1]; // extract
  /*# t80_mcode.vhd:706:25 */
  assign n4053 = n2855[2:1]; // extract
  /*# t80_mcode.vhd:726:25 */
  assign n4054 = n2897[2:1]; // extract
  /*# t80_mcode.vhd:744:25 */
  assign n4056 = n2961[2:1]; // extract
  /*# t80_mcode.vhd:771:25 */
  assign n4058 = n3016[2:1]; // extract
  /*# t80_mcode.vhd:805:25 */
  assign n4059 = n3133[2:1]; // extract
  /*# t80_mcode.vhd:1100:33 */
  assign n4060 = n3525[2:1]; // extract
  /*# t80_mcode.vhd:1124:25 */
  assign n4061 = n3566[2:1]; // extract
  /*# t80_mcode.vhd:1149:33 */
  assign n4062 = n3662[2:1]; // extract
  /*# t80_mcode.vhd:1283:25 */
  assign n4063 = n3836[2:1]; // extract
  /*# t80_mcode.vhd:1319:33 */
  assign n4064 = n3902[2:1]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4067 = n4064;
      59'b00001000000000000000000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4067 = n4063;
      59'b00000010000000000000000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n4067 = n4062;
      59'b00000000010000000000000000000000000000000000000000000000000: n4067 = n4061;
      59'b00000000001000000000000000000000000000000000000000000000000: n4067 = n4060;
      59'b00000000000100000000000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n4067 = n3205;
      59'b00000000000000000000000100000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4067 = n4059;
      59'b00000000000000000000000000010000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4067 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4067 = n4058;
      59'b00000000000000000000000000000000100000000000000000000000000: n4067 = 2'b01;
      59'b00000000000000000000000000000000010000000000000000000000000: n4067 = n4056;
      59'b00000000000000000000000000000000001000000000000000000000000: n4067 = 2'b01;
      59'b00000000000000000000000000000000000100000000000000000000000: n4067 = n4054;
      59'b00000000000000000000000000000000000010000000000000000000000: n4067 = n4053;
      59'b00000000000000000000000000000000000001000000000000000000000: n4067 = n4052;
      59'b00000000000000000000000000000000000000100000000000000000000: n4067 = n4051;
      59'b00000000000000000000000000000000000000010000000000000000000: n4067 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4067 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4067 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4067 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n4067 = n4050;
      59'b00000000000000000000000000000000000000000000100000000000000: n4067 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4067 = n4049;
      59'b00000000000000000000000000000000000000000000001000000000000: n4067 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4067 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4067 = n4048;
      59'b00000000000000000000000000000000000000000000000001000000000: n4067 = n4047;
      59'b00000000000000000000000000000000000000000000000000100000000: n4067 = n4046;
      59'b00000000000000000000000000000000000000000000000000010000000: n4067 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4067 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4067 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4067 = n4045;
      59'b00000000000000000000000000000000000000000000000000000001000: n4067 = n4044;
      59'b00000000000000000000000000000000000000000000000000000000100: n4067 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4067 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4067 = n4043;
      default: n4067 = 2'bX;
    endcase
  /*# t80_mcode.vhd:381:25 */
  assign n4068 = n2333[3]; // extract
  /*# t80_mcode.vhd:393:25 */
  assign n4069 = n2353[3]; // extract
  /*# t80_mcode.vhd:418:33 */
  assign n4070 = n2379[3]; // extract
  /*# t80_mcode.vhd:508:33 */
  assign n4071 = n2498[3]; // extract
  /*# t80_mcode.vhd:534:25 */
  assign n4072 = n2546[3]; // extract
  /*# t80_mcode.vhd:647:33 */
  assign n4073 = n2655[3]; // extract
  /*# t80_mcode.vhd:744:25 */
  assign n4075 = n2961[3]; // extract
  /*# t80_mcode.vhd:771:25 */
  assign n4077 = n3016[3]; // extract
  /*# t80_mcode.vhd:805:25 */
  assign n4078 = n3133[3]; // extract
  /*# t80_mcode.vhd:1100:33 */
  assign n4079 = n3525[3]; // extract
  /*# t80_mcode.vhd:1124:25 */
  assign n4080 = n3566[3]; // extract
  /*# t80_mcode.vhd:1149:33 */
  assign n4081 = n3662[3]; // extract
  /*# t80_mcode.vhd:1283:25 */
  assign n4082 = n3836[3]; // extract
  /*# t80_mcode.vhd:1319:33 */
  assign n4083 = n3902[3]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4086 = n4083;
      59'b00001000000000000000000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4086 = n4082;
      59'b00000010000000000000000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4086 = n4081;
      59'b00000000010000000000000000000000000000000000000000000000000: n4086 = n4080;
      59'b00000000001000000000000000000000000000000000000000000000000: n4086 = n4079;
      59'b00000000000100000000000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4086 = n3207;
      59'b00000000000000000000000100000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4086 = n4078;
      59'b00000000000000000000000000010000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4086 = n4077;
      59'b00000000000000000000000000000000100000000000000000000000000: n4086 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4086 = n4075;
      59'b00000000000000000000000000000000001000000000000000000000000: n4086 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4086 = n4073;
      59'b00000000000000000000000000000000000000010000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4086 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4086 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4086 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4086 = n4072;
      59'b00000000000000000000000000000000000000000000100000000000000: n4086 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4086 = n4071;
      59'b00000000000000000000000000000000000000000000001000000000000: n4086 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4086 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4086 = n4070;
      59'b00000000000000000000000000000000000000000000000001000000000: n4086 = n4069;
      59'b00000000000000000000000000000000000000000000000000100000000: n4086 = n4068;
      59'b00000000000000000000000000000000000000000000000000010000000: n4086 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4086 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4086 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4086 = n2265;
      59'b00000000000000000000000000000000000000000000000000000001000: n4086 = n2225;
      59'b00000000000000000000000000000000000000000000000000000000100: n4086 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4086 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4086 = 1'b0;
      default: n4086 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4092 = n2003;
      59'b01000000000000000000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00100000000000000000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00010000000000000000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00001000000000000000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00000100000000000000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00000010000000000000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00000001000000000000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00000000100000000000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00000000010000000000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00000000001000000000000000000000000000000000000000000000000: n4092 = n3527;
      59'b00000000000100000000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00000000000010000000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00000000000001000000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00000000000000100000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00000000000000010000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00000000000000001000000000000000000000000000000000000000000: n4092 = n2003;
      59'b00000000000000000100000000000000000000000000000000000000000: n4092 = n2003;
      59'b00000000000000000010000000000000000000000000000000000000000: n4092 = n2003;
      59'b00000000000000000001000000000000000000000000000000000000000: n4092 = 4'b1000;
      59'b00000000000000000000100000000000000000000000000000000000000: n4092 = n2003;
      59'b00000000000000000000010000000000000000000000000000000000000: n4092 = n2003;
      59'b00000000000000000000001000000000000000000000000000000000000: n4092 = n3210;
      59'b00000000000000000000000100000000000000000000000000000000000: n4092 = n2003;
      59'b00000000000000000000000010000000000000000000000000000000000: n4092 = n2003;
      59'b00000000000000000000000001000000000000000000000000000000000: n4092 = n2003;
      59'b00000000000000000000000000100000000000000000000000000000000: n4092 = n2003;
      59'b00000000000000000000000000010000000000000000000000000000000: n4092 = n2003;
      59'b00000000000000000000000000001000000000000000000000000000000: n4092 = n2003;
      59'b00000000000000000000000000000100000000000000000000000000000: n4092 = n2003;
      59'b00000000000000000000000000000010000000000000000000000000000: n4092 = 4'b1100;
      59'b00000000000000000000000000000001000000000000000000000000000: n4092 = n3018;
      59'b00000000000000000000000000000000100000000000000000000000000: n4092 = 4'b0010;
      59'b00000000000000000000000000000000010000000000000000000000000: n4092 = n2963;
      59'b00000000000000000000000000000000001000000000000000000000000: n4092 = 4'b0000;
      59'b00000000000000000000000000000000000100000000000000000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000010000000000000000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000001000000000000000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000100000000000000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000010000000000000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000001000000000000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000100000000000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000010000000000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000001000000000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000100000000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000010000000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000001000000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000000100000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000000010000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000000001000000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000000000100000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000000000010000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000000000001000000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000000000000100000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000000000000010000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000000000000001000: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000000000000000100: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000000000000000010: n4092 = n2003;
      59'b00000000000000000000000000000000000000000000000000000000001: n4092 = n2003;
      default: n4092 = 4'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4100 = n3530;
      59'b00000000000100000000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4100 = 1'b1;
      59'b00000000000000000000100000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4100 = n3214;
      59'b00000000000000000000000100000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4100 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4100 = 1'b1;
      59'b00000000000000000000000000000001000000000000000000000000000: n4100 = n3021;
      59'b00000000000000000000000000000000100000000000000000000000000: n4100 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4100 = n2966;
      59'b00000000000000000000000000000000001000000000000000000000000: n4100 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4100 = n2900;
      59'b00000000000000000000000000000000000010000000000000000000000: n4100 = n2858;
      59'b00000000000000000000000000000000000001000000000000000000000: n4100 = 1'b1;
      59'b00000000000000000000000000000000000000100000000000000000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4100 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4100 = 1'b0;
      default: n4100 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4105 = n3024;
      59'b00000000000000000000000000000000100000000000000000000000000: n4105 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4105 = n2969;
      59'b00000000000000000000000000000000001000000000000000000000000: n4105 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4105 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4105 = 1'b0;
      default: n4105 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4108 = n3218;
      59'b00000000000000000000000100000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4108 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4108 = 1'b0;
      default: n4108 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4111 = 3'b111;
      59'b01000000000000000000000000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00100000000000000000000000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00010000000000000000000000000000000000000000000000000000000: n4111 = n3905;
      59'b00001000000000000000000000000000000000000000000000000000000: n4111 = n3885;
      59'b00000100000000000000000000000000000000000000000000000000000: n4111 = n3840;
      59'b00000010000000000000000000000000000000000000000000000000000: n4111 = n3789;
      59'b00000001000000000000000000000000000000000000000000000000000: n4111 = n3717;
      59'b00000000100000000000000000000000000000000000000000000000000: n4111 = n3665;
      59'b00000000010000000000000000000000000000000000000000000000000: n4111 = n3570;
      59'b00000000001000000000000000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000100000000000000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000010000000000000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000001000000000000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000100000000000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000010000000000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000001000000000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000100000000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000010000000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000001000000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000100000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000010000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000001000000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000100000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000010000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000001000000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000000100000000000000000000000000000000: n4111 = n3134;
      59'b00000000000000000000000000010000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000000001000000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000000000100000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000000000010000000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000000000001000000000000000000000000000: n4111 = n3028;
      59'b00000000000000000000000000000000100000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000000000000010000000000000000000000000: n4111 = n2973;
      59'b00000000000000000000000000000000001000000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000000000000000100000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000000000000000010000000000000000000000: n4111 = n2861;
      59'b00000000000000000000000000000000000001000000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000000000000000000100000000000000000000: n4111 = n2661;
      59'b00000000000000000000000000000000000000010000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000000000000000000001000000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000000000000000000000100000000000000000: n4111 = 3'b111;
      59'b00000000000000000000000000000000000000000010000000000000000: n4111 = n2607;
      59'b00000000000000000000000000000000000000000001000000000000000: n4111 = n2550;
      59'b00000000000000000000000000000000000000000000100000000000000: n4111 = 3'b111;
      59'b00000000000000000000000000000000000000000000010000000000000: n4111 = n2502;
      59'b00000000000000000000000000000000000000000000001000000000000: n4111 = n2469;
      59'b00000000000000000000000000000000000000000000000100000000000: n4111 = 3'b111;
      59'b00000000000000000000000000000000000000000000000010000000000: n4111 = n2382;
      59'b00000000000000000000000000000000000000000000000001000000000: n4111 = n2356;
      59'b00000000000000000000000000000000000000000000000000100000000: n4111 = n2336;
      59'b00000000000000000000000000000000000000000000000000010000000: n4111 = n2319;
      59'b00000000000000000000000000000000000000000000000000001000000: n4111 = n2299;
      59'b00000000000000000000000000000000000000000000000000000100000: n4111 = n2285;
      59'b00000000000000000000000000000000000000000000000000000010000: n4111 = n2268;
      59'b00000000000000000000000000000000000000000000000000000001000: n4111 = n2228;
      59'b00000000000000000000000000000000000000000000000000000000100: n4111 = n2194;
      59'b00000000000000000000000000000000000000000000000000000000010: n4111 = 3'b111;
      59'b00000000000000000000000000000000000000000000000000000000001: n4111 = 3'b111;
      default: n4111 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4114 = n3908;
      59'b00001000000000000000000000000000000000000000000000000000000: n4114 = n3888;
      59'b00000100000000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4114 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4114 = 1'b0;
      default: n4114 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4117 = n3792;
      59'b00000001000000000000000000000000000000000000000000000000000: n4117 = n3720;
      59'b00000000100000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4117 = n3346;
      59'b00000000000000000010000000000000000000000000000000000000000: n4117 = n3285;
      59'b00000000000000000001000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4117 = n3136;
      59'b00000000000000000000000000010000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4117 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4117 = 1'b0;
      default: n4117 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4120 = n3533;
      59'b00000000000100000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4120 = n3495;
      59'b00000000000001000000000000000000000000000000000000000000000: n4120 = n3469;
      59'b00000000000000100000000000000000000000000000000000000000000: n4120 = n3442;
      59'b00000000000000010000000000000000000000000000000000000000000: n4120 = n3416;
      59'b00000000000000001000000000000000000000000000000000000000000: n4120 = n3389;
      59'b00000000000000000100000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4120 = 1'b0;
      default: n4120 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4124 = 1'b1;
      59'b00000000000010000000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4124 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4124 = 1'b0;
      default: n4124 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4127 = n3668;
      59'b00000000010000000000000000000000000000000000000000000000000: n4127 = n3573;
      59'b00000000001000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4127 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4127 = 1'b0;
      default: n4127 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4130 = n3843;
      59'b00000010000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4130 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4130 = 1'b0;
      default: n4130 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4133 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4133 = n3795;
      59'b00000001000000000000000000000000000000000000000000000000000: n4133 = n3723;
      59'b00000000100000000000000000000000000000000000000000000000000: n4133 = n3671;
      59'b00000000010000000000000000000000000000000000000000000000000: n4133 = n3576;
      59'b00000000001000000000000000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4133 = n3349;
      59'b00000000000000000010000000000000000000000000000000000000000: n4133 = n3288;
      59'b00000000000000000001000000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4133 = n3138;
      59'b00000000000000000000000000010000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4133 = n2664;
      59'b00000000000000000000000000000000000000010000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4133 = n2505;
      59'b00000000000000000000000000000000000000000000001000000000000: n4133 = n2472;
      59'b00000000000000000000000000000000000000000000000100000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4133 = n2385;
      59'b00000000000000000000000000000000000000000000000001000000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4133 = n2322;
      59'b00000000000000000000000000000000000000000000000000001000000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4133 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4133 = 1'b0;
      default: n4133 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4136 = n3674;
      59'b00000000010000000000000000000000000000000000000000000000000: n4136 = n3579;
      59'b00000000001000000000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4136 = n3352;
      59'b00000000000000000010000000000000000000000000000000000000000: n4136 = n3291;
      59'b00000000000000000001000000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4136 = n2667;
      59'b00000000000000000000000000000000000000010000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4136 = n2508;
      59'b00000000000000000000000000000000000000000000001000000000000: n4136 = n2475;
      59'b00000000000000000000000000000000000000000000000100000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4136 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4136 = 1'b0;
      default: n4136 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4140 = 1'b1;
      59'b00000000000000000000000000000000000000000000010000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4140 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4140 = 1'b0;
      default: n4140 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4144 = 1'b1;
      59'b00000000000000000000000000000000000000000010000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4144 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4144 = 1'b0;
      default: n4144 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4148 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4148 = 1'b1;
      default: n4148 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4152 = 1'b1;
      59'b00000000000000000000000000000000000000000100000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4152 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4152 = 1'b0;
      default: n4152 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4156 = 1'b1;
      59'b00000000000000000000000000000000000000001000000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4156 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4156 = 1'b0;
      default: n4156 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4159 = n3537;
      59'b00000000000100000000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4159 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4159 = 1'b0;
      default: n4159 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4163 = 1'b1;
      59'b00000000000000000000000000000010000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4163 = 1'b0;
      default: n4163 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4167 = 1'b1;
      59'b00000000000000000000000000000100000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4167 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4167 = 1'b0;
      default: n4167 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4171 = 1'b1;
      59'b00000000000000000000000000001000000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4171 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4171 = 1'b0;
      default: n4171 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000010000000000000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000010000000000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000001000000000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n4174 = n3221;
      59'b00000000000000000000000100000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000010000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000010000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000000100000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4174 = n2388;
      59'b00000000000000000000000000000000000000000000000001000000000: n4174 = n2359;
      59'b00000000000000000000000000000000000000000000000000100000000: n4174 = n2339;
      59'b00000000000000000000000000000000000000000000000000010000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4174 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4174 = 2'b00;
      default: n4174 = 2'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4178 = 1'b1;
      59'b00000000000000000000000001000000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4178 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4178 = 1'b0;
      default: n4178 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4182 = 1'b1;
      59'b00000000000000000000000010000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4182 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4182 = 1'b0;
      default: n4182 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4186 = 1'b1;
      59'b00000000000000000000000000100000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4186 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4186 = 1'b0;
      default: n4186 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4189 = n3540;
      59'b00000000000100000000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4189 = n3498;
      59'b00000000000001000000000000000000000000000000000000000000000: n4189 = n3472;
      59'b00000000000000100000000000000000000000000000000000000000000: n4189 = n3445;
      59'b00000000000000010000000000000000000000000000000000000000000: n4189 = n3419;
      59'b00000000000000001000000000000000000000000000000000000000000: n4189 = n3392;
      59'b00000000000000000100000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4189 = n3225;
      59'b00000000000000000000000100000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4189 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4189 = 1'b0;
      default: n4189 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3923)
      59'b10000000000000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4192 = n3911;
      59'b00001000000000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4192 = n3847;
      59'b00000010000000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4192 = n3678;
      59'b00000000010000000000000000000000000000000000000000000000000: n4192 = n3583;
      59'b00000000001000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4192 = n3139;
      59'b00000000000000000000000000010000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4192 = n3031;
      59'b00000000000000000000000000000000100000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4192 = n2976;
      59'b00000000000000000000000000000000001000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4192 = n2671;
      59'b00000000000000000000000000000000000000010000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4192 = n2554;
      59'b00000000000000000000000000000000000000000000100000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4192 = n2512;
      59'b00000000000000000000000000000000000000000000001000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4192 = n2391;
      59'b00000000000000000000000000000000000000000000000001000000000: n4192 = n2362;
      59'b00000000000000000000000000000000000000000000000000100000000: n4192 = n2342;
      59'b00000000000000000000000000000000000000000000000000010000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4192 = n2271;
      59'b00000000000000000000000000000000000000000000000000000001000: n4192 = n2231;
      59'b00000000000000000000000000000000000000000000000000000000100: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4192 = 1'b0;
      default: n4192 = 1'bX;
    endcase
  /*# t80_mcode.vhd:263:17 */
  assign n4194 = iset == 2'b00;
  /*# t80_mcode.vhd:1362:42 */
  assign n4195 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1363:42 */
  assign n4196 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1382:28 */
  assign n4198 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1383:31 */
  assign n4200 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1383:21 */
  assign n4203 = n4200 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1383:21 */
  assign n4205 = n4200 ? 4'b1000 : n2003;
  /*# t80_mcode.vhd:1383:21 */
  assign n4208 = n4200 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1392:26 */
  assign n4209 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1393:21 */
  assign n4211 = n4209 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1393:28 */
  assign n4213 = n4209 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1393:28 */
  assign n4214 = n4211 | n4213;
  /*# t80_mcode.vhd:1395:21 */
  assign n4216 = n4209 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1401:21 */
  assign n4218 = n4209 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1392:21 */
  assign n4219 = {n4218, n4216, n4214};
  /*# t80_mcode.vhd:1392:21 */
  always @*
    case (n4219)
      3'b100: n4221 = n2000;
      3'b010: n4221 = 3'b100;
      3'b001: n4221 = n2000;
      default: n4221 = n2000;
    endcase
  /*# t80_mcode.vhd:1392:21 */
  always @*
    case (n4219)
      3'b100: n4224 = 1'b0;
      3'b010: n4224 = 1'b1;
      3'b001: n4224 = 1'b0;
      default: n4224 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1392:21 */
  always @*
    case (n4219)
      3'b100: n4226 = n2003;
      3'b010: n4226 = 4'b1000;
      3'b001: n4226 = n2003;
      default: n4226 = n2003;
    endcase
  /*# t80_mcode.vhd:1392:21 */
  always @*
    case (n4219)
      3'b100: n4229 = 1'b0;
      3'b010: n4229 = 1'b1;
      3'b001: n4229 = 1'b0;
      default: n4229 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1392:21 */
  always @*
    case (n4219)
      3'b100: n4233 = 3'b111;
      3'b010: n4233 = 3'b010;
      3'b001: n4233 = 3'b010;
      default: n4233 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1392:21 */
  always @*
    case (n4219)
      3'b100: n4236 = 1'b1;
      3'b010: n4236 = 1'b0;
      3'b001: n4236 = 1'b0;
      default: n4236 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1382:17 */
  assign n4239 = n4198 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1382:17 */
  assign n4240 = n4198 ? n2000 : n4221;
  /*# t80_mcode.vhd:1382:17 */
  assign n4241 = n4198 ? n4203 : n4224;
  /*# t80_mcode.vhd:1382:17 */
  assign n4242 = n4198 ? n4205 : n4226;
  /*# t80_mcode.vhd:1382:17 */
  assign n4243 = n4198 ? n4208 : n4229;
  /*# t80_mcode.vhd:1382:17 */
  assign n4245 = n4198 ? 3'b111 : n4233;
  /*# t80_mcode.vhd:1382:17 */
  assign n4247 = n4198 ? 1'b0 : n4236;
  /*# t80_mcode.vhd:1382:17 */
  assign n4250 = n4198 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1366:13 */
  assign n4252 = ir == 8'b00000000;
  /*# t80_mcode.vhd:1366:28 */
  assign n4254 = ir == 8'b00000001;
  /*# t80_mcode.vhd:1366:28 */
  assign n4255 = n4252 | n4254;
  /*# t80_mcode.vhd:1366:39 */
  assign n4257 = ir == 8'b00000010;
  /*# t80_mcode.vhd:1366:39 */
  assign n4258 = n4255 | n4257;
  /*# t80_mcode.vhd:1366:50 */
  assign n4260 = ir == 8'b00000011;
  /*# t80_mcode.vhd:1366:50 */
  assign n4261 = n4258 | n4260;
  /*# t80_mcode.vhd:1366:61 */
  assign n4263 = ir == 8'b00000100;
  /*# t80_mcode.vhd:1366:61 */
  assign n4264 = n4261 | n4263;
  /*# t80_mcode.vhd:1366:72 */
  assign n4266 = ir == 8'b00000101;
  /*# t80_mcode.vhd:1366:72 */
  assign n4267 = n4264 | n4266;
  /*# t80_mcode.vhd:1366:83 */
  assign n4269 = ir == 8'b00000111;
  /*# t80_mcode.vhd:1366:83 */
  assign n4270 = n4267 | n4269;
  /*# t80_mcode.vhd:1367:17 */
  assign n4272 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1367:17 */
  assign n4273 = n4270 | n4272;
  /*# t80_mcode.vhd:1367:28 */
  assign n4275 = ir == 8'b00010001;
  /*# t80_mcode.vhd:1367:28 */
  assign n4276 = n4273 | n4275;
  /*# t80_mcode.vhd:1367:39 */
  assign n4278 = ir == 8'b00010010;
  /*# t80_mcode.vhd:1367:39 */
  assign n4279 = n4276 | n4278;
  /*# t80_mcode.vhd:1367:50 */
  assign n4281 = ir == 8'b00010011;
  /*# t80_mcode.vhd:1367:50 */
  assign n4282 = n4279 | n4281;
  /*# t80_mcode.vhd:1367:61 */
  assign n4284 = ir == 8'b00010100;
  /*# t80_mcode.vhd:1367:61 */
  assign n4285 = n4282 | n4284;
  /*# t80_mcode.vhd:1367:72 */
  assign n4287 = ir == 8'b00010101;
  /*# t80_mcode.vhd:1367:72 */
  assign n4288 = n4285 | n4287;
  /*# t80_mcode.vhd:1367:83 */
  assign n4290 = ir == 8'b00010111;
  /*# t80_mcode.vhd:1367:83 */
  assign n4291 = n4288 | n4290;
  /*# t80_mcode.vhd:1368:17 */
  assign n4293 = ir == 8'b00001000;
  /*# t80_mcode.vhd:1368:17 */
  assign n4294 = n4291 | n4293;
  /*# t80_mcode.vhd:1368:28 */
  assign n4296 = ir == 8'b00001001;
  /*# t80_mcode.vhd:1368:28 */
  assign n4297 = n4294 | n4296;
  /*# t80_mcode.vhd:1368:39 */
  assign n4299 = ir == 8'b00001010;
  /*# t80_mcode.vhd:1368:39 */
  assign n4300 = n4297 | n4299;
  /*# t80_mcode.vhd:1368:50 */
  assign n4302 = ir == 8'b00001011;
  /*# t80_mcode.vhd:1368:50 */
  assign n4303 = n4300 | n4302;
  /*# t80_mcode.vhd:1368:61 */
  assign n4305 = ir == 8'b00001100;
  /*# t80_mcode.vhd:1368:61 */
  assign n4306 = n4303 | n4305;
  /*# t80_mcode.vhd:1368:72 */
  assign n4308 = ir == 8'b00001101;
  /*# t80_mcode.vhd:1368:72 */
  assign n4309 = n4306 | n4308;
  /*# t80_mcode.vhd:1368:83 */
  assign n4311 = ir == 8'b00001111;
  /*# t80_mcode.vhd:1368:83 */
  assign n4312 = n4309 | n4311;
  /*# t80_mcode.vhd:1369:17 */
  assign n4314 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1369:17 */
  assign n4315 = n4312 | n4314;
  /*# t80_mcode.vhd:1369:28 */
  assign n4317 = ir == 8'b00011001;
  /*# t80_mcode.vhd:1369:28 */
  assign n4318 = n4315 | n4317;
  /*# t80_mcode.vhd:1369:39 */
  assign n4320 = ir == 8'b00011010;
  /*# t80_mcode.vhd:1369:39 */
  assign n4321 = n4318 | n4320;
  /*# t80_mcode.vhd:1369:50 */
  assign n4323 = ir == 8'b00011011;
  /*# t80_mcode.vhd:1369:50 */
  assign n4324 = n4321 | n4323;
  /*# t80_mcode.vhd:1369:61 */
  assign n4326 = ir == 8'b00011100;
  /*# t80_mcode.vhd:1369:61 */
  assign n4327 = n4324 | n4326;
  /*# t80_mcode.vhd:1369:72 */
  assign n4329 = ir == 8'b00011101;
  /*# t80_mcode.vhd:1369:72 */
  assign n4330 = n4327 | n4329;
  /*# t80_mcode.vhd:1369:83 */
  assign n4332 = ir == 8'b00011111;
  /*# t80_mcode.vhd:1369:83 */
  assign n4333 = n4330 | n4332;
  /*# t80_mcode.vhd:1370:17 */
  assign n4335 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1370:17 */
  assign n4336 = n4333 | n4335;
  /*# t80_mcode.vhd:1370:28 */
  assign n4338 = ir == 8'b00100001;
  /*# t80_mcode.vhd:1370:28 */
  assign n4339 = n4336 | n4338;
  /*# t80_mcode.vhd:1370:39 */
  assign n4341 = ir == 8'b00100010;
  /*# t80_mcode.vhd:1370:39 */
  assign n4342 = n4339 | n4341;
  /*# t80_mcode.vhd:1370:50 */
  assign n4344 = ir == 8'b00100011;
  /*# t80_mcode.vhd:1370:50 */
  assign n4345 = n4342 | n4344;
  /*# t80_mcode.vhd:1370:61 */
  assign n4347 = ir == 8'b00100100;
  /*# t80_mcode.vhd:1370:61 */
  assign n4348 = n4345 | n4347;
  /*# t80_mcode.vhd:1370:72 */
  assign n4350 = ir == 8'b00100101;
  /*# t80_mcode.vhd:1370:72 */
  assign n4351 = n4348 | n4350;
  /*# t80_mcode.vhd:1370:83 */
  assign n4353 = ir == 8'b00100111;
  /*# t80_mcode.vhd:1370:83 */
  assign n4354 = n4351 | n4353;
  /*# t80_mcode.vhd:1371:17 */
  assign n4356 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1371:17 */
  assign n4357 = n4354 | n4356;
  /*# t80_mcode.vhd:1371:28 */
  assign n4359 = ir == 8'b00101001;
  /*# t80_mcode.vhd:1371:28 */
  assign n4360 = n4357 | n4359;
  /*# t80_mcode.vhd:1371:39 */
  assign n4362 = ir == 8'b00101010;
  /*# t80_mcode.vhd:1371:39 */
  assign n4363 = n4360 | n4362;
  /*# t80_mcode.vhd:1371:50 */
  assign n4365 = ir == 8'b00101011;
  /*# t80_mcode.vhd:1371:50 */
  assign n4366 = n4363 | n4365;
  /*# t80_mcode.vhd:1371:61 */
  assign n4368 = ir == 8'b00101100;
  /*# t80_mcode.vhd:1371:61 */
  assign n4369 = n4366 | n4368;
  /*# t80_mcode.vhd:1371:72 */
  assign n4371 = ir == 8'b00101101;
  /*# t80_mcode.vhd:1371:72 */
  assign n4372 = n4369 | n4371;
  /*# t80_mcode.vhd:1371:83 */
  assign n4374 = ir == 8'b00101111;
  /*# t80_mcode.vhd:1371:83 */
  assign n4375 = n4372 | n4374;
  /*# t80_mcode.vhd:1372:17 */
  assign n4377 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1372:17 */
  assign n4378 = n4375 | n4377;
  /*# t80_mcode.vhd:1372:28 */
  assign n4380 = ir == 8'b00110001;
  /*# t80_mcode.vhd:1372:28 */
  assign n4381 = n4378 | n4380;
  /*# t80_mcode.vhd:1372:39 */
  assign n4383 = ir == 8'b00110010;
  /*# t80_mcode.vhd:1372:39 */
  assign n4384 = n4381 | n4383;
  /*# t80_mcode.vhd:1372:50 */
  assign n4386 = ir == 8'b00110011;
  /*# t80_mcode.vhd:1372:50 */
  assign n4387 = n4384 | n4386;
  /*# t80_mcode.vhd:1372:61 */
  assign n4389 = ir == 8'b00110100;
  /*# t80_mcode.vhd:1372:61 */
  assign n4390 = n4387 | n4389;
  /*# t80_mcode.vhd:1372:72 */
  assign n4392 = ir == 8'b00110101;
  /*# t80_mcode.vhd:1372:72 */
  assign n4393 = n4390 | n4392;
  /*# t80_mcode.vhd:1372:83 */
  assign n4395 = ir == 8'b00110111;
  /*# t80_mcode.vhd:1372:83 */
  assign n4396 = n4393 | n4395;
  /*# t80_mcode.vhd:1373:17 */
  assign n4398 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1373:17 */
  assign n4399 = n4396 | n4398;
  /*# t80_mcode.vhd:1373:28 */
  assign n4401 = ir == 8'b00111001;
  /*# t80_mcode.vhd:1373:28 */
  assign n4402 = n4399 | n4401;
  /*# t80_mcode.vhd:1373:39 */
  assign n4404 = ir == 8'b00111010;
  /*# t80_mcode.vhd:1373:39 */
  assign n4405 = n4402 | n4404;
  /*# t80_mcode.vhd:1373:50 */
  assign n4407 = ir == 8'b00111011;
  /*# t80_mcode.vhd:1373:50 */
  assign n4408 = n4405 | n4407;
  /*# t80_mcode.vhd:1373:61 */
  assign n4410 = ir == 8'b00111100;
  /*# t80_mcode.vhd:1373:61 */
  assign n4411 = n4408 | n4410;
  /*# t80_mcode.vhd:1373:72 */
  assign n4413 = ir == 8'b00111101;
  /*# t80_mcode.vhd:1373:72 */
  assign n4414 = n4411 | n4413;
  /*# t80_mcode.vhd:1373:83 */
  assign n4416 = ir == 8'b00111111;
  /*# t80_mcode.vhd:1373:83 */
  assign n4417 = n4414 | n4416;
  /*# t80_mcode.vhd:1417:22 */
  assign n4418 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1418:17 */
  assign n4420 = n4418 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1418:24 */
  assign n4422 = n4418 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1418:24 */
  assign n4423 = n4420 | n4422;
  /*# t80_mcode.vhd:1420:17 */
  assign n4425 = n4418 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1426:17 */
  assign n4427 = n4418 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1417:17 */
  assign n4428 = {n4427, n4425, n4423};
  /*# t80_mcode.vhd:1417:17 */
  always @*
    case (n4428)
      3'b100: n4430 = n2000;
      3'b010: n4430 = 3'b100;
      3'b001: n4430 = n2000;
      default: n4430 = n2000;
    endcase
  /*# t80_mcode.vhd:1417:17 */
  always @*
    case (n4428)
      3'b100: n4433 = 1'b0;
      3'b010: n4433 = 1'b1;
      3'b001: n4433 = 1'b0;
      default: n4433 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1417:17 */
  always @*
    case (n4428)
      3'b100: n4435 = n2003;
      3'b010: n4435 = 4'b1000;
      3'b001: n4435 = n2003;
      default: n4435 = n2003;
    endcase
  /*# t80_mcode.vhd:1417:17 */
  always @*
    case (n4428)
      3'b100: n4438 = 1'b0;
      3'b010: n4438 = 1'b1;
      3'b001: n4438 = 1'b0;
      default: n4438 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1417:17 */
  always @*
    case (n4428)
      3'b100: n4442 = 3'b111;
      3'b010: n4442 = 3'b010;
      3'b001: n4442 = 3'b010;
      default: n4442 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1417:17 */
  always @*
    case (n4428)
      3'b100: n4445 = 1'b1;
      3'b010: n4445 = 1'b0;
      3'b001: n4445 = 1'b0;
      default: n4445 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1407:13 */
  assign n4447 = ir == 8'b00000110;
  /*# t80_mcode.vhd:1407:28 */
  assign n4449 = ir == 8'b00010110;
  /*# t80_mcode.vhd:1407:28 */
  assign n4450 = n4447 | n4449;
  /*# t80_mcode.vhd:1407:39 */
  assign n4452 = ir == 8'b00001110;
  /*# t80_mcode.vhd:1407:39 */
  assign n4453 = n4450 | n4452;
  /*# t80_mcode.vhd:1407:50 */
  assign n4455 = ir == 8'b00011110;
  /*# t80_mcode.vhd:1407:50 */
  assign n4456 = n4453 | n4455;
  /*# t80_mcode.vhd:1407:61 */
  assign n4458 = ir == 8'b00101110;
  /*# t80_mcode.vhd:1407:61 */
  assign n4459 = n4456 | n4458;
  /*# t80_mcode.vhd:1407:72 */
  assign n4461 = ir == 8'b00111110;
  /*# t80_mcode.vhd:1407:72 */
  assign n4462 = n4459 | n4461;
  /*# t80_mcode.vhd:1407:83 */
  assign n4464 = ir == 8'b00100110;
  /*# t80_mcode.vhd:1407:83 */
  assign n4465 = n4462 | n4464;
  /*# t80_mcode.vhd:1407:94 */
  assign n4467 = ir == 8'b00110110;
  /*# t80_mcode.vhd:1407:94 */
  assign n4468 = n4465 | n4467;
  /*# t80_mcode.vhd:1439:28 */
  assign n4470 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1440:31 */
  assign n4472 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1441:52 */
  assign n4473 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1439:17 */
  assign n4474 = n4497 ? n4473 : n4196;
  /*# t80_mcode.vhd:1440:21 */
  assign n4476 = n4472 ? 4'b1001 : n2003;
  /*# t80_mcode.vhd:1448:26 */
  assign n4477 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1449:21 */
  assign n4479 = n4477 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1449:28 */
  assign n4481 = n4477 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1449:28 */
  assign n4482 = n4479 | n4481;
  /*# t80_mcode.vhd:1451:21 */
  assign n4484 = n4477 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1448:21 */
  assign n4485 = {n4484, n4482};
  /*# t80_mcode.vhd:1448:21 */
  always @*
    case (n4485)
      2'b10: n4487 = 3'b100;
      2'b01: n4487 = n2000;
      default: n4487 = n2000;
    endcase
  /*# t80_mcode.vhd:1448:21 */
  always @*
    case (n4485)
      2'b10: n4489 = 4'b1001;
      2'b01: n4489 = n2003;
      default: n4489 = n2003;
    endcase
  /*# t80_mcode.vhd:1448:21 */
  always @*
    case (n4485)
      2'b10: n4492 = 3'b111;
      2'b01: n4492 = 3'b010;
      default: n4492 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1439:17 */
  assign n4495 = n4470 ? 3'b001 : 3'b010;
  /*# t80_mcode.vhd:1439:17 */
  assign n4496 = n4470 ? n2000 : n4487;
  /*# t80_mcode.vhd:1439:17 */
  assign n4497 = n4472 & n4470;
  /*# t80_mcode.vhd:1439:17 */
  assign n4498 = n4470 ? n4476 : n4489;
  /*# t80_mcode.vhd:1439:17 */
  assign n4500 = n4470 ? 3'b111 : n4492;
  /*# t80_mcode.vhd:1439:17 */
  assign n4503 = n4470 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1430:13 */
  assign n4505 = ir == 8'b01000000;
  /*# t80_mcode.vhd:1430:28 */
  assign n4507 = ir == 8'b01000001;
  /*# t80_mcode.vhd:1430:28 */
  assign n4508 = n4505 | n4507;
  /*# t80_mcode.vhd:1430:39 */
  assign n4510 = ir == 8'b01000010;
  /*# t80_mcode.vhd:1430:39 */
  assign n4511 = n4508 | n4510;
  /*# t80_mcode.vhd:1430:50 */
  assign n4513 = ir == 8'b01000011;
  /*# t80_mcode.vhd:1430:50 */
  assign n4514 = n4511 | n4513;
  /*# t80_mcode.vhd:1430:61 */
  assign n4516 = ir == 8'b01000100;
  /*# t80_mcode.vhd:1430:61 */
  assign n4517 = n4514 | n4516;
  /*# t80_mcode.vhd:1430:72 */
  assign n4519 = ir == 8'b01000101;
  /*# t80_mcode.vhd:1430:72 */
  assign n4520 = n4517 | n4519;
  /*# t80_mcode.vhd:1430:83 */
  assign n4522 = ir == 8'b01000111;
  /*# t80_mcode.vhd:1430:83 */
  assign n4523 = n4520 | n4522;
  /*# t80_mcode.vhd:1431:17 */
  assign n4525 = ir == 8'b01001000;
  /*# t80_mcode.vhd:1431:17 */
  assign n4526 = n4523 | n4525;
  /*# t80_mcode.vhd:1431:28 */
  assign n4528 = ir == 8'b01001001;
  /*# t80_mcode.vhd:1431:28 */
  assign n4529 = n4526 | n4528;
  /*# t80_mcode.vhd:1431:39 */
  assign n4531 = ir == 8'b01001010;
  /*# t80_mcode.vhd:1431:39 */
  assign n4532 = n4529 | n4531;
  /*# t80_mcode.vhd:1431:50 */
  assign n4534 = ir == 8'b01001011;
  /*# t80_mcode.vhd:1431:50 */
  assign n4535 = n4532 | n4534;
  /*# t80_mcode.vhd:1431:61 */
  assign n4537 = ir == 8'b01001100;
  /*# t80_mcode.vhd:1431:61 */
  assign n4538 = n4535 | n4537;
  /*# t80_mcode.vhd:1431:72 */
  assign n4540 = ir == 8'b01001101;
  /*# t80_mcode.vhd:1431:72 */
  assign n4541 = n4538 | n4540;
  /*# t80_mcode.vhd:1431:83 */
  assign n4543 = ir == 8'b01001111;
  /*# t80_mcode.vhd:1431:83 */
  assign n4544 = n4541 | n4543;
  /*# t80_mcode.vhd:1432:17 */
  assign n4546 = ir == 8'b01010000;
  /*# t80_mcode.vhd:1432:17 */
  assign n4547 = n4544 | n4546;
  /*# t80_mcode.vhd:1432:28 */
  assign n4549 = ir == 8'b01010001;
  /*# t80_mcode.vhd:1432:28 */
  assign n4550 = n4547 | n4549;
  /*# t80_mcode.vhd:1432:39 */
  assign n4552 = ir == 8'b01010010;
  /*# t80_mcode.vhd:1432:39 */
  assign n4553 = n4550 | n4552;
  /*# t80_mcode.vhd:1432:50 */
  assign n4555 = ir == 8'b01010011;
  /*# t80_mcode.vhd:1432:50 */
  assign n4556 = n4553 | n4555;
  /*# t80_mcode.vhd:1432:61 */
  assign n4558 = ir == 8'b01010100;
  /*# t80_mcode.vhd:1432:61 */
  assign n4559 = n4556 | n4558;
  /*# t80_mcode.vhd:1432:72 */
  assign n4561 = ir == 8'b01010101;
  /*# t80_mcode.vhd:1432:72 */
  assign n4562 = n4559 | n4561;
  /*# t80_mcode.vhd:1432:83 */
  assign n4564 = ir == 8'b01010111;
  /*# t80_mcode.vhd:1432:83 */
  assign n4565 = n4562 | n4564;
  /*# t80_mcode.vhd:1433:17 */
  assign n4567 = ir == 8'b01011000;
  /*# t80_mcode.vhd:1433:17 */
  assign n4568 = n4565 | n4567;
  /*# t80_mcode.vhd:1433:28 */
  assign n4570 = ir == 8'b01011001;
  /*# t80_mcode.vhd:1433:28 */
  assign n4571 = n4568 | n4570;
  /*# t80_mcode.vhd:1433:39 */
  assign n4573 = ir == 8'b01011010;
  /*# t80_mcode.vhd:1433:39 */
  assign n4574 = n4571 | n4573;
  /*# t80_mcode.vhd:1433:50 */
  assign n4576 = ir == 8'b01011011;
  /*# t80_mcode.vhd:1433:50 */
  assign n4577 = n4574 | n4576;
  /*# t80_mcode.vhd:1433:61 */
  assign n4579 = ir == 8'b01011100;
  /*# t80_mcode.vhd:1433:61 */
  assign n4580 = n4577 | n4579;
  /*# t80_mcode.vhd:1433:72 */
  assign n4582 = ir == 8'b01011101;
  /*# t80_mcode.vhd:1433:72 */
  assign n4583 = n4580 | n4582;
  /*# t80_mcode.vhd:1433:83 */
  assign n4585 = ir == 8'b01011111;
  /*# t80_mcode.vhd:1433:83 */
  assign n4586 = n4583 | n4585;
  /*# t80_mcode.vhd:1434:17 */
  assign n4588 = ir == 8'b01100000;
  /*# t80_mcode.vhd:1434:17 */
  assign n4589 = n4586 | n4588;
  /*# t80_mcode.vhd:1434:28 */
  assign n4591 = ir == 8'b01100001;
  /*# t80_mcode.vhd:1434:28 */
  assign n4592 = n4589 | n4591;
  /*# t80_mcode.vhd:1434:39 */
  assign n4594 = ir == 8'b01100010;
  /*# t80_mcode.vhd:1434:39 */
  assign n4595 = n4592 | n4594;
  /*# t80_mcode.vhd:1434:50 */
  assign n4597 = ir == 8'b01100011;
  /*# t80_mcode.vhd:1434:50 */
  assign n4598 = n4595 | n4597;
  /*# t80_mcode.vhd:1434:61 */
  assign n4600 = ir == 8'b01100100;
  /*# t80_mcode.vhd:1434:61 */
  assign n4601 = n4598 | n4600;
  /*# t80_mcode.vhd:1434:72 */
  assign n4603 = ir == 8'b01100101;
  /*# t80_mcode.vhd:1434:72 */
  assign n4604 = n4601 | n4603;
  /*# t80_mcode.vhd:1434:83 */
  assign n4606 = ir == 8'b01100111;
  /*# t80_mcode.vhd:1434:83 */
  assign n4607 = n4604 | n4606;
  /*# t80_mcode.vhd:1435:17 */
  assign n4609 = ir == 8'b01101000;
  /*# t80_mcode.vhd:1435:17 */
  assign n4610 = n4607 | n4609;
  /*# t80_mcode.vhd:1435:28 */
  assign n4612 = ir == 8'b01101001;
  /*# t80_mcode.vhd:1435:28 */
  assign n4613 = n4610 | n4612;
  /*# t80_mcode.vhd:1435:39 */
  assign n4615 = ir == 8'b01101010;
  /*# t80_mcode.vhd:1435:39 */
  assign n4616 = n4613 | n4615;
  /*# t80_mcode.vhd:1435:50 */
  assign n4618 = ir == 8'b01101011;
  /*# t80_mcode.vhd:1435:50 */
  assign n4619 = n4616 | n4618;
  /*# t80_mcode.vhd:1435:61 */
  assign n4621 = ir == 8'b01101100;
  /*# t80_mcode.vhd:1435:61 */
  assign n4622 = n4619 | n4621;
  /*# t80_mcode.vhd:1435:72 */
  assign n4624 = ir == 8'b01101101;
  /*# t80_mcode.vhd:1435:72 */
  assign n4625 = n4622 | n4624;
  /*# t80_mcode.vhd:1435:83 */
  assign n4627 = ir == 8'b01101111;
  /*# t80_mcode.vhd:1435:83 */
  assign n4628 = n4625 | n4627;
  /*# t80_mcode.vhd:1436:17 */
  assign n4630 = ir == 8'b01110000;
  /*# t80_mcode.vhd:1436:17 */
  assign n4631 = n4628 | n4630;
  /*# t80_mcode.vhd:1436:28 */
  assign n4633 = ir == 8'b01110001;
  /*# t80_mcode.vhd:1436:28 */
  assign n4634 = n4631 | n4633;
  /*# t80_mcode.vhd:1436:39 */
  assign n4636 = ir == 8'b01110010;
  /*# t80_mcode.vhd:1436:39 */
  assign n4637 = n4634 | n4636;
  /*# t80_mcode.vhd:1436:50 */
  assign n4639 = ir == 8'b01110011;
  /*# t80_mcode.vhd:1436:50 */
  assign n4640 = n4637 | n4639;
  /*# t80_mcode.vhd:1436:61 */
  assign n4642 = ir == 8'b01110100;
  /*# t80_mcode.vhd:1436:61 */
  assign n4643 = n4640 | n4642;
  /*# t80_mcode.vhd:1436:72 */
  assign n4645 = ir == 8'b01110101;
  /*# t80_mcode.vhd:1436:72 */
  assign n4646 = n4643 | n4645;
  /*# t80_mcode.vhd:1436:83 */
  assign n4648 = ir == 8'b01110111;
  /*# t80_mcode.vhd:1436:83 */
  assign n4649 = n4646 | n4648;
  /*# t80_mcode.vhd:1437:17 */
  assign n4651 = ir == 8'b01111000;
  /*# t80_mcode.vhd:1437:17 */
  assign n4652 = n4649 | n4651;
  /*# t80_mcode.vhd:1437:28 */
  assign n4654 = ir == 8'b01111001;
  /*# t80_mcode.vhd:1437:28 */
  assign n4655 = n4652 | n4654;
  /*# t80_mcode.vhd:1437:39 */
  assign n4657 = ir == 8'b01111010;
  /*# t80_mcode.vhd:1437:39 */
  assign n4658 = n4655 | n4657;
  /*# t80_mcode.vhd:1437:50 */
  assign n4660 = ir == 8'b01111011;
  /*# t80_mcode.vhd:1437:50 */
  assign n4661 = n4658 | n4660;
  /*# t80_mcode.vhd:1437:61 */
  assign n4663 = ir == 8'b01111100;
  /*# t80_mcode.vhd:1437:61 */
  assign n4664 = n4661 | n4663;
  /*# t80_mcode.vhd:1437:72 */
  assign n4666 = ir == 8'b01111101;
  /*# t80_mcode.vhd:1437:72 */
  assign n4667 = n4664 | n4666;
  /*# t80_mcode.vhd:1437:83 */
  assign n4669 = ir == 8'b01111111;
  /*# t80_mcode.vhd:1437:83 */
  assign n4670 = n4667 | n4669;
  /*# t80_mcode.vhd:1460:22 */
  assign n4671 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1461:17 */
  assign n4673 = n4671 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1461:24 */
  assign n4675 = n4671 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1461:24 */
  assign n4676 = n4673 | n4675;
  /*# t80_mcode.vhd:1463:17 */
  assign n4678 = n4671 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1460:17 */
  assign n4679 = {n4678, n4676};
  /*# t80_mcode.vhd:1460:17 */
  always @*
    case (n4679)
      2'b10: n4681 = 3'b100;
      2'b01: n4681 = n2000;
      default: n4681 = n2000;
    endcase
  /*# t80_mcode.vhd:1460:17 */
  always @*
    case (n4679)
      2'b10: n4683 = 4'b1001;
      2'b01: n4683 = n2003;
      default: n4683 = n2003;
    endcase
  /*# t80_mcode.vhd:1460:17 */
  always @*
    case (n4679)
      2'b10: n4686 = 3'b111;
      2'b01: n4686 = 3'b010;
      default: n4686 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1457:13 */
  assign n4688 = ir == 8'b01000110;
  /*# t80_mcode.vhd:1457:28 */
  assign n4690 = ir == 8'b01001110;
  /*# t80_mcode.vhd:1457:28 */
  assign n4691 = n4688 | n4690;
  /*# t80_mcode.vhd:1457:39 */
  assign n4693 = ir == 8'b01010110;
  /*# t80_mcode.vhd:1457:39 */
  assign n4694 = n4691 | n4693;
  /*# t80_mcode.vhd:1457:50 */
  assign n4696 = ir == 8'b01011110;
  /*# t80_mcode.vhd:1457:50 */
  assign n4697 = n4694 | n4696;
  /*# t80_mcode.vhd:1457:61 */
  assign n4699 = ir == 8'b01100110;
  /*# t80_mcode.vhd:1457:61 */
  assign n4700 = n4697 | n4699;
  /*# t80_mcode.vhd:1457:72 */
  assign n4702 = ir == 8'b01101110;
  /*# t80_mcode.vhd:1457:72 */
  assign n4703 = n4700 | n4702;
  /*# t80_mcode.vhd:1457:83 */
  assign n4705 = ir == 8'b01110110;
  /*# t80_mcode.vhd:1457:83 */
  assign n4706 = n4703 | n4705;
  /*# t80_mcode.vhd:1457:94 */
  assign n4708 = ir == 8'b01111110;
  /*# t80_mcode.vhd:1457:94 */
  assign n4709 = n4706 | n4708;
  /*# t80_mcode.vhd:1477:28 */
  assign n4711 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1478:31 */
  assign n4713 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1478:21 */
  assign n4716 = n4713 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1478:21 */
  assign n4718 = n4713 ? 4'b1010 : n2003;
  /*# t80_mcode.vhd:1478:21 */
  assign n4721 = n4713 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1487:26 */
  assign n4722 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1488:21 */
  assign n4724 = n4722 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1488:28 */
  assign n4726 = n4722 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1488:28 */
  assign n4727 = n4724 | n4726;
  /*# t80_mcode.vhd:1490:21 */
  assign n4729 = n4722 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1496:21 */
  assign n4731 = n4722 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1487:21 */
  assign n4732 = {n4731, n4729, n4727};
  /*# t80_mcode.vhd:1487:21 */
  always @*
    case (n4732)
      3'b100: n4734 = n2000;
      3'b010: n4734 = 3'b100;
      3'b001: n4734 = n2000;
      default: n4734 = n2000;
    endcase
  /*# t80_mcode.vhd:1487:21 */
  always @*
    case (n4732)
      3'b100: n4737 = 1'b0;
      3'b010: n4737 = 1'b1;
      3'b001: n4737 = 1'b0;
      default: n4737 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1487:21 */
  always @*
    case (n4732)
      3'b100: n4739 = n2003;
      3'b010: n4739 = 4'b1010;
      3'b001: n4739 = n2003;
      default: n4739 = n2003;
    endcase
  /*# t80_mcode.vhd:1487:21 */
  always @*
    case (n4732)
      3'b100: n4742 = 1'b0;
      3'b010: n4742 = 1'b1;
      3'b001: n4742 = 1'b0;
      default: n4742 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1487:21 */
  always @*
    case (n4732)
      3'b100: n4746 = 3'b111;
      3'b010: n4746 = 3'b010;
      3'b001: n4746 = 3'b010;
      default: n4746 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1487:21 */
  always @*
    case (n4732)
      3'b100: n4749 = 1'b1;
      3'b010: n4749 = 1'b0;
      3'b001: n4749 = 1'b0;
      default: n4749 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1477:17 */
  assign n4752 = n4711 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1477:17 */
  assign n4753 = n4711 ? n2000 : n4734;
  /*# t80_mcode.vhd:1477:17 */
  assign n4754 = n4711 ? n4716 : n4737;
  /*# t80_mcode.vhd:1477:17 */
  assign n4755 = n4711 ? n4718 : n4739;
  /*# t80_mcode.vhd:1477:17 */
  assign n4756 = n4711 ? n4721 : n4742;
  /*# t80_mcode.vhd:1477:17 */
  assign n4758 = n4711 ? 3'b111 : n4746;
  /*# t80_mcode.vhd:1477:17 */
  assign n4760 = n4711 ? 1'b0 : n4749;
  /*# t80_mcode.vhd:1477:17 */
  assign n4763 = n4711 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1468:13 */
  assign n4765 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1468:28 */
  assign n4767 = ir == 8'b11000001;
  /*# t80_mcode.vhd:1468:28 */
  assign n4768 = n4765 | n4767;
  /*# t80_mcode.vhd:1468:39 */
  assign n4770 = ir == 8'b11000010;
  /*# t80_mcode.vhd:1468:39 */
  assign n4771 = n4768 | n4770;
  /*# t80_mcode.vhd:1468:50 */
  assign n4773 = ir == 8'b11000011;
  /*# t80_mcode.vhd:1468:50 */
  assign n4774 = n4771 | n4773;
  /*# t80_mcode.vhd:1468:61 */
  assign n4776 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1468:61 */
  assign n4777 = n4774 | n4776;
  /*# t80_mcode.vhd:1468:72 */
  assign n4779 = ir == 8'b11000101;
  /*# t80_mcode.vhd:1468:72 */
  assign n4780 = n4777 | n4779;
  /*# t80_mcode.vhd:1468:83 */
  assign n4782 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1468:83 */
  assign n4783 = n4780 | n4782;
  /*# t80_mcode.vhd:1469:17 */
  assign n4785 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1469:17 */
  assign n4786 = n4783 | n4785;
  /*# t80_mcode.vhd:1469:28 */
  assign n4788 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1469:28 */
  assign n4789 = n4786 | n4788;
  /*# t80_mcode.vhd:1469:39 */
  assign n4791 = ir == 8'b11001010;
  /*# t80_mcode.vhd:1469:39 */
  assign n4792 = n4789 | n4791;
  /*# t80_mcode.vhd:1469:50 */
  assign n4794 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1469:50 */
  assign n4795 = n4792 | n4794;
  /*# t80_mcode.vhd:1469:61 */
  assign n4797 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1469:61 */
  assign n4798 = n4795 | n4797;
  /*# t80_mcode.vhd:1469:72 */
  assign n4800 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1469:72 */
  assign n4801 = n4798 | n4800;
  /*# t80_mcode.vhd:1469:83 */
  assign n4803 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1469:83 */
  assign n4804 = n4801 | n4803;
  /*# t80_mcode.vhd:1470:17 */
  assign n4806 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1470:17 */
  assign n4807 = n4804 | n4806;
  /*# t80_mcode.vhd:1470:28 */
  assign n4809 = ir == 8'b11010001;
  /*# t80_mcode.vhd:1470:28 */
  assign n4810 = n4807 | n4809;
  /*# t80_mcode.vhd:1470:39 */
  assign n4812 = ir == 8'b11010010;
  /*# t80_mcode.vhd:1470:39 */
  assign n4813 = n4810 | n4812;
  /*# t80_mcode.vhd:1470:50 */
  assign n4815 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1470:50 */
  assign n4816 = n4813 | n4815;
  /*# t80_mcode.vhd:1470:61 */
  assign n4818 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1470:61 */
  assign n4819 = n4816 | n4818;
  /*# t80_mcode.vhd:1470:72 */
  assign n4821 = ir == 8'b11010101;
  /*# t80_mcode.vhd:1470:72 */
  assign n4822 = n4819 | n4821;
  /*# t80_mcode.vhd:1470:83 */
  assign n4824 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1470:83 */
  assign n4825 = n4822 | n4824;
  /*# t80_mcode.vhd:1471:17 */
  assign n4827 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1471:17 */
  assign n4828 = n4825 | n4827;
  /*# t80_mcode.vhd:1471:28 */
  assign n4830 = ir == 8'b11011001;
  /*# t80_mcode.vhd:1471:28 */
  assign n4831 = n4828 | n4830;
  /*# t80_mcode.vhd:1471:39 */
  assign n4833 = ir == 8'b11011010;
  /*# t80_mcode.vhd:1471:39 */
  assign n4834 = n4831 | n4833;
  /*# t80_mcode.vhd:1471:50 */
  assign n4836 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1471:50 */
  assign n4837 = n4834 | n4836;
  /*# t80_mcode.vhd:1471:61 */
  assign n4839 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1471:61 */
  assign n4840 = n4837 | n4839;
  /*# t80_mcode.vhd:1471:72 */
  assign n4842 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1471:72 */
  assign n4843 = n4840 | n4842;
  /*# t80_mcode.vhd:1471:83 */
  assign n4845 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1471:83 */
  assign n4846 = n4843 | n4845;
  /*# t80_mcode.vhd:1472:17 */
  assign n4848 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1472:17 */
  assign n4849 = n4846 | n4848;
  /*# t80_mcode.vhd:1472:28 */
  assign n4851 = ir == 8'b11100001;
  /*# t80_mcode.vhd:1472:28 */
  assign n4852 = n4849 | n4851;
  /*# t80_mcode.vhd:1472:39 */
  assign n4854 = ir == 8'b11100010;
  /*# t80_mcode.vhd:1472:39 */
  assign n4855 = n4852 | n4854;
  /*# t80_mcode.vhd:1472:50 */
  assign n4857 = ir == 8'b11100011;
  /*# t80_mcode.vhd:1472:50 */
  assign n4858 = n4855 | n4857;
  /*# t80_mcode.vhd:1472:61 */
  assign n4860 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1472:61 */
  assign n4861 = n4858 | n4860;
  /*# t80_mcode.vhd:1472:72 */
  assign n4863 = ir == 8'b11100101;
  /*# t80_mcode.vhd:1472:72 */
  assign n4864 = n4861 | n4863;
  /*# t80_mcode.vhd:1472:83 */
  assign n4866 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1472:83 */
  assign n4867 = n4864 | n4866;
  /*# t80_mcode.vhd:1473:17 */
  assign n4869 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1473:17 */
  assign n4870 = n4867 | n4869;
  /*# t80_mcode.vhd:1473:28 */
  assign n4872 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1473:28 */
  assign n4873 = n4870 | n4872;
  /*# t80_mcode.vhd:1473:39 */
  assign n4875 = ir == 8'b11101010;
  /*# t80_mcode.vhd:1473:39 */
  assign n4876 = n4873 | n4875;
  /*# t80_mcode.vhd:1473:50 */
  assign n4878 = ir == 8'b11101011;
  /*# t80_mcode.vhd:1473:50 */
  assign n4879 = n4876 | n4878;
  /*# t80_mcode.vhd:1473:61 */
  assign n4881 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1473:61 */
  assign n4882 = n4879 | n4881;
  /*# t80_mcode.vhd:1473:72 */
  assign n4884 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1473:72 */
  assign n4885 = n4882 | n4884;
  /*# t80_mcode.vhd:1473:83 */
  assign n4887 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1473:83 */
  assign n4888 = n4885 | n4887;
  /*# t80_mcode.vhd:1474:17 */
  assign n4890 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1474:17 */
  assign n4891 = n4888 | n4890;
  /*# t80_mcode.vhd:1474:28 */
  assign n4893 = ir == 8'b11110001;
  /*# t80_mcode.vhd:1474:28 */
  assign n4894 = n4891 | n4893;
  /*# t80_mcode.vhd:1474:39 */
  assign n4896 = ir == 8'b11110010;
  /*# t80_mcode.vhd:1474:39 */
  assign n4897 = n4894 | n4896;
  /*# t80_mcode.vhd:1474:50 */
  assign n4899 = ir == 8'b11110011;
  /*# t80_mcode.vhd:1474:50 */
  assign n4900 = n4897 | n4899;
  /*# t80_mcode.vhd:1474:61 */
  assign n4902 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1474:61 */
  assign n4903 = n4900 | n4902;
  /*# t80_mcode.vhd:1474:72 */
  assign n4905 = ir == 8'b11110101;
  /*# t80_mcode.vhd:1474:72 */
  assign n4906 = n4903 | n4905;
  /*# t80_mcode.vhd:1474:83 */
  assign n4908 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1474:83 */
  assign n4909 = n4906 | n4908;
  /*# t80_mcode.vhd:1475:17 */
  assign n4911 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1475:17 */
  assign n4912 = n4909 | n4911;
  /*# t80_mcode.vhd:1475:28 */
  assign n4914 = ir == 8'b11111001;
  /*# t80_mcode.vhd:1475:28 */
  assign n4915 = n4912 | n4914;
  /*# t80_mcode.vhd:1475:39 */
  assign n4917 = ir == 8'b11111010;
  /*# t80_mcode.vhd:1475:39 */
  assign n4918 = n4915 | n4917;
  /*# t80_mcode.vhd:1475:50 */
  assign n4920 = ir == 8'b11111011;
  /*# t80_mcode.vhd:1475:50 */
  assign n4921 = n4918 | n4920;
  /*# t80_mcode.vhd:1475:61 */
  assign n4923 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1475:61 */
  assign n4924 = n4921 | n4923;
  /*# t80_mcode.vhd:1475:72 */
  assign n4926 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1475:72 */
  assign n4927 = n4924 | n4926;
  /*# t80_mcode.vhd:1475:83 */
  assign n4929 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1475:83 */
  assign n4930 = n4927 | n4929;
  /*# t80_mcode.vhd:1504:22 */
  assign n4931 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1505:17 */
  assign n4933 = n4931 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1505:24 */
  assign n4935 = n4931 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1505:24 */
  assign n4936 = n4933 | n4935;
  /*# t80_mcode.vhd:1507:17 */
  assign n4938 = n4931 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1513:17 */
  assign n4940 = n4931 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1504:17 */
  assign n4941 = {n4940, n4938, n4936};
  /*# t80_mcode.vhd:1504:17 */
  always @*
    case (n4941)
      3'b100: n4943 = n2000;
      3'b010: n4943 = 3'b100;
      3'b001: n4943 = n2000;
      default: n4943 = n2000;
    endcase
  /*# t80_mcode.vhd:1504:17 */
  always @*
    case (n4941)
      3'b100: n4946 = 1'b0;
      3'b010: n4946 = 1'b1;
      3'b001: n4946 = 1'b0;
      default: n4946 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1504:17 */
  always @*
    case (n4941)
      3'b100: n4948 = n2003;
      3'b010: n4948 = 4'b1010;
      3'b001: n4948 = n2003;
      default: n4948 = n2003;
    endcase
  /*# t80_mcode.vhd:1504:17 */
  always @*
    case (n4941)
      3'b100: n4951 = 1'b0;
      3'b010: n4951 = 1'b1;
      3'b001: n4951 = 1'b0;
      default: n4951 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1504:17 */
  always @*
    case (n4941)
      3'b100: n4955 = 3'b111;
      3'b010: n4955 = 3'b010;
      3'b001: n4955 = 3'b010;
      default: n4955 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1504:17 */
  always @*
    case (n4941)
      3'b100: n4958 = 1'b1;
      3'b010: n4958 = 1'b0;
      3'b001: n4958 = 1'b0;
      default: n4958 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1501:13 */
  assign n4960 = ir == 8'b11000110;
  /*# t80_mcode.vhd:1501:28 */
  assign n4962 = ir == 8'b11001110;
  /*# t80_mcode.vhd:1501:28 */
  assign n4963 = n4960 | n4962;
  /*# t80_mcode.vhd:1501:39 */
  assign n4965 = ir == 8'b11010110;
  /*# t80_mcode.vhd:1501:39 */
  assign n4966 = n4963 | n4965;
  /*# t80_mcode.vhd:1501:50 */
  assign n4968 = ir == 8'b11011110;
  /*# t80_mcode.vhd:1501:50 */
  assign n4969 = n4966 | n4968;
  /*# t80_mcode.vhd:1501:61 */
  assign n4971 = ir == 8'b11100110;
  /*# t80_mcode.vhd:1501:61 */
  assign n4972 = n4969 | n4971;
  /*# t80_mcode.vhd:1501:72 */
  assign n4974 = ir == 8'b11101110;
  /*# t80_mcode.vhd:1501:72 */
  assign n4975 = n4972 | n4974;
  /*# t80_mcode.vhd:1501:83 */
  assign n4977 = ir == 8'b11110110;
  /*# t80_mcode.vhd:1501:83 */
  assign n4978 = n4975 | n4977;
  /*# t80_mcode.vhd:1501:94 */
  assign n4980 = ir == 8'b11111110;
  /*# t80_mcode.vhd:1501:94 */
  assign n4981 = n4978 | n4980;
  /*# t80_mcode.vhd:1526:28 */
  assign n4983 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1527:31 */
  assign n4985 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1527:21 */
  assign n4988 = n4985 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1527:21 */
  assign n4990 = n4985 ? 4'b1011 : n2003;
  /*# t80_mcode.vhd:1527:21 */
  assign n4993 = n4985 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1536:26 */
  assign n4994 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1537:21 */
  assign n4996 = n4994 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1537:28 */
  assign n4998 = n4994 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1537:28 */
  assign n4999 = n4996 | n4998;
  /*# t80_mcode.vhd:1539:21 */
  assign n5001 = n4994 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1545:21 */
  assign n5003 = n4994 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1536:21 */
  assign n5004 = {n5003, n5001, n4999};
  /*# t80_mcode.vhd:1536:21 */
  always @*
    case (n5004)
      3'b100: n5006 = n2000;
      3'b010: n5006 = 3'b100;
      3'b001: n5006 = n2000;
      default: n5006 = n2000;
    endcase
  /*# t80_mcode.vhd:1536:21 */
  always @*
    case (n5004)
      3'b100: n5009 = 1'b0;
      3'b010: n5009 = 1'b1;
      3'b001: n5009 = 1'b0;
      default: n5009 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1536:21 */
  always @*
    case (n5004)
      3'b100: n5011 = n2003;
      3'b010: n5011 = 4'b1011;
      3'b001: n5011 = n2003;
      default: n5011 = n2003;
    endcase
  /*# t80_mcode.vhd:1536:21 */
  always @*
    case (n5004)
      3'b100: n5014 = 1'b0;
      3'b010: n5014 = 1'b1;
      3'b001: n5014 = 1'b0;
      default: n5014 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1536:21 */
  always @*
    case (n5004)
      3'b100: n5018 = 3'b111;
      3'b010: n5018 = 3'b010;
      3'b001: n5018 = 3'b010;
      default: n5018 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1536:21 */
  always @*
    case (n5004)
      3'b100: n5021 = 1'b1;
      3'b010: n5021 = 1'b0;
      3'b001: n5021 = 1'b0;
      default: n5021 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1526:17 */
  assign n5024 = n4983 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1526:17 */
  assign n5025 = n4983 ? n2000 : n5006;
  /*# t80_mcode.vhd:1526:17 */
  assign n5026 = n4983 ? n4988 : n5009;
  /*# t80_mcode.vhd:1526:17 */
  assign n5027 = n4983 ? n4990 : n5011;
  /*# t80_mcode.vhd:1526:17 */
  assign n5028 = n4983 ? n4993 : n5014;
  /*# t80_mcode.vhd:1526:17 */
  assign n5030 = n4983 ? 3'b111 : n5018;
  /*# t80_mcode.vhd:1526:17 */
  assign n5032 = n4983 ? 1'b0 : n5021;
  /*# t80_mcode.vhd:1526:17 */
  assign n5035 = n4983 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1517:13 */
  assign n5037 = ir == 8'b10000000;
  /*# t80_mcode.vhd:1517:28 */
  assign n5039 = ir == 8'b10000001;
  /*# t80_mcode.vhd:1517:28 */
  assign n5040 = n5037 | n5039;
  /*# t80_mcode.vhd:1517:39 */
  assign n5042 = ir == 8'b10000010;
  /*# t80_mcode.vhd:1517:39 */
  assign n5043 = n5040 | n5042;
  /*# t80_mcode.vhd:1517:50 */
  assign n5045 = ir == 8'b10000011;
  /*# t80_mcode.vhd:1517:50 */
  assign n5046 = n5043 | n5045;
  /*# t80_mcode.vhd:1517:61 */
  assign n5048 = ir == 8'b10000100;
  /*# t80_mcode.vhd:1517:61 */
  assign n5049 = n5046 | n5048;
  /*# t80_mcode.vhd:1517:72 */
  assign n5051 = ir == 8'b10000101;
  /*# t80_mcode.vhd:1517:72 */
  assign n5052 = n5049 | n5051;
  /*# t80_mcode.vhd:1517:83 */
  assign n5054 = ir == 8'b10000111;
  /*# t80_mcode.vhd:1517:83 */
  assign n5055 = n5052 | n5054;
  /*# t80_mcode.vhd:1518:17 */
  assign n5057 = ir == 8'b10001000;
  /*# t80_mcode.vhd:1518:17 */
  assign n5058 = n5055 | n5057;
  /*# t80_mcode.vhd:1518:28 */
  assign n5060 = ir == 8'b10001001;
  /*# t80_mcode.vhd:1518:28 */
  assign n5061 = n5058 | n5060;
  /*# t80_mcode.vhd:1518:39 */
  assign n5063 = ir == 8'b10001010;
  /*# t80_mcode.vhd:1518:39 */
  assign n5064 = n5061 | n5063;
  /*# t80_mcode.vhd:1518:50 */
  assign n5066 = ir == 8'b10001011;
  /*# t80_mcode.vhd:1518:50 */
  assign n5067 = n5064 | n5066;
  /*# t80_mcode.vhd:1518:61 */
  assign n5069 = ir == 8'b10001100;
  /*# t80_mcode.vhd:1518:61 */
  assign n5070 = n5067 | n5069;
  /*# t80_mcode.vhd:1518:72 */
  assign n5072 = ir == 8'b10001101;
  /*# t80_mcode.vhd:1518:72 */
  assign n5073 = n5070 | n5072;
  /*# t80_mcode.vhd:1518:83 */
  assign n5075 = ir == 8'b10001111;
  /*# t80_mcode.vhd:1518:83 */
  assign n5076 = n5073 | n5075;
  /*# t80_mcode.vhd:1519:17 */
  assign n5078 = ir == 8'b10010000;
  /*# t80_mcode.vhd:1519:17 */
  assign n5079 = n5076 | n5078;
  /*# t80_mcode.vhd:1519:28 */
  assign n5081 = ir == 8'b10010001;
  /*# t80_mcode.vhd:1519:28 */
  assign n5082 = n5079 | n5081;
  /*# t80_mcode.vhd:1519:39 */
  assign n5084 = ir == 8'b10010010;
  /*# t80_mcode.vhd:1519:39 */
  assign n5085 = n5082 | n5084;
  /*# t80_mcode.vhd:1519:50 */
  assign n5087 = ir == 8'b10010011;
  /*# t80_mcode.vhd:1519:50 */
  assign n5088 = n5085 | n5087;
  /*# t80_mcode.vhd:1519:61 */
  assign n5090 = ir == 8'b10010100;
  /*# t80_mcode.vhd:1519:61 */
  assign n5091 = n5088 | n5090;
  /*# t80_mcode.vhd:1519:72 */
  assign n5093 = ir == 8'b10010101;
  /*# t80_mcode.vhd:1519:72 */
  assign n5094 = n5091 | n5093;
  /*# t80_mcode.vhd:1519:83 */
  assign n5096 = ir == 8'b10010111;
  /*# t80_mcode.vhd:1519:83 */
  assign n5097 = n5094 | n5096;
  /*# t80_mcode.vhd:1520:17 */
  assign n5099 = ir == 8'b10011000;
  /*# t80_mcode.vhd:1520:17 */
  assign n5100 = n5097 | n5099;
  /*# t80_mcode.vhd:1520:28 */
  assign n5102 = ir == 8'b10011001;
  /*# t80_mcode.vhd:1520:28 */
  assign n5103 = n5100 | n5102;
  /*# t80_mcode.vhd:1520:39 */
  assign n5105 = ir == 8'b10011010;
  /*# t80_mcode.vhd:1520:39 */
  assign n5106 = n5103 | n5105;
  /*# t80_mcode.vhd:1520:50 */
  assign n5108 = ir == 8'b10011011;
  /*# t80_mcode.vhd:1520:50 */
  assign n5109 = n5106 | n5108;
  /*# t80_mcode.vhd:1520:61 */
  assign n5111 = ir == 8'b10011100;
  /*# t80_mcode.vhd:1520:61 */
  assign n5112 = n5109 | n5111;
  /*# t80_mcode.vhd:1520:72 */
  assign n5114 = ir == 8'b10011101;
  /*# t80_mcode.vhd:1520:72 */
  assign n5115 = n5112 | n5114;
  /*# t80_mcode.vhd:1520:83 */
  assign n5117 = ir == 8'b10011111;
  /*# t80_mcode.vhd:1520:83 */
  assign n5118 = n5115 | n5117;
  /*# t80_mcode.vhd:1521:17 */
  assign n5120 = ir == 8'b10100000;
  /*# t80_mcode.vhd:1521:17 */
  assign n5121 = n5118 | n5120;
  /*# t80_mcode.vhd:1521:28 */
  assign n5123 = ir == 8'b10100001;
  /*# t80_mcode.vhd:1521:28 */
  assign n5124 = n5121 | n5123;
  /*# t80_mcode.vhd:1521:39 */
  assign n5126 = ir == 8'b10100010;
  /*# t80_mcode.vhd:1521:39 */
  assign n5127 = n5124 | n5126;
  /*# t80_mcode.vhd:1521:50 */
  assign n5129 = ir == 8'b10100011;
  /*# t80_mcode.vhd:1521:50 */
  assign n5130 = n5127 | n5129;
  /*# t80_mcode.vhd:1521:61 */
  assign n5132 = ir == 8'b10100100;
  /*# t80_mcode.vhd:1521:61 */
  assign n5133 = n5130 | n5132;
  /*# t80_mcode.vhd:1521:72 */
  assign n5135 = ir == 8'b10100101;
  /*# t80_mcode.vhd:1521:72 */
  assign n5136 = n5133 | n5135;
  /*# t80_mcode.vhd:1521:83 */
  assign n5138 = ir == 8'b10100111;
  /*# t80_mcode.vhd:1521:83 */
  assign n5139 = n5136 | n5138;
  /*# t80_mcode.vhd:1522:17 */
  assign n5141 = ir == 8'b10101000;
  /*# t80_mcode.vhd:1522:17 */
  assign n5142 = n5139 | n5141;
  /*# t80_mcode.vhd:1522:28 */
  assign n5144 = ir == 8'b10101001;
  /*# t80_mcode.vhd:1522:28 */
  assign n5145 = n5142 | n5144;
  /*# t80_mcode.vhd:1522:39 */
  assign n5147 = ir == 8'b10101010;
  /*# t80_mcode.vhd:1522:39 */
  assign n5148 = n5145 | n5147;
  /*# t80_mcode.vhd:1522:50 */
  assign n5150 = ir == 8'b10101011;
  /*# t80_mcode.vhd:1522:50 */
  assign n5151 = n5148 | n5150;
  /*# t80_mcode.vhd:1522:61 */
  assign n5153 = ir == 8'b10101100;
  /*# t80_mcode.vhd:1522:61 */
  assign n5154 = n5151 | n5153;
  /*# t80_mcode.vhd:1522:72 */
  assign n5156 = ir == 8'b10101101;
  /*# t80_mcode.vhd:1522:72 */
  assign n5157 = n5154 | n5156;
  /*# t80_mcode.vhd:1522:83 */
  assign n5159 = ir == 8'b10101111;
  /*# t80_mcode.vhd:1522:83 */
  assign n5160 = n5157 | n5159;
  /*# t80_mcode.vhd:1523:17 */
  assign n5162 = ir == 8'b10110000;
  /*# t80_mcode.vhd:1523:17 */
  assign n5163 = n5160 | n5162;
  /*# t80_mcode.vhd:1523:28 */
  assign n5165 = ir == 8'b10110001;
  /*# t80_mcode.vhd:1523:28 */
  assign n5166 = n5163 | n5165;
  /*# t80_mcode.vhd:1523:39 */
  assign n5168 = ir == 8'b10110010;
  /*# t80_mcode.vhd:1523:39 */
  assign n5169 = n5166 | n5168;
  /*# t80_mcode.vhd:1523:50 */
  assign n5171 = ir == 8'b10110011;
  /*# t80_mcode.vhd:1523:50 */
  assign n5172 = n5169 | n5171;
  /*# t80_mcode.vhd:1523:61 */
  assign n5174 = ir == 8'b10110100;
  /*# t80_mcode.vhd:1523:61 */
  assign n5175 = n5172 | n5174;
  /*# t80_mcode.vhd:1523:72 */
  assign n5177 = ir == 8'b10110101;
  /*# t80_mcode.vhd:1523:72 */
  assign n5178 = n5175 | n5177;
  /*# t80_mcode.vhd:1523:83 */
  assign n5180 = ir == 8'b10110111;
  /*# t80_mcode.vhd:1523:83 */
  assign n5181 = n5178 | n5180;
  /*# t80_mcode.vhd:1524:17 */
  assign n5183 = ir == 8'b10111000;
  /*# t80_mcode.vhd:1524:17 */
  assign n5184 = n5181 | n5183;
  /*# t80_mcode.vhd:1524:28 */
  assign n5186 = ir == 8'b10111001;
  /*# t80_mcode.vhd:1524:28 */
  assign n5187 = n5184 | n5186;
  /*# t80_mcode.vhd:1524:39 */
  assign n5189 = ir == 8'b10111010;
  /*# t80_mcode.vhd:1524:39 */
  assign n5190 = n5187 | n5189;
  /*# t80_mcode.vhd:1524:50 */
  assign n5192 = ir == 8'b10111011;
  /*# t80_mcode.vhd:1524:50 */
  assign n5193 = n5190 | n5192;
  /*# t80_mcode.vhd:1524:61 */
  assign n5195 = ir == 8'b10111100;
  /*# t80_mcode.vhd:1524:61 */
  assign n5196 = n5193 | n5195;
  /*# t80_mcode.vhd:1524:72 */
  assign n5198 = ir == 8'b10111101;
  /*# t80_mcode.vhd:1524:72 */
  assign n5199 = n5196 | n5198;
  /*# t80_mcode.vhd:1524:83 */
  assign n5201 = ir == 8'b10111111;
  /*# t80_mcode.vhd:1524:83 */
  assign n5202 = n5199 | n5201;
  /*# t80_mcode.vhd:1554:22 */
  assign n5203 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1555:17 */
  assign n5205 = n5203 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1555:24 */
  assign n5207 = n5203 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1555:24 */
  assign n5208 = n5205 | n5207;
  /*# t80_mcode.vhd:1557:17 */
  assign n5210 = n5203 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1563:17 */
  assign n5212 = n5203 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1554:17 */
  assign n5213 = {n5212, n5210, n5208};
  /*# t80_mcode.vhd:1554:17 */
  always @*
    case (n5213)
      3'b100: n5215 = n2000;
      3'b010: n5215 = 3'b100;
      3'b001: n5215 = n2000;
      default: n5215 = n2000;
    endcase
  /*# t80_mcode.vhd:1554:17 */
  always @*
    case (n5213)
      3'b100: n5218 = 1'b0;
      3'b010: n5218 = 1'b1;
      3'b001: n5218 = 1'b0;
      default: n5218 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1554:17 */
  always @*
    case (n5213)
      3'b100: n5220 = n2003;
      3'b010: n5220 = 4'b1011;
      3'b001: n5220 = n2003;
      default: n5220 = n2003;
    endcase
  /*# t80_mcode.vhd:1554:17 */
  always @*
    case (n5213)
      3'b100: n5223 = 1'b0;
      3'b010: n5223 = 1'b1;
      3'b001: n5223 = 1'b0;
      default: n5223 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1554:17 */
  always @*
    case (n5213)
      3'b100: n5227 = 3'b111;
      3'b010: n5227 = 3'b010;
      3'b001: n5227 = 3'b010;
      default: n5227 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1554:17 */
  always @*
    case (n5213)
      3'b100: n5230 = 1'b1;
      3'b010: n5230 = 1'b0;
      3'b001: n5230 = 1'b0;
      default: n5230 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1551:13 */
  assign n5232 = ir == 8'b10000110;
  /*# t80_mcode.vhd:1551:28 */
  assign n5234 = ir == 8'b10001110;
  /*# t80_mcode.vhd:1551:28 */
  assign n5235 = n5232 | n5234;
  /*# t80_mcode.vhd:1551:39 */
  assign n5237 = ir == 8'b10010110;
  /*# t80_mcode.vhd:1551:39 */
  assign n5238 = n5235 | n5237;
  /*# t80_mcode.vhd:1551:50 */
  assign n5240 = ir == 8'b10011110;
  /*# t80_mcode.vhd:1551:50 */
  assign n5241 = n5238 | n5240;
  /*# t80_mcode.vhd:1551:61 */
  assign n5243 = ir == 8'b10100110;
  /*# t80_mcode.vhd:1551:61 */
  assign n5244 = n5241 | n5243;
  /*# t80_mcode.vhd:1551:72 */
  assign n5246 = ir == 8'b10101110;
  /*# t80_mcode.vhd:1551:72 */
  assign n5247 = n5244 | n5246;
  /*# t80_mcode.vhd:1551:83 */
  assign n5249 = ir == 8'b10110110;
  /*# t80_mcode.vhd:1551:83 */
  assign n5250 = n5247 | n5249;
  /*# t80_mcode.vhd:1551:94 */
  assign n5252 = ir == 8'b10111110;
  /*# t80_mcode.vhd:1551:94 */
  assign n5253 = n5250 | n5252;
  /*# t80_mcode.vhd:1365:13 */
  assign n5254 = {n5253, n5202, n4981, n4930, n4709, n4670, n4468, n4417};
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5254)
      8'b10000000: n5260 = 3'b011;
      8'b01000000: n5260 = n5024;
      8'b00100000: n5260 = 3'b011;
      8'b00010000: n5260 = n4752;
      8'b00001000: n5260 = 3'b010;
      8'b00000100: n5260 = n4495;
      8'b00000010: n5260 = 3'b011;
      8'b00000001: n5260 = n4239;
      default: n5260 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5254)
      8'b10000000: n5262 = n5215;
      8'b01000000: n5262 = n5025;
      8'b00100000: n5262 = n4943;
      8'b00010000: n5262 = n4753;
      8'b00001000: n5262 = n4681;
      8'b00000100: n5262 = n4496;
      8'b00000010: n5262 = n4430;
      8'b00000001: n5262 = n4240;
      default: n5262 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5254)
      8'b10000000: n5265 = n5218;
      8'b01000000: n5265 = n5026;
      8'b00100000: n5265 = n4946;
      8'b00010000: n5265 = n4754;
      8'b00001000: n5265 = 1'b0;
      8'b00000100: n5265 = 1'b0;
      8'b00000010: n5265 = n4433;
      8'b00000001: n5265 = n4241;
      default: n5265 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5254)
      8'b10000000: n5267 = n4196;
      8'b01000000: n5267 = n4196;
      8'b00100000: n5267 = n4196;
      8'b00010000: n5267 = n4196;
      8'b00001000: n5267 = n4196;
      8'b00000100: n5267 = n4474;
      8'b00000010: n5267 = n4196;
      8'b00000001: n5267 = n4196;
      default: n5267 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5254)
      8'b10000000: n5269 = n5220;
      8'b01000000: n5269 = n5027;
      8'b00100000: n5269 = n4948;
      8'b00010000: n5269 = n4755;
      8'b00001000: n5269 = n4683;
      8'b00000100: n5269 = n4498;
      8'b00000010: n5269 = n4435;
      8'b00000001: n5269 = n4242;
      default: n5269 = 4'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5254)
      8'b10000000: n5272 = n5223;
      8'b01000000: n5272 = n5028;
      8'b00100000: n5272 = n4951;
      8'b00010000: n5272 = n4756;
      8'b00001000: n5272 = 1'b0;
      8'b00000100: n5272 = 1'b0;
      8'b00000010: n5272 = n4438;
      8'b00000001: n5272 = n4243;
      default: n5272 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5254)
      8'b10000000: n5274 = n5227;
      8'b01000000: n5274 = n5030;
      8'b00100000: n5274 = n4955;
      8'b00010000: n5274 = n4758;
      8'b00001000: n5274 = n4686;
      8'b00000100: n5274 = n4500;
      8'b00000010: n5274 = n4442;
      8'b00000001: n5274 = n4245;
      default: n5274 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5254)
      8'b10000000: n5277 = n5230;
      8'b01000000: n5277 = n5032;
      8'b00100000: n5277 = n4958;
      8'b00010000: n5277 = n4760;
      8'b00001000: n5277 = 1'b0;
      8'b00000100: n5277 = 1'b0;
      8'b00000010: n5277 = n4445;
      8'b00000001: n5277 = n4247;
      default: n5277 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5254)
      8'b10000000: n5280 = 1'b0;
      8'b01000000: n5280 = n5035;
      8'b00100000: n5280 = 1'b0;
      8'b00010000: n5280 = n4763;
      8'b00001000: n5280 = 1'b0;
      8'b00000100: n5280 = n4503;
      8'b00000010: n5280 = 1'b0;
      8'b00000001: n5280 = n4250;
      default: n5280 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1354:17 */
  assign n5282 = iset == 2'b01;
  /*# t80_mcode.vhd:1578:25 */
  assign n5284 = ir == 8'b00000000;
  /*# t80_mcode.vhd:1578:40 */
  assign n5286 = ir == 8'b00000001;
  /*# t80_mcode.vhd:1578:40 */
  assign n5287 = n5284 | n5286;
  /*# t80_mcode.vhd:1578:51 */
  assign n5289 = ir == 8'b00000010;
  /*# t80_mcode.vhd:1578:51 */
  assign n5290 = n5287 | n5289;
  /*# t80_mcode.vhd:1578:62 */
  assign n5292 = ir == 8'b00000011;
  /*# t80_mcode.vhd:1578:62 */
  assign n5293 = n5290 | n5292;
  /*# t80_mcode.vhd:1578:73 */
  assign n5295 = ir == 8'b00000100;
  /*# t80_mcode.vhd:1578:73 */
  assign n5296 = n5293 | n5295;
  /*# t80_mcode.vhd:1578:84 */
  assign n5298 = ir == 8'b00000101;
  /*# t80_mcode.vhd:1578:84 */
  assign n5299 = n5296 | n5298;
  /*# t80_mcode.vhd:1578:95 */
  assign n5301 = ir == 8'b00000110;
  /*# t80_mcode.vhd:1578:95 */
  assign n5302 = n5299 | n5301;
  /*# t80_mcode.vhd:1578:106 */
  assign n5304 = ir == 8'b00000111;
  /*# t80_mcode.vhd:1578:106 */
  assign n5305 = n5302 | n5304;
  /*# t80_mcode.vhd:1579:33 */
  assign n5307 = ir == 8'b00001000;
  /*# t80_mcode.vhd:1579:33 */
  assign n5308 = n5305 | n5307;
  /*# t80_mcode.vhd:1579:44 */
  assign n5310 = ir == 8'b00001001;
  /*# t80_mcode.vhd:1579:44 */
  assign n5311 = n5308 | n5310;
  /*# t80_mcode.vhd:1579:55 */
  assign n5313 = ir == 8'b00001010;
  /*# t80_mcode.vhd:1579:55 */
  assign n5314 = n5311 | n5313;
  /*# t80_mcode.vhd:1579:66 */
  assign n5316 = ir == 8'b00001011;
  /*# t80_mcode.vhd:1579:66 */
  assign n5317 = n5314 | n5316;
  /*# t80_mcode.vhd:1579:77 */
  assign n5319 = ir == 8'b00001100;
  /*# t80_mcode.vhd:1579:77 */
  assign n5320 = n5317 | n5319;
  /*# t80_mcode.vhd:1579:88 */
  assign n5322 = ir == 8'b00001101;
  /*# t80_mcode.vhd:1579:88 */
  assign n5323 = n5320 | n5322;
  /*# t80_mcode.vhd:1579:99 */
  assign n5325 = ir == 8'b00001110;
  /*# t80_mcode.vhd:1579:99 */
  assign n5326 = n5323 | n5325;
  /*# t80_mcode.vhd:1579:110 */
  assign n5328 = ir == 8'b00001111;
  /*# t80_mcode.vhd:1579:110 */
  assign n5329 = n5326 | n5328;
  /*# t80_mcode.vhd:1580:33 */
  assign n5331 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1580:33 */
  assign n5332 = n5329 | n5331;
  /*# t80_mcode.vhd:1580:44 */
  assign n5334 = ir == 8'b00010001;
  /*# t80_mcode.vhd:1580:44 */
  assign n5335 = n5332 | n5334;
  /*# t80_mcode.vhd:1580:55 */
  assign n5337 = ir == 8'b00010010;
  /*# t80_mcode.vhd:1580:55 */
  assign n5338 = n5335 | n5337;
  /*# t80_mcode.vhd:1580:66 */
  assign n5340 = ir == 8'b00010011;
  /*# t80_mcode.vhd:1580:66 */
  assign n5341 = n5338 | n5340;
  /*# t80_mcode.vhd:1580:77 */
  assign n5343 = ir == 8'b00010100;
  /*# t80_mcode.vhd:1580:77 */
  assign n5344 = n5341 | n5343;
  /*# t80_mcode.vhd:1580:88 */
  assign n5346 = ir == 8'b00010101;
  /*# t80_mcode.vhd:1580:88 */
  assign n5347 = n5344 | n5346;
  /*# t80_mcode.vhd:1580:99 */
  assign n5349 = ir == 8'b00010110;
  /*# t80_mcode.vhd:1580:99 */
  assign n5350 = n5347 | n5349;
  /*# t80_mcode.vhd:1580:110 */
  assign n5352 = ir == 8'b00010111;
  /*# t80_mcode.vhd:1580:110 */
  assign n5353 = n5350 | n5352;
  /*# t80_mcode.vhd:1581:33 */
  assign n5355 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1581:33 */
  assign n5356 = n5353 | n5355;
  /*# t80_mcode.vhd:1581:44 */
  assign n5358 = ir == 8'b00011001;
  /*# t80_mcode.vhd:1581:44 */
  assign n5359 = n5356 | n5358;
  /*# t80_mcode.vhd:1581:55 */
  assign n5361 = ir == 8'b00011010;
  /*# t80_mcode.vhd:1581:55 */
  assign n5362 = n5359 | n5361;
  /*# t80_mcode.vhd:1581:66 */
  assign n5364 = ir == 8'b00011011;
  /*# t80_mcode.vhd:1581:66 */
  assign n5365 = n5362 | n5364;
  /*# t80_mcode.vhd:1581:77 */
  assign n5367 = ir == 8'b00011100;
  /*# t80_mcode.vhd:1581:77 */
  assign n5368 = n5365 | n5367;
  /*# t80_mcode.vhd:1581:88 */
  assign n5370 = ir == 8'b00011101;
  /*# t80_mcode.vhd:1581:88 */
  assign n5371 = n5368 | n5370;
  /*# t80_mcode.vhd:1581:99 */
  assign n5373 = ir == 8'b00011110;
  /*# t80_mcode.vhd:1581:99 */
  assign n5374 = n5371 | n5373;
  /*# t80_mcode.vhd:1581:110 */
  assign n5376 = ir == 8'b00011111;
  /*# t80_mcode.vhd:1581:110 */
  assign n5377 = n5374 | n5376;
  /*# t80_mcode.vhd:1582:33 */
  assign n5379 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1582:33 */
  assign n5380 = n5377 | n5379;
  /*# t80_mcode.vhd:1582:44 */
  assign n5382 = ir == 8'b00100001;
  /*# t80_mcode.vhd:1582:44 */
  assign n5383 = n5380 | n5382;
  /*# t80_mcode.vhd:1582:55 */
  assign n5385 = ir == 8'b00100010;
  /*# t80_mcode.vhd:1582:55 */
  assign n5386 = n5383 | n5385;
  /*# t80_mcode.vhd:1582:66 */
  assign n5388 = ir == 8'b00100011;
  /*# t80_mcode.vhd:1582:66 */
  assign n5389 = n5386 | n5388;
  /*# t80_mcode.vhd:1582:77 */
  assign n5391 = ir == 8'b00100100;
  /*# t80_mcode.vhd:1582:77 */
  assign n5392 = n5389 | n5391;
  /*# t80_mcode.vhd:1582:88 */
  assign n5394 = ir == 8'b00100101;
  /*# t80_mcode.vhd:1582:88 */
  assign n5395 = n5392 | n5394;
  /*# t80_mcode.vhd:1582:99 */
  assign n5397 = ir == 8'b00100110;
  /*# t80_mcode.vhd:1582:99 */
  assign n5398 = n5395 | n5397;
  /*# t80_mcode.vhd:1582:110 */
  assign n5400 = ir == 8'b00100111;
  /*# t80_mcode.vhd:1582:110 */
  assign n5401 = n5398 | n5400;
  /*# t80_mcode.vhd:1583:33 */
  assign n5403 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1583:33 */
  assign n5404 = n5401 | n5403;
  /*# t80_mcode.vhd:1583:44 */
  assign n5406 = ir == 8'b00101001;
  /*# t80_mcode.vhd:1583:44 */
  assign n5407 = n5404 | n5406;
  /*# t80_mcode.vhd:1583:55 */
  assign n5409 = ir == 8'b00101010;
  /*# t80_mcode.vhd:1583:55 */
  assign n5410 = n5407 | n5409;
  /*# t80_mcode.vhd:1583:66 */
  assign n5412 = ir == 8'b00101011;
  /*# t80_mcode.vhd:1583:66 */
  assign n5413 = n5410 | n5412;
  /*# t80_mcode.vhd:1583:77 */
  assign n5415 = ir == 8'b00101100;
  /*# t80_mcode.vhd:1583:77 */
  assign n5416 = n5413 | n5415;
  /*# t80_mcode.vhd:1583:88 */
  assign n5418 = ir == 8'b00101101;
  /*# t80_mcode.vhd:1583:88 */
  assign n5419 = n5416 | n5418;
  /*# t80_mcode.vhd:1583:99 */
  assign n5421 = ir == 8'b00101110;
  /*# t80_mcode.vhd:1583:99 */
  assign n5422 = n5419 | n5421;
  /*# t80_mcode.vhd:1583:110 */
  assign n5424 = ir == 8'b00101111;
  /*# t80_mcode.vhd:1583:110 */
  assign n5425 = n5422 | n5424;
  /*# t80_mcode.vhd:1584:33 */
  assign n5427 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1584:33 */
  assign n5428 = n5425 | n5427;
  /*# t80_mcode.vhd:1584:44 */
  assign n5430 = ir == 8'b00110001;
  /*# t80_mcode.vhd:1584:44 */
  assign n5431 = n5428 | n5430;
  /*# t80_mcode.vhd:1584:55 */
  assign n5433 = ir == 8'b00110010;
  /*# t80_mcode.vhd:1584:55 */
  assign n5434 = n5431 | n5433;
  /*# t80_mcode.vhd:1584:66 */
  assign n5436 = ir == 8'b00110011;
  /*# t80_mcode.vhd:1584:66 */
  assign n5437 = n5434 | n5436;
  /*# t80_mcode.vhd:1584:77 */
  assign n5439 = ir == 8'b00110100;
  /*# t80_mcode.vhd:1584:77 */
  assign n5440 = n5437 | n5439;
  /*# t80_mcode.vhd:1584:88 */
  assign n5442 = ir == 8'b00110101;
  /*# t80_mcode.vhd:1584:88 */
  assign n5443 = n5440 | n5442;
  /*# t80_mcode.vhd:1584:99 */
  assign n5445 = ir == 8'b00110110;
  /*# t80_mcode.vhd:1584:99 */
  assign n5446 = n5443 | n5445;
  /*# t80_mcode.vhd:1584:110 */
  assign n5448 = ir == 8'b00110111;
  /*# t80_mcode.vhd:1584:110 */
  assign n5449 = n5446 | n5448;
  /*# t80_mcode.vhd:1585:33 */
  assign n5451 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1585:33 */
  assign n5452 = n5449 | n5451;
  /*# t80_mcode.vhd:1585:44 */
  assign n5454 = ir == 8'b00111001;
  /*# t80_mcode.vhd:1585:44 */
  assign n5455 = n5452 | n5454;
  /*# t80_mcode.vhd:1585:55 */
  assign n5457 = ir == 8'b00111010;
  /*# t80_mcode.vhd:1585:55 */
  assign n5458 = n5455 | n5457;
  /*# t80_mcode.vhd:1585:66 */
  assign n5460 = ir == 8'b00111011;
  /*# t80_mcode.vhd:1585:66 */
  assign n5461 = n5458 | n5460;
  /*# t80_mcode.vhd:1585:77 */
  assign n5463 = ir == 8'b00111100;
  /*# t80_mcode.vhd:1585:77 */
  assign n5464 = n5461 | n5463;
  /*# t80_mcode.vhd:1585:88 */
  assign n5466 = ir == 8'b00111101;
  /*# t80_mcode.vhd:1585:88 */
  assign n5467 = n5464 | n5466;
  /*# t80_mcode.vhd:1585:99 */
  assign n5469 = ir == 8'b00111110;
  /*# t80_mcode.vhd:1585:99 */
  assign n5470 = n5467 | n5469;
  /*# t80_mcode.vhd:1585:110 */
  assign n5472 = ir == 8'b00111111;
  /*# t80_mcode.vhd:1585:110 */
  assign n5473 = n5470 | n5472;
  /*# t80_mcode.vhd:1588:33 */
  assign n5475 = ir == 8'b10000000;
  /*# t80_mcode.vhd:1588:33 */
  assign n5476 = n5473 | n5475;
  /*# t80_mcode.vhd:1588:44 */
  assign n5478 = ir == 8'b10000001;
  /*# t80_mcode.vhd:1588:44 */
  assign n5479 = n5476 | n5478;
  /*# t80_mcode.vhd:1588:55 */
  assign n5481 = ir == 8'b10000010;
  /*# t80_mcode.vhd:1588:55 */
  assign n5482 = n5479 | n5481;
  /*# t80_mcode.vhd:1588:66 */
  assign n5484 = ir == 8'b10000011;
  /*# t80_mcode.vhd:1588:66 */
  assign n5485 = n5482 | n5484;
  /*# t80_mcode.vhd:1588:77 */
  assign n5487 = ir == 8'b10000100;
  /*# t80_mcode.vhd:1588:77 */
  assign n5488 = n5485 | n5487;
  /*# t80_mcode.vhd:1588:88 */
  assign n5490 = ir == 8'b10000101;
  /*# t80_mcode.vhd:1588:88 */
  assign n5491 = n5488 | n5490;
  /*# t80_mcode.vhd:1588:99 */
  assign n5493 = ir == 8'b10000110;
  /*# t80_mcode.vhd:1588:99 */
  assign n5494 = n5491 | n5493;
  /*# t80_mcode.vhd:1588:110 */
  assign n5496 = ir == 8'b10000111;
  /*# t80_mcode.vhd:1588:110 */
  assign n5497 = n5494 | n5496;
  /*# t80_mcode.vhd:1589:33 */
  assign n5499 = ir == 8'b10001000;
  /*# t80_mcode.vhd:1589:33 */
  assign n5500 = n5497 | n5499;
  /*# t80_mcode.vhd:1589:44 */
  assign n5502 = ir == 8'b10001001;
  /*# t80_mcode.vhd:1589:44 */
  assign n5503 = n5500 | n5502;
  /*# t80_mcode.vhd:1589:55 */
  assign n5505 = ir == 8'b10001010;
  /*# t80_mcode.vhd:1589:55 */
  assign n5506 = n5503 | n5505;
  /*# t80_mcode.vhd:1589:66 */
  assign n5508 = ir == 8'b10001011;
  /*# t80_mcode.vhd:1589:66 */
  assign n5509 = n5506 | n5508;
  /*# t80_mcode.vhd:1589:77 */
  assign n5511 = ir == 8'b10001100;
  /*# t80_mcode.vhd:1589:77 */
  assign n5512 = n5509 | n5511;
  /*# t80_mcode.vhd:1589:88 */
  assign n5514 = ir == 8'b10001101;
  /*# t80_mcode.vhd:1589:88 */
  assign n5515 = n5512 | n5514;
  /*# t80_mcode.vhd:1589:99 */
  assign n5517 = ir == 8'b10001110;
  /*# t80_mcode.vhd:1589:99 */
  assign n5518 = n5515 | n5517;
  /*# t80_mcode.vhd:1589:110 */
  assign n5520 = ir == 8'b10001111;
  /*# t80_mcode.vhd:1589:110 */
  assign n5521 = n5518 | n5520;
  /*# t80_mcode.vhd:1590:33 */
  assign n5523 = ir == 8'b10010000;
  /*# t80_mcode.vhd:1590:33 */
  assign n5524 = n5521 | n5523;
  /*# t80_mcode.vhd:1590:44 */
  assign n5526 = ir == 8'b10010001;
  /*# t80_mcode.vhd:1590:44 */
  assign n5527 = n5524 | n5526;
  /*# t80_mcode.vhd:1590:55 */
  assign n5529 = ir == 8'b10010010;
  /*# t80_mcode.vhd:1590:55 */
  assign n5530 = n5527 | n5529;
  /*# t80_mcode.vhd:1590:66 */
  assign n5532 = ir == 8'b10010011;
  /*# t80_mcode.vhd:1590:66 */
  assign n5533 = n5530 | n5532;
  /*# t80_mcode.vhd:1590:77 */
  assign n5535 = ir == 8'b10010100;
  /*# t80_mcode.vhd:1590:77 */
  assign n5536 = n5533 | n5535;
  /*# t80_mcode.vhd:1590:88 */
  assign n5538 = ir == 8'b10010101;
  /*# t80_mcode.vhd:1590:88 */
  assign n5539 = n5536 | n5538;
  /*# t80_mcode.vhd:1590:99 */
  assign n5541 = ir == 8'b10010110;
  /*# t80_mcode.vhd:1590:99 */
  assign n5542 = n5539 | n5541;
  /*# t80_mcode.vhd:1590:110 */
  assign n5544 = ir == 8'b10010111;
  /*# t80_mcode.vhd:1590:110 */
  assign n5545 = n5542 | n5544;
  /*# t80_mcode.vhd:1591:33 */
  assign n5547 = ir == 8'b10011000;
  /*# t80_mcode.vhd:1591:33 */
  assign n5548 = n5545 | n5547;
  /*# t80_mcode.vhd:1591:44 */
  assign n5550 = ir == 8'b10011001;
  /*# t80_mcode.vhd:1591:44 */
  assign n5551 = n5548 | n5550;
  /*# t80_mcode.vhd:1591:55 */
  assign n5553 = ir == 8'b10011010;
  /*# t80_mcode.vhd:1591:55 */
  assign n5554 = n5551 | n5553;
  /*# t80_mcode.vhd:1591:66 */
  assign n5556 = ir == 8'b10011011;
  /*# t80_mcode.vhd:1591:66 */
  assign n5557 = n5554 | n5556;
  /*# t80_mcode.vhd:1591:77 */
  assign n5559 = ir == 8'b10011100;
  /*# t80_mcode.vhd:1591:77 */
  assign n5560 = n5557 | n5559;
  /*# t80_mcode.vhd:1591:88 */
  assign n5562 = ir == 8'b10011101;
  /*# t80_mcode.vhd:1591:88 */
  assign n5563 = n5560 | n5562;
  /*# t80_mcode.vhd:1591:99 */
  assign n5565 = ir == 8'b10011110;
  /*# t80_mcode.vhd:1591:99 */
  assign n5566 = n5563 | n5565;
  /*# t80_mcode.vhd:1591:110 */
  assign n5568 = ir == 8'b10011111;
  /*# t80_mcode.vhd:1591:110 */
  assign n5569 = n5566 | n5568;
  /*# t80_mcode.vhd:1592:33 */
  assign n5571 = ir == 8'b10100100;
  /*# t80_mcode.vhd:1592:33 */
  assign n5572 = n5569 | n5571;
  /*# t80_mcode.vhd:1592:88 */
  assign n5574 = ir == 8'b10100101;
  /*# t80_mcode.vhd:1592:88 */
  assign n5575 = n5572 | n5574;
  /*# t80_mcode.vhd:1592:99 */
  assign n5577 = ir == 8'b10100110;
  /*# t80_mcode.vhd:1592:99 */
  assign n5578 = n5575 | n5577;
  /*# t80_mcode.vhd:1592:110 */
  assign n5580 = ir == 8'b10100111;
  /*# t80_mcode.vhd:1592:110 */
  assign n5581 = n5578 | n5580;
  /*# t80_mcode.vhd:1593:33 */
  assign n5583 = ir == 8'b10101100;
  /*# t80_mcode.vhd:1593:33 */
  assign n5584 = n5581 | n5583;
  /*# t80_mcode.vhd:1593:88 */
  assign n5586 = ir == 8'b10101101;
  /*# t80_mcode.vhd:1593:88 */
  assign n5587 = n5584 | n5586;
  /*# t80_mcode.vhd:1593:99 */
  assign n5589 = ir == 8'b10101110;
  /*# t80_mcode.vhd:1593:99 */
  assign n5590 = n5587 | n5589;
  /*# t80_mcode.vhd:1593:110 */
  assign n5592 = ir == 8'b10101111;
  /*# t80_mcode.vhd:1593:110 */
  assign n5593 = n5590 | n5592;
  /*# t80_mcode.vhd:1594:33 */
  assign n5595 = ir == 8'b10110100;
  /*# t80_mcode.vhd:1594:33 */
  assign n5596 = n5593 | n5595;
  /*# t80_mcode.vhd:1594:88 */
  assign n5598 = ir == 8'b10110101;
  /*# t80_mcode.vhd:1594:88 */
  assign n5599 = n5596 | n5598;
  /*# t80_mcode.vhd:1594:99 */
  assign n5601 = ir == 8'b10110110;
  /*# t80_mcode.vhd:1594:99 */
  assign n5602 = n5599 | n5601;
  /*# t80_mcode.vhd:1594:110 */
  assign n5604 = ir == 8'b10110111;
  /*# t80_mcode.vhd:1594:110 */
  assign n5605 = n5602 | n5604;
  /*# t80_mcode.vhd:1595:33 */
  assign n5607 = ir == 8'b10111100;
  /*# t80_mcode.vhd:1595:33 */
  assign n5608 = n5605 | n5607;
  /*# t80_mcode.vhd:1595:88 */
  assign n5610 = ir == 8'b10111101;
  /*# t80_mcode.vhd:1595:88 */
  assign n5611 = n5608 | n5610;
  /*# t80_mcode.vhd:1595:99 */
  assign n5613 = ir == 8'b10111110;
  /*# t80_mcode.vhd:1595:99 */
  assign n5614 = n5611 | n5613;
  /*# t80_mcode.vhd:1595:110 */
  assign n5616 = ir == 8'b10111111;
  /*# t80_mcode.vhd:1595:110 */
  assign n5617 = n5614 | n5616;
  /*# t80_mcode.vhd:1596:33 */
  assign n5619 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1596:33 */
  assign n5620 = n5617 | n5619;
  /*# t80_mcode.vhd:1596:44 */
  assign n5622 = ir == 8'b11000010;
  /*# t80_mcode.vhd:1596:44 */
  assign n5623 = n5620 | n5622;
  /*# t80_mcode.vhd:1596:66 */
  assign n5625 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1596:66 */
  assign n5626 = n5623 | n5625;
  /*# t80_mcode.vhd:1596:88 */
  assign n5628 = ir == 8'b11000101;
  /*# t80_mcode.vhd:1596:88 */
  assign n5629 = n5626 | n5628;
  /*# t80_mcode.vhd:1596:99 */
  assign n5631 = ir == 8'b11000110;
  /*# t80_mcode.vhd:1596:99 */
  assign n5632 = n5629 | n5631;
  /*# t80_mcode.vhd:1596:110 */
  assign n5634 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1596:110 */
  assign n5635 = n5632 | n5634;
  /*# t80_mcode.vhd:1597:33 */
  assign n5637 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1597:33 */
  assign n5638 = n5635 | n5637;
  /*# t80_mcode.vhd:1597:44 */
  assign n5640 = ir == 8'b11001010;
  /*# t80_mcode.vhd:1597:44 */
  assign n5641 = n5638 | n5640;
  /*# t80_mcode.vhd:1597:66 */
  assign n5643 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1597:66 */
  assign n5644 = n5641 | n5643;
  /*# t80_mcode.vhd:1597:77 */
  assign n5646 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1597:77 */
  assign n5647 = n5644 | n5646;
  /*# t80_mcode.vhd:1597:88 */
  assign n5649 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1597:88 */
  assign n5650 = n5647 | n5649;
  /*# t80_mcode.vhd:1597:99 */
  assign n5652 = ir == 8'b11001110;
  /*# t80_mcode.vhd:1597:99 */
  assign n5653 = n5650 | n5652;
  /*# t80_mcode.vhd:1597:110 */
  assign n5655 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1597:110 */
  assign n5656 = n5653 | n5655;
  /*# t80_mcode.vhd:1598:33 */
  assign n5658 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1598:33 */
  assign n5659 = n5656 | n5658;
  /*# t80_mcode.vhd:1598:44 */
  assign n5661 = ir == 8'b11010010;
  /*# t80_mcode.vhd:1598:44 */
  assign n5662 = n5659 | n5661;
  /*# t80_mcode.vhd:1598:66 */
  assign n5664 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1598:66 */
  assign n5665 = n5662 | n5664;
  /*# t80_mcode.vhd:1598:77 */
  assign n5667 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1598:77 */
  assign n5668 = n5665 | n5667;
  /*# t80_mcode.vhd:1598:88 */
  assign n5670 = ir == 8'b11010101;
  /*# t80_mcode.vhd:1598:88 */
  assign n5671 = n5668 | n5670;
  /*# t80_mcode.vhd:1598:99 */
  assign n5673 = ir == 8'b11010110;
  /*# t80_mcode.vhd:1598:99 */
  assign n5674 = n5671 | n5673;
  /*# t80_mcode.vhd:1598:110 */
  assign n5676 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1598:110 */
  assign n5677 = n5674 | n5676;
  /*# t80_mcode.vhd:1599:33 */
  assign n5679 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1599:33 */
  assign n5680 = n5677 | n5679;
  /*# t80_mcode.vhd:1599:44 */
  assign n5682 = ir == 8'b11011010;
  /*# t80_mcode.vhd:1599:44 */
  assign n5683 = n5680 | n5682;
  /*# t80_mcode.vhd:1599:66 */
  assign n5685 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1599:66 */
  assign n5686 = n5683 | n5685;
  /*# t80_mcode.vhd:1599:77 */
  assign n5688 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1599:77 */
  assign n5689 = n5686 | n5688;
  /*# t80_mcode.vhd:1599:88 */
  assign n5691 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1599:88 */
  assign n5692 = n5689 | n5691;
  /*# t80_mcode.vhd:1599:99 */
  assign n5694 = ir == 8'b11011110;
  /*# t80_mcode.vhd:1599:99 */
  assign n5695 = n5692 | n5694;
  /*# t80_mcode.vhd:1599:110 */
  assign n5697 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1599:110 */
  assign n5698 = n5695 | n5697;
  /*# t80_mcode.vhd:1600:33 */
  assign n5700 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1600:33 */
  assign n5701 = n5698 | n5700;
  /*# t80_mcode.vhd:1600:44 */
  assign n5703 = ir == 8'b11100001;
  /*# t80_mcode.vhd:1600:44 */
  assign n5704 = n5701 | n5703;
  /*# t80_mcode.vhd:1600:55 */
  assign n5706 = ir == 8'b11100010;
  /*# t80_mcode.vhd:1600:55 */
  assign n5707 = n5704 | n5706;
  /*# t80_mcode.vhd:1600:66 */
  assign n5709 = ir == 8'b11100011;
  /*# t80_mcode.vhd:1600:66 */
  assign n5710 = n5707 | n5709;
  /*# t80_mcode.vhd:1600:77 */
  assign n5712 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1600:77 */
  assign n5713 = n5710 | n5712;
  /*# t80_mcode.vhd:1600:88 */
  assign n5715 = ir == 8'b11100101;
  /*# t80_mcode.vhd:1600:88 */
  assign n5716 = n5713 | n5715;
  /*# t80_mcode.vhd:1600:99 */
  assign n5718 = ir == 8'b11100110;
  /*# t80_mcode.vhd:1600:99 */
  assign n5719 = n5716 | n5718;
  /*# t80_mcode.vhd:1600:110 */
  assign n5721 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1600:110 */
  assign n5722 = n5719 | n5721;
  /*# t80_mcode.vhd:1601:33 */
  assign n5724 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1601:33 */
  assign n5725 = n5722 | n5724;
  /*# t80_mcode.vhd:1601:44 */
  assign n5727 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1601:44 */
  assign n5728 = n5725 | n5727;
  /*# t80_mcode.vhd:1601:55 */
  assign n5730 = ir == 8'b11101010;
  /*# t80_mcode.vhd:1601:55 */
  assign n5731 = n5728 | n5730;
  /*# t80_mcode.vhd:1601:66 */
  assign n5733 = ir == 8'b11101011;
  /*# t80_mcode.vhd:1601:66 */
  assign n5734 = n5731 | n5733;
  /*# t80_mcode.vhd:1601:77 */
  assign n5736 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1601:77 */
  assign n5737 = n5734 | n5736;
  /*# t80_mcode.vhd:1601:88 */
  assign n5739 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1601:88 */
  assign n5740 = n5737 | n5739;
  /*# t80_mcode.vhd:1601:99 */
  assign n5742 = ir == 8'b11101110;
  /*# t80_mcode.vhd:1601:99 */
  assign n5743 = n5740 | n5742;
  /*# t80_mcode.vhd:1601:110 */
  assign n5745 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1601:110 */
  assign n5746 = n5743 | n5745;
  /*# t80_mcode.vhd:1602:33 */
  assign n5748 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1602:33 */
  assign n5749 = n5746 | n5748;
  /*# t80_mcode.vhd:1602:44 */
  assign n5751 = ir == 8'b11110001;
  /*# t80_mcode.vhd:1602:44 */
  assign n5752 = n5749 | n5751;
  /*# t80_mcode.vhd:1602:55 */
  assign n5754 = ir == 8'b11110010;
  /*# t80_mcode.vhd:1602:55 */
  assign n5755 = n5752 | n5754;
  /*# t80_mcode.vhd:1602:66 */
  assign n5757 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1602:66 */
  assign n5758 = n5755 | n5757;
  /*# t80_mcode.vhd:1602:88 */
  assign n5760 = ir == 8'b11110101;
  /*# t80_mcode.vhd:1602:88 */
  assign n5761 = n5758 | n5760;
  /*# t80_mcode.vhd:1602:99 */
  assign n5763 = ir == 8'b11110110;
  /*# t80_mcode.vhd:1602:99 */
  assign n5764 = n5761 | n5763;
  /*# t80_mcode.vhd:1602:110 */
  assign n5766 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1602:110 */
  assign n5767 = n5764 | n5766;
  /*# t80_mcode.vhd:1603:33 */
  assign n5769 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1603:33 */
  assign n5770 = n5767 | n5769;
  /*# t80_mcode.vhd:1603:44 */
  assign n5772 = ir == 8'b11111001;
  /*# t80_mcode.vhd:1603:44 */
  assign n5773 = n5770 | n5772;
  /*# t80_mcode.vhd:1603:55 */
  assign n5775 = ir == 8'b11111010;
  /*# t80_mcode.vhd:1603:55 */
  assign n5776 = n5773 | n5775;
  /*# t80_mcode.vhd:1603:66 */
  assign n5778 = ir == 8'b11111011;
  /*# t80_mcode.vhd:1603:66 */
  assign n5779 = n5776 | n5778;
  /*# t80_mcode.vhd:1603:77 */
  assign n5781 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1603:77 */
  assign n5782 = n5779 | n5781;
  /*# t80_mcode.vhd:1603:88 */
  assign n5784 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1603:88 */
  assign n5785 = n5782 | n5784;
  /*# t80_mcode.vhd:1603:99 */
  assign n5787 = ir == 8'b11111110;
  /*# t80_mcode.vhd:1603:99 */
  assign n5788 = n5785 | n5787;
  /*# t80_mcode.vhd:1603:110 */
  assign n5790 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1603:110 */
  assign n5791 = n5788 | n5790;
  /*# t80_mcode.vhd:1605:25 */
  assign n5793 = ir == 8'b01110111;
  /*# t80_mcode.vhd:1605:40 */
  assign n5795 = ir == 8'b01111111;
  /*# t80_mcode.vhd:1605:40 */
  assign n5796 = n5793 | n5795;
  /*# t80_mcode.vhd:1609:25 */
  assign n5798 = ir == 8'b01010111;
  /*# t80_mcode.vhd:1613:25 */
  assign n5800 = ir == 8'b01011111;
  /*# t80_mcode.vhd:1617:25 */
  assign n5802 = ir == 8'b01000111;
  /*# t80_mcode.vhd:1621:25 */
  assign n5804 = ir == 8'b01001111;
  /*# t80_mcode.vhd:1629:38 */
  assign n5805 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1630:33 */
  assign n5807 = n5805 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1633:33 */
  assign n5809 = n5805 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1639:46 */
  assign n5810 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1639:59 */
  assign n5812 = n5810 == 2'b11;
  /*# t80_mcode.vhd:1642:78 */
  assign n5813 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1639:41 */
  assign n5815 = {n5813, 1'b1};
  /*# t80_mcode.vhd:1639:41 */
  assign n5817 = n5812 ? 3'b000 : n5815;
  /*# t80_mcode.vhd:1639:41 */
  assign n5820 = n5812 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1637:33 */
  assign n5822 = n5805 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1649:46 */
  assign n5823 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1649:59 */
  assign n5825 = n5823 == 2'b11;
  /*# t80_mcode.vhd:1652:78 */
  assign n5826 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1649:41 */
  assign n5828 = {n5826, 1'b0};
  /*# t80_mcode.vhd:1649:41 */
  assign n5830 = n5825 ? 3'b001 : n5828;
  /*# t80_mcode.vhd:1649:41 */
  assign n5833 = n5825 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1647:33 */
  assign n5835 = n5805 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1629:33 */
  assign n5836 = {n5835, n5822, n5809, n5807};
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5836)
      4'b1000: n5840 = 1'b0;
      4'b0100: n5840 = 1'b0;
      4'b0010: n5840 = 1'b1;
      4'b0001: n5840 = 1'b1;
      default: n5840 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5836)
      4'b1000: n5843 = 1'b0;
      4'b0100: n5843 = 1'b1;
      4'b0010: n5843 = 1'b0;
      4'b0001: n5843 = 1'b0;
      default: n5843 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5836)
      4'b1000: n5847 = 1'b1;
      4'b0100: n5847 = 1'b1;
      4'b0010: n5847 = 1'b0;
      4'b0001: n5847 = 1'b0;
      default: n5847 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5836)
      4'b1000: n5849 = n5830;
      4'b0100: n5849 = n5817;
      4'b0010: n5849 = 3'b000;
      4'b0001: n5849 = 3'b000;
      default: n5849 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5836)
      4'b1000: n5851 = n5833;
      4'b0100: n5851 = n5820;
      4'b0010: n5851 = 1'b0;
      4'b0001: n5851 = 1'b0;
      default: n5851 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5836)
      4'b1000: n5855 = 3'b111;
      4'b0100: n5855 = 3'b110;
      4'b0010: n5855 = 3'b110;
      4'b0001: n5855 = 3'b111;
      default: n5855 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5836)
      4'b1000: n5858 = 1'b0;
      4'b0100: n5858 = 1'b0;
      4'b0010: n5858 = 1'b0;
      4'b0001: n5858 = 1'b1;
      default: n5858 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5836)
      4'b1000: n5861 = 1'b0;
      4'b0100: n5861 = 1'b0;
      4'b0010: n5861 = 1'b1;
      4'b0001: n5861 = 1'b0;
      default: n5861 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1626:25 */
  assign n5863 = ir == 8'b01001011;
  /*# t80_mcode.vhd:1626:40 */
  assign n5865 = ir == 8'b01011011;
  /*# t80_mcode.vhd:1626:40 */
  assign n5866 = n5863 | n5865;
  /*# t80_mcode.vhd:1626:51 */
  assign n5868 = ir == 8'b01101011;
  /*# t80_mcode.vhd:1626:51 */
  assign n5869 = n5866 | n5868;
  /*# t80_mcode.vhd:1626:62 */
  assign n5871 = ir == 8'b01111011;
  /*# t80_mcode.vhd:1626:62 */
  assign n5872 = n5869 | n5871;
  /*# t80_mcode.vhd:1660:38 */
  assign n5873 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1661:33 */
  assign n5875 = n5873 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1668:46 */
  assign n5876 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1668:59 */
  assign n5878 = n5876 == 2'b11;
  /*# t80_mcode.vhd:1671:78 */
  assign n5879 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1668:41 */
  assign n5882 = {1'b0, n5879, 1'b1};
  /*# t80_mcode.vhd:1668:41 */
  assign n5884 = n5878 ? 4'b1000 : n5882;
  /*# t80_mcode.vhd:1664:33 */
  assign n5886 = n5873 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1679:46 */
  assign n5887 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1679:59 */
  assign n5889 = n5887 == 2'b11;
  /*# t80_mcode.vhd:1682:78 */
  assign n5890 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1679:41 */
  assign n5893 = {1'b0, n5890, 1'b0};
  /*# t80_mcode.vhd:1679:41 */
  assign n5895 = n5889 ? 4'b1001 : n5893;
  /*# t80_mcode.vhd:1675:33 */
  assign n5897 = n5873 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1686:33 */
  assign n5899 = n5873 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1660:33 */
  assign n5900 = {n5899, n5897, n5886, n5875};
  /*# t80_mcode.vhd:1660:33 */
  always @*
    case (n5900)
      4'b1000: n5904 = 1'b0;
      4'b0100: n5904 = 1'b0;
      4'b0010: n5904 = 1'b1;
      4'b0001: n5904 = 1'b1;
      default: n5904 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  always @*
    case (n5900)
      4'b1000: n5907 = 1'b0;
      4'b0100: n5907 = 1'b1;
      4'b0010: n5907 = 1'b0;
      4'b0001: n5907 = 1'b0;
      default: n5907 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  always @*
    case (n5900)
      4'b1000: n5909 = 4'b0000;
      4'b0100: n5909 = n5895;
      4'b0010: n5909 = n5884;
      4'b0001: n5909 = 4'b0000;
      default: n5909 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  always @*
    case (n5900)
      4'b1000: n5913 = 3'b111;
      4'b0100: n5913 = 3'b110;
      4'b0010: n5913 = 3'b110;
      4'b0001: n5913 = 3'b111;
      default: n5913 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  always @*
    case (n5900)
      4'b1000: n5916 = 1'b0;
      4'b0100: n5916 = 1'b0;
      4'b0010: n5916 = 1'b0;
      4'b0001: n5916 = 1'b1;
      default: n5916 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  always @*
    case (n5900)
      4'b1000: n5919 = 1'b0;
      4'b0100: n5919 = 1'b0;
      4'b0010: n5919 = 1'b1;
      4'b0001: n5919 = 1'b0;
      default: n5919 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  always @*
    case (n5900)
      4'b1000: n5923 = 1'b1;
      4'b0100: n5923 = 1'b1;
      4'b0010: n5923 = 1'b0;
      4'b0001: n5923 = 1'b0;
      default: n5923 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1657:25 */
  assign n5925 = ir == 8'b01000011;
  /*# t80_mcode.vhd:1657:40 */
  assign n5927 = ir == 8'b01010011;
  /*# t80_mcode.vhd:1657:40 */
  assign n5928 = n5925 | n5927;
  /*# t80_mcode.vhd:1657:51 */
  assign n5930 = ir == 8'b01100011;
  /*# t80_mcode.vhd:1657:51 */
  assign n5931 = n5928 | n5930;
  /*# t80_mcode.vhd:1657:62 */
  assign n5933 = ir == 8'b01110011;
  /*# t80_mcode.vhd:1657:62 */
  assign n5934 = n5931 | n5933;
  /*# t80_mcode.vhd:1693:38 */
  assign n5935 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1694:33 */
  assign n5937 = n5935 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1702:46 */
  assign n5939 = ir[3]; // extract
  /*# t80_mcode.vhd:1702:50 */
  assign n5940 = ~n5939;
  /*# t80_mcode.vhd:1702:41 */
  assign n5943 = n5940 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1697:33 */
  assign n5945 = n5935 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1711:46 */
  assign n5946 = ir[3]; // extract
  /*# t80_mcode.vhd:1711:50 */
  assign n5947 = ~n5946;
  /*# t80_mcode.vhd:1711:41 */
  assign n5950 = n5947 ? 4'b0101 : 4'b1101;
  /*# t80_mcode.vhd:1707:33 */
  assign n5952 = n5935 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1716:33 */
  assign n5954 = n5935 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1693:33 */
  assign n5955 = {n5954, n5952, n5945, n5937};
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5955)
      4'b1000: n5958 = 3'b101;
      4'b0100: n5958 = 3'b101;
      4'b0010: n5958 = n2000;
      4'b0001: n5958 = n2000;
      default: n5958 = n2000;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5955)
      4'b1000: n5961 = 4'b0000;
      4'b0100: n5961 = n5950;
      4'b0010: n5961 = n5943;
      4'b0001: n5961 = 4'b1100;
      default: n5961 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5955)
      4'b1000: n5963 = 3'b000;
      4'b0100: n5963 = 3'b000;
      4'b0010: n5963 = 3'b111;
      4'b0001: n5963 = 3'b000;
      default: n5963 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5955)
      4'b1000: n5966 = 4'b0000;
      4'b0100: n5966 = 4'b0000;
      4'b0010: n5966 = 4'b0110;
      4'b0001: n5966 = 4'b0000;
      default: n5966 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5955)
      4'b1000: n5968 = n2003;
      4'b0100: n5968 = n2003;
      4'b0010: n5968 = 4'b0000;
      4'b0001: n5968 = n2003;
      default: n5968 = n2003;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5955)
      4'b1000: n5972 = 3'b111;
      4'b0100: n5972 = 3'b111;
      4'b0010: n5972 = 3'b001;
      4'b0001: n5972 = 3'b010;
      default: n5972 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5955)
      4'b1000: n5975 = 1'b0;
      4'b0100: n5975 = 1'b1;
      4'b0010: n5975 = 1'b0;
      4'b0001: n5975 = 1'b0;
      default: n5975 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5955)
      4'b1000: n5978 = 1'b1;
      4'b0100: n5978 = 1'b0;
      4'b0010: n5978 = 1'b0;
      4'b0001: n5978 = 1'b0;
      default: n5978 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5955)
      4'b1000: n5981 = 1'b0;
      4'b0100: n5981 = 1'b1;
      4'b0010: n5981 = 1'b0;
      4'b0001: n5981 = 1'b0;
      default: n5981 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1690:25 */
  assign n5983 = ir == 8'b10100000;
  /*# t80_mcode.vhd:1690:41 */
  assign n5985 = ir == 8'b10101000;
  /*# t80_mcode.vhd:1690:41 */
  assign n5986 = n5983 | n5985;
  /*# t80_mcode.vhd:1690:54 */
  assign n5988 = ir == 8'b10110000;
  /*# t80_mcode.vhd:1690:54 */
  assign n5989 = n5986 | n5988;
  /*# t80_mcode.vhd:1690:67 */
  assign n5991 = ir == 8'b10111000;
  /*# t80_mcode.vhd:1690:67 */
  assign n5992 = n5989 | n5991;
  /*# t80_mcode.vhd:1724:38 */
  assign n5993 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1725:33 */
  assign n5995 = n5993 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1734:46 */
  assign n5997 = ir[3]; // extract
  /*# t80_mcode.vhd:1734:50 */
  assign n5998 = ~n5997;
  /*# t80_mcode.vhd:1734:41 */
  assign n6001 = n5998 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1728:33 */
  assign n6003 = n5993 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1739:33 */
  assign n6005 = n5993 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1743:33 */
  assign n6007 = n5993 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1724:33 */
  assign n6008 = {n6007, n6005, n6003, n5995};
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n6008)
      4'b1000: n6011 = 3'b101;
      4'b0100: n6011 = 3'b101;
      4'b0010: n6011 = n2000;
      4'b0001: n6011 = n2000;
      default: n6011 = n2000;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n6008)
      4'b1000: n6014 = 4'b0000;
      4'b0100: n6014 = 4'b0000;
      4'b0010: n6014 = n6001;
      4'b0001: n6014 = 4'b1100;
      default: n6014 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n6008)
      4'b1000: n6016 = 3'b000;
      4'b0100: n6016 = 3'b000;
      4'b0010: n6016 = 3'b111;
      4'b0001: n6016 = 3'b000;
      default: n6016 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n6008)
      4'b1000: n6019 = 4'b0000;
      4'b0100: n6019 = 4'b0000;
      4'b0010: n6019 = 4'b0110;
      4'b0001: n6019 = 4'b0000;
      default: n6019 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n6008)
      4'b1000: n6021 = n2003;
      4'b0100: n6021 = n2003;
      4'b0010: n6021 = 4'b0111;
      4'b0001: n6021 = n2003;
      default: n6021 = n2003;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n6008)
      4'b1000: n6024 = 1'b0;
      4'b0100: n6024 = 1'b0;
      4'b0010: n6024 = 1'b1;
      4'b0001: n6024 = 1'b0;
      default: n6024 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n6008)
      4'b1000: n6027 = 1'b0;
      4'b0100: n6027 = 1'b0;
      4'b0010: n6027 = 1'b1;
      4'b0001: n6027 = 1'b0;
      default: n6027 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n6008)
      4'b1000: n6030 = 3'b111;
      4'b0100: n6030 = 3'b111;
      4'b0010: n6030 = 3'b111;
      4'b0001: n6030 = 3'b010;
      default: n6030 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n6008)
      4'b1000: n6033 = 1'b0;
      4'b0100: n6033 = 1'b1;
      4'b0010: n6033 = 1'b0;
      4'b0001: n6033 = 1'b0;
      default: n6033 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n6008)
      4'b1000: n6037 = 1'b1;
      4'b0100: n6037 = 1'b1;
      4'b0010: n6037 = 1'b0;
      4'b0001: n6037 = 1'b0;
      default: n6037 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1721:25 */
  assign n6039 = ir == 8'b10100001;
  /*# t80_mcode.vhd:1721:41 */
  assign n6041 = ir == 8'b10101001;
  /*# t80_mcode.vhd:1721:41 */
  assign n6042 = n6039 | n6041;
  /*# t80_mcode.vhd:1721:54 */
  assign n6044 = ir == 8'b10110001;
  /*# t80_mcode.vhd:1721:54 */
  assign n6045 = n6042 | n6044;
  /*# t80_mcode.vhd:1721:67 */
  assign n6047 = ir == 8'b10111001;
  /*# t80_mcode.vhd:1721:67 */
  assign n6048 = n6045 | n6047;
  /*# t80_mcode.vhd:1748:25 */
  assign n6050 = ir == 8'b01000100;
  /*# t80_mcode.vhd:1748:40 */
  assign n6052 = ir == 8'b01001100;
  /*# t80_mcode.vhd:1748:40 */
  assign n6053 = n6050 | n6052;
  /*# t80_mcode.vhd:1748:51 */
  assign n6055 = ir == 8'b01010100;
  /*# t80_mcode.vhd:1748:51 */
  assign n6056 = n6053 | n6055;
  /*# t80_mcode.vhd:1748:62 */
  assign n6058 = ir == 8'b01011100;
  /*# t80_mcode.vhd:1748:62 */
  assign n6059 = n6056 | n6058;
  /*# t80_mcode.vhd:1748:73 */
  assign n6061 = ir == 8'b01100100;
  /*# t80_mcode.vhd:1748:73 */
  assign n6062 = n6059 | n6061;
  /*# t80_mcode.vhd:1748:84 */
  assign n6064 = ir == 8'b01101100;
  /*# t80_mcode.vhd:1748:84 */
  assign n6065 = n6062 | n6064;
  /*# t80_mcode.vhd:1748:95 */
  assign n6067 = ir == 8'b01110100;
  /*# t80_mcode.vhd:1748:95 */
  assign n6068 = n6065 | n6067;
  /*# t80_mcode.vhd:1748:106 */
  assign n6070 = ir == 8'b01111100;
  /*# t80_mcode.vhd:1748:106 */
  assign n6071 = n6068 | n6070;
  /*# t80_mcode.vhd:1755:25 */
  assign n6073 = ir == 8'b01000110;
  /*# t80_mcode.vhd:1755:40 */
  assign n6075 = ir == 8'b01001110;
  /*# t80_mcode.vhd:1755:40 */
  assign n6076 = n6073 | n6075;
  /*# t80_mcode.vhd:1755:51 */
  assign n6078 = ir == 8'b01100110;
  /*# t80_mcode.vhd:1755:51 */
  assign n6079 = n6076 | n6078;
  /*# t80_mcode.vhd:1755:62 */
  assign n6081 = ir == 8'b01101110;
  /*# t80_mcode.vhd:1755:62 */
  assign n6082 = n6079 | n6081;
  /*# t80_mcode.vhd:1758:25 */
  assign n6084 = ir == 8'b01010110;
  /*# t80_mcode.vhd:1758:40 */
  assign n6086 = ir == 8'b01110110;
  /*# t80_mcode.vhd:1758:40 */
  assign n6087 = n6084 | n6086;
  /*# t80_mcode.vhd:1761:25 */
  assign n6089 = ir == 8'b01011110;
  /*# t80_mcode.vhd:1761:40 */
  assign n6091 = ir == 8'b01111110;
  /*# t80_mcode.vhd:1761:40 */
  assign n6092 = n6089 | n6091;
  /*# t80_mcode.vhd:1768:38 */
  assign n6093 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1775:68 */
  assign n6095 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1775:46 */
  assign n6096 = {29'b0, n6095};  // uext
  /*# t80_mcode.vhd:1777:78 */
  assign n6097 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1776:41 */
  assign n6100 = n6096 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1776:47 */
  assign n6102 = n6096 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1776:47 */
  assign n6103 = n6100 | n6102;
  /*# t80_mcode.vhd:1776:49 */
  assign n6105 = n6096 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1776:49 */
  assign n6106 = n6103 | n6105;
  /*# t80_mcode.vhd:1775:41 */
  always @*
    case (n6106)
      1'b1: n6108 = 1'b1;
      default: n6108 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1775:41 */
  always @*
    case (n6106)
      1'b1: n6110 = n6097;
      default: n6110 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1775:41 */
  always @*
    case (n6106)
      1'b1: n6113 = 1'b0;
      default: n6113 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1769:33 */
  assign n6115 = n6093 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1790:68 */
  assign n6117 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1790:46 */
  assign n6118 = {29'b0, n6117};  // uext
  /*# t80_mcode.vhd:1792:78 */
  assign n6119 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1791:41 */
  assign n6122 = n6118 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1791:47 */
  assign n6124 = n6118 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1791:47 */
  assign n6125 = n6122 | n6124;
  /*# t80_mcode.vhd:1791:49 */
  assign n6127 = n6118 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1791:49 */
  assign n6128 = n6125 | n6127;
  /*# t80_mcode.vhd:1790:41 */
  always @*
    case (n6128)
      1'b1: n6130 = 1'b0;
      default: n6130 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1790:41 */
  always @*
    case (n6128)
      1'b1: n6132 = n6119;
      default: n6132 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1790:41 */
  always @*
    case (n6128)
      1'b1: n6135 = 1'b0;
      default: n6135 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1784:33 */
  assign n6137 = n6093 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1768:33 */
  assign n6138 = {n6137, n6115};
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6138)
      2'b10: n6140 = n2000;
      2'b01: n6140 = 3'b100;
      default: n6140 = n2000;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6138)
      2'b10: n6144 = 1'b1;
      2'b01: n6144 = 1'b1;
      default: n6144 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6138)
      2'b10: n6146 = 3'b100;
      2'b01: n6146 = 3'b101;
      default: n6146 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6138)
      2'b10: n6148 = n6130;
      2'b01: n6148 = n6108;
      default: n6148 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6138)
      2'b10: n6150 = n6132;
      2'b01: n6150 = n6110;
      default: n6150 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6138)
      2'b10: n6152 = n6135;
      2'b01: n6152 = n6113;
      default: n6152 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6138)
      2'b10: n6155 = 4'b0001;
      2'b01: n6155 = 4'b0001;
      default: n6155 = n2003;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6138)
      2'b10: n6159 = 1'b1;
      2'b01: n6159 = 1'b1;
      default: n6159 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6138)
      2'b10: n6162 = 2'b00;
      2'b01: n6162 = 2'b11;
      default: n6162 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6138)
      2'b10: n6166 = 1'b1;
      2'b01: n6166 = 1'b1;
      default: n6166 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1765:25 */
  assign n6168 = ir == 8'b01001010;
  /*# t80_mcode.vhd:1765:40 */
  assign n6170 = ir == 8'b01011010;
  /*# t80_mcode.vhd:1765:40 */
  assign n6171 = n6168 | n6170;
  /*# t80_mcode.vhd:1765:51 */
  assign n6173 = ir == 8'b01101010;
  /*# t80_mcode.vhd:1765:51 */
  assign n6174 = n6171 | n6173;
  /*# t80_mcode.vhd:1765:62 */
  assign n6176 = ir == 8'b01111010;
  /*# t80_mcode.vhd:1765:62 */
  assign n6177 = n6174 | n6176;
  /*# t80_mcode.vhd:1802:38 */
  assign n6178 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1809:68 */
  assign n6180 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1809:46 */
  assign n6181 = {29'b0, n6180};  // uext
  /*# t80_mcode.vhd:1811:78 */
  assign n6182 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1810:41 */
  assign n6185 = n6181 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1810:47 */
  assign n6187 = n6181 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1810:47 */
  assign n6188 = n6185 | n6187;
  /*# t80_mcode.vhd:1810:49 */
  assign n6190 = n6181 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1810:49 */
  assign n6191 = n6188 | n6190;
  /*# t80_mcode.vhd:1809:41 */
  always @*
    case (n6191)
      1'b1: n6193 = 1'b1;
      default: n6193 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1809:41 */
  always @*
    case (n6191)
      1'b1: n6195 = n6182;
      default: n6195 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1809:41 */
  always @*
    case (n6191)
      1'b1: n6198 = 1'b0;
      default: n6198 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1803:33 */
  assign n6200 = n6178 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1824:68 */
  assign n6202 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1824:46 */
  assign n6203 = {29'b0, n6202};  // uext
  /*# t80_mcode.vhd:1826:78 */
  assign n6204 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1825:41 */
  assign n6206 = n6203 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1825:47 */
  assign n6208 = n6203 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1825:47 */
  assign n6209 = n6206 | n6208;
  /*# t80_mcode.vhd:1825:49 */
  assign n6211 = n6203 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1825:49 */
  assign n6212 = n6209 | n6211;
  /*# t80_mcode.vhd:1824:41 */
  always @*
    case (n6212)
      1'b1: n6215 = 1'b0;
      default: n6215 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1824:41 */
  always @*
    case (n6212)
      1'b1: n6217 = n6204;
      default: n6217 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1824:41 */
  always @*
    case (n6212)
      1'b1: n6220 = 1'b0;
      default: n6220 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1818:33 */
  assign n6222 = n6178 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1802:33 */
  assign n6223 = {n6222, n6200};
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6223)
      2'b10: n6225 = n2000;
      2'b01: n6225 = 3'b100;
      default: n6225 = n2000;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6223)
      2'b10: n6229 = 1'b1;
      2'b01: n6229 = 1'b1;
      default: n6229 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6223)
      2'b10: n6231 = 3'b100;
      2'b01: n6231 = 3'b101;
      default: n6231 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6223)
      2'b10: n6233 = n6215;
      2'b01: n6233 = n6193;
      default: n6233 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6223)
      2'b10: n6235 = n6217;
      2'b01: n6235 = n6195;
      default: n6235 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6223)
      2'b10: n6237 = n6220;
      2'b01: n6237 = n6198;
      default: n6237 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6223)
      2'b10: n6240 = 4'b0011;
      2'b01: n6240 = 4'b0011;
      default: n6240 = n2003;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6223)
      2'b10: n6244 = 1'b1;
      2'b01: n6244 = 1'b1;
      default: n6244 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6223)
      2'b10: n6247 = 2'b00;
      2'b01: n6247 = 2'b11;
      default: n6247 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6223)
      2'b10: n6251 = 1'b1;
      2'b01: n6251 = 1'b1;
      default: n6251 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1799:25 */
  assign n6253 = ir == 8'b01000010;
  /*# t80_mcode.vhd:1799:40 */
  assign n6255 = ir == 8'b01010010;
  /*# t80_mcode.vhd:1799:40 */
  assign n6256 = n6253 | n6255;
  /*# t80_mcode.vhd:1799:51 */
  assign n6258 = ir == 8'b01100010;
  /*# t80_mcode.vhd:1799:51 */
  assign n6259 = n6256 | n6258;
  /*# t80_mcode.vhd:1799:62 */
  assign n6261 = ir == 8'b01110010;
  /*# t80_mcode.vhd:1799:62 */
  assign n6262 = n6259 | n6261;
  /*# t80_mcode.vhd:1835:38 */
  assign n6263 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1836:33 */
  assign n6265 = n6263 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1838:33 */
  assign n6269 = n6263 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1844:33 */
  assign n6271 = n6263 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1849:33 */
  assign n6273 = n6263 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1835:33 */
  assign n6274 = {n6273, n6271, n6269, n6265};
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6274)
      4'b1000: n6276 = n2000;
      4'b0100: n6276 = 3'b100;
      4'b0010: n6276 = n2000;
      4'b0001: n6276 = n2000;
      default: n6276 = n2000;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6274)
      4'b1000: n6279 = 1'b0;
      4'b0100: n6279 = 1'b0;
      4'b0010: n6279 = 1'b1;
      4'b0001: n6279 = 1'b0;
      default: n6279 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6274)
      4'b1000: n6281 = 3'b000;
      4'b0100: n6281 = 3'b000;
      4'b0010: n6281 = 3'b111;
      4'b0001: n6281 = 3'b000;
      default: n6281 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6274)
      4'b1000: n6283 = 3'b000;
      4'b0100: n6283 = 3'b000;
      4'b0010: n6283 = 3'b110;
      4'b0001: n6283 = 3'b000;
      default: n6283 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6274)
      4'b1000: n6285 = n2003;
      4'b0100: n6285 = n2003;
      4'b0010: n6285 = 4'b1101;
      4'b0001: n6285 = n2003;
      default: n6285 = n2003;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6274)
      4'b1000: n6288 = 1'b0;
      4'b0100: n6288 = 1'b0;
      4'b0010: n6288 = 1'b1;
      4'b0001: n6288 = 1'b0;
      default: n6288 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6274)
      4'b1000: n6292 = 3'b111;
      4'b0100: n6292 = 3'b010;
      4'b0010: n6292 = 3'b111;
      4'b0001: n6292 = 3'b010;
      default: n6292 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6274)
      4'b1000: n6295 = 1'b0;
      4'b0100: n6295 = 1'b1;
      4'b0010: n6295 = 1'b0;
      4'b0001: n6295 = 1'b0;
      default: n6295 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6274)
      4'b1000: n6298 = 1'b0;
      4'b0100: n6298 = 1'b1;
      4'b0010: n6298 = 1'b0;
      4'b0001: n6298 = 1'b0;
      default: n6298 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6274)
      4'b1000: n6301 = 1'b1;
      4'b0100: n6301 = 1'b0;
      4'b0010: n6301 = 1'b0;
      4'b0001: n6301 = 1'b0;
      default: n6301 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1832:25 */
  assign n6303 = ir == 8'b01101111;
  /*# t80_mcode.vhd:1856:38 */
  assign n6304 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1857:33 */
  assign n6306 = n6304 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1859:33 */
  assign n6310 = n6304 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1865:33 */
  assign n6312 = n6304 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1870:33 */
  assign n6314 = n6304 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1856:33 */
  assign n6315 = {n6314, n6312, n6310, n6306};
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6315)
      4'b1000: n6317 = n2000;
      4'b0100: n6317 = 3'b100;
      4'b0010: n6317 = n2000;
      4'b0001: n6317 = n2000;
      default: n6317 = n2000;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6315)
      4'b1000: n6320 = 1'b0;
      4'b0100: n6320 = 1'b0;
      4'b0010: n6320 = 1'b1;
      4'b0001: n6320 = 1'b0;
      default: n6320 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6315)
      4'b1000: n6322 = 3'b000;
      4'b0100: n6322 = 3'b000;
      4'b0010: n6322 = 3'b111;
      4'b0001: n6322 = 3'b000;
      default: n6322 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6315)
      4'b1000: n6324 = 3'b000;
      4'b0100: n6324 = 3'b000;
      4'b0010: n6324 = 3'b110;
      4'b0001: n6324 = 3'b000;
      default: n6324 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6315)
      4'b1000: n6326 = n2003;
      4'b0100: n6326 = n2003;
      4'b0010: n6326 = 4'b1110;
      4'b0001: n6326 = n2003;
      default: n6326 = n2003;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6315)
      4'b1000: n6329 = 1'b0;
      4'b0100: n6329 = 1'b0;
      4'b0010: n6329 = 1'b1;
      4'b0001: n6329 = 1'b0;
      default: n6329 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6315)
      4'b1000: n6333 = 3'b111;
      4'b0100: n6333 = 3'b010;
      4'b0010: n6333 = 3'b111;
      4'b0001: n6333 = 3'b010;
      default: n6333 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6315)
      4'b1000: n6336 = 1'b0;
      4'b0100: n6336 = 1'b1;
      4'b0010: n6336 = 1'b0;
      4'b0001: n6336 = 1'b0;
      default: n6336 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6315)
      4'b1000: n6339 = 1'b0;
      4'b0100: n6339 = 1'b1;
      4'b0010: n6339 = 1'b0;
      4'b0001: n6339 = 1'b0;
      default: n6339 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6315)
      4'b1000: n6342 = 1'b1;
      4'b0100: n6342 = 1'b0;
      4'b0010: n6342 = 1'b0;
      4'b0001: n6342 = 1'b0;
      default: n6342 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1853:25 */
  assign n6344 = ir == 8'b01100111;
  /*# t80_mcode.vhd:1877:38 */
  assign n6345 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1878:33 */
  assign n6347 = n6345 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1880:33 */
  assign n6349 = n6345 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1884:33 */
  assign n6351 = n6345 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1877:33 */
  assign n6352 = {n6351, n6349, n6347};
  /*# t80_mcode.vhd:1877:33 */
  always @*
    case (n6352)
      3'b100: n6356 = 4'b0111;
      3'b010: n6356 = 4'b0111;
      3'b001: n6356 = 4'b0000;
      default: n6356 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1877:33 */
  always @*
    case (n6352)
      3'b100: n6360 = 3'b111;
      3'b010: n6360 = 3'b101;
      3'b001: n6360 = 3'b101;
      default: n6360 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1877:33 */
  always @*
    case (n6352)
      3'b100: n6363 = 1'b1;
      3'b010: n6363 = 1'b0;
      3'b001: n6363 = 1'b0;
      default: n6363 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1877:33 */
  always @*
    case (n6352)
      3'b100: n6366 = 1'b0;
      3'b010: n6366 = 1'b1;
      3'b001: n6366 = 1'b0;
      default: n6366 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1877:33 */
  always @*
    case (n6352)
      3'b100: n6369 = 1'b1;
      3'b010: n6369 = 1'b0;
      3'b001: n6369 = 1'b0;
      default: n6369 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1877:33 */
  always @*
    case (n6352)
      3'b100: n6372 = 1'b1;
      3'b010: n6372 = 1'b0;
      3'b001: n6372 = 1'b0;
      default: n6372 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1874:25 */
  assign n6374 = ir == 8'b01000101;
  /*# t80_mcode.vhd:1874:40 */
  assign n6376 = ir == 8'b01001101;
  /*# t80_mcode.vhd:1874:40 */
  assign n6377 = n6374 | n6376;
  /*# t80_mcode.vhd:1874:51 */
  assign n6379 = ir == 8'b01010101;
  /*# t80_mcode.vhd:1874:51 */
  assign n6380 = n6377 | n6379;
  /*# t80_mcode.vhd:1874:62 */
  assign n6382 = ir == 8'b01011101;
  /*# t80_mcode.vhd:1874:62 */
  assign n6383 = n6380 | n6382;
  /*# t80_mcode.vhd:1874:73 */
  assign n6385 = ir == 8'b01100101;
  /*# t80_mcode.vhd:1874:73 */
  assign n6386 = n6383 | n6385;
  /*# t80_mcode.vhd:1874:84 */
  assign n6388 = ir == 8'b01101101;
  /*# t80_mcode.vhd:1874:84 */
  assign n6389 = n6386 | n6388;
  /*# t80_mcode.vhd:1874:95 */
  assign n6391 = ir == 8'b01110101;
  /*# t80_mcode.vhd:1874:95 */
  assign n6392 = n6389 | n6391;
  /*# t80_mcode.vhd:1874:106 */
  assign n6394 = ir == 8'b01111101;
  /*# t80_mcode.vhd:1874:106 */
  assign n6395 = n6392 | n6394;
  /*# t80_mcode.vhd:1894:38 */
  assign n6396 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1895:33 */
  assign n6398 = n6396 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1900:46 */
  assign n6399 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1900:59 */
  assign n6401 = n6399 != 3'b110;
  /*# t80_mcode.vhd:1902:78 */
  assign n6402 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1900:41 */
  assign n6405 = n6401 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1900:41 */
  assign n6407 = n6401 ? n6402 : 3'b000;
  /*# t80_mcode.vhd:1898:33 */
  assign n6409 = n6396 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1894:33 */
  assign n6410 = {n6409, n6398};
  /*# t80_mcode.vhd:1894:33 */
  always @*
    case (n6410)
      2'b10: n6412 = n6405;
      2'b01: n6412 = 1'b0;
      default: n6412 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1894:33 */
  always @*
    case (n6410)
      2'b10: n6414 = n6407;
      2'b01: n6414 = 3'b000;
      default: n6414 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1894:33 */
  always @*
    case (n6410)
      2'b10: n6417 = 3'b111;
      2'b01: n6417 = 3'b000;
      default: n6417 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1894:33 */
  always @*
    case (n6410)
      2'b10: n6420 = 1'b1;
      2'b01: n6420 = 1'b0;
      default: n6420 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1894:33 */
  always @*
    case (n6410)
      2'b10: n6423 = 1'b1;
      2'b01: n6423 = 1'b0;
      default: n6423 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1894:33 */
  always @*
    case (n6410)
      2'b10: n6426 = 2'b00;
      2'b01: n6426 = 2'b01;
      default: n6426 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1891:25 */
  assign n6428 = ir == 8'b01000000;
  /*# t80_mcode.vhd:1891:40 */
  assign n6430 = ir == 8'b01001000;
  /*# t80_mcode.vhd:1891:40 */
  assign n6431 = n6428 | n6430;
  /*# t80_mcode.vhd:1891:51 */
  assign n6433 = ir == 8'b01010000;
  /*# t80_mcode.vhd:1891:51 */
  assign n6434 = n6431 | n6433;
  /*# t80_mcode.vhd:1891:62 */
  assign n6436 = ir == 8'b01011000;
  /*# t80_mcode.vhd:1891:62 */
  assign n6437 = n6434 | n6436;
  /*# t80_mcode.vhd:1891:73 */
  assign n6439 = ir == 8'b01100000;
  /*# t80_mcode.vhd:1891:73 */
  assign n6440 = n6437 | n6439;
  /*# t80_mcode.vhd:1891:84 */
  assign n6442 = ir == 8'b01101000;
  /*# t80_mcode.vhd:1891:84 */
  assign n6443 = n6440 | n6442;
  /*# t80_mcode.vhd:1891:95 */
  assign n6445 = ir == 8'b01110000;
  /*# t80_mcode.vhd:1891:95 */
  assign n6446 = n6443 | n6445;
  /*# t80_mcode.vhd:1891:106 */
  assign n6448 = ir == 8'b01111000;
  /*# t80_mcode.vhd:1891:106 */
  assign n6449 = n6446 | n6448;
  /*# t80_mcode.vhd:1911:38 */
  assign n6450 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1915:70 */
  assign n6451 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1916:46 */
  assign n6452 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1916:59 */
  assign n6454 = n6452 == 3'b110;
  /*# t80_mcode.vhd:1916:41 */
  assign n6457 = n6454 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1912:33 */
  assign n6459 = n6450 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1919:33 */
  assign n6461 = n6450 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1911:33 */
  assign n6462 = {n6461, n6459};
  /*# t80_mcode.vhd:1911:33 */
  always @*
    case (n6462)
      2'b10: n6464 = 3'b000;
      2'b01: n6464 = n6451;
      default: n6464 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1911:33 */
  always @*
    case (n6462)
      2'b10: n6466 = 1'b0;
      2'b01: n6466 = n6457;
      default: n6466 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1911:33 */
  always @*
    case (n6462)
      2'b10: n6469 = 3'b111;
      2'b01: n6469 = 3'b000;
      default: n6469 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1911:33 */
  always @*
    case (n6462)
      2'b10: n6472 = 1'b1;
      2'b01: n6472 = 1'b0;
      default: n6472 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1911:33 */
  always @*
    case (n6462)
      2'b10: n6475 = 2'b00;
      2'b01: n6475 = 2'b01;
      default: n6475 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1911:33 */
  always @*
    case (n6462)
      2'b10: n6478 = 1'b1;
      2'b01: n6478 = 1'b0;
      default: n6478 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1907:25 */
  assign n6480 = ir == 8'b01000001;
  /*# t80_mcode.vhd:1907:40 */
  assign n6482 = ir == 8'b01001001;
  /*# t80_mcode.vhd:1907:40 */
  assign n6483 = n6480 | n6482;
  /*# t80_mcode.vhd:1907:51 */
  assign n6485 = ir == 8'b01010001;
  /*# t80_mcode.vhd:1907:51 */
  assign n6486 = n6483 | n6485;
  /*# t80_mcode.vhd:1907:62 */
  assign n6488 = ir == 8'b01011001;
  /*# t80_mcode.vhd:1907:62 */
  assign n6489 = n6486 | n6488;
  /*# t80_mcode.vhd:1907:73 */
  assign n6491 = ir == 8'b01100001;
  /*# t80_mcode.vhd:1907:73 */
  assign n6492 = n6489 | n6491;
  /*# t80_mcode.vhd:1907:84 */
  assign n6494 = ir == 8'b01101001;
  /*# t80_mcode.vhd:1907:84 */
  assign n6495 = n6492 | n6494;
  /*# t80_mcode.vhd:1907:95 */
  assign n6497 = ir == 8'b01110001;
  /*# t80_mcode.vhd:1907:95 */
  assign n6498 = n6495 | n6497;
  /*# t80_mcode.vhd:1907:106 */
  assign n6500 = ir == 8'b01111001;
  /*# t80_mcode.vhd:1907:106 */
  assign n6501 = n6498 | n6500;
  /*# t80_mcode.vhd:1927:38 */
  assign n6502 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1937:59 */
  assign n6503 = ir[3]; // extract
  /*# t80_mcode.vhd:1928:33 */
  assign n6505 = n6502 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1938:33 */
  assign n6507 = n6502 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1943:46 */
  assign n6508 = ir[3]; // extract
  /*# t80_mcode.vhd:1943:50 */
  assign n6509 = ~n6508;
  /*# t80_mcode.vhd:1943:41 */
  assign n6512 = n6509 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1942:33 */
  assign n6514 = n6502 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1950:33 */
  assign n6516 = n6502 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1927:33 */
  assign n6517 = {n6516, n6514, n6507, n6505};
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6517)
      4'b1000: n6520 = 3'b101;
      4'b0100: n6520 = n2000;
      4'b0010: n6520 = n2000;
      4'b0001: n6520 = 3'b101;
      default: n6520 = n2000;
    endcase
  /*# t80_mcode.vhd:1943:41 */
  assign n6521 = n6512[2:0]; // extract
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6517)
      4'b1000: n6523 = 3'b000;
      4'b0100: n6523 = n6521;
      4'b0010: n6523 = 3'b000;
      4'b0001: n6523 = 3'b000;
      default: n6523 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1943:41 */
  assign n6524 = n6512[3]; // extract
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6517)
      4'b1000: n6526 = 1'b0;
      4'b0100: n6526 = n6524;
      4'b0010: n6526 = 1'b0;
      4'b0001: n6526 = n6503;
      default: n6526 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6517)
      4'b1000: n6529 = 1'b0;
      4'b0100: n6529 = 1'b0;
      4'b0010: n6529 = 1'b0;
      4'b0001: n6529 = 1'b1;
      default: n6529 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6517)
      4'b1000: n6532 = 4'b0000;
      4'b0100: n6532 = 4'b0000;
      4'b0010: n6532 = 4'b0000;
      4'b0001: n6532 = 4'b0000;
      default: n6532 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6517)
      4'b1000: n6536 = 4'b0000;
      4'b0100: n6536 = 4'b0000;
      4'b0010: n6536 = 4'b0110;
      4'b0001: n6536 = 4'b1010;
      default: n6536 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6517)
      4'b1000: n6538 = n2003;
      4'b0100: n6538 = n2003;
      4'b0010: n6538 = n2003;
      4'b0001: n6538 = 4'b0010;
      default: n6538 = n2003;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6517)
      4'b1000: n6541 = 1'b0;
      4'b0100: n6541 = 1'b0;
      4'b0010: n6541 = 1'b0;
      4'b0001: n6541 = 1'b1;
      default: n6541 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6517)
      4'b1000: n6545 = 3'b111;
      4'b0100: n6545 = 3'b111;
      4'b0010: n6545 = 3'b010;
      4'b0001: n6545 = 3'b000;
      default: n6545 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6517)
      4'b1000: n6548 = 1'b0;
      4'b0100: n6548 = 1'b0;
      4'b0010: n6548 = 1'b1;
      4'b0001: n6548 = 1'b0;
      default: n6548 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6517)
      4'b1000: n6551 = 1'b0;
      4'b0100: n6551 = 1'b1;
      4'b0010: n6551 = 1'b0;
      4'b0001: n6551 = 1'b0;
      default: n6551 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6517)
      4'b1000: n6554 = 2'b00;
      4'b0100: n6554 = 2'b00;
      4'b0010: n6554 = 2'b00;
      4'b0001: n6554 = 2'b11;
      default: n6554 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6517)
      4'b1000: n6557 = 1'b1;
      4'b0100: n6557 = 1'b0;
      4'b0010: n6557 = 1'b0;
      4'b0001: n6557 = 1'b0;
      default: n6557 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6517)
      4'b1000: n6560 = 1'b0;
      4'b0100: n6560 = 1'b1;
      4'b0010: n6560 = 1'b0;
      4'b0001: n6560 = 1'b0;
      default: n6560 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1924:25 */
  assign n6562 = ir == 8'b10100010;
  /*# t80_mcode.vhd:1924:41 */
  assign n6564 = ir == 8'b10101010;
  /*# t80_mcode.vhd:1924:41 */
  assign n6565 = n6562 | n6564;
  /*# t80_mcode.vhd:1924:54 */
  assign n6567 = ir == 8'b10110010;
  /*# t80_mcode.vhd:1924:54 */
  assign n6568 = n6565 | n6567;
  /*# t80_mcode.vhd:1924:67 */
  assign n6570 = ir == 8'b10111010;
  /*# t80_mcode.vhd:1924:67 */
  assign n6571 = n6568 | n6570;
  /*# t80_mcode.vhd:1958:38 */
  assign n6572 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1959:33 */
  assign n6574 = n6572 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1971:59 */
  assign n6575 = ir[3]; // extract
  /*# t80_mcode.vhd:1967:33 */
  assign n6577 = n6572 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1973:46 */
  assign n6578 = ir[3]; // extract
  /*# t80_mcode.vhd:1973:50 */
  assign n6579 = ~n6578;
  /*# t80_mcode.vhd:1973:41 */
  assign n6582 = n6579 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1972:33 */
  assign n6584 = n6572 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1981:33 */
  assign n6586 = n6572 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1958:33 */
  assign n6587 = {n6586, n6584, n6577, n6574};
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6587)
      4'b1000: n6590 = 3'b101;
      4'b0100: n6590 = n2000;
      4'b0010: n6590 = n2000;
      4'b0001: n6590 = 3'b101;
      default: n6590 = n2000;
    endcase
  /*# t80_mcode.vhd:1973:41 */
  assign n6591 = n6582[2:0]; // extract
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6587)
      4'b1000: n6593 = 3'b000;
      4'b0100: n6593 = n6591;
      4'b0010: n6593 = 3'b000;
      4'b0001: n6593 = 3'b000;
      default: n6593 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1973:41 */
  assign n6594 = n6582[3]; // extract
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6587)
      4'b1000: n6596 = 1'b0;
      4'b0100: n6596 = n6594;
      4'b0010: n6596 = n6575;
      4'b0001: n6596 = 1'b0;
      default: n6596 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6587)
      4'b1000: n6599 = 1'b0;
      4'b0100: n6599 = 1'b0;
      4'b0010: n6599 = 1'b0;
      4'b0001: n6599 = 1'b1;
      default: n6599 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6587)
      4'b1000: n6602 = 4'b0000;
      4'b0100: n6602 = 4'b0000;
      4'b0010: n6602 = 4'b0000;
      4'b0001: n6602 = 4'b0000;
      default: n6602 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6587)
      4'b1000: n6606 = 4'b0000;
      4'b0100: n6606 = 4'b0000;
      4'b0010: n6606 = 4'b0110;
      4'b0001: n6606 = 4'b1010;
      default: n6606 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6587)
      4'b1000: n6608 = n2003;
      4'b0100: n6608 = n2003;
      4'b0010: n6608 = n2003;
      4'b0001: n6608 = 4'b0010;
      default: n6608 = n2003;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6587)
      4'b1000: n6611 = 1'b0;
      4'b0100: n6611 = 1'b0;
      4'b0010: n6611 = 1'b0;
      4'b0001: n6611 = 1'b1;
      default: n6611 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6587)
      4'b1000: n6615 = 3'b111;
      4'b0100: n6615 = 3'b111;
      4'b0010: n6615 = 3'b000;
      4'b0001: n6615 = 3'b010;
      default: n6615 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6587)
      4'b1000: n6618 = 1'b0;
      4'b0100: n6618 = 1'b1;
      4'b0010: n6618 = 1'b0;
      4'b0001: n6618 = 1'b0;
      default: n6618 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6587)
      4'b1000: n6621 = 1'b0;
      4'b0100: n6621 = 1'b1;
      4'b0010: n6621 = 1'b0;
      4'b0001: n6621 = 1'b0;
      default: n6621 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6587)
      4'b1000: n6624 = 2'b00;
      4'b0100: n6624 = 2'b00;
      4'b0010: n6624 = 2'b11;
      4'b0001: n6624 = 2'b00;
      default: n6624 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6587)
      4'b1000: n6627 = 1'b1;
      4'b0100: n6627 = 1'b0;
      4'b0010: n6627 = 1'b0;
      4'b0001: n6627 = 1'b0;
      default: n6627 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6587)
      4'b1000: n6630 = 1'b0;
      4'b0100: n6630 = 1'b1;
      4'b0010: n6630 = 1'b0;
      4'b0001: n6630 = 1'b0;
      default: n6630 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1955:25 */
  assign n6632 = ir == 8'b10100011;
  /*# t80_mcode.vhd:1955:41 */
  assign n6634 = ir == 8'b10101011;
  /*# t80_mcode.vhd:1955:41 */
  assign n6635 = n6632 | n6634;
  /*# t80_mcode.vhd:1955:54 */
  assign n6637 = ir == 8'b10110011;
  /*# t80_mcode.vhd:1955:54 */
  assign n6638 = n6635 | n6637;
  /*# t80_mcode.vhd:1955:67 */
  assign n6640 = ir == 8'b10111011;
  /*# t80_mcode.vhd:1955:67 */
  assign n6641 = n6638 | n6640;
  /*# t80_mcode.vhd:1986:25 */
  assign n6643 = ir == 8'b11000001;
  /*# t80_mcode.vhd:1986:40 */
  assign n6645 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1986:40 */
  assign n6646 = n6643 | n6645;
  /*# t80_mcode.vhd:1986:51 */
  assign n6648 = ir == 8'b11010001;
  /*# t80_mcode.vhd:1986:51 */
  assign n6649 = n6646 | n6648;
  /*# t80_mcode.vhd:1986:62 */
  assign n6651 = ir == 8'b11011001;
  /*# t80_mcode.vhd:1986:62 */
  assign n6652 = n6649 | n6651;
  /*# t80_mcode.vhd:2003:25 */
  assign n6654 = ir == 8'b11000011;
  /*# t80_mcode.vhd:2003:40 */
  assign n6656 = ir == 8'b11110011;
  /*# t80_mcode.vhd:2003:40 */
  assign n6657 = n6654 | n6656;
  /*# t80_mcode.vhd:1577:25 */
  assign n6658 = {n6657, n6652, n6641, n6571, n6501, n6449, n6395, n6344, n6303, n6262, n6177, n6092, n6087, n6082, n6071, n6048, n5992, n5934, n5872, n5804, n5802, n5800, n5798, n5796, n5791};
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6674 = 3'b001;
      25'b0100000000000000000000000: n6674 = 3'b001;
      25'b0010000000000000000000000: n6674 = 3'b100;
      25'b0001000000000000000000000: n6674 = 3'b100;
      25'b0000100000000000000000000: n6674 = 3'b010;
      25'b0000010000000000000000000: n6674 = 3'b010;
      25'b0000001000000000000000000: n6674 = 3'b011;
      25'b0000000100000000000000000: n6674 = 3'b100;
      25'b0000000010000000000000000: n6674 = 3'b100;
      25'b0000000001000000000000000: n6674 = 3'b011;
      25'b0000000000100000000000000: n6674 = 3'b011;
      25'b0000000000010000000000000: n6674 = 3'b001;
      25'b0000000000001000000000000: n6674 = 3'b001;
      25'b0000000000000100000000000: n6674 = 3'b001;
      25'b0000000000000010000000000: n6674 = 3'b001;
      25'b0000000000000001000000000: n6674 = 3'b100;
      25'b0000000000000000100000000: n6674 = 3'b100;
      25'b0000000000000000010000000: n6674 = 3'b101;
      25'b0000000000000000001000000: n6674 = 3'b101;
      25'b0000000000000000000100000: n6674 = 3'b001;
      25'b0000000000000000000010000: n6674 = 3'b001;
      25'b0000000000000000000001000: n6674 = 3'b001;
      25'b0000000000000000000000100: n6674 = 3'b001;
      25'b0000000000000000000000010: n6674 = 3'b001;
      25'b0000000000000000000000001: n6674 = 3'b001;
      default: n6674 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6680 = n2000;
      25'b0100000000000000000000000: n6680 = n2000;
      25'b0010000000000000000000000: n6680 = n6590;
      25'b0001000000000000000000000: n6680 = n6520;
      25'b0000100000000000000000000: n6680 = n2000;
      25'b0000010000000000000000000: n6680 = n2000;
      25'b0000001000000000000000000: n6680 = n2000;
      25'b0000000100000000000000000: n6680 = n6317;
      25'b0000000010000000000000000: n6680 = n6276;
      25'b0000000001000000000000000: n6680 = n6225;
      25'b0000000000100000000000000: n6680 = n6140;
      25'b0000000000010000000000000: n6680 = n2000;
      25'b0000000000001000000000000: n6680 = n2000;
      25'b0000000000000100000000000: n6680 = n2000;
      25'b0000000000000010000000000: n6680 = n2000;
      25'b0000000000000001000000000: n6680 = n6011;
      25'b0000000000000000100000000: n6680 = n5958;
      25'b0000000000000000010000000: n6680 = n2000;
      25'b0000000000000000001000000: n6680 = n2000;
      25'b0000000000000000000100000: n6680 = 3'b101;
      25'b0000000000000000000010000: n6680 = 3'b101;
      25'b0000000000000000000001000: n6680 = 3'b101;
      25'b0000000000000000000000100: n6680 = 3'b101;
      25'b0000000000000000000000010: n6680 = n2000;
      25'b0000000000000000000000001: n6680 = n2000;
      default: n6680 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6683 = 1'b0;
      25'b0100000000000000000000000: n6683 = 1'b0;
      25'b0010000000000000000000000: n6683 = 1'b0;
      25'b0001000000000000000000000: n6683 = 1'b0;
      25'b0000100000000000000000000: n6683 = 1'b0;
      25'b0000010000000000000000000: n6683 = 1'b0;
      25'b0000001000000000000000000: n6683 = 1'b0;
      25'b0000000100000000000000000: n6683 = 1'b0;
      25'b0000000010000000000000000: n6683 = 1'b0;
      25'b0000000001000000000000000: n6683 = 1'b0;
      25'b0000000000100000000000000: n6683 = 1'b0;
      25'b0000000000010000000000000: n6683 = 1'b0;
      25'b0000000000001000000000000: n6683 = 1'b0;
      25'b0000000000000100000000000: n6683 = 1'b0;
      25'b0000000000000010000000000: n6683 = 1'b0;
      25'b0000000000000001000000000: n6683 = 1'b0;
      25'b0000000000000000100000000: n6683 = 1'b0;
      25'b0000000000000000010000000: n6683 = n5904;
      25'b0000000000000000001000000: n6683 = n5840;
      25'b0000000000000000000100000: n6683 = 1'b0;
      25'b0000000000000000000010000: n6683 = 1'b0;
      25'b0000000000000000000001000: n6683 = 1'b0;
      25'b0000000000000000000000100: n6683 = 1'b0;
      25'b0000000000000000000000010: n6683 = 1'b0;
      25'b0000000000000000000000001: n6683 = 1'b0;
      default: n6683 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6686 = 1'b0;
      25'b0100000000000000000000000: n6686 = 1'b0;
      25'b0010000000000000000000000: n6686 = 1'b0;
      25'b0001000000000000000000000: n6686 = 1'b0;
      25'b0000100000000000000000000: n6686 = 1'b0;
      25'b0000010000000000000000000: n6686 = 1'b0;
      25'b0000001000000000000000000: n6686 = 1'b0;
      25'b0000000100000000000000000: n6686 = 1'b0;
      25'b0000000010000000000000000: n6686 = 1'b0;
      25'b0000000001000000000000000: n6686 = 1'b0;
      25'b0000000000100000000000000: n6686 = 1'b0;
      25'b0000000000010000000000000: n6686 = 1'b0;
      25'b0000000000001000000000000: n6686 = 1'b0;
      25'b0000000000000100000000000: n6686 = 1'b0;
      25'b0000000000000010000000000: n6686 = 1'b0;
      25'b0000000000000001000000000: n6686 = 1'b0;
      25'b0000000000000000100000000: n6686 = 1'b0;
      25'b0000000000000000010000000: n6686 = n5907;
      25'b0000000000000000001000000: n6686 = n5843;
      25'b0000000000000000000100000: n6686 = 1'b0;
      25'b0000000000000000000010000: n6686 = 1'b0;
      25'b0000000000000000000001000: n6686 = 1'b0;
      25'b0000000000000000000000100: n6686 = 1'b0;
      25'b0000000000000000000000010: n6686 = 1'b0;
      25'b0000000000000000000000001: n6686 = 1'b0;
      default: n6686 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  assign n6687 = n5961[2:0]; // extract
  /*# t80_mcode.vhd:1724:33 */
  assign n6688 = n6014[2:0]; // extract
  /*# t80_mcode.vhd:1877:33 */
  assign n6689 = n6356[2:0]; // extract
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6692 = 3'b000;
      25'b0100000000000000000000000: n6692 = 3'b000;
      25'b0010000000000000000000000: n6692 = n6593;
      25'b0001000000000000000000000: n6692 = n6523;
      25'b0000100000000000000000000: n6692 = 3'b000;
      25'b0000010000000000000000000: n6692 = 3'b000;
      25'b0000001000000000000000000: n6692 = n6689;
      25'b0000000100000000000000000: n6692 = 3'b000;
      25'b0000000010000000000000000: n6692 = 3'b000;
      25'b0000000001000000000000000: n6692 = 3'b000;
      25'b0000000000100000000000000: n6692 = 3'b000;
      25'b0000000000010000000000000: n6692 = 3'b000;
      25'b0000000000001000000000000: n6692 = 3'b000;
      25'b0000000000000100000000000: n6692 = 3'b000;
      25'b0000000000000010000000000: n6692 = 3'b000;
      25'b0000000000000001000000000: n6692 = n6688;
      25'b0000000000000000100000000: n6692 = n6687;
      25'b0000000000000000010000000: n6692 = 3'b000;
      25'b0000000000000000001000000: n6692 = 3'b000;
      25'b0000000000000000000100000: n6692 = 3'b000;
      25'b0000000000000000000010000: n6692 = 3'b000;
      25'b0000000000000000000001000: n6692 = 3'b000;
      25'b0000000000000000000000100: n6692 = 3'b000;
      25'b0000000000000000000000010: n6692 = 3'b000;
      25'b0000000000000000000000001: n6692 = 3'b000;
      default: n6692 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  assign n6693 = n5961[3]; // extract
  /*# t80_mcode.vhd:1724:33 */
  assign n6694 = n6014[3]; // extract
  /*# t80_mcode.vhd:1877:33 */
  assign n6695 = n6356[3]; // extract
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6698 = 1'b0;
      25'b0100000000000000000000000: n6698 = 1'b0;
      25'b0010000000000000000000000: n6698 = n6596;
      25'b0001000000000000000000000: n6698 = n6526;
      25'b0000100000000000000000000: n6698 = 1'b0;
      25'b0000010000000000000000000: n6698 = 1'b0;
      25'b0000001000000000000000000: n6698 = n6695;
      25'b0000000100000000000000000: n6698 = 1'b0;
      25'b0000000010000000000000000: n6698 = 1'b0;
      25'b0000000001000000000000000: n6698 = 1'b0;
      25'b0000000000100000000000000: n6698 = 1'b0;
      25'b0000000000010000000000000: n6698 = 1'b0;
      25'b0000000000001000000000000: n6698 = 1'b0;
      25'b0000000000000100000000000: n6698 = 1'b0;
      25'b0000000000000010000000000: n6698 = 1'b0;
      25'b0000000000000001000000000: n6698 = n6694;
      25'b0000000000000000100000000: n6698 = n6693;
      25'b0000000000000000010000000: n6698 = 1'b0;
      25'b0000000000000000001000000: n6698 = 1'b0;
      25'b0000000000000000000100000: n6698 = 1'b0;
      25'b0000000000000000000010000: n6698 = 1'b0;
      25'b0000000000000000000001000: n6698 = 1'b0;
      25'b0000000000000000000000100: n6698 = 1'b0;
      25'b0000000000000000000000010: n6698 = 1'b0;
      25'b0000000000000000000000001: n6698 = 1'b0;
      default: n6698 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6701 = 1'b0;
      25'b0100000000000000000000000: n6701 = 1'b0;
      25'b0010000000000000000000000: n6701 = n6599;
      25'b0001000000000000000000000: n6701 = n6529;
      25'b0000100000000000000000000: n6701 = 1'b0;
      25'b0000010000000000000000000: n6701 = n6412;
      25'b0000001000000000000000000: n6701 = 1'b0;
      25'b0000000100000000000000000: n6701 = n6320;
      25'b0000000010000000000000000: n6701 = n6279;
      25'b0000000001000000000000000: n6701 = n6229;
      25'b0000000000100000000000000: n6701 = n6144;
      25'b0000000000010000000000000: n6701 = 1'b0;
      25'b0000000000001000000000000: n6701 = 1'b0;
      25'b0000000000000100000000000: n6701 = 1'b0;
      25'b0000000000000010000000000: n6701 = 1'b0;
      25'b0000000000000001000000000: n6701 = 1'b0;
      25'b0000000000000000100000000: n6701 = 1'b0;
      25'b0000000000000000010000000: n6701 = 1'b0;
      25'b0000000000000000001000000: n6701 = n5847;
      25'b0000000000000000000100000: n6701 = 1'b0;
      25'b0000000000000000000010000: n6701 = 1'b0;
      25'b0000000000000000000001000: n6701 = 1'b0;
      25'b0000000000000000000000100: n6701 = 1'b0;
      25'b0000000000000000000000010: n6701 = 1'b0;
      25'b0000000000000000000000001: n6701 = 1'b0;
      default: n6701 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6705 = 1'b0;
      25'b0100000000000000000000000: n6705 = 1'b0;
      25'b0010000000000000000000000: n6705 = 1'b0;
      25'b0001000000000000000000000: n6705 = 1'b0;
      25'b0000100000000000000000000: n6705 = 1'b0;
      25'b0000010000000000000000000: n6705 = 1'b0;
      25'b0000001000000000000000000: n6705 = 1'b0;
      25'b0000000100000000000000000: n6705 = 1'b0;
      25'b0000000010000000000000000: n6705 = 1'b0;
      25'b0000000001000000000000000: n6705 = 1'b0;
      25'b0000000000100000000000000: n6705 = 1'b0;
      25'b0000000000010000000000000: n6705 = 1'b0;
      25'b0000000000001000000000000: n6705 = 1'b0;
      25'b0000000000000100000000000: n6705 = 1'b0;
      25'b0000000000000010000000000: n6705 = 1'b1;
      25'b0000000000000001000000000: n6705 = 1'b0;
      25'b0000000000000000100000000: n6705 = 1'b0;
      25'b0000000000000000010000000: n6705 = 1'b0;
      25'b0000000000000000001000000: n6705 = 1'b0;
      25'b0000000000000000000100000: n6705 = 1'b0;
      25'b0000000000000000000010000: n6705 = 1'b0;
      25'b0000000000000000000001000: n6705 = 1'b0;
      25'b0000000000000000000000100: n6705 = 1'b0;
      25'b0000000000000000000000010: n6705 = 1'b0;
      25'b0000000000000000000000001: n6705 = 1'b0;
      default: n6705 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  assign n6707 = n6532[2:0]; // extract
  /*# t80_mcode.vhd:1958:33 */
  assign n6708 = n6602[2:0]; // extract
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6711 = 3'b000;
      25'b0100000000000000000000000: n6711 = 3'b000;
      25'b0010000000000000000000000: n6711 = n6708;
      25'b0001000000000000000000000: n6711 = n6707;
      25'b0000100000000000000000000: n6711 = 3'b000;
      25'b0000010000000000000000000: n6711 = n6414;
      25'b0000001000000000000000000: n6711 = 3'b000;
      25'b0000000100000000000000000: n6711 = n6322;
      25'b0000000010000000000000000: n6711 = n6281;
      25'b0000000001000000000000000: n6711 = n6231;
      25'b0000000000100000000000000: n6711 = n6146;
      25'b0000000000010000000000000: n6711 = 3'b000;
      25'b0000000000001000000000000: n6711 = 3'b000;
      25'b0000000000000100000000000: n6711 = 3'b000;
      25'b0000000000000010000000000: n6711 = 3'b010;
      25'b0000000000000001000000000: n6711 = n6016;
      25'b0000000000000000100000000: n6711 = n5963;
      25'b0000000000000000010000000: n6711 = 3'b000;
      25'b0000000000000000001000000: n6711 = n5849;
      25'b0000000000000000000100000: n6711 = 3'b000;
      25'b0000000000000000000010000: n6711 = 3'b000;
      25'b0000000000000000000001000: n6711 = 3'b000;
      25'b0000000000000000000000100: n6711 = 3'b000;
      25'b0000000000000000000000010: n6711 = 3'b000;
      25'b0000000000000000000000001: n6711 = 3'b000;
      default: n6711 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  assign n6713 = n6532[3]; // extract
  /*# t80_mcode.vhd:1958:33 */
  assign n6714 = n6602[3]; // extract
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6717 = 1'b0;
      25'b0100000000000000000000000: n6717 = 1'b0;
      25'b0010000000000000000000000: n6717 = n6714;
      25'b0001000000000000000000000: n6717 = n6713;
      25'b0000100000000000000000000: n6717 = 1'b0;
      25'b0000010000000000000000000: n6717 = 1'b0;
      25'b0000001000000000000000000: n6717 = 1'b0;
      25'b0000000100000000000000000: n6717 = 1'b0;
      25'b0000000010000000000000000: n6717 = 1'b0;
      25'b0000000001000000000000000: n6717 = 1'b0;
      25'b0000000000100000000000000: n6717 = 1'b0;
      25'b0000000000010000000000000: n6717 = 1'b0;
      25'b0000000000001000000000000: n6717 = 1'b0;
      25'b0000000000000100000000000: n6717 = 1'b0;
      25'b0000000000000010000000000: n6717 = 1'b1;
      25'b0000000000000001000000000: n6717 = 1'b0;
      25'b0000000000000000100000000: n6717 = 1'b0;
      25'b0000000000000000010000000: n6717 = 1'b0;
      25'b0000000000000000001000000: n6717 = n5851;
      25'b0000000000000000000100000: n6717 = 1'b0;
      25'b0000000000000000000010000: n6717 = 1'b0;
      25'b0000000000000000000001000: n6717 = 1'b0;
      25'b0000000000000000000000100: n6717 = 1'b0;
      25'b0000000000000000000000010: n6717 = 1'b0;
      25'b0000000000000000000000001: n6717 = 1'b0;
      default: n6717 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  assign n6718 = n5909[0]; // extract
  /*# t80_mcode.vhd:1693:33 */
  assign n6719 = n5966[0]; // extract
  /*# t80_mcode.vhd:1724:33 */
  assign n6720 = n6019[0]; // extract
  /*# t80_mcode.vhd:1835:33 */
  assign n6722 = n6283[0]; // extract
  /*# t80_mcode.vhd:1856:33 */
  assign n6723 = n6324[0]; // extract
  /*# t80_mcode.vhd:1911:33 */
  assign n6724 = n6464[0]; // extract
  /*# t80_mcode.vhd:1927:33 */
  assign n6725 = n6536[0]; // extract
  /*# t80_mcode.vhd:1958:33 */
  assign n6726 = n6606[0]; // extract
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6729 = 1'b0;
      25'b0100000000000000000000000: n6729 = 1'b0;
      25'b0010000000000000000000000: n6729 = n6726;
      25'b0001000000000000000000000: n6729 = n6725;
      25'b0000100000000000000000000: n6729 = n6724;
      25'b0000010000000000000000000: n6729 = 1'b0;
      25'b0000001000000000000000000: n6729 = 1'b0;
      25'b0000000100000000000000000: n6729 = n6723;
      25'b0000000010000000000000000: n6729 = n6722;
      25'b0000000001000000000000000: n6729 = n6233;
      25'b0000000000100000000000000: n6729 = n6148;
      25'b0000000000010000000000000: n6729 = 1'b0;
      25'b0000000000001000000000000: n6729 = 1'b0;
      25'b0000000000000100000000000: n6729 = 1'b0;
      25'b0000000000000010000000000: n6729 = 1'b1;
      25'b0000000000000001000000000: n6729 = n6720;
      25'b0000000000000000100000000: n6729 = n6719;
      25'b0000000000000000010000000: n6729 = n6718;
      25'b0000000000000000001000000: n6729 = 1'b0;
      25'b0000000000000000000100000: n6729 = 1'b0;
      25'b0000000000000000000010000: n6729 = 1'b0;
      25'b0000000000000000000001000: n6729 = 1'b0;
      25'b0000000000000000000000100: n6729 = 1'b0;
      25'b0000000000000000000000010: n6729 = 1'b0;
      25'b0000000000000000000000001: n6729 = 1'b0;
      default: n6729 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  assign n6730 = n5909[2:1]; // extract
  /*# t80_mcode.vhd:1693:33 */
  assign n6731 = n5966[2:1]; // extract
  /*# t80_mcode.vhd:1724:33 */
  assign n6732 = n6019[2:1]; // extract
  /*# t80_mcode.vhd:1835:33 */
  assign n6734 = n6283[2:1]; // extract
  /*# t80_mcode.vhd:1856:33 */
  assign n6735 = n6324[2:1]; // extract
  /*# t80_mcode.vhd:1911:33 */
  assign n6736 = n6464[2:1]; // extract
  /*# t80_mcode.vhd:1927:33 */
  assign n6737 = n6536[2:1]; // extract
  /*# t80_mcode.vhd:1958:33 */
  assign n6738 = n6606[2:1]; // extract
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6741 = 2'b00;
      25'b0100000000000000000000000: n6741 = 2'b00;
      25'b0010000000000000000000000: n6741 = n6738;
      25'b0001000000000000000000000: n6741 = n6737;
      25'b0000100000000000000000000: n6741 = n6736;
      25'b0000010000000000000000000: n6741 = 2'b00;
      25'b0000001000000000000000000: n6741 = 2'b00;
      25'b0000000100000000000000000: n6741 = n6735;
      25'b0000000010000000000000000: n6741 = n6734;
      25'b0000000001000000000000000: n6741 = n6235;
      25'b0000000000100000000000000: n6741 = n6150;
      25'b0000000000010000000000000: n6741 = 2'b00;
      25'b0000000000001000000000000: n6741 = 2'b00;
      25'b0000000000000100000000000: n6741 = 2'b00;
      25'b0000000000000010000000000: n6741 = 2'b11;
      25'b0000000000000001000000000: n6741 = n6732;
      25'b0000000000000000100000000: n6741 = n6731;
      25'b0000000000000000010000000: n6741 = n6730;
      25'b0000000000000000001000000: n6741 = 2'b00;
      25'b0000000000000000000100000: n6741 = 2'b00;
      25'b0000000000000000000010000: n6741 = 2'b00;
      25'b0000000000000000000001000: n6741 = 2'b00;
      25'b0000000000000000000000100: n6741 = 2'b00;
      25'b0000000000000000000000010: n6741 = 2'b00;
      25'b0000000000000000000000001: n6741 = 2'b00;
      default: n6741 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  assign n6742 = n5909[3]; // extract
  /*# t80_mcode.vhd:1693:33 */
  assign n6743 = n5966[3]; // extract
  /*# t80_mcode.vhd:1724:33 */
  assign n6744 = n6019[3]; // extract
  /*# t80_mcode.vhd:1927:33 */
  assign n6746 = n6536[3]; // extract
  /*# t80_mcode.vhd:1958:33 */
  assign n6747 = n6606[3]; // extract
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6750 = 1'b0;
      25'b0100000000000000000000000: n6750 = 1'b0;
      25'b0010000000000000000000000: n6750 = n6747;
      25'b0001000000000000000000000: n6750 = n6746;
      25'b0000100000000000000000000: n6750 = n6466;
      25'b0000010000000000000000000: n6750 = 1'b0;
      25'b0000001000000000000000000: n6750 = 1'b0;
      25'b0000000100000000000000000: n6750 = 1'b0;
      25'b0000000010000000000000000: n6750 = 1'b0;
      25'b0000000001000000000000000: n6750 = n6237;
      25'b0000000000100000000000000: n6750 = n6152;
      25'b0000000000010000000000000: n6750 = 1'b0;
      25'b0000000000001000000000000: n6750 = 1'b0;
      25'b0000000000000100000000000: n6750 = 1'b0;
      25'b0000000000000010000000000: n6750 = 1'b0;
      25'b0000000000000001000000000: n6750 = n6744;
      25'b0000000000000000100000000: n6750 = n6743;
      25'b0000000000000000010000000: n6750 = n6742;
      25'b0000000000000000001000000: n6750 = 1'b0;
      25'b0000000000000000000100000: n6750 = 1'b0;
      25'b0000000000000000000010000: n6750 = 1'b0;
      25'b0000000000000000000001000: n6750 = 1'b0;
      25'b0000000000000000000000100: n6750 = 1'b0;
      25'b0000000000000000000000010: n6750 = 1'b0;
      25'b0000000000000000000000001: n6750 = 1'b0;
      default: n6750 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6753 = n2003;
      25'b0100000000000000000000000: n6753 = n2003;
      25'b0010000000000000000000000: n6753 = n6608;
      25'b0001000000000000000000000: n6753 = n6538;
      25'b0000100000000000000000000: n6753 = n2003;
      25'b0000010000000000000000000: n6753 = n2003;
      25'b0000001000000000000000000: n6753 = n2003;
      25'b0000000100000000000000000: n6753 = n6326;
      25'b0000000010000000000000000: n6753 = n6285;
      25'b0000000001000000000000000: n6753 = n6240;
      25'b0000000000100000000000000: n6753 = n6155;
      25'b0000000000010000000000000: n6753 = n2003;
      25'b0000000000001000000000000: n6753 = n2003;
      25'b0000000000000100000000000: n6753 = n2003;
      25'b0000000000000010000000000: n6753 = 4'b0010;
      25'b0000000000000001000000000: n6753 = n6021;
      25'b0000000000000000100000000: n6753 = n5968;
      25'b0000000000000000010000000: n6753 = n2003;
      25'b0000000000000000001000000: n6753 = n2003;
      25'b0000000000000000000100000: n6753 = n2003;
      25'b0000000000000000000010000: n6753 = n2003;
      25'b0000000000000000000001000: n6753 = n2003;
      25'b0000000000000000000000100: n6753 = n2003;
      25'b0000000000000000000000010: n6753 = n2003;
      25'b0000000000000000000000001: n6753 = n2003;
      default: n6753 = 4'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6757 = 1'b0;
      25'b0100000000000000000000000: n6757 = 1'b0;
      25'b0010000000000000000000000: n6757 = n6611;
      25'b0001000000000000000000000: n6757 = n6541;
      25'b0000100000000000000000000: n6757 = 1'b0;
      25'b0000010000000000000000000: n6757 = 1'b0;
      25'b0000001000000000000000000: n6757 = 1'b0;
      25'b0000000100000000000000000: n6757 = n6329;
      25'b0000000010000000000000000: n6757 = n6288;
      25'b0000000001000000000000000: n6757 = n6244;
      25'b0000000000100000000000000: n6757 = n6159;
      25'b0000000000010000000000000: n6757 = 1'b0;
      25'b0000000000001000000000000: n6757 = 1'b0;
      25'b0000000000000100000000000: n6757 = 1'b0;
      25'b0000000000000010000000000: n6757 = 1'b1;
      25'b0000000000000001000000000: n6757 = n6024;
      25'b0000000000000000100000000: n6757 = 1'b0;
      25'b0000000000000000010000000: n6757 = 1'b0;
      25'b0000000000000000001000000: n6757 = 1'b0;
      25'b0000000000000000000100000: n6757 = 1'b0;
      25'b0000000000000000000010000: n6757 = 1'b0;
      25'b0000000000000000000001000: n6757 = 1'b0;
      25'b0000000000000000000000100: n6757 = 1'b0;
      25'b0000000000000000000000010: n6757 = 1'b0;
      25'b0000000000000000000000001: n6757 = 1'b0;
      default: n6757 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6760 = 1'b0;
      25'b0100000000000000000000000: n6760 = 1'b0;
      25'b0010000000000000000000000: n6760 = 1'b0;
      25'b0001000000000000000000000: n6760 = 1'b0;
      25'b0000100000000000000000000: n6760 = 1'b0;
      25'b0000010000000000000000000: n6760 = 1'b0;
      25'b0000001000000000000000000: n6760 = 1'b0;
      25'b0000000100000000000000000: n6760 = 1'b0;
      25'b0000000010000000000000000: n6760 = 1'b0;
      25'b0000000001000000000000000: n6760 = 1'b0;
      25'b0000000000100000000000000: n6760 = 1'b0;
      25'b0000000000010000000000000: n6760 = 1'b0;
      25'b0000000000001000000000000: n6760 = 1'b0;
      25'b0000000000000100000000000: n6760 = 1'b0;
      25'b0000000000000010000000000: n6760 = 1'b0;
      25'b0000000000000001000000000: n6760 = n6027;
      25'b0000000000000000100000000: n6760 = 1'b0;
      25'b0000000000000000010000000: n6760 = 1'b0;
      25'b0000000000000000001000000: n6760 = 1'b0;
      25'b0000000000000000000100000: n6760 = 1'b0;
      25'b0000000000000000000010000: n6760 = 1'b0;
      25'b0000000000000000000001000: n6760 = 1'b0;
      25'b0000000000000000000000100: n6760 = 1'b0;
      25'b0000000000000000000000010: n6760 = 1'b0;
      25'b0000000000000000000000001: n6760 = 1'b0;
      default: n6760 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6763 = 3'b111;
      25'b0100000000000000000000000: n6763 = 3'b111;
      25'b0010000000000000000000000: n6763 = n6615;
      25'b0001000000000000000000000: n6763 = n6545;
      25'b0000100000000000000000000: n6763 = n6469;
      25'b0000010000000000000000000: n6763 = n6417;
      25'b0000001000000000000000000: n6763 = n6360;
      25'b0000000100000000000000000: n6763 = n6333;
      25'b0000000010000000000000000: n6763 = n6292;
      25'b0000000001000000000000000: n6763 = 3'b111;
      25'b0000000000100000000000000: n6763 = 3'b111;
      25'b0000000000010000000000000: n6763 = 3'b111;
      25'b0000000000001000000000000: n6763 = 3'b111;
      25'b0000000000000100000000000: n6763 = 3'b111;
      25'b0000000000000010000000000: n6763 = 3'b111;
      25'b0000000000000001000000000: n6763 = n6030;
      25'b0000000000000000100000000: n6763 = n5972;
      25'b0000000000000000010000000: n6763 = n5913;
      25'b0000000000000000001000000: n6763 = n5855;
      25'b0000000000000000000100000: n6763 = 3'b111;
      25'b0000000000000000000010000: n6763 = 3'b111;
      25'b0000000000000000000001000: n6763 = 3'b111;
      25'b0000000000000000000000100: n6763 = 3'b111;
      25'b0000000000000000000000010: n6763 = 3'b111;
      25'b0000000000000000000000001: n6763 = 3'b111;
      default: n6763 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6766 = 1'b0;
      25'b0100000000000000000000000: n6766 = 1'b0;
      25'b0010000000000000000000000: n6766 = n6618;
      25'b0001000000000000000000000: n6766 = n6548;
      25'b0000100000000000000000000: n6766 = n6472;
      25'b0000010000000000000000000: n6766 = n6420;
      25'b0000001000000000000000000: n6766 = 1'b0;
      25'b0000000100000000000000000: n6766 = 1'b0;
      25'b0000000010000000000000000: n6766 = 1'b0;
      25'b0000000001000000000000000: n6766 = 1'b0;
      25'b0000000000100000000000000: n6766 = 1'b0;
      25'b0000000000010000000000000: n6766 = 1'b0;
      25'b0000000000001000000000000: n6766 = 1'b0;
      25'b0000000000000100000000000: n6766 = 1'b0;
      25'b0000000000000010000000000: n6766 = 1'b0;
      25'b0000000000000001000000000: n6766 = 1'b0;
      25'b0000000000000000100000000: n6766 = 1'b0;
      25'b0000000000000000010000000: n6766 = 1'b0;
      25'b0000000000000000001000000: n6766 = 1'b0;
      25'b0000000000000000000100000: n6766 = 1'b0;
      25'b0000000000000000000010000: n6766 = 1'b0;
      25'b0000000000000000000001000: n6766 = 1'b0;
      25'b0000000000000000000000100: n6766 = 1'b0;
      25'b0000000000000000000000010: n6766 = 1'b0;
      25'b0000000000000000000000001: n6766 = 1'b0;
      default: n6766 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6769 = 1'b0;
      25'b0100000000000000000000000: n6769 = 1'b0;
      25'b0010000000000000000000000: n6769 = 1'b0;
      25'b0001000000000000000000000: n6769 = 1'b0;
      25'b0000100000000000000000000: n6769 = 1'b0;
      25'b0000010000000000000000000: n6769 = 1'b0;
      25'b0000001000000000000000000: n6769 = n6363;
      25'b0000000100000000000000000: n6769 = 1'b0;
      25'b0000000010000000000000000: n6769 = 1'b0;
      25'b0000000001000000000000000: n6769 = 1'b0;
      25'b0000000000100000000000000: n6769 = 1'b0;
      25'b0000000000010000000000000: n6769 = 1'b0;
      25'b0000000000001000000000000: n6769 = 1'b0;
      25'b0000000000000100000000000: n6769 = 1'b0;
      25'b0000000000000010000000000: n6769 = 1'b0;
      25'b0000000000000001000000000: n6769 = 1'b0;
      25'b0000000000000000100000000: n6769 = 1'b0;
      25'b0000000000000000010000000: n6769 = 1'b0;
      25'b0000000000000000001000000: n6769 = 1'b0;
      25'b0000000000000000000100000: n6769 = 1'b0;
      25'b0000000000000000000010000: n6769 = 1'b0;
      25'b0000000000000000000001000: n6769 = 1'b0;
      25'b0000000000000000000000100: n6769 = 1'b0;
      25'b0000000000000000000000010: n6769 = 1'b0;
      25'b0000000000000000000000001: n6769 = 1'b0;
      default: n6769 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6772 = 1'b0;
      25'b0100000000000000000000000: n6772 = 1'b0;
      25'b0010000000000000000000000: n6772 = 1'b0;
      25'b0001000000000000000000000: n6772 = 1'b0;
      25'b0000100000000000000000000: n6772 = 1'b0;
      25'b0000010000000000000000000: n6772 = 1'b0;
      25'b0000001000000000000000000: n6772 = n6366;
      25'b0000000100000000000000000: n6772 = 1'b0;
      25'b0000000010000000000000000: n6772 = 1'b0;
      25'b0000000001000000000000000: n6772 = 1'b0;
      25'b0000000000100000000000000: n6772 = 1'b0;
      25'b0000000000010000000000000: n6772 = 1'b0;
      25'b0000000000001000000000000: n6772 = 1'b0;
      25'b0000000000000100000000000: n6772 = 1'b0;
      25'b0000000000000010000000000: n6772 = 1'b0;
      25'b0000000000000001000000000: n6772 = 1'b0;
      25'b0000000000000000100000000: n6772 = 1'b0;
      25'b0000000000000000010000000: n6772 = n5916;
      25'b0000000000000000001000000: n6772 = n5858;
      25'b0000000000000000000100000: n6772 = 1'b0;
      25'b0000000000000000000010000: n6772 = 1'b0;
      25'b0000000000000000000001000: n6772 = 1'b0;
      25'b0000000000000000000000100: n6772 = 1'b0;
      25'b0000000000000000000000010: n6772 = 1'b0;
      25'b0000000000000000000000001: n6772 = 1'b0;
      default: n6772 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6775 = 1'b0;
      25'b0100000000000000000000000: n6775 = 1'b0;
      25'b0010000000000000000000000: n6775 = 1'b0;
      25'b0001000000000000000000000: n6775 = 1'b0;
      25'b0000100000000000000000000: n6775 = 1'b0;
      25'b0000010000000000000000000: n6775 = 1'b0;
      25'b0000001000000000000000000: n6775 = n6369;
      25'b0000000100000000000000000: n6775 = 1'b0;
      25'b0000000010000000000000000: n6775 = 1'b0;
      25'b0000000001000000000000000: n6775 = 1'b0;
      25'b0000000000100000000000000: n6775 = 1'b0;
      25'b0000000000010000000000000: n6775 = 1'b0;
      25'b0000000000001000000000000: n6775 = 1'b0;
      25'b0000000000000100000000000: n6775 = 1'b0;
      25'b0000000000000010000000000: n6775 = 1'b0;
      25'b0000000000000001000000000: n6775 = 1'b0;
      25'b0000000000000000100000000: n6775 = 1'b0;
      25'b0000000000000000010000000: n6775 = n5919;
      25'b0000000000000000001000000: n6775 = n5861;
      25'b0000000000000000000100000: n6775 = 1'b0;
      25'b0000000000000000000010000: n6775 = 1'b0;
      25'b0000000000000000000001000: n6775 = 1'b0;
      25'b0000000000000000000000100: n6775 = 1'b0;
      25'b0000000000000000000000010: n6775 = 1'b0;
      25'b0000000000000000000000001: n6775 = 1'b0;
      default: n6775 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6782 = 3'b000;
      25'b0100000000000000000000000: n6782 = 3'b000;
      25'b0010000000000000000000000: n6782 = 3'b000;
      25'b0001000000000000000000000: n6782 = 3'b000;
      25'b0000100000000000000000000: n6782 = 3'b000;
      25'b0000010000000000000000000: n6782 = 3'b000;
      25'b0000001000000000000000000: n6782 = 3'b000;
      25'b0000000100000000000000000: n6782 = 3'b000;
      25'b0000000010000000000000000: n6782 = 3'b000;
      25'b0000000001000000000000000: n6782 = 3'b000;
      25'b0000000000100000000000000: n6782 = 3'b000;
      25'b0000000000010000000000000: n6782 = 3'b000;
      25'b0000000000001000000000000: n6782 = 3'b000;
      25'b0000000000000100000000000: n6782 = 3'b000;
      25'b0000000000000010000000000: n6782 = 3'b000;
      25'b0000000000000001000000000: n6782 = 3'b000;
      25'b0000000000000000100000000: n6782 = 3'b000;
      25'b0000000000000000010000000: n6782 = 3'b000;
      25'b0000000000000000001000000: n6782 = 3'b000;
      25'b0000000000000000000100000: n6782 = 3'b111;
      25'b0000000000000000000010000: n6782 = 3'b110;
      25'b0000000000000000000001000: n6782 = 3'b101;
      25'b0000000000000000000000100: n6782 = 3'b100;
      25'b0000000000000000000000010: n6782 = 3'b000;
      25'b0000000000000000000000001: n6782 = 3'b000;
      default: n6782 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6785 = 1'b0;
      25'b0100000000000000000000000: n6785 = 1'b0;
      25'b0010000000000000000000000: n6785 = 1'b0;
      25'b0001000000000000000000000: n6785 = 1'b0;
      25'b0000100000000000000000000: n6785 = 1'b0;
      25'b0000010000000000000000000: n6785 = 1'b0;
      25'b0000001000000000000000000: n6785 = n6372;
      25'b0000000100000000000000000: n6785 = 1'b0;
      25'b0000000010000000000000000: n6785 = 1'b0;
      25'b0000000001000000000000000: n6785 = 1'b0;
      25'b0000000000100000000000000: n6785 = 1'b0;
      25'b0000000000010000000000000: n6785 = 1'b0;
      25'b0000000000001000000000000: n6785 = 1'b0;
      25'b0000000000000100000000000: n6785 = 1'b0;
      25'b0000000000000010000000000: n6785 = 1'b0;
      25'b0000000000000001000000000: n6785 = 1'b0;
      25'b0000000000000000100000000: n6785 = 1'b0;
      25'b0000000000000000010000000: n6785 = 1'b0;
      25'b0000000000000000001000000: n6785 = 1'b0;
      25'b0000000000000000000100000: n6785 = 1'b0;
      25'b0000000000000000000010000: n6785 = 1'b0;
      25'b0000000000000000000001000: n6785 = 1'b0;
      25'b0000000000000000000000100: n6785 = 1'b0;
      25'b0000000000000000000000010: n6785 = 1'b0;
      25'b0000000000000000000000001: n6785 = 1'b0;
      default: n6785 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6788 = 1'b0;
      25'b0100000000000000000000000: n6788 = 1'b0;
      25'b0010000000000000000000000: n6788 = 1'b0;
      25'b0001000000000000000000000: n6788 = 1'b0;
      25'b0000100000000000000000000: n6788 = 1'b0;
      25'b0000010000000000000000000: n6788 = 1'b0;
      25'b0000001000000000000000000: n6788 = 1'b0;
      25'b0000000100000000000000000: n6788 = 1'b0;
      25'b0000000010000000000000000: n6788 = 1'b0;
      25'b0000000001000000000000000: n6788 = 1'b0;
      25'b0000000000100000000000000: n6788 = 1'b0;
      25'b0000000000010000000000000: n6788 = 1'b0;
      25'b0000000000001000000000000: n6788 = 1'b0;
      25'b0000000000000100000000000: n6788 = 1'b0;
      25'b0000000000000010000000000: n6788 = 1'b0;
      25'b0000000000000001000000000: n6788 = 1'b0;
      25'b0000000000000000100000000: n6788 = n5975;
      25'b0000000000000000010000000: n6788 = 1'b0;
      25'b0000000000000000001000000: n6788 = 1'b0;
      25'b0000000000000000000100000: n6788 = 1'b0;
      25'b0000000000000000000010000: n6788 = 1'b0;
      25'b0000000000000000000001000: n6788 = 1'b0;
      25'b0000000000000000000000100: n6788 = 1'b0;
      25'b0000000000000000000000010: n6788 = 1'b0;
      25'b0000000000000000000000001: n6788 = 1'b0;
      default: n6788 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6791 = 1'b0;
      25'b0100000000000000000000000: n6791 = 1'b0;
      25'b0010000000000000000000000: n6791 = 1'b0;
      25'b0001000000000000000000000: n6791 = 1'b0;
      25'b0000100000000000000000000: n6791 = 1'b0;
      25'b0000010000000000000000000: n6791 = 1'b0;
      25'b0000001000000000000000000: n6791 = 1'b0;
      25'b0000000100000000000000000: n6791 = 1'b0;
      25'b0000000010000000000000000: n6791 = 1'b0;
      25'b0000000001000000000000000: n6791 = 1'b0;
      25'b0000000000100000000000000: n6791 = 1'b0;
      25'b0000000000010000000000000: n6791 = 1'b0;
      25'b0000000000001000000000000: n6791 = 1'b0;
      25'b0000000000000100000000000: n6791 = 1'b0;
      25'b0000000000000010000000000: n6791 = 1'b0;
      25'b0000000000000001000000000: n6791 = n6033;
      25'b0000000000000000100000000: n6791 = 1'b0;
      25'b0000000000000000010000000: n6791 = 1'b0;
      25'b0000000000000000001000000: n6791 = 1'b0;
      25'b0000000000000000000100000: n6791 = 1'b0;
      25'b0000000000000000000010000: n6791 = 1'b0;
      25'b0000000000000000000001000: n6791 = 1'b0;
      25'b0000000000000000000000100: n6791 = 1'b0;
      25'b0000000000000000000000010: n6791 = 1'b0;
      25'b0000000000000000000000001: n6791 = 1'b0;
      default: n6791 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6794 = 1'b0;
      25'b0100000000000000000000000: n6794 = 1'b0;
      25'b0010000000000000000000000: n6794 = n6621;
      25'b0001000000000000000000000: n6794 = n6551;
      25'b0000100000000000000000000: n6794 = 1'b0;
      25'b0000010000000000000000000: n6794 = 1'b0;
      25'b0000001000000000000000000: n6794 = 1'b0;
      25'b0000000100000000000000000: n6794 = 1'b0;
      25'b0000000010000000000000000: n6794 = 1'b0;
      25'b0000000001000000000000000: n6794 = 1'b0;
      25'b0000000000100000000000000: n6794 = 1'b0;
      25'b0000000000010000000000000: n6794 = 1'b0;
      25'b0000000000001000000000000: n6794 = 1'b0;
      25'b0000000000000100000000000: n6794 = 1'b0;
      25'b0000000000000010000000000: n6794 = 1'b0;
      25'b0000000000000001000000000: n6794 = 1'b0;
      25'b0000000000000000100000000: n6794 = 1'b0;
      25'b0000000000000000010000000: n6794 = 1'b0;
      25'b0000000000000000001000000: n6794 = 1'b0;
      25'b0000000000000000000100000: n6794 = 1'b0;
      25'b0000000000000000000010000: n6794 = 1'b0;
      25'b0000000000000000000001000: n6794 = 1'b0;
      25'b0000000000000000000000100: n6794 = 1'b0;
      25'b0000000000000000000000010: n6794 = 1'b0;
      25'b0000000000000000000000001: n6794 = 1'b0;
      default: n6794 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6797 = 1'b0;
      25'b0100000000000000000000000: n6797 = 1'b0;
      25'b0010000000000000000000000: n6797 = 1'b0;
      25'b0001000000000000000000000: n6797 = 1'b0;
      25'b0000100000000000000000000: n6797 = 1'b0;
      25'b0000010000000000000000000: n6797 = 1'b0;
      25'b0000001000000000000000000: n6797 = 1'b0;
      25'b0000000100000000000000000: n6797 = 1'b0;
      25'b0000000010000000000000000: n6797 = n6295;
      25'b0000000001000000000000000: n6797 = 1'b0;
      25'b0000000000100000000000000: n6797 = 1'b0;
      25'b0000000000010000000000000: n6797 = 1'b0;
      25'b0000000000001000000000000: n6797 = 1'b0;
      25'b0000000000000100000000000: n6797 = 1'b0;
      25'b0000000000000010000000000: n6797 = 1'b0;
      25'b0000000000000001000000000: n6797 = 1'b0;
      25'b0000000000000000100000000: n6797 = 1'b0;
      25'b0000000000000000010000000: n6797 = 1'b0;
      25'b0000000000000000001000000: n6797 = 1'b0;
      25'b0000000000000000000100000: n6797 = 1'b0;
      25'b0000000000000000000010000: n6797 = 1'b0;
      25'b0000000000000000000001000: n6797 = 1'b0;
      25'b0000000000000000000000100: n6797 = 1'b0;
      25'b0000000000000000000000010: n6797 = 1'b0;
      25'b0000000000000000000000001: n6797 = 1'b0;
      default: n6797 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6800 = 1'b0;
      25'b0100000000000000000000000: n6800 = 1'b0;
      25'b0010000000000000000000000: n6800 = 1'b0;
      25'b0001000000000000000000000: n6800 = 1'b0;
      25'b0000100000000000000000000: n6800 = 1'b0;
      25'b0000010000000000000000000: n6800 = 1'b0;
      25'b0000001000000000000000000: n6800 = 1'b0;
      25'b0000000100000000000000000: n6800 = n6336;
      25'b0000000010000000000000000: n6800 = 1'b0;
      25'b0000000001000000000000000: n6800 = 1'b0;
      25'b0000000000100000000000000: n6800 = 1'b0;
      25'b0000000000010000000000000: n6800 = 1'b0;
      25'b0000000000001000000000000: n6800 = 1'b0;
      25'b0000000000000100000000000: n6800 = 1'b0;
      25'b0000000000000010000000000: n6800 = 1'b0;
      25'b0000000000000001000000000: n6800 = 1'b0;
      25'b0000000000000000100000000: n6800 = 1'b0;
      25'b0000000000000000010000000: n6800 = 1'b0;
      25'b0000000000000000001000000: n6800 = 1'b0;
      25'b0000000000000000000100000: n6800 = 1'b0;
      25'b0000000000000000000010000: n6800 = 1'b0;
      25'b0000000000000000000001000: n6800 = 1'b0;
      25'b0000000000000000000000100: n6800 = 1'b0;
      25'b0000000000000000000000010: n6800 = 1'b0;
      25'b0000000000000000000000001: n6800 = 1'b0;
      default: n6800 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6803 = 1'b0;
      25'b0100000000000000000000000: n6803 = 1'b0;
      25'b0010000000000000000000000: n6803 = 1'b0;
      25'b0001000000000000000000000: n6803 = 1'b0;
      25'b0000100000000000000000000: n6803 = 1'b0;
      25'b0000010000000000000000000: n6803 = n6423;
      25'b0000001000000000000000000: n6803 = 1'b0;
      25'b0000000100000000000000000: n6803 = 1'b0;
      25'b0000000010000000000000000: n6803 = 1'b0;
      25'b0000000001000000000000000: n6803 = 1'b0;
      25'b0000000000100000000000000: n6803 = 1'b0;
      25'b0000000000010000000000000: n6803 = 1'b0;
      25'b0000000000001000000000000: n6803 = 1'b0;
      25'b0000000000000100000000000: n6803 = 1'b0;
      25'b0000000000000010000000000: n6803 = 1'b0;
      25'b0000000000000001000000000: n6803 = 1'b0;
      25'b0000000000000000100000000: n6803 = 1'b0;
      25'b0000000000000000010000000: n6803 = 1'b0;
      25'b0000000000000000001000000: n6803 = 1'b0;
      25'b0000000000000000000100000: n6803 = 1'b0;
      25'b0000000000000000000010000: n6803 = 1'b0;
      25'b0000000000000000000001000: n6803 = 1'b0;
      25'b0000000000000000000000100: n6803 = 1'b0;
      25'b0000000000000000000000010: n6803 = 1'b0;
      25'b0000000000000000000000001: n6803 = 1'b0;
      default: n6803 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6806 = 2'b00;
      25'b0100000000000000000000000: n6806 = 2'b00;
      25'b0010000000000000000000000: n6806 = n6624;
      25'b0001000000000000000000000: n6806 = n6554;
      25'b0000100000000000000000000: n6806 = n6475;
      25'b0000010000000000000000000: n6806 = n6426;
      25'b0000001000000000000000000: n6806 = 2'b00;
      25'b0000000100000000000000000: n6806 = 2'b00;
      25'b0000000010000000000000000: n6806 = 2'b00;
      25'b0000000001000000000000000: n6806 = n6247;
      25'b0000000000100000000000000: n6806 = n6162;
      25'b0000000000010000000000000: n6806 = 2'b00;
      25'b0000000000001000000000000: n6806 = 2'b00;
      25'b0000000000000100000000000: n6806 = 2'b00;
      25'b0000000000000010000000000: n6806 = 2'b00;
      25'b0000000000000001000000000: n6806 = 2'b00;
      25'b0000000000000000100000000: n6806 = 2'b00;
      25'b0000000000000000010000000: n6806 = 2'b00;
      25'b0000000000000000001000000: n6806 = 2'b00;
      25'b0000000000000000000100000: n6806 = 2'b00;
      25'b0000000000000000000010000: n6806 = 2'b00;
      25'b0000000000000000000001000: n6806 = 2'b00;
      25'b0000000000000000000000100: n6806 = 2'b00;
      25'b0000000000000000000000010: n6806 = 2'b00;
      25'b0000000000000000000000001: n6806 = 2'b00;
      default: n6806 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6812 = 2'b11;
      25'b0100000000000000000000000: n6812 = 2'b11;
      25'b0010000000000000000000000: n6812 = 2'b11;
      25'b0001000000000000000000000: n6812 = 2'b11;
      25'b0000100000000000000000000: n6812 = 2'b11;
      25'b0000010000000000000000000: n6812 = 2'b11;
      25'b0000001000000000000000000: n6812 = 2'b11;
      25'b0000000100000000000000000: n6812 = 2'b11;
      25'b0000000010000000000000000: n6812 = 2'b11;
      25'b0000000001000000000000000: n6812 = 2'b11;
      25'b0000000000100000000000000: n6812 = 2'b11;
      25'b0000000000010000000000000: n6812 = 2'b10;
      25'b0000000000001000000000000: n6812 = 2'b01;
      25'b0000000000000100000000000: n6812 = 2'b00;
      25'b0000000000000010000000000: n6812 = 2'b11;
      25'b0000000000000001000000000: n6812 = 2'b11;
      25'b0000000000000000100000000: n6812 = 2'b11;
      25'b0000000000000000010000000: n6812 = 2'b11;
      25'b0000000000000000001000000: n6812 = 2'b11;
      25'b0000000000000000000100000: n6812 = 2'b11;
      25'b0000000000000000000010000: n6812 = 2'b11;
      25'b0000000000000000000001000: n6812 = 2'b11;
      25'b0000000000000000000000100: n6812 = 2'b11;
      25'b0000000000000000000000010: n6812 = 2'b11;
      25'b0000000000000000000000001: n6812 = 2'b11;
      default: n6812 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6815 = 1'b0;
      25'b0100000000000000000000000: n6815 = 1'b0;
      25'b0010000000000000000000000: n6815 = n6627;
      25'b0001000000000000000000000: n6815 = n6557;
      25'b0000100000000000000000000: n6815 = 1'b0;
      25'b0000010000000000000000000: n6815 = 1'b0;
      25'b0000001000000000000000000: n6815 = 1'b0;
      25'b0000000100000000000000000: n6815 = n6339;
      25'b0000000010000000000000000: n6815 = n6298;
      25'b0000000001000000000000000: n6815 = n6251;
      25'b0000000000100000000000000: n6815 = n6166;
      25'b0000000000010000000000000: n6815 = 1'b0;
      25'b0000000000001000000000000: n6815 = 1'b0;
      25'b0000000000000100000000000: n6815 = 1'b0;
      25'b0000000000000010000000000: n6815 = 1'b0;
      25'b0000000000000001000000000: n6815 = n6037;
      25'b0000000000000000100000000: n6815 = n5978;
      25'b0000000000000000010000000: n6815 = 1'b0;
      25'b0000000000000000001000000: n6815 = 1'b0;
      25'b0000000000000000000100000: n6815 = 1'b0;
      25'b0000000000000000000010000: n6815 = 1'b0;
      25'b0000000000000000000001000: n6815 = 1'b0;
      25'b0000000000000000000000100: n6815 = 1'b0;
      25'b0000000000000000000000010: n6815 = 1'b0;
      25'b0000000000000000000000001: n6815 = 1'b0;
      default: n6815 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6658)
      25'b1000000000000000000000000: n6818 = 1'b0;
      25'b0100000000000000000000000: n6818 = 1'b0;
      25'b0010000000000000000000000: n6818 = n6630;
      25'b0001000000000000000000000: n6818 = n6560;
      25'b0000100000000000000000000: n6818 = n6478;
      25'b0000010000000000000000000: n6818 = 1'b0;
      25'b0000001000000000000000000: n6818 = 1'b0;
      25'b0000000100000000000000000: n6818 = n6342;
      25'b0000000010000000000000000: n6818 = n6301;
      25'b0000000001000000000000000: n6818 = 1'b0;
      25'b0000000000100000000000000: n6818 = 1'b0;
      25'b0000000000010000000000000: n6818 = 1'b0;
      25'b0000000000001000000000000: n6818 = 1'b0;
      25'b0000000000000100000000000: n6818 = 1'b0;
      25'b0000000000000010000000000: n6818 = 1'b0;
      25'b0000000000000001000000000: n6818 = 1'b0;
      25'b0000000000000000100000000: n6818 = n5981;
      25'b0000000000000000010000000: n6818 = n5923;
      25'b0000000000000000001000000: n6818 = 1'b0;
      25'b0000000000000000000100000: n6818 = 1'b0;
      25'b0000000000000000000010000: n6818 = 1'b0;
      25'b0000000000000000000001000: n6818 = 1'b0;
      25'b0000000000000000000000100: n6818 = 1'b0;
      25'b0000000000000000000000010: n6818 = 1'b0;
      25'b0000000000000000000000001: n6818 = 1'b0;
      default: n6818 = 1'bX;
    endcase
  /*# t80_mcode.vhd:262:17 */
  assign n6819 = {n5282, n4194};
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6820 = n5260;
      2'b01: n6820 = n3956;
      default: n6820 = n6674;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6822 = n5262;
      2'b01: n6822 = n3961;
      default: n6822 = n6680;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6824 = 2'b00;
      2'b01: n6824 = n3967;
      default: n6824 = 2'b00;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6827 = 1'b0;
      2'b01: n6827 = n3970;
      default: n6827 = n6683;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6830 = 1'b0;
      2'b01: n6830 = n3973;
      default: n6830 = n6686;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  assign n6832 = n6692[1:0]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6834 = 2'b00;
      2'b01: n6834 = n3985;
      default: n6834 = n6832;
    endcase
  /*# t80_mcode.vhd:271:17 */
  assign n6835 = n3997[0]; // extract
  /*# t80_mcode.vhd:1577:25 */
  assign n6836 = n6692[2]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6838 = 1'b0;
      2'b01: n6838 = n6835;
      default: n6838 = n6836;
    endcase
  /*# t80_mcode.vhd:271:17 */
  assign n6839 = n3997[1]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6841 = 1'b0;
      2'b01: n6841 = n6839;
      default: n6841 = n6698;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6845 = n5265;
      2'b01: n6845 = n4006;
      default: n6845 = n6701;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6848 = 1'b0;
      2'b01: n6848 = n4009;
      default: n6848 = n6705;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6850 = n4195;
      2'b01: n6850 = n4013;
      default: n6850 = n6711;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6852 = 1'b0;
      2'b01: n6852 = n4017;
      default: n6852 = n6717;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  assign n6855 = n5267[0]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6856 = n6855;
      2'b01: n6856 = n4042;
      default: n6856 = n6729;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  assign n6857 = n5267[2:1]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6858 = n6857;
      2'b01: n6858 = n4067;
      default: n6858 = n6741;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6860 = 1'b0;
      2'b01: n6860 = n4086;
      default: n6860 = n6750;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6864 = n5269;
      2'b01: n6864 = n4092;
      default: n6864 = n6753;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6865 = n5272;
      2'b01: n6865 = n4100;
      default: n6865 = n6757;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6868 = 1'b0;
      2'b01: n6868 = n4105;
      default: n6868 = n6760;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6871 = 1'b0;
      2'b01: n6871 = n4108;
      default: n6871 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6873 = n5274;
      2'b01: n6873 = n4111;
      default: n6873 = n6763;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6876 = 1'b0;
      2'b01: n6876 = n4114;
      default: n6876 = n6766;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6879 = 1'b0;
      2'b01: n6879 = n4117;
      default: n6879 = n6769;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6882 = 1'b0;
      2'b01: n6882 = n4120;
      default: n6882 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6885 = 1'b0;
      2'b01: n6885 = n4124;
      default: n6885 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6888 = 1'b0;
      2'b01: n6888 = n4127;
      default: n6888 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6891 = 1'b0;
      2'b01: n6891 = n4130;
      default: n6891 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6894 = 1'b0;
      2'b01: n6894 = n4133;
      default: n6894 = n6772;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6897 = 1'b0;
      2'b01: n6897 = n4136;
      default: n6897 = n6775;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6900 = 1'b0;
      2'b01: n6900 = n4140;
      default: n6900 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6903 = 3'b000;
      2'b01: n6903 = 3'b000;
      default: n6903 = n6782;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6906 = 1'b0;
      2'b01: n6906 = n4144;
      default: n6906 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6909 = 1'b0;
      2'b01: n6909 = n4148;
      default: n6909 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6912 = 1'b0;
      2'b01: n6912 = n4152;
      default: n6912 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6915 = 1'b0;
      2'b01: n6915 = n4156;
      default: n6915 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6918 = 1'b0;
      2'b01: n6918 = n4159;
      default: n6918 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6921 = 1'b0;
      2'b01: n6921 = n4163;
      default: n6921 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6924 = 1'b0;
      2'b01: n6924 = n4167;
      default: n6924 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6927 = 1'b0;
      2'b01: n6927 = n4171;
      default: n6927 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6930 = 1'b0;
      2'b01: n6930 = 1'b0;
      default: n6930 = n6785;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6933 = 1'b0;
      2'b01: n6933 = 1'b0;
      default: n6933 = n6788;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6936 = 1'b0;
      2'b01: n6936 = 1'b0;
      default: n6936 = n6791;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6939 = 1'b0;
      2'b01: n6939 = 1'b0;
      default: n6939 = n6794;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6942 = 1'b0;
      2'b01: n6942 = 1'b0;
      default: n6942 = n6797;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6945 = 1'b0;
      2'b01: n6945 = 1'b0;
      default: n6945 = n6800;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6948 = 1'b0;
      2'b01: n6948 = 1'b0;
      default: n6948 = n6803;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6951 = 2'b00;
      2'b01: n6951 = n4174;
      default: n6951 = n6806;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6954 = 1'b0;
      2'b01: n6954 = n4178;
      default: n6954 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6957 = 1'b0;
      2'b01: n6957 = n4182;
      default: n6957 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6960 = 2'b11;
      2'b01: n6960 = 2'b11;
      default: n6960 = n6812;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6963 = 1'b0;
      2'b01: n6963 = n4186;
      default: n6963 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6966 = 1'b0;
      2'b01: n6966 = n4189;
      default: n6966 = n6815;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6968 = n5277;
      2'b01: n6968 = n4192;
      default: n6968 = n6818;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6819)
      2'b10: n6971 = n5280;
      2'b01: n6971 = 1'b0;
      default: n6971 = 1'b0;
    endcase
  /*# t80_mcode.vhd:2047:35 */
  assign n6974 = mcycle == 3'b110;
  /*# t80_mcode.vhd:2055:40 */
  assign n6976 = ir == 8'b00110110;
  /*# t80_mcode.vhd:2055:60 */
  assign n6978 = ir == 8'b11001011;
  /*# t80_mcode.vhd:2055:53 */
  assign n6979 = n6976 | n6978;
  /*# t80_mcode.vhd:2047:25 */
  assign n6981 = n6984 ? 3'b111 : n6873;
  /*# t80_mcode.vhd:2047:25 */
  assign n6983 = n6974 ? 1'b1 : n6827;
  /*# t80_mcode.vhd:2047:25 */
  assign n6984 = n6979 & n6974;
  /*# t80_mcode.vhd:2059:35 */
  assign n6986 = mcycle == 3'b111;
  /*# t80_mcode.vhd:2063:41 */
  assign n6988 = iset != 2'b01;
  /*# t80_mcode.vhd:2059:25 */
  assign n6990 = n7007 ? 3'b010 : n6981;
  /*# t80_mcode.vhd:2068:40 */
  assign n6993 = ir == 8'b00110110;
  /*# t80_mcode.vhd:2068:61 */
  assign n6995 = iset == 2'b01;
  /*# t80_mcode.vhd:2068:53 */
  assign n6996 = n6993 | n6995;
  /*# t80_mcode.vhd:2059:25 */
  assign n6998 = n7003 ? 1'b1 : n6983;
  /*# t80_mcode.vhd:2068:33 */
  assign n7000 = n6996 ? n6966 : 1'b1;
  /*# t80_mcode.vhd:2059:25 */
  assign n7002 = n6986 ? 3'b101 : n6822;
  /*# t80_mcode.vhd:2059:25 */
  assign n7003 = n6996 & n6986;
  /*# t80_mcode.vhd:2059:25 */
  assign n7004 = {1'b0, n1994};
  /*# t80_mcode.vhd:108:17 */
  assign n7005 = {n6860, n6858, n6856};
  /*# t80_mcode.vhd:2059:25 */
  assign n7006 = n6986 ? n7004 : n7005;
  /*# t80_mcode.vhd:2059:25 */
  assign n7007 = n6988 & n6986;
  /*# t80_mcode.vhd:2059:25 */
  assign n7008 = n6986 ? n7000 : n6966;
  /*# t80_mcode.vhd:104:17 */
  assign n7012 = {n6841, n6838, n6834};
  /*# t80_mcode.vhd:107:17 */
  assign n7013 = {n6852, n6850};
endmodule

module t80_Brtl_0_0_1_0_1_2_3_4_5_6_7
  (input  reset_n,
   input  clk_n,
   input  cen,
   input  wait_n,
   input  int_n,
   input  nmi_n,
   input  busrq_n,
   output m1_n,
   output iorq,
   output noread,
   output write,
   output rfsh_n,
   output halt_n,
   output busak_n,
   output [15:0] a,
   input  [7:0] dinst,
   input  [7:0] di,
   output [7:0] \do ,
   output [2:0] mc,
   output [2:0] ts,
   output intcycle_n,
   input  r800_mode,
   output inte,
   output stop,
   input  out0,
   output [211:0] \reg ,
   input  dirset,
   input  [211:0] dir);
  wire [7:0] acc;
  wire [7:0] f;
  wire [7:0] ap;
  wire [7:0] fp;
  wire [7:0] i;
  wire [7:0] r;
  wire [15:0] sp;
  wire [15:0] pc;
  wire [7:0] regdih;
  wire [7:0] regdil;
  wire [15:0] regbusa;
  wire [15:0] regbusb;
  wire [15:0] regbusc;
  wire [2:0] regaddra_r;
  wire [2:0] regaddra;
  wire [2:0] regaddrb_r;
  wire [2:0] regaddrb;
  wire [2:0] regaddrc;
  wire regweh;
  wire regwel;
  wire alternate;
  wire [15:0] wz;
  wire [7:0] ir;
  wire [1:0] iset;
  wire [15:0] regbusa_r;
  wire [31:0] mulu_prod32;
  wire [31:0] mulu_tmp;
  wire [15:0] mulu_fakt1;
  wire [15:0] id16;
  wire [7:0] save_mux;
  wire [2:0] tstate;
  wire [2:0] mcycle;
  wire inte_ff1;
  wire inte_ff2;
  wire halt_ff;
  wire busreq_s;
  wire busack;
  wire clken;
  wire nmi_s;
  wire [1:0] istatus;
  wire [7:0] di_reg;
  wire t_res;
  wire [1:0] xy_state;
  wire [2:0] pre_xy_f_m;
  wire nextis_xy_fetch;
  wire xy_ind;
  wire no_btr;
  wire btr_r;
  wire auto_wait;
  wire auto_wait_t1;
  wire auto_wait_t2;
  wire incdecz;
  wire [7:0] busb;
  wire [7:0] busa;
  wire [7:0] alu_q;
  wire [7:0] f_out;
  wire [4:0] read_to_reg_r;
  wire arith16_r;
  wire z16_r;
  wire [3:0] alu_op_r;
  wire save_alu_r;
  wire preservec_r;
  wire [2:0] mcycles;
  wire [2:0] mcycles_d;
  wire [2:0] tstates;
  wire intcycle;
  wire nmicycle;
  wire inc_pc;
  wire inc_wz;
  wire [3:0] incdec_16;
  wire [1:0] prefix;
  wire read_to_acc;
  wire read_to_reg;
  wire [3:0] set_busb_to;
  wire [3:0] set_busa_to;
  wire [3:0] alu_op;
  wire save_alu;
  wire preservec;
  wire arith16;
  wire [2:0] set_addr_to;
  wire jump;
  wire jumpe;
  wire jumpxy;
  wire call;
  wire rstp;
  wire ldz;
  wire ldw;
  wire ldsphl;
  wire iorq_i;
  wire [2:0] special_ld;
  wire exchangedh;
  wire exchangerp;
  wire exchangeaf;
  wire exchangers;
  wire i_djnz;
  wire i_cpl;
  wire i_ccf;
  wire i_scf;
  wire i_retn;
  wire i_bt;
  wire i_bc;
  wire i_btr;
  wire i_rld;
  wire i_rrd;
  wire i_rxdd;
  wire i_inrc;
  wire i_mulub;
  wire i_mulu;
  wire [1:0] setwz;
  wire setdi;
  wire setei;
  wire [1:0] imode;
  wire halt;
  wire xybit_undoc;
  wire [127:0] dor;
  wire [1:0] n189;
  wire [3:0] n190;
  wire [131:0] n191;
  wire [147:0] n192;
  wire [163:0] n193;
  wire [171:0] n194;
  wire [179:0] n195;
  wire [187:0] n196;
  wire [195:0] n197;
  wire [203:0] n198;
  wire [211:0] n199;
  wire n200;
  wire [211:0] n201;
  wire [1:0] n202;
  wire [3:0] n203;
  wire [15:0] n204;
  wire [19:0] n205;
  wire [47:0] n206;
  wire [67:0] n207;
  wire [15:0] n208;
  wire [83:0] n209;
  wire [47:0] n210;
  wire [131:0] n211;
  wire [147:0] n212;
  wire [163:0] n213;
  wire [171:0] n214;
  wire [179:0] n215;
  wire [187:0] n216;
  wire [195:0] n217;
  wire [203:0] n218;
  wire [211:0] n219;
  wire [5:0] n270;
  wire n273;
  wire n274;
  wire n276;
  wire n277;
  wire n281;
  wire n282;
  wire n283;
  wire n285;
  wire n287;
  wire n289;
  wire n290;
  wire n291;
  wire n293;
  wire n295;
  wire n296;
  wire n297;
  wire n298;
  wire n299;
  wire [7:0] n301;
  wire n302;
  wire [7:0] n303;
  wire n308;
  wire [7:0] n310;
  wire [7:0] n311;
  wire [7:0] n312;
  wire [7:0] n313;
  wire [7:0] n314;
  wire [7:0] n315;
  wire [15:0] n316;
  wire [15:0] n317;
  wire [15:0] n318;
  wire [1:0] n319;
  wire n321;
  wire [1:0] n322;
  wire n324;
  wire n325;
  wire n326;
  wire n327;
  wire n328;
  wire n329;
  wire n331;
  wire n332;
  wire n335;
  wire n337;
  wire n338;
  wire n339;
  wire n340;
  wire [30:0] n341;
  wire n343;
  wire n344;
  wire [6:0] n345;
  wire [6:0] n347;
  wire n348;
  wire n349;
  wire n350;
  wire n351;
  wire n352;
  wire n353;
  wire n354;
  wire n355;
  wire n356;
  wire n357;
  wire [15:0] n359;
  wire [15:0] n360;
  wire n362;
  wire n363;
  wire n365;
  wire n366;
  wire n367;
  wire n368;
  wire [7:0] n370;
  wire [7:0] n372;
  wire n374;
  wire n376;
  wire n377;
  wire [1:0] n380;
  wire n382;
  wire [1:0] n384;
  wire n386;
  wire [1:0] n388;
  wire [1:0] n389;
  wire n390;
  wire [1:0] n392;
  wire [1:0] n395;
  wire n397;
  wire [15:0] n398;
  wire [15:0] n399;
  wire [6:0] n400;
  wire [6:0] n401;
  wire n402;
  wire [7:0] n403;
  wire [1:0] n404;
  wire [1:0] n405;
  wire n406;
  wire n408;
  wire n410;
  wire [1:0] n412;
  wire n413;
  wire n415;
  wire n416;
  wire n417;
  wire n418;
  wire n419;
  wire [7:0] n420;
  wire [7:0] n421;
  wire n422;
  wire n423;
  wire n424;
  wire n426;
  wire n427;
  wire n429;
  wire n430;
  wire [7:0] n431;
  wire [7:0] n432;
  wire n434;
  wire [15:0] n435;
  wire [15:0] n436;
  wire n438;
  wire [15:0] n439;
  wire [15:0] n442;
  wire n444;
  wire n446;
  wire n448;
  wire [15:0] n451;
  wire [15:0] n452;
  wire n454;
  wire [7:0] n455;
  wire [7:0] n458;
  wire [15:0] n459;
  wire [15:0] n460;
  wire n462;
  wire n464;
  wire [7:0] n465;
  wire [7:0] n468;
  wire [15:0] n469;
  wire [15:0] n470;
  wire n472;
  wire [15:0] n474;
  wire [7:0] n475;
  wire n477;
  wire [7:0] n478;
  wire [7:0] n481;
  wire [15:0] n482;
  wire [15:0] n483;
  wire [15:0] n484;
  wire [15:0] n485;
  wire [15:0] n486;
  wire n488;
  wire [5:0] n489;
  wire [7:0] n490;
  wire [7:0] n491;
  wire [7:0] n492;
  wire [7:0] n493;
  wire [7:0] n494;
  wire [7:0] n495;
  reg [7:0] n496;
  wire [7:0] n497;
  wire [7:0] n498;
  wire [7:0] n499;
  wire [7:0] n500;
  wire [7:0] n501;
  wire [7:0] n502;
  reg [7:0] n503;
  reg [15:0] n504;
  wire [15:0] n505;
  wire [15:0] n506;
  wire [15:0] n507;
  wire [15:0] n508;
  wire [15:0] n509;
  wire [15:0] n510;
  wire [15:0] n512;
  wire [15:0] n514;
  wire [15:0] n515;
  wire [15:0] n516;
  wire [15:0] n517;
  wire [15:0] n518;
  wire [15:0] n519;
  wire [15:0] n520;
  wire [15:0] n521;
  wire [15:0] n522;
  wire [15:0] n523;
  wire [15:0] n524;
  wire [15:0] n525;
  wire [7:0] n526;
  wire [7:0] n527;
  wire [7:0] n528;
  wire [7:0] n529;
  wire [7:0] n530;
  wire n532;
  wire [15:0] n533;
  wire [15:0] n534;
  wire [7:0] n535;
  wire n536;
  wire n537;
  wire n539;
  wire n540;
  wire [7:0] n542;
  wire [2:0] n543;
  wire n544;
  wire n545;
  wire [2:0] n546;
  wire [2:0] n547;
  wire n548;
  wire n549;
  wire n550;
  wire n551;
  wire n552;
  wire n553;
  wire n554;
  wire n555;
  wire n556;
  wire [1:0] n558;
  wire [2:0] n559;
  wire n560;
  wire [1:0] n561;
  wire [1:0] n562;
  wire [2:0] n563;
  wire n565;
  wire n566;
  wire n567;
  wire n569;
  wire n570;
  wire n571;
  wire [1:0] n573;
  wire [2:0] n574;
  wire [1:0] n575;
  wire [2:0] n576;
  wire [15:0] n577;
  wire n578;
  wire [1:0] n579;
  wire [1:0] n580;
  wire [2:0] n581;
  wire [2:0] n582;
  wire [15:0] n583;
  wire [15:0] n584;
  wire n585;
  wire [3:0] n587;
  wire n589;
  wire [30:0] n590;
  wire n592;
  wire n593;
  wire n594;
  wire n595;
  wire [30:0] n596;
  wire n598;
  wire n599;
  wire n600;
  wire n601;
  wire n602;
  wire n603;
  wire [8:0] n605;
  wire [7:0] n606;
  wire [8:0] n608;
  wire [8:0] n609;
  wire n610;
  wire n611;
  wire n612;
  wire [8:0] n614;
  wire [8:0] n616;
  wire [8:0] n617;
  wire n618;
  wire n619;
  wire n620;
  wire n621;
  wire n622;
  wire n623;
  wire n624;
  wire n625;
  wire n626;
  wire n627;
  wire n628;
  wire n629;
  wire n630;
  wire n631;
  wire n632;
  wire n633;
  wire [2:0] n634;
  wire n635;
  wire [2:0] n636;
  wire [2:0] n637;
  wire n638;
  wire n639;
  wire n640;
  wire n641;
  wire [30:0] n643;
  wire n645;
  wire n646;
  wire n648;
  wire n650;
  wire n651;
  wire [7:0] n652;
  wire [15:0] n653;
  wire [15:0] n654;
  wire [15:0] n655;
  wire [15:0] n656;
  wire [15:0] n658;
  wire [15:0] n659;
  wire [15:0] n660;
  wire [15:0] n661;
  wire [15:0] n663;
  wire [15:0] n664;
  wire [2:0] n665;
  localparam [15:0] n666 = 16'b0000000000000000;
  wire [9:0] n667;
  wire [2:0] n668;
  wire [15:0] n669;
  wire [15:0] n670;
  wire [15:0] n671;
  wire [15:0] n672;
  wire n673;
  wire [30:0] n674;
  wire n676;
  wire n678;
  wire n679;
  wire [15:0] n680;
  wire [15:0] n681;
  wire [15:0] n682;
  wire n684;
  wire [30:0] n685;
  wire n687;
  wire n688;
  wire n689;
  wire n690;
  wire n691;
  wire [15:0] n694;
  wire [15:0] n695;
  wire n696;
  wire [30:0] n697;
  wire n699;
  wire n700;
  wire [30:0] n701;
  wire n703;
  wire n705;
  wire n706;
  wire n707;
  wire [2:0] n708;
  wire n710;
  wire n711;
  wire [15:0] n713;
  wire [15:0] n715;
  wire [15:0] n716;
  wire [15:0] n717;
  wire n718;
  wire [15:0] n719;
  wire [7:0] n720;
  wire [1:0] n721;
  wire [7:0] n722;
  wire [7:0] n723;
  wire [7:0] n724;
  wire [7:0] n725;
  wire n726;
  wire n727;
  wire [15:0] n728;
  wire [7:0] n729;
  wire [7:0] n730;
  wire [7:0] n731;
  wire [7:0] n732;
  wire n734;
  wire [15:0] n735;
  wire [15:0] n736;
  wire n737;
  wire [15:0] n738;
  wire [7:0] n739;
  wire [1:0] n740;
  wire n741;
  wire n742;
  wire n743;
  wire [3:0] n745;
  wire n748;
  wire [30:0] n751;
  wire n753;
  wire [7:0] n754;
  wire [7:0] n755;
  wire [7:0] n756;
  wire [7:0] n757;
  wire n758;
  wire [1:0] n759;
  wire n760;
  wire n762;
  wire n765;
  wire n766;
  wire n768;
  wire n771;
  wire n772;
  wire n774;
  wire n777;
  wire n778;
  wire n780;
  wire n783;
  wire n785;
  wire [2:0] n786;
  reg [7:0] n787;
  wire n788;
  reg n789;
  wire n790;
  reg n791;
  wire n792;
  reg n793;
  wire n794;
  reg n795;
  wire n796;
  reg n797;
  wire n798;
  reg n799;
  wire n800;
  reg n801;
  reg [7:0] n802;
  wire n803;
  wire [7:0] n804;
  reg [7:0] n805;
  wire [7:0] n806;
  wire [6:0] n807;
  wire [6:0] n808;
  wire [6:0] n809;
  wire [7:0] n810;
  wire n811;
  wire [7:0] n812;
  wire [7:0] n813;
  wire n814;
  wire n816;
  wire n817;
  wire n818;
  wire n819;
  wire [7:0] n820;
  wire [7:0] n821;
  wire [15:0] n822;
  wire [15:0] n823;
  wire n824;
  wire n825;
  wire n827;
  wire n828;
  wire [6:0] n829;
  wire n830;
  wire n831;
  wire n832;
  wire [7:0] n833;
  wire [7:0] n834;
  wire [7:0] n835;
  wire n836;
  wire n839;
  wire n840;
  wire n842;
  wire n845;
  wire n846;
  wire n847;
  wire n848;
  wire n849;
  wire n850;
  wire n851;
  wire n852;
  wire n853;
  wire n854;
  wire n855;
  wire n856;
  wire n857;
  wire n858;
  wire n859;
  wire n860;
  wire n861;
  wire n862;
  wire [6:0] n863;
  wire [6:0] n864;
  wire [6:0] n865;
  wire n866;
  wire [30:0] n867;
  wire n869;
  wire n870;
  wire n871;
  wire n872;
  wire n873;
  wire [7:0] n874;
  wire [3:0] n875;
  wire [3:0] n876;
  wire [7:0] n877;
  wire [7:0] n878;
  wire [3:0] n879;
  wire [3:0] n880;
  wire [7:0] n881;
  wire [7:0] n882;
  wire [7:0] n883;
  wire n884;
  wire [4:0] n887;
  wire [4:0] n888;
  wire [4:0] n889;
  wire [4:0] n891;
  wire [30:0] n893;
  wire n895;
  wire n896;
  wire n897;
  wire n898;
  wire [2:0] n901;
  wire n902;
  wire n903;
  wire [2:0] n904;
  wire [2:0] n905;
  wire [1:0] n907;
  wire n908;
  wire [30:0] n909;
  wire n911;
  wire n912;
  wire n913;
  wire [7:0] n915;
  wire [7:0] n916;
  wire n917;
  wire n918;
  wire n919;
  wire n920;
  wire n921;
  wire n922;
  wire n924;
  wire n926;
  wire n927;
  wire [30:0] n928;
  wire n930;
  wire n931;
  wire n932;
  wire n933;
  wire n934;
  wire n936;
  wire n937;
  wire n938;
  wire n940;
  wire n942;
  wire n944;
  wire n946;
  wire n948;
  wire [4:0] n949;
  reg [7:0] n950;
  reg [7:0] n951;
  wire [7:0] n952;
  reg [7:0] n953;
  wire [7:0] n954;
  reg [7:0] n955;
  wire [7:0] n956;
  reg [7:0] n957;
  wire [7:0] n958;
  wire [7:0] n959;
  wire [7:0] n960;
  wire [7:0] n961;
  wire [7:0] n962;
  wire [15:0] n963;
  wire [15:0] n964;
  wire [15:0] n965;
  wire [7:0] n966;
  wire [7:0] n967;
  wire [7:0] n968;
  wire [7:0] n969;
  wire [7:0] n970;
  wire n971;
  wire [7:0] n972;
  wire [15:0] n973;
  wire [15:0] n974;
  wire n975;
  wire [15:0] n976;
  wire [7:0] n977;
  wire [1:0] n978;
  wire n979;
  wire n980;
  wire n981;
  wire n982;
  wire [4:0] n983;
  wire n984;
  wire n985;
  wire [3:0] n986;
  wire n987;
  wire n988;
  wire [2:0] n989;
  wire n990;
  wire [15:0] n993;
  wire [7:0] n994;
  wire [7:0] n995;
  wire [7:0] n996;
  wire [7:0] n997;
  wire [7:0] n998;
  wire [7:0] n999;
  wire [7:0] n1000;
  wire [15:0] n1001;
  wire [15:0] n1002;
  wire n1003;
  wire [15:0] n1004;
  wire [7:0] n1005;
  wire [1:0] n1006;
  wire [1:0] n1007;
  wire [1:0] n1008;
  wire n1009;
  wire n1010;
  wire [4:0] n1011;
  wire n1012;
  wire n1013;
  wire [3:0] n1014;
  wire n1015;
  wire n1016;
  wire [2:0] n1017;
  wire n1018;
  wire [3:0] n1106;
  wire [19:0] n1107;
  wire [19:0] n1108;
  wire [19:0] n1109;
  wire [15:0] n1110;
  wire [19:0] n1112;
  wire [19:0] n1113;
  wire [11:0] n1114;
  wire n1119;
  wire [7:0] n1120;
  wire [7:0] n1121;
  wire [7:0] n1122;
  wire [31:0] n1124;
  wire [31:0] n1125;
  wire [31:0] n1126;
  wire [15:0] n1127;
  wire [15:0] n1128;
  wire [31:0] n1129;
  wire n1132;
  wire [1:0] n1139;
  wire [2:0] n1140;
  wire n1141;
  wire n1143;
  wire n1144;
  wire [1:0] n1145;
  wire n1147;
  wire n1148;
  wire n1149;
  wire [2:0] n1151;
  wire [2:0] n1152;
  wire [1:0] n1153;
  wire [2:0] n1154;
  wire n1155;
  wire n1157;
  wire n1158;
  wire [1:0] n1159;
  wire n1161;
  wire n1162;
  wire n1163;
  wire [2:0] n1165;
  wire [2:0] n1166;
  wire [1:0] n1167;
  wire [2:0] n1168;
  wire n1169;
  wire [2:0] n1171;
  wire [2:0] n1172;
  wire n1173;
  wire n1175;
  wire n1176;
  wire n1178;
  wire n1179;
  wire n1180;
  wire [2:0] n1182;
  wire [2:0] n1183;
  wire n1184;
  wire n1186;
  wire n1187;
  wire n1188;
  wire [30:0] n1189;
  wire n1191;
  wire [30:0] n1192;
  wire n1194;
  wire n1196;
  wire n1197;
  wire n1198;
  wire [2:0] n1199;
  wire n1201;
  wire n1202;
  wire [31:0] n1203;
  wire n1205;
  wire n1208;
  wire n1209;
  wire n1221;
  wire [2:0] n1223;
  wire [30:0] n1224;
  wire n1226;
  wire [30:0] n1227;
  wire n1229;
  wire n1231;
  wire n1232;
  wire n1233;
  wire n1234;
  wire n1235;
  wire n1237;
  wire n1238;
  wire [1:0] n1239;
  wire n1241;
  wire n1242;
  wire [2:0] n1243;
  wire [1:0] n1244;
  wire [2:0] n1245;
  wire [30:0] n1246;
  wire n1248;
  wire [30:0] n1249;
  wire n1251;
  wire n1253;
  wire n1254;
  wire n1255;
  wire n1256;
  wire n1257;
  wire [2:0] n1258;
  wire [2:0] n1260;
  wire [30:0] n1261;
  wire n1263;
  wire n1264;
  wire [2:0] n1265;
  wire [2:0] n1267;
  wire n1268;
  wire [30:0] n1269;
  wire n1271;
  wire n1272;
  wire [2:0] n1273;
  wire [2:0] n1275;
  wire [30:0] n1276;
  wire n1278;
  wire n1279;
  wire [2:0] n1280;
  wire [15:0] n1282;
  wire n1283;
  wire [15:0] n1284;
  wire [15:0] n1286;
  wire [30:0] n1289;
  wire n1291;
  wire n1292;
  wire n1293;
  wire n1294;
  wire n1295;
  wire n1297;
  wire n1298;
  wire n1299;
  wire n1300;
  wire n1301;
  wire n1302;
  wire n1304;
  wire n1306;
  wire n1307;
  wire n1309;
  wire n1310;
  wire n1312;
  wire n1313;
  wire n1315;
  wire n1316;
  wire n1318;
  wire n1319;
  reg n1321;
  reg n1323;
  wire n1325;
  wire n1328;
  wire [30:0] n1330;
  wire n1332;
  wire n1333;
  wire n1334;
  wire n1336;
  wire n1338;
  wire [30:0] n1339;
  wire n1341;
  wire [30:0] n1342;
  wire n1344;
  wire n1345;
  wire n1346;
  wire n1348;
  wire n1350;
  wire n1351;
  wire [30:0] n1352;
  wire n1354;
  wire n1355;
  wire n1357;
  wire n1358;
  wire [30:0] n1359;
  wire n1361;
  wire n1363;
  wire n1364;
  wire n1365;
  wire n1366;
  wire [1:0] n1367;
  wire n1369;
  wire n1371;
  wire n1372;
  wire n1374;
  wire n1375;
  reg n1377;
  reg n1379;
  wire n1380;
  wire n1381;
  wire [7:0] n1385;
  wire [7:0] n1386;
  wire [7:0] n1387;
  wire [7:0] n1388;
  wire [7:0] n1389;
  wire [7:0] n1390;
  wire [7:0] n1391;
  wire [7:0] n1392;
  wire [30:0] n1393;
  wire n1395;
  wire n1396;
  wire [7:0] n1397;
  wire [7:0] n1398;
  wire [7:0] n1399;
  wire [7:0] n1400;
  wire [30:0] n1401;
  wire n1403;
  wire n1404;
  wire [7:0] n1405;
  wire [7:0] n1406;
  wire [7:0] n1407;
  wire [7:0] n1408;
  wire n1409;
  wire [30:0] n1410;
  wire n1412;
  wire n1414;
  wire n1415;
  wire [30:0] n1416;
  wire n1418;
  wire n1420;
  wire n1421;
  wire n1422;
  wire n1423;
  wire [7:0] n1424;
  wire [7:0] n1425;
  wire [7:0] n1426;
  wire [7:0] n1427;
  wire [7:0] \regs.doah ;
  wire [7:0] \regs.doal ;
  wire [7:0] \regs.dobh ;
  wire [7:0] \regs.dobl ;
  wire [7:0] \regs.doch ;
  wire [7:0] \regs.docl ;
  wire [127:0] n1436;
  wire n1441;
  wire n1442;
  wire [7:0] n1443;
  wire [7:0] n1444;
  wire [7:0] n1445;
  wire n1447;
  wire n1449;
  wire n1450;
  wire n1452;
  wire n1453;
  wire n1455;
  wire n1456;
  wire n1458;
  wire n1459;
  wire n1461;
  wire n1462;
  wire n1464;
  wire [7:0] n1465;
  wire n1467;
  wire [7:0] n1468;
  wire n1470;
  wire n1472;
  wire n1474;
  wire [7:0] n1475;
  wire n1477;
  wire [7:0] n1478;
  wire n1480;
  wire n1482;
  wire n1483;
  wire [7:0] n1486;
  wire n1488;
  wire [9:0] n1489;
  reg [7:0] n1492;
  wire n1494;
  wire n1495;
  wire [7:0] n1496;
  wire [7:0] n1497;
  wire [7:0] n1498;
  wire n1500;
  wire n1502;
  wire n1503;
  wire n1505;
  wire n1506;
  wire n1508;
  wire n1509;
  wire n1511;
  wire n1512;
  wire n1514;
  wire n1515;
  wire n1517;
  wire [7:0] n1518;
  wire n1520;
  wire [7:0] n1521;
  wire n1523;
  wire n1525;
  wire [5:0] n1526;
  reg [7:0] n1529;
  wire [7:0] n1530;
  wire [7:0] n1531;
  wire n1539;
  wire n1541;
  wire n1542;
  wire n1544;
  wire [30:0] n1545;
  wire n1547;
  wire n1548;
  wire [30:0] n1549;
  wire n1551;
  wire n1552;
  wire n1553;
  wire n1556;
  wire n1562;
  wire n1563;
  wire n1564;
  reg n1565_oldnmi_n;
  wire n1568;
  wire n1570;
  wire n1571;
  wire n1572;
  wire n1573;
  wire n1575;
  wire n1576;
  wire n1577;
  wire n1579;
  wire n1581;
  wire n1582;
  wire n1583;
  wire n1584;
  wire n1585;
  wire n1586;
  wire n1587;
  wire n1588;
  wire n1589;
  wire n1590;
  wire n1591;
  wire n1592;
  wire n1593;
  wire n1594;
  wire n1595;
  wire n1596;
  wire n1597;
  wire n1598;
  wire n1599;
  wire n1600;
  wire n1601;
  wire n1602;
  wire [30:0] n1603;
  wire n1605;
  wire n1607;
  wire n1609;
  wire n1610;
  wire n1611;
  wire n1612;
  wire [30:0] n1613;
  wire n1615;
  wire n1617;
  wire n1619;
  wire n1620;
  wire n1621;
  wire n1622;
  wire n1624;
  wire n1626;
  wire [30:0] n1627;
  wire n1629;
  wire n1630;
  wire n1631;
  wire n1633;
  wire n1634;
  wire [30:0] n1635;
  wire n1637;
  wire n1638;
  wire n1639;
  wire n1641;
  wire n1643;
  wire n1645;
  wire [2:0] n1647;
  wire n1649;
  wire n1653;
  wire [2:0] n1655;
  wire n1656;
  wire n1657;
  wire n1659;
  wire n1660;
  wire n1661;
  wire n1662;
  wire n1664;
  wire n1665;
  wire n1666;
  wire n1667;
  wire n1669;
  wire n1670;
  wire n1671;
  wire n1672;
  wire n1674;
  wire n1676;
  wire n1679;
  wire n1681;
  wire n1682;
  wire n1684;
  wire n1686;
  wire n1690;
  wire [2:0] n1693;
  wire n1695;
  wire [2:0] n1697;
  wire n1698;
  wire n1699;
  wire n1700;
  wire n1701;
  wire n1702;
  wire n1703;
  wire [2:0] n1704;
  wire n1705;
  wire n1706;
  wire n1707;
  wire n1708;
  wire n1709;
  wire n1710;
  wire [2:0] n1712;
  wire n1713;
  wire n1714;
  wire n1715;
  wire [2:0] n1716;
  wire n1717;
  wire n1718;
  wire n1719;
  wire [2:0] n1721;
  wire [2:0] n1722;
  wire n1723;
  wire n1724;
  wire n1727;
  wire n1728;
  wire [2:0] n1729;
  wire n1730;
  wire n1731;
  wire n1732;
  wire n1733;
  wire n1735;
  wire n1736;
  wire n1737;
  wire n1738;
  wire n1739;
  wire [2:0] n1741;
  wire [2:0] n1742;
  wire n1743;
  wire [2:0] n1744;
  wire [2:0] n1745;
  wire n1746;
  wire n1747;
  wire n1748;
  wire n1750;
  wire n1751;
  wire [2:0] n1752;
  wire n1753;
  wire n1754;
  wire n1755;
  wire [2:0] n1756;
  wire [2:0] n1757;
  wire n1758;
  wire n1759;
  wire n1760;
  wire n1762;
  wire n1764;
  wire [2:0] n1765;
  wire n1766;
  wire n1767;
  wire n1768;
  wire [2:0] n1769;
  wire [2:0] n1770;
  wire n1771;
  wire n1772;
  wire n1773;
  wire n1774;
  wire n1775;
  wire [2:0] n1776;
  wire n1777;
  wire n1778;
  wire [30:0] n1779;
  wire n1781;
  wire n1783;
  wire n1784;
  wire [2:0] n1785;
  wire [2:0] n1786;
  wire n1787;
  wire n1788;
  wire n1789;
  wire n1790;
  wire n1791;
  wire n1792;
  wire [2:0] n1793;
  wire n1794;
  wire n1795;
  wire n1796;
  wire n1797;
  wire n1798;
  wire n1799;
  wire [2:0] n1800;
  wire [2:0] n1801;
  wire n1802;
  wire n1803;
  wire n1804;
  wire n1805;
  wire n1806;
  wire n1807;
  wire [2:0] n1808;
  wire n1809;
  wire n1810;
  wire n1811;
  wire n1812;
  wire n1813;
  wire n1814;
  wire n1865;
  wire n1866;
  wire n1867;
  wire [15:0] n1869;
  wire [15:0] n1870;
  wire [15:0] n1871;
  wire [31:0] n1872;
  reg n1873;
  wire n1874;
  reg n1875;
  reg [15:0] n1876;
  reg [7:0] n1877;
  reg [7:0] n1878;
  reg [7:0] n1879;
  reg [7:0] n1880;
  reg [7:0] n1881;
  reg [7:0] n1882;
  reg [7:0] n1883;
  reg [15:0] n1884;
  reg [15:0] n1885;
  wire [2:0] n1886;
  reg [2:0] n1887;
  wire [2:0] n1888;
  reg [2:0] n1889;
  wire [2:0] n1890;
  reg [2:0] n1891;
  reg n1892;
  reg [15:0] n1893;
  reg [7:0] n1894;
  reg [1:0] n1895;
  wire [15:0] n1896;
  reg [15:0] n1897;
  wire [31:0] n1898;
  reg [31:0] n1899;
  wire [15:0] n1900;
  reg [15:0] n1901;
  reg [2:0] n1902;
  reg [2:0] n1903;
  reg n1904;
  reg n1905;
  reg n1906;
  reg n1907;
  reg n1908;
  reg n1909;
  reg [1:0] n1910;
  reg [1:0] n1911;
  reg [2:0] n1912;
  reg n1913;
  reg n1914;
  reg n1915;
  reg n1916;
  reg n1917;
  wire n1918;
  reg n1919;
  wire [7:0] n1920;
  reg [7:0] n1921;
  wire [7:0] n1922;
  reg [7:0] n1923;
  reg [4:0] n1924;
  reg n1925;
  reg n1926;
  reg [3:0] n1927;
  reg n1928;
  reg n1929;
  reg [2:0] n1930;
  reg n1931;
  reg n1932;
  reg n1933;
  wire n1934;
  wire n1935;
  reg n1936;
  assign m1_n = n1873; //(module output)
  assign iorq = iorq_i; //(module output)
  assign rfsh_n = n1875; //(module output)
  assign halt_n = n1562; //(module output)
  assign busak_n = n1563; //(module output)
  assign a = n1876; //(module output)
  assign \do  = n1877; //(module output)
  assign mc = mcycle; //(module output)
  assign ts = tstate; //(module output)
  assign intcycle_n = n1564; //(module output)
  assign inte = inte_ff1; //(module output)
  assign stop = i_djnz; //(module output)
  assign \reg  = n201; //(module output)
  /*# t80.vhd:141:12 */
  assign acc = n1878; // (signal)
  /*# t80.vhd:141:17 */
  assign f = n1879; // (signal)
  /*# t80.vhd:142:12 */
  assign ap = n1880; // (signal)
  /*# t80.vhd:142:16 */
  assign fp = n1881; // (signal)
  /*# t80.vhd:143:12 */
  assign i = n1882; // (signal)
  /*# t80.vhd:144:12 */
  assign r = n1883; // (signal)
  /*# t80.vhd:145:12 */
  assign sp = n1884; // (signal)
  /*# t80.vhd:145:16 */
  assign pc = n1885; // (signal)
  /*# t80.vhd:146:12 */
  assign regdih = n1426; // (signal)
  /*# t80.vhd:147:12 */
  assign regdil = n1427; // (signal)
  /*# t80.vhd:148:12 */
  assign regbusa = n1869; // (signal)
  /*# t80.vhd:149:12 */
  assign regbusb = n1870; // (signal)
  /*# t80.vhd:150:12 */
  assign regbusc = n1871; // (signal)
  /*# t80.vhd:151:12 */
  assign regaddra_r = n1887; // (signal)
  /*# t80.vhd:152:12 */
  assign regaddra = n1243; // (signal)
  /*# t80.vhd:153:12 */
  assign regaddrb_r = n1889; // (signal)
  /*# t80.vhd:154:12 */
  assign regaddrb = n1280; // (signal)
  /*# t80.vhd:155:12 */
  assign regaddrc = n1891; // (signal)
  /*# t80.vhd:156:12 */
  assign regweh = n1380; // (signal)
  /*# t80.vhd:157:12 */
  assign regwel = n1381; // (signal)
  /*# t80.vhd:158:12 */
  assign alternate = n1892; // (signal)
  /*# t80.vhd:161:12 */
  assign wz = n1893; // (signal)
  /*# t80.vhd:162:12 */
  assign ir = n1894; // (signal)
  /*# t80.vhd:163:12 */
  assign iset = n1895; // (signal)
  /*# t80.vhd:164:12 */
  assign regbusa_r = n1897; // (signal)
  /*# t80.vhd:165:12 */
  assign mulu_prod32 = n1899; // (signal)
  /*# t80.vhd:166:12 */
  assign mulu_tmp = n1872; // (signal)
  /*# t80.vhd:167:12 */
  assign mulu_fakt1 = n1901; // (signal)
  /*# t80.vhd:169:12 */
  assign id16 = n1284; // (signal)
  /*# t80.vhd:170:12 */
  assign save_mux = n301; // (signal)
  /*# t80.vhd:172:12 */
  assign tstate = n1902; // (signal)
  /*# t80.vhd:173:12 */
  assign mcycle = n1903; // (signal)
  /*# t80.vhd:174:12 */
  assign inte_ff1 = n1904; // (signal)
  /*# t80.vhd:175:12 */
  assign inte_ff2 = n1905; // (signal)
  /*# t80.vhd:176:12 */
  assign halt_ff = n1906; // (signal)
  /*# t80.vhd:177:12 */
  assign busreq_s = n1907; // (signal)
  /*# t80.vhd:178:12 */
  assign busack = n1908; // (signal)
  /*# t80.vhd:179:12 */
  assign clken = n274; // (signal)
  /*# t80.vhd:180:12 */
  assign nmi_s = n1909; // (signal)
  /*# t80.vhd:181:12 */
  assign istatus = n1910; // (signal)
  /*# t80.vhd:183:12 */
  assign di_reg = di; // (signal)
  /*# t80.vhd:184:12 */
  assign t_res = n277; // (signal)
  /*# t80.vhd:185:12 */
  assign xy_state = n1911; // (signal)
  /*# t80.vhd:186:12 */
  assign pre_xy_f_m = n1912; // (signal)
  /*# t80.vhd:187:12 */
  assign nextis_xy_fetch = n299; // (signal)
  /*# t80.vhd:188:12 */
  assign xy_ind = n1913; // (signal)
  /*# t80.vhd:189:12 */
  assign no_btr = n1914; // (signal)
  /*# t80.vhd:190:12 */
  assign btr_r = n1915; // (signal)
  /*# t80.vhd:191:12 */
  assign auto_wait = n1867; // (signal)
  /*# t80.vhd:192:12 */
  assign auto_wait_t1 = n1916; // (signal)
  /*# t80.vhd:193:12 */
  assign auto_wait_t2 = n1917; // (signal)
  /*# t80.vhd:194:12 */
  assign incdecz = n1919; // (signal)
  /*# t80.vhd:197:12 */
  assign busb = n1921; // (signal)
  /*# t80.vhd:198:12 */
  assign busa = n1923; // (signal)
  /*# t80.vhd:203:12 */
  assign read_to_reg_r = n1924; // (signal)
  /*# t80.vhd:204:12 */
  assign arith16_r = n1925; // (signal)
  /*# t80.vhd:205:12 */
  assign z16_r = n1926; // (signal)
  /*# t80.vhd:206:12 */
  assign alu_op_r = n1927; // (signal)
  /*# t80.vhd:207:12 */
  assign save_alu_r = n1928; // (signal)
  /*# t80.vhd:208:12 */
  assign preservec_r = n1929; // (signal)
  /*# t80.vhd:209:12 */
  assign mcycles = n1930; // (signal)
  /*# t80.vhd:214:12 */
  assign intcycle = n1931; // (signal)
  /*# t80.vhd:215:12 */
  assign nmicycle = n1932; // (signal)
  /*# t80.vhd:253:12 */
  assign i_rxdd = n1933; // (signal)
  /*# t80.vhd:267:21 */
  assign n189 = {inte_ff2, inte_ff1};
  /*# t80.vhd:267:32 */
  assign n190 = {n189, istatus};
  /*# t80.vhd:267:42 */
  assign n191 = {n190, dor};
  /*# t80.vhd:267:48 */
  assign n192 = {n191, pc};
  /*# t80.vhd:267:71 */
  assign n193 = {n192, sp};
  /*# t80.vhd:267:94 */
  assign n194 = {n193, r};
  /*# t80.vhd:267:116 */
  assign n195 = {n194, i};
  /*# t80.vhd:267:120 */
  assign n196 = {n195, fp};
  /*# t80.vhd:267:125 */
  assign n197 = {n196, ap};
  /*# t80.vhd:267:130 */
  assign n198 = {n197, f};
  /*# t80.vhd:267:134 */
  assign n199 = {n198, acc};
  /*# t80.vhd:267:155 */
  assign n200 = ~alternate;
  /*# t80.vhd:267:140 */
  assign n201 = n200 ? n199 : n219;
  /*# t80.vhd:268:40 */
  assign n202 = {inte_ff2, inte_ff1};
  /*# t80.vhd:268:51 */
  assign n203 = {n202, istatus};
  /*# t80.vhd:268:66 */
  assign n204 = dor[127:112]; // extract
  /*# t80.vhd:268:61 */
  assign n205 = {n203, n204};
  /*# t80.vhd:268:88 */
  assign n206 = dor[47:0]; // extract
  /*# t80.vhd:268:83 */
  assign n207 = {n205, n206};
  /*# t80.vhd:268:107 */
  assign n208 = dor[63:48]; // extract
  /*# t80.vhd:268:102 */
  assign n209 = {n207, n208};
  /*# t80.vhd:268:127 */
  assign n210 = dor[111:64]; // extract
  /*# t80.vhd:268:122 */
  assign n211 = {n209, n210};
  /*# t80.vhd:268:143 */
  assign n212 = {n211, pc};
  /*# t80.vhd:269:70 */
  assign n213 = {n212, sp};
  /*# t80.vhd:269:93 */
  assign n214 = {n213, r};
  /*# t80.vhd:269:115 */
  assign n215 = {n214, i};
  /*# t80.vhd:269:119 */
  assign n216 = {n215, fp};
  /*# t80.vhd:269:124 */
  assign n217 = {n216, ap};
  /*# t80.vhd:269:129 */
  assign n218 = {n217, f};
  /*# t80.vhd:269:133 */
  assign n219 = {n218, acc};
  /*# t80.vhd:271:5 */
  t80_mcode_Brtl_0_0_0_1_2_3_4_5_6_7 mcode (
    .ir(ir),
    .iset(iset),
    .mcycle(mcycle),
    .f(f),
    .nmicycle(nmicycle),
    .intcycle(intcycle),
    .xy_state(xy_state),
    .r800_mode(r800_mode),
    .mcycles(mcycles_d),
    .tstates(tstates),
    .prefix(prefix),
    .inc_pc(inc_pc),
    .inc_wz(inc_wz),
    .incdec_16(incdec_16),
    .read_to_reg(read_to_reg),
    .read_to_acc(read_to_acc),
    .set_busa_to(set_busa_to),
    .set_busb_to(set_busb_to),
    .alu_op(alu_op),
    .save_alu(save_alu),
    .preservec(preservec),
    .arith16(arith16),
    .set_addr_to(set_addr_to),
    .iorq(iorq_i),
    .jump(jump),
    .jumpe(jumpe),
    .jumpxy(jumpxy),
    .call(call),
    .rstp(rstp),
    .ldz(ldz),
    .ldw(ldw),
    .ldsphl(ldsphl),
    .special_ld(special_ld),
    .exchangedh(exchangedh),
    .exchangerp(exchangerp),
    .exchangeaf(exchangeaf),
    .exchangers(exchangers),
    .i_djnz(i_djnz),
    .i_cpl(i_cpl),
    .i_ccf(i_ccf),
    .i_scf(i_scf),
    .i_retn(i_retn),
    .i_bt(i_bt),
    .i_bc(i_bc),
    .i_btr(i_btr),
    .i_rld(i_rld),
    .i_rrd(i_rrd),
    .i_inrc(i_inrc),
    .i_mulub(i_mulub),
    .i_mulu(i_mulu),
    .setwz(setwz),
    .setdi(setdi),
    .setei(setei),
    .imode(imode),
    .halt(halt),
    .noread(noread),
    .write(write),
    .xybit_undoc(xybit_undoc));
  /*# t80.vhd:343:9 */
  t80_alu_Brtl_0_0_1_2_3_4_5_6_7 alu (
    .arith16(arith16_r),
    .z16(z16_r),
    .wz(wz),
    .xy_state(xy_state),
    .alu_op(alu_op_r),
    .ir(n270),
    .iset(iset),
    .busa(busa),
    .busb(busb),
    .f_in(f),
    .q(alu_q),
    .f_out(f_out));
  /*# t80.vhd:360:21 */
  assign n270 = ir[5:0]; // extract
  /*# t80.vhd:368:22 */
  assign n273 = ~busack;
  /*# t80.vhd:368:18 */
  assign n274 = cen & n273;
  /*# t80.vhd:370:30 */
  assign n276 = tstate == tstates;
  /*# t80.vhd:370:18 */
  assign n277 = n276 ? 1'b1 : 1'b0;
  /*# t80.vhd:372:42 */
  assign n281 = xy_state != 2'b00;
  /*# t80.vhd:372:61 */
  assign n282 = ~xy_ind;
  /*# t80.vhd:372:50 */
  assign n283 = n282 & n281;
  /*# t80.vhd:373:43 */
  assign n285 = set_addr_to == 3'b010;
  /*# t80.vhd:374:37 */
  assign n287 = mcycle == 3'b001;
  /*# t80.vhd:374:52 */
  assign n289 = ir == 8'b11001011;
  /*# t80.vhd:374:45 */
  assign n290 = n289 & n287;
  /*# t80.vhd:373:50 */
  assign n291 = n285 | n290;
  /*# t80.vhd:375:37 */
  assign n293 = mcycle == 3'b001;
  /*# t80.vhd:375:52 */
  assign n295 = ir == 8'b00110110;
  /*# t80.vhd:375:45 */
  assign n296 = n295 & n293;
  /*# t80.vhd:374:66 */
  assign n297 = n291 | n296;
  /*# t80.vhd:372:67 */
  assign n298 = n297 & n283;
  /*# t80.vhd:372:28 */
  assign n299 = n298 ? 1'b1 : 1'b0;
  /*# t80.vhd:377:22 */
  assign n301 = exchangerp ? busb : n303;
  /*# t80.vhd:378:32 */
  assign n302 = ~save_alu_r;
  /*# t80.vhd:377:44 */
  assign n303 = n302 ? di_reg : alu_q;
  /*# t80.vhd:385:20 */
  assign n308 = ~reset_n;
  /*# t80.vhd:418:26 */
  assign n310 = dir[7:0]; // extract
  /*# t80.vhd:419:26 */
  assign n311 = dir[15:8]; // extract
  /*# t80.vhd:420:26 */
  assign n312 = dir[23:16]; // extract
  /*# t80.vhd:421:26 */
  assign n313 = dir[31:24]; // extract
  /*# t80.vhd:422:26 */
  assign n314 = dir[39:32]; // extract
  /*# t80.vhd:423:35 */
  assign n315 = dir[47:40]; // extract
  /*# t80.vhd:424:35 */
  assign n316 = dir[63:48]; // extract
  /*# t80.vhd:425:35 */
  assign n317 = dir[79:64]; // extract
  /*# t80.vhd:426:26 */
  assign n318 = dir[79:64]; // extract
  /*# t80.vhd:427:30 */
  assign n319 = dir[209:208]; // extract
  /*# t80.vhd:436:22 */
  assign n321 = imode != 2'b11;
  /*# t80.vhd:429:12 */
  assign n322 = n979 ? imode : istatus;
  /*# t80.vhd:442:21 */
  assign n324 = iset == 2'b10;
  /*# t80.vhd:442:38 */
  assign n325 = alu_op[2]; // extract
  /*# t80.vhd:442:42 */
  assign n326 = ~n325;
  /*# t80.vhd:442:28 */
  assign n327 = n326 & n324;
  /*# t80.vhd:442:58 */
  assign n328 = alu_op[0]; // extract
  /*# t80.vhd:442:48 */
  assign n329 = n328 & n327;
  /*# t80.vhd:442:79 */
  assign n331 = mcycle == 3'b011;
  /*# t80.vhd:442:68 */
  assign n332 = n331 & n329;
  /*# t80.vhd:442:13 */
  assign n335 = n332 ? 1'b1 : 1'b0;
  /*# t80.vhd:448:24 */
  assign n337 = mcycle == 3'b001;
  /*# t80.vhd:448:42 */
  assign n338 = tstate[2]; // extract
  /*# t80.vhd:448:46 */
  assign n339 = ~n338;
  /*# t80.vhd:448:32 */
  assign n340 = n339 & n337;
  /*# t80.vhd:451:27 */
  assign n341 = {28'b0, tstate};  // uext
  /*# t80.vhd:451:27 */
  assign n343 = n341 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:451:31 */
  assign n344 = wait_n & n343;
  /*# t80.vhd:455:43 */
  assign n345 = r[6:0]; // extract
  /*# t80.vhd:455:56 */
  assign n347 = n345 + 7'b0000001;
  /*# t80.vhd:458:29 */
  assign n348 = ~jump;
  /*# t80.vhd:458:44 */
  assign n349 = ~call;
  /*# t80.vhd:458:35 */
  assign n350 = n349 & n348;
  /*# t80.vhd:458:63 */
  assign n351 = ~nmicycle;
  /*# t80.vhd:458:50 */
  assign n352 = n351 & n350;
  /*# t80.vhd:458:82 */
  assign n353 = ~intcycle;
  /*# t80.vhd:458:69 */
  assign n354 = n353 & n352;
  /*# t80.vhd:458:111 */
  assign n355 = halt_ff | halt;
  /*# t80.vhd:458:92 */
  assign n356 = ~n355;
  /*# t80.vhd:458:88 */
  assign n357 = n356 & n354;
  /*# t80.vhd:459:34 */
  assign n359 = pc + 16'b0000000000000001;
  /*# t80.vhd:451:17 */
  assign n360 = n402 ? n359 : pc;
  /*# t80.vhd:462:51 */
  assign n362 = istatus == 2'b01;
  /*# t80.vhd:462:39 */
  assign n363 = n362 & intcycle;
  /*# t80.vhd:464:72 */
  assign n365 = istatus == 2'b10;
  /*# t80.vhd:464:60 */
  assign n366 = n365 & intcycle;
  /*# t80.vhd:464:41 */
  assign n367 = halt_ff | n366;
  /*# t80.vhd:464:80 */
  assign n368 = n367 | nmicycle;
  /*# t80.vhd:464:21 */
  assign n370 = n368 ? 8'b00000000 : dinst;
  /*# t80.vhd:462:21 */
  assign n372 = n363 ? 8'b11111111 : n370;
  /*# t80.vhd:471:31 */
  assign n374 = prefix != 2'b00;
  /*# t80.vhd:472:35 */
  assign n376 = prefix == 2'b11;
  /*# t80.vhd:473:34 */
  assign n377 = ir[5]; // extract
  /*# t80.vhd:473:29 */
  assign n380 = n377 ? 2'b10 : 2'b01;
  /*# t80.vhd:479:39 */
  assign n382 = prefix == 2'b10;
  /*# t80.vhd:479:29 */
  assign n384 = n382 ? 2'b00 : xy_state;
  /*# t80.vhd:479:29 */
  assign n386 = n382 ? 1'b0 : xy_ind;
  /*# t80.vhd:472:25 */
  assign n388 = n376 ? 2'b00 : prefix;
  /*# t80.vhd:472:25 */
  assign n389 = n376 ? n380 : n384;
  /*# t80.vhd:472:25 */
  assign n390 = n376 ? xy_ind : n386;
  /*# t80.vhd:471:21 */
  assign n392 = n374 ? n388 : 2'b00;
  /*# t80.vhd:471:21 */
  assign n395 = n374 ? n389 : 2'b00;
  /*# t80.vhd:471:21 */
  assign n397 = n374 ? n390 : 1'b0;
  /*# t80.vhd:451:17 */
  assign n398 = {i, r};
  /*# t80.vhd:451:17 */
  assign n399 = n344 ? n398 : n1876;
  /*# t80.vhd:144:12 */
  assign n400 = r[6:0]; // extract
  /*# t80.vhd:448:13 */
  assign n401 = n734 ? n347 : n400;
  /*# t80.vhd:451:17 */
  assign n402 = n357 & n344;
  /*# t80.vhd:451:17 */
  assign n403 = n344 ? n372 : ir;
  /*# t80.vhd:451:17 */
  assign n404 = n344 ? n392 : iset;
  /*# t80.vhd:429:12 */
  assign n405 = n980 ? n395 : xy_state;
  /*# t80.vhd:451:17 */
  assign n406 = n344 ? n397 : xy_ind;
  /*# t80.vhd:494:27 */
  assign n408 = mcycle == 3'b110;
  /*# t80.vhd:496:31 */
  assign n410 = prefix == 2'b01;
  /*# t80.vhd:494:17 */
  assign n412 = n413 ? 2'b01 : iset;
  /*# t80.vhd:494:17 */
  assign n413 = n410 & n408;
  /*# t80.vhd:494:17 */
  assign n415 = n408 ? 1'b1 : xy_ind;
  /*# t80.vhd:502:36 */
  assign n416 = i_bt | i_bc;
  /*# t80.vhd:502:44 */
  assign n417 = n416 | i_btr;
  /*# t80.vhd:502:58 */
  assign n418 = ~no_btr;
  /*# t80.vhd:502:54 */
  assign n419 = n417 & n418;
  /*# t80.vhd:505:76 */
  assign n420 = wz[7:0]; // extract
  /*# t80.vhd:507:86 */
  assign n421 = wz[7:0]; // extract
  /*# t80.vhd:512:38 */
  assign n422 = call | rstp;
  /*# t80.vhd:515:34 */
  assign n423 = mcycle == mcycles;
  /*# t80.vhd:515:44 */
  assign n424 = nmicycle & n423;
  /*# t80.vhd:518:34 */
  assign n426 = mcycle == 3'b011;
  /*# t80.vhd:518:42 */
  assign n427 = intcycle & n426;
  /*# t80.vhd:518:73 */
  assign n429 = istatus == 2'b10;
  /*# t80.vhd:518:61 */
  assign n430 = n429 & n427;
  /*# t80.vhd:520:76 */
  assign n431 = wz[7:0]; // extract
  /*# t80.vhd:522:86 */
  assign n432 = wz[7:0]; // extract
  /*# t80.vhd:526:41 */
  assign n434 = xy_state == 2'b00;
  /*# t80.vhd:529:33 */
  assign n435 = nextis_xy_fetch ? pc : wz;
  /*# t80.vhd:526:29 */
  assign n436 = n434 ? regbusc : n435;
  /*# t80.vhd:525:25 */
  assign n438 = set_addr_to == 3'b010;
  /*# t80.vhd:546:76 */
  assign n439 = {acc, di_reg};
  /*# t80.vhd:546:86 */
  assign n442 = n439 + 16'b0000000000000001;
  /*# t80.vhd:535:25 */
  assign n444 = set_addr_to == 3'b100;
  /*# t80.vhd:547:25 */
  assign n446 = set_addr_to == 3'b101;
  /*# t80.vhd:556:82 */
  assign n448 = setwz == 2'b01;
  /*# t80.vhd:557:95 */
  assign n451 = regbusc + 16'b0000000000000001;
  /*# t80.vhd:556:73 */
  assign n452 = n448 ? n451 : wz;
  /*# t80.vhd:559:82 */
  assign n454 = setwz == 2'b10;
  /*# t80.vhd:560:106 */
  assign n455 = regbusc[7:0]; // extract
  /*# t80.vhd:560:119 */
  assign n458 = n455 + 8'b00000001;
  /*# t80.vhd:559:73 */
  assign n459 = {acc, n458};
  /*# t80.vhd:559:73 */
  assign n460 = n454 ? n459 : n452;
  /*# t80.vhd:549:25 */
  assign n462 = set_addr_to == 3'b000;
  /*# t80.vhd:566:74 */
  assign n464 = setwz == 2'b10;
  /*# t80.vhd:567:98 */
  assign n465 = regbusc[7:0]; // extract
  /*# t80.vhd:567:111 */
  assign n468 = n465 + 8'b00000001;
  /*# t80.vhd:566:65 */
  assign n469 = {acc, n468};
  /*# t80.vhd:566:65 */
  assign n470 = n464 ? n469 : wz;
  /*# t80.vhd:564:25 */
  assign n472 = set_addr_to == 3'b001;
  /*# t80.vhd:572:108 */
  assign n474 = wz + 16'b0000000000000001;
  /*# t80.vhd:575:92 */
  assign n475 = wz[7:0]; // extract
  /*# t80.vhd:576:82 */
  assign n477 = setwz == 2'b10;
  /*# t80.vhd:577:101 */
  assign n478 = wz[7:0]; // extract
  /*# t80.vhd:577:114 */
  assign n481 = n478 + 8'b00000001;
  /*# t80.vhd:576:73 */
  assign n482 = {acc, n481};
  /*# t80.vhd:576:73 */
  assign n483 = n477 ? n482 : wz;
  /*# t80.vhd:571:29 */
  assign n484 = {di_reg, n475};
  /*# t80.vhd:571:29 */
  assign n485 = inc_wz ? n474 : n484;
  /*# t80.vhd:571:29 */
  assign n486 = inc_wz ? wz : n483;
  /*# t80.vhd:570:25 */
  assign n488 = set_addr_to == 3'b110;
  /*# t80.vhd:524:25 */
  assign n489 = {n488, n472, n462, n446, n444, n438};
  /*# t80.vhd:526:29 */
  assign n490 = n436[7:0]; // extract
  /*# t80.vhd:145:12 */
  assign n491 = sp[7:0]; // extract
  /*# t80.vhd:150:12 */
  assign n492 = regbusc[7:0]; // extract
  /*# t80.vhd:150:12 */
  assign n493 = regbusc[7:0]; // extract
  /*# t80.vhd:571:29 */
  assign n494 = n485[7:0]; // extract
  /*# t80.vhd:145:16 */
  assign n495 = pc[7:0]; // extract
  /*# t80.vhd:524:25 */
  always @*
    case (n489)
      6'b100000: n496 = n494;
      6'b010000: n496 = n493;
      6'b001000: n496 = n492;
      6'b000100: n496 = n491;
      6'b000010: n496 = di_reg;
      6'b000001: n496 = n490;
      default: n496 = n495;
    endcase
  /*# t80.vhd:526:29 */
  assign n497 = n436[15:8]; // extract
  /*# t80.vhd:145:12 */
  assign n498 = sp[15:8]; // extract
  /*# t80.vhd:150:12 */
  assign n499 = regbusc[15:8]; // extract
  /*# t80.vhd:150:12 */
  assign n500 = regbusc[15:8]; // extract
  /*# t80.vhd:571:29 */
  assign n501 = n485[15:8]; // extract
  /*# t80.vhd:145:16 */
  assign n502 = pc[15:8]; // extract
  /*# t80.vhd:524:25 */
  always @*
    case (n489)
      6'b100000: n503 = n501;
      6'b010000: n503 = n500;
      6'b001000: n503 = n499;
      6'b000100: n503 = n498;
      6'b000010: n503 = acc;
      6'b000001: n503 = n497;
      default: n503 = n502;
    endcase
  /*# t80.vhd:524:25 */
  always @*
    case (n489)
      6'b100000: n504 = n486;
      6'b010000: n504 = n470;
      6'b001000: n504 = n460;
      6'b000100: n504 = wz;
      6'b000010: n504 = n442;
      6'b000001: n504 = wz;
      default: n504 = wz;
    endcase
  /*# t80.vhd:518:21 */
  assign n505 = {n503, n496};
  /*# t80.vhd:518:21 */
  assign n506 = {i, n431};
  /*# t80.vhd:518:21 */
  assign n507 = n430 ? n506 : n505;
  /*# t80.vhd:518:21 */
  assign n508 = {i, n432};
  /*# t80.vhd:518:21 */
  assign n509 = n430 ? n508 : pc;
  /*# t80.vhd:518:21 */
  assign n510 = n430 ? wz : n504;
  /*# t80.vhd:515:21 */
  assign n512 = n424 ? 16'b0000000001100110 : n507;
  /*# t80.vhd:515:21 */
  assign n514 = n424 ? 16'b0000000001100110 : n509;
  /*# t80.vhd:515:21 */
  assign n515 = n424 ? wz : n510;
  /*# t80.vhd:512:21 */
  assign n516 = n422 ? wz : n512;
  /*# t80.vhd:512:21 */
  assign n517 = n422 ? wz : n514;
  /*# t80.vhd:512:21 */
  assign n518 = n422 ? wz : n515;
  /*# t80.vhd:509:21 */
  assign n519 = jumpxy ? regbusc : n516;
  /*# t80.vhd:509:21 */
  assign n520 = jumpxy ? regbusc : n517;
  /*# t80.vhd:509:21 */
  assign n521 = jumpxy ? wz : n518;
  /*# t80.vhd:503:21 */
  assign n522 = {di_reg, n420};
  /*# t80.vhd:503:21 */
  assign n523 = jump ? n522 : n519;
  /*# t80.vhd:503:21 */
  assign n524 = {di_reg, n421};
  /*# t80.vhd:503:21 */
  assign n525 = jump ? n524 : n520;
  /*# t80.vhd:509:21 */
  assign n526 = n521[7:0]; // extract
  /*# t80.vhd:161:12 */
  assign n527 = wz[7:0]; // extract
  /*# t80.vhd:503:21 */
  assign n528 = jump ? n527 : n526;
  /*# t80.vhd:509:21 */
  assign n529 = n521[15:8]; // extract
  /*# t80.vhd:503:21 */
  assign n530 = jump ? di_reg : n529;
  /*# t80.vhd:586:58 */
  assign n532 = setwz == 2'b11;
  /*# t80.vhd:161:12 */
  assign n533 = {n530, n528};
  /*# t80.vhd:586:49 */
  assign n534 = n532 ? id16 : n533;
  /*# t80.vhd:595:32 */
  assign n535 = ~acc;
  /*# t80.vhd:596:45 */
  assign n536 = acc[5]; // extract
  /*# t80.vhd:596:38 */
  assign n537 = ~n536;
  /*# t80.vhd:598:45 */
  assign n539 = acc[3]; // extract
  /*# t80.vhd:598:38 */
  assign n540 = ~n539;
  /*# t80.vhd:501:17 */
  assign n542 = n578 ? n535 : acc;
  /*# t80.vhd:593:21 */
  assign n543 = {n537, 1'b1, n540};
  /*# t80.vhd:141:17 */
  assign n544 = f[1]; // extract
  /*# t80.vhd:593:21 */
  assign n545 = i_cpl ? 1'b1 : n544;
  /*# t80.vhd:141:17 */
  assign n546 = f[5:3]; // extract
  /*# t80.vhd:593:21 */
  assign n547 = i_cpl ? n543 : n546;
  /*# t80.vhd:603:43 */
  assign n548 = f[0]; // extract
  /*# t80.vhd:603:38 */
  assign n549 = ~n548;
  /*# t80.vhd:604:39 */
  assign n550 = f[5]; // extract
  /*# t80.vhd:604:54 */
  assign n551 = acc[5]; // extract
  /*# t80.vhd:604:48 */
  assign n552 = n550 | n551;
  /*# t80.vhd:605:39 */
  assign n553 = f[0]; // extract
  /*# t80.vhd:606:39 */
  assign n554 = f[3]; // extract
  /*# t80.vhd:606:54 */
  assign n555 = acc[3]; // extract
  /*# t80.vhd:606:48 */
  assign n556 = n554 | n555;
  /*# t80.vhd:601:21 */
  assign n558 = {1'b0, n549};
  /*# t80.vhd:601:21 */
  assign n559 = {n552, n553, n556};
  /*# t80.vhd:141:17 */
  assign n560 = f[0]; // extract
  /*# t80.vhd:141:17 */
  assign n561 = {n545, n560};
  /*# t80.vhd:601:21 */
  assign n562 = i_ccf ? n558 : n561;
  /*# t80.vhd:601:21 */
  assign n563 = i_ccf ? n559 : n547;
  /*# t80.vhd:612:39 */
  assign n565 = f[5]; // extract
  /*# t80.vhd:612:54 */
  assign n566 = acc[5]; // extract
  /*# t80.vhd:612:48 */
  assign n567 = n565 | n566;
  /*# t80.vhd:614:39 */
  assign n569 = f[3]; // extract
  /*# t80.vhd:614:54 */
  assign n570 = acc[3]; // extract
  /*# t80.vhd:614:48 */
  assign n571 = n569 | n570;
  /*# t80.vhd:609:21 */
  assign n573 = {1'b0, 1'b1};
  /*# t80.vhd:609:21 */
  assign n574 = {n567, 1'b0, n571};
  /*# t80.vhd:609:21 */
  assign n575 = i_scf ? n573 : n562;
  /*# t80.vhd:609:21 */
  assign n576 = i_scf ? n574 : n563;
  /*# t80.vhd:501:17 */
  assign n577 = t_res ? n523 : n1876;
  /*# t80.vhd:501:17 */
  assign n578 = i_cpl & t_res;
  /*# t80.vhd:141:17 */
  assign n579 = f[1:0]; // extract
  /*# t80.vhd:501:17 */
  assign n580 = t_res ? n575 : n579;
  /*# t80.vhd:141:17 */
  assign n581 = f[5:3]; // extract
  /*# t80.vhd:501:17 */
  assign n582 = t_res ? n576 : n581;
  /*# t80.vhd:501:17 */
  assign n583 = t_res ? n525 : pc;
  /*# t80.vhd:501:17 */
  assign n584 = t_res ? n534 : wz;
  /*# t80.vhd:501:17 */
  assign n585 = t_res ? n419 : btr_r;
  /*# t80.vhd:501:17 */
  assign n587 = t_res ? alu_op : 4'b0000;
  /*# t80.vhd:501:17 */
  assign n589 = t_res ? save_alu : 1'b0;
  /*# t80.vhd:619:52 */
  assign n590 = {28'b0, tstate};  // uext
  /*# t80.vhd:619:52 */
  assign n592 = n590 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:619:56 */
  assign n593 = i_btr & n592;
  /*# t80.vhd:619:78 */
  assign n594 = ir[0]; // extract
  /*# t80.vhd:619:72 */
  assign n595 = n594 & n593;
  /*# t80.vhd:619:100 */
  assign n596 = {28'b0, tstate};  // uext
  /*# t80.vhd:619:100 */
  assign n598 = n596 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:619:104 */
  assign n599 = i_btr & n598;
  /*# t80.vhd:619:126 */
  assign n600 = ir[0]; // extract
  /*# t80.vhd:619:130 */
  assign n601 = ~n600;
  /*# t80.vhd:619:120 */
  assign n602 = n601 & n599;
  /*# t80.vhd:619:89 */
  assign n603 = n595 | n602;
  /*# t80.vhd:620:61 */
  assign n605 = {1'b0, di_reg};
  /*# t80.vhd:620:101 */
  assign n606 = id16[7:0]; // extract
  /*# t80.vhd:620:78 */
  assign n608 = {1'b0, n606};
  /*# t80.vhd:620:71 */
  assign n609 = n605 + n608;
  /*# t80.vhd:621:68 */
  assign n610 = di_reg[7]; // extract
  /*# t80.vhd:622:65 */
  assign n611 = n609[8]; // extract
  /*# t80.vhd:623:65 */
  assign n612 = n609[8]; // extract
  /*# t80.vhd:624:61 */
  assign n614 = n609 & 9'b000000111;
  /*# t80.vhd:624:86 */
  assign n616 = {1'b0, busa};
  /*# t80.vhd:624:78 */
  assign n617 = n614 ^ n616;
  /*# t80.vhd:625:70 */
  assign n618 = n617[0]; // extract
  /*# t80.vhd:625:81 */
  assign n619 = n617[1]; // extract
  /*# t80.vhd:625:74 */
  assign n620 = n618 ^ n619;
  /*# t80.vhd:625:92 */
  assign n621 = n617[2]; // extract
  /*# t80.vhd:625:85 */
  assign n622 = n620 ^ n621;
  /*# t80.vhd:625:103 */
  assign n623 = n617[3]; // extract
  /*# t80.vhd:625:96 */
  assign n624 = n622 ^ n623;
  /*# t80.vhd:625:114 */
  assign n625 = n617[4]; // extract
  /*# t80.vhd:625:107 */
  assign n626 = n624 ^ n625;
  /*# t80.vhd:625:125 */
  assign n627 = n617[5]; // extract
  /*# t80.vhd:625:118 */
  assign n628 = n626 ^ n627;
  /*# t80.vhd:625:136 */
  assign n629 = n617[6]; // extract
  /*# t80.vhd:625:129 */
  assign n630 = n628 ^ n629;
  /*# t80.vhd:625:147 */
  assign n631 = n617[7]; // extract
  /*# t80.vhd:625:140 */
  assign n632 = n630 ^ n631;
  /*# t80.vhd:625:62 */
  assign n633 = ~n632;
  /*# t80.vhd:619:41 */
  assign n634 = {n633, n610, n611};
  /*# t80.vhd:141:17 */
  assign n635 = f[2]; // extract
  /*# t80.vhd:141:17 */
  assign n636 = {n635, n580};
  /*# t80.vhd:619:41 */
  assign n637 = n603 ? n634 : n636;
  /*# t80.vhd:141:17 */
  assign n638 = n582[1]; // extract
  /*# t80.vhd:619:41 */
  assign n639 = n603 ? n612 : n638;
  /*# t80.vhd:141:17 */
  assign n640 = n582[2]; // extract
  /*# t80.vhd:141:17 */
  assign n641 = n582[0]; // extract
  /*# t80.vhd:628:27 */
  assign n643 = {28'b0, tstate};  // uext
  /*# t80.vhd:628:27 */
  assign n645 = n643 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:628:31 */
  assign n646 = wait_n & n645;
  /*# t80.vhd:629:29 */
  assign n648 = iset == 2'b01;
  /*# t80.vhd:629:47 */
  assign n650 = mcycle == 3'b111;
  /*# t80.vhd:629:36 */
  assign n651 = n650 & n648;
  /*# t80.vhd:628:17 */
  assign n652 = n673 ? dinst : ir;
  /*# t80.vhd:633:51 */
  assign n653 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:633:51 */
  assign n654 = pc + n653;
  /*# t80.vhd:634:91 */
  assign n655 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:634:91 */
  assign n656 = pc + n655;
  /*# t80.vhd:636:34 */
  assign n658 = pc + 16'b0000000000000001;
  /*# t80.vhd:635:21 */
  assign n659 = inc_pc ? n658 : n583;
  /*# t80.vhd:632:21 */
  assign n660 = jumpe ? n654 : n659;
  /*# t80.vhd:632:21 */
  assign n661 = jumpe ? n656 : n584;
  /*# t80.vhd:639:34 */
  assign n663 = pc - 16'b0000000000000010;
  /*# t80.vhd:638:21 */
  assign n664 = btr_r ? n663 : n660;
  /*# t80.vhd:643:77 */
  assign n665 = ir[5:3]; // extract
  /*# t80.vhd:161:12 */
  assign n667 = n666[15:6]; // extract
  /*# t80.vhd:161:12 */
  assign n668 = n666[2:0]; // extract
  /*# t80.vhd:641:21 */
  assign n669 = {n667, n665, n668};
  /*# t80.vhd:641:21 */
  assign n670 = rstp ? n669 : n661;
  /*# t80.vhd:628:17 */
  assign n671 = n646 ? n664 : n583;
  /*# t80.vhd:628:17 */
  assign n672 = n646 ? n670 : n584;
  /*# t80.vhd:628:17 */
  assign n673 = n651 & n646;
  /*# t80.vhd:646:27 */
  assign n674 = {28'b0, tstate};  // uext
  /*# t80.vhd:646:27 */
  assign n676 = n674 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:646:42 */
  assign n678 = mcycle == 3'b110;
  /*# t80.vhd:646:31 */
  assign n679 = n678 & n676;
  /*# t80.vhd:647:88 */
  assign n680 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:647:88 */
  assign n681 = regbusc + n680;
  /*# t80.vhd:646:17 */
  assign n682 = n679 ? n681 : n672;
  /*# t80.vhd:650:51 */
  assign n684 = mcycle == 3'b011;
  /*# t80.vhd:650:70 */
  assign n685 = {28'b0, tstate};  // uext
  /*# t80.vhd:650:70 */
  assign n687 = n685 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:650:59 */
  assign n688 = n687 & n684;
  /*# t80.vhd:650:85 */
  assign n689 = ~no_btr;
  /*# t80.vhd:650:74 */
  assign n690 = n689 & n688;
  /*# t80.vhd:651:63 */
  assign n691 = i_bt | i_bc;
  /*# t80.vhd:652:83 */
  assign n694 = pc - 16'b0000000000000001;
  /*# t80.vhd:650:41 */
  assign n695 = n696 ? n694 : n682;
  /*# t80.vhd:650:41 */
  assign n696 = n691 & n690;
  /*# t80.vhd:656:28 */
  assign n697 = {28'b0, tstate};  // uext
  /*# t80.vhd:656:28 */
  assign n699 = n697 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:656:32 */
  assign n700 = wait_n & n699;
  /*# t80.vhd:656:61 */
  assign n701 = {28'b0, tstate};  // uext
  /*# t80.vhd:656:61 */
  assign n703 = n701 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:656:76 */
  assign n705 = mcycle == 3'b001;
  /*# t80.vhd:656:65 */
  assign n706 = n705 & n703;
  /*# t80.vhd:656:50 */
  assign n707 = n700 | n706;
  /*# t80.vhd:657:33 */
  assign n708 = incdec_16[2:0]; // extract
  /*# t80.vhd:657:46 */
  assign n710 = n708 == 3'b111;
  /*# t80.vhd:658:37 */
  assign n711 = incdec_16[3]; // extract
  /*# t80.vhd:659:38 */
  assign n713 = sp - 16'b0000000000000001;
  /*# t80.vhd:661:38 */
  assign n715 = sp + 16'b0000000000000001;
  /*# t80.vhd:658:25 */
  assign n716 = n711 ? n713 : n715;
  /*# t80.vhd:656:17 */
  assign n717 = n718 ? n716 : sp;
  /*# t80.vhd:656:17 */
  assign n718 = n710 & n707;
  /*# t80.vhd:666:17 */
  assign n719 = ldsphl ? regbusc : n717;
  /*# t80.vhd:669:17 */
  assign n720 = exchangeaf ? ap : n542;
  /*# t80.vhd:141:17 */
  assign n721 = f[7:6]; // extract
  /*# t80.vhd:141:17 */
  assign n722 = {n721, n640, n639, n641, n637};
  /*# t80.vhd:669:17 */
  assign n723 = exchangeaf ? fp : n722;
  /*# t80.vhd:669:17 */
  assign n724 = exchangeaf ? acc : ap;
  /*# t80.vhd:669:17 */
  assign n725 = exchangeaf ? f : fp;
  /*# t80.vhd:676:34 */
  assign n726 = ~alternate;
  /*# t80.vhd:675:17 */
  assign n727 = exchangers ? n726 : alternate;
  /*# t80.vhd:448:13 */
  assign n728 = n340 ? n399 : n577;
  /*# t80.vhd:448:13 */
  assign n729 = n340 ? acc : n720;
  /*# t80.vhd:448:13 */
  assign n730 = n340 ? f : n723;
  /*# t80.vhd:448:13 */
  assign n731 = n340 ? ap : n724;
  /*# t80.vhd:448:13 */
  assign n732 = n340 ? fp : n725;
  /*# t80.vhd:448:13 */
  assign n734 = n344 & n340;
  /*# t80.vhd:448:13 */
  assign n735 = n340 ? sp : n719;
  /*# t80.vhd:448:13 */
  assign n736 = n340 ? n360 : n671;
  /*# t80.vhd:448:13 */
  assign n737 = n340 ? alternate : n727;
  /*# t80.vhd:448:13 */
  assign n738 = n340 ? wz : n695;
  /*# t80.vhd:448:13 */
  assign n739 = n340 ? n403 : n652;
  /*# t80.vhd:448:13 */
  assign n740 = n340 ? n404 : n412;
  /*# t80.vhd:448:13 */
  assign n741 = n344 & n340;
  /*# t80.vhd:448:13 */
  assign n742 = n340 ? n406 : n415;
  /*# t80.vhd:448:13 */
  assign n743 = n340 ? btr_r : n585;
  /*# t80.vhd:448:13 */
  assign n745 = n340 ? 4'b0000 : n587;
  /*# t80.vhd:448:13 */
  assign n748 = n340 ? 1'b0 : n589;
  /*# t80.vhd:680:23 */
  assign n751 = {28'b0, tstate};  // uext
  /*# t80.vhd:680:23 */
  assign n753 = n751 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:161:12 */
  assign n754 = n738[7:0]; // extract
  /*# t80.vhd:681:17 */
  assign n755 = ldz ? di_reg : n754;
  /*# t80.vhd:161:12 */
  assign n756 = n738[15:8]; // extract
  /*# t80.vhd:684:17 */
  assign n757 = ldw ? di_reg : n756;
  /*# t80.vhd:688:30 */
  assign n758 = special_ld[2]; // extract
  /*# t80.vhd:689:36 */
  assign n759 = special_ld[1:0]; // extract
  /*# t80.vhd:693:71 */
  assign n760 = i[7]; // extract
  /*# t80.vhd:695:62 */
  assign n762 = i == 8'b00000000;
  /*# t80.vhd:695:57 */
  assign n765 = n762 ? 1'b1 : 1'b0;
  /*# t80.vhd:701:71 */
  assign n766 = i[5]; // extract
  /*# t80.vhd:703:71 */
  assign n768 = i[3]; // extract
  /*# t80.vhd:690:21 */
  assign n771 = n759 == 2'b00;
  /*# t80.vhd:710:71 */
  assign n772 = r[7]; // extract
  /*# t80.vhd:712:62 */
  assign n774 = r == 8'b00000000;
  /*# t80.vhd:712:57 */
  assign n777 = n774 ? 1'b1 : 1'b0;
  /*# t80.vhd:718:71 */
  assign n778 = r[5]; // extract
  /*# t80.vhd:720:71 */
  assign n780 = r[3]; // extract
  /*# t80.vhd:707:21 */
  assign n783 = n759 == 2'b01;
  /*# t80.vhd:723:21 */
  assign n785 = n759 == 2'b10;
  /*# t80.vhd:689:21 */
  assign n786 = {n785, n783, n771};
  /*# t80.vhd:689:21 */
  always @*
    case (n786)
      3'b100: n787 = n729;
      3'b010: n787 = r;
      3'b001: n787 = i;
      default: n787 = n729;
    endcase
  /*# t80.vhd:141:17 */
  assign n788 = n730[1]; // extract
  /*# t80.vhd:689:21 */
  always @*
    case (n786)
      3'b100: n789 = n788;
      3'b010: n789 = 1'b0;
      3'b001: n789 = 1'b0;
      default: n789 = n788;
    endcase
  /*# t80.vhd:141:17 */
  assign n790 = n730[2]; // extract
  /*# t80.vhd:689:21 */
  always @*
    case (n786)
      3'b100: n791 = n790;
      3'b010: n791 = inte_ff2;
      3'b001: n791 = inte_ff2;
      default: n791 = n790;
    endcase
  /*# t80.vhd:141:17 */
  assign n792 = n730[3]; // extract
  /*# t80.vhd:689:21 */
  always @*
    case (n786)
      3'b100: n793 = n792;
      3'b010: n793 = n780;
      3'b001: n793 = n768;
      default: n793 = n792;
    endcase
  /*# t80.vhd:141:17 */
  assign n794 = n730[4]; // extract
  /*# t80.vhd:689:21 */
  always @*
    case (n786)
      3'b100: n795 = n794;
      3'b010: n795 = 1'b0;
      3'b001: n795 = 1'b0;
      default: n795 = n794;
    endcase
  /*# t80.vhd:141:17 */
  assign n796 = n730[5]; // extract
  /*# t80.vhd:689:21 */
  always @*
    case (n786)
      3'b100: n797 = n796;
      3'b010: n797 = n778;
      3'b001: n797 = n766;
      default: n797 = n796;
    endcase
  /*# t80.vhd:141:17 */
  assign n798 = n730[6]; // extract
  /*# t80.vhd:689:21 */
  always @*
    case (n786)
      3'b100: n799 = n798;
      3'b010: n799 = n777;
      3'b001: n799 = n765;
      default: n799 = n798;
    endcase
  /*# t80.vhd:141:17 */
  assign n800 = n730[7]; // extract
  /*# t80.vhd:689:21 */
  always @*
    case (n786)
      3'b100: n801 = n800;
      3'b010: n801 = n772;
      3'b001: n801 = n760;
      default: n801 = n800;
    endcase
  /*# t80.vhd:689:21 */
  always @*
    case (n786)
      3'b100: n802 = acc;
      3'b010: n802 = i;
      3'b001: n802 = i;
      default: n802 = i;
    endcase
  /*# t80.vhd:144:12 */
  assign n803 = r[7]; // extract
  /*# t80.vhd:144:12 */
  assign n804 = {n803, n401};
  /*# t80.vhd:689:21 */
  always @*
    case (n786)
      3'b100: n805 = n804;
      3'b010: n805 = n804;
      3'b001: n805 = n804;
      default: n805 = acc;
    endcase
  /*# t80.vhd:680:13 */
  assign n806 = n814 ? n787 : n729;
  /*# t80.vhd:688:17 */
  assign n807 = {n801, n799, n797, n795, n793, n791, n789};
  /*# t80.vhd:141:17 */
  assign n808 = n730[7:1]; // extract
  /*# t80.vhd:680:13 */
  assign n809 = n816 ? n807 : n808;
  /*# t80.vhd:429:12 */
  assign n810 = n971 ? n802 : i;
  /*# t80.vhd:144:12 */
  assign n811 = r[7]; // extract
  /*# t80.vhd:144:12 */
  assign n812 = {n811, n401};
  /*# t80.vhd:688:17 */
  assign n813 = n758 ? n805 : n812;
  /*# t80.vhd:680:13 */
  assign n814 = n758 & n753;
  /*# t80.vhd:680:13 */
  assign n816 = n758 & n753;
  /*# t80.vhd:141:17 */
  assign n817 = n730[0]; // extract
  /*# t80.vhd:680:13 */
  assign n818 = n758 & n753;
  /*# t80.vhd:144:12 */
  assign n819 = r[7]; // extract
  /*# t80.vhd:144:12 */
  assign n820 = {n819, n401};
  /*# t80.vhd:680:13 */
  assign n821 = n753 ? n813 : n820;
  /*# t80.vhd:680:13 */
  assign n822 = {n757, n755};
  /*# t80.vhd:680:13 */
  assign n823 = n753 ? n822 : n738;
  /*# t80.vhd:731:24 */
  assign n824 = ~i_djnz;
  /*# t80.vhd:731:30 */
  assign n825 = save_alu_r & n824;
  /*# t80.vhd:731:64 */
  assign n827 = alu_op_r == 4'b1001;
  /*# t80.vhd:731:52 */
  assign n828 = n825 | n827;
  /*# t80.vhd:740:43 */
  assign n829 = f_out[7:1]; // extract
  /*# t80.vhd:741:36 */
  assign n830 = ~preservec_r;
  /*# t80.vhd:742:43 */
  assign n831 = f_out[0]; // extract
  /*# t80.vhd:741:21 */
  assign n832 = n830 ? n831 : n817;
  /*# t80.vhd:731:13 */
  assign n833 = {n829, n832};
  /*# t80.vhd:141:17 */
  assign n834 = {n809, n817};
  /*# t80.vhd:731:13 */
  assign n835 = n828 ? n833 : n834;
  /*# t80.vhd:746:28 */
  assign n836 = i_inrc & t_res;
  /*# t80.vhd:749:60 */
  assign n839 = di_reg[3]; // extract
  /*# t80.vhd:750:60 */
  assign n840 = di_reg[5]; // extract
  /*# t80.vhd:751:39 */
  assign n842 = di_reg == 8'b00000000;
  /*# t80.vhd:751:17 */
  assign n845 = n842 ? 1'b1 : 1'b0;
  /*# t80.vhd:756:36 */
  assign n846 = di_reg[7]; // extract
  /*# t80.vhd:757:41 */
  assign n847 = di_reg[0]; // extract
  /*# t80.vhd:757:55 */
  assign n848 = di_reg[1]; // extract
  /*# t80.vhd:757:45 */
  assign n849 = n847 ^ n848;
  /*# t80.vhd:757:69 */
  assign n850 = di_reg[2]; // extract
  /*# t80.vhd:757:59 */
  assign n851 = n849 ^ n850;
  /*# t80.vhd:757:83 */
  assign n852 = di_reg[3]; // extract
  /*# t80.vhd:757:73 */
  assign n853 = n851 ^ n852;
  /*# t80.vhd:758:27 */
  assign n854 = di_reg[4]; // extract
  /*# t80.vhd:757:87 */
  assign n855 = n853 ^ n854;
  /*# t80.vhd:758:41 */
  assign n856 = di_reg[5]; // extract
  /*# t80.vhd:758:31 */
  assign n857 = n855 ^ n856;
  /*# t80.vhd:758:55 */
  assign n858 = di_reg[6]; // extract
  /*# t80.vhd:758:45 */
  assign n859 = n857 ^ n858;
  /*# t80.vhd:758:69 */
  assign n860 = di_reg[7]; // extract
  /*# t80.vhd:758:59 */
  assign n861 = n859 ^ n860;
  /*# t80.vhd:757:30 */
  assign n862 = ~n861;
  /*# t80.vhd:746:13 */
  assign n863 = {n846, n845, n840, 1'b0, n839, n862, 1'b0};
  /*# t80.vhd:141:17 */
  assign n864 = n835[7:1]; // extract
  /*# t80.vhd:746:13 */
  assign n865 = n836 ? n863 : n864;
  /*# t80.vhd:141:17 */
  assign n866 = n835[0]; // extract
  /*# t80.vhd:761:23 */
  assign n867 = {28'b0, tstate};  // uext
  /*# t80.vhd:761:23 */
  assign n869 = n867 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:761:44 */
  assign n870 = ~auto_wait_t1;
  /*# t80.vhd:761:27 */
  assign n871 = n870 & n869;
  /*# t80.vhd:763:57 */
  assign n872 = i_rld | i_rrd;
  /*# t80.vhd:764:50 */
  assign n873 = ~i_rxdd;
  /*# t80.vhd:764:41 */
  assign n874 = n873 ? busb : n1877;
  /*# t80.vhd:768:43 */
  assign n875 = busa[3:0]; // extract
  /*# t80.vhd:769:43 */
  assign n876 = busb[3:0]; // extract
  /*# t80.vhd:767:17 */
  assign n877 = {n876, n875};
  /*# t80.vhd:767:17 */
  assign n878 = i_rld ? n877 : n874;
  /*# t80.vhd:772:43 */
  assign n879 = busb[7:4]; // extract
  /*# t80.vhd:773:43 */
  assign n880 = busa[3:0]; // extract
  /*# t80.vhd:771:17 */
  assign n881 = {n880, n879};
  /*# t80.vhd:771:17 */
  assign n882 = i_rrd ? n881 : n878;
  /*# t80.vhd:761:13 */
  assign n883 = n871 ? n882 : n1877;
  /*# t80.vhd:429:12 */
  assign n884 = n990 ? n872 : i_rxdd;
  /*# t80.vhd:780:17 */
  assign n887 = {1'b1, 4'b0111};
  /*# t80.vhd:203:12 */
  assign n888 = {read_to_reg, set_busa_to};
  /*# t80.vhd:780:17 */
  assign n889 = read_to_acc ? n887 : n888;
  /*# t80.vhd:777:13 */
  assign n891 = t_res ? n889 : 5'b00000;
  /*# t80.vhd:786:23 */
  assign n893 = {28'b0, tstate};  // uext
  /*# t80.vhd:786:23 */
  assign n895 = n893 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:786:27 */
  assign n896 = i_bt & n895;
  /*# t80.vhd:787:35 */
  assign n897 = alu_q[3]; // extract
  /*# t80.vhd:788:35 */
  assign n898 = alu_q[1]; // extract
  /*# t80.vhd:786:13 */
  assign n901 = {n898, 1'b0, n897};
  /*# t80.vhd:141:17 */
  assign n902 = n865[0]; // extract
  /*# t80.vhd:786:13 */
  assign n903 = n896 ? 1'b0 : n902;
  /*# t80.vhd:141:17 */
  assign n904 = n865[4:2]; // extract
  /*# t80.vhd:786:13 */
  assign n905 = n896 ? n901 : n904;
  /*# t80.vhd:141:17 */
  assign n907 = n865[6:5]; // extract
  /*# t80.vhd:141:17 */
  assign n908 = n865[1]; // extract
  /*# t80.vhd:792:43 */
  assign n909 = {28'b0, tstate};  // uext
  /*# t80.vhd:792:43 */
  assign n911 = n909 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:792:47 */
  assign n912 = i_bc & n911;
  /*# t80.vhd:793:72 */
  assign n913 = f_out[4]; // extract
  /*# t80.vhd:793:65 */
  assign n915 = {7'b0000000, n913};
  /*# t80.vhd:793:52 */
  assign n916 = alu_q - n915;
  /*# t80.vhd:794:55 */
  assign n917 = n916[3]; // extract
  /*# t80.vhd:795:55 */
  assign n918 = n916[1]; // extract
  /*# t80.vhd:141:17 */
  assign n919 = n905[0]; // extract
  /*# t80.vhd:792:33 */
  assign n920 = n912 ? n917 : n919;
  /*# t80.vhd:141:17 */
  assign n921 = n905[2]; // extract
  /*# t80.vhd:792:33 */
  assign n922 = n912 ? n918 : n921;
  /*# t80.vhd:141:17 */
  assign n924 = n905[1]; // extract
  /*# t80.vhd:797:27 */
  assign n926 = i_bc | i_bt;
  /*# t80.vhd:797:13 */
  assign n927 = n926 ? incdecz : n908;
  /*# t80.vhd:801:24 */
  assign n928 = {28'b0, tstate};  // uext
  /*# t80.vhd:801:24 */
  assign n930 = n928 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:801:43 */
  assign n931 = ~save_alu_r;
  /*# t80.vhd:801:28 */
  assign n932 = n931 & n930;
  /*# t80.vhd:801:66 */
  assign n933 = ~auto_wait_t1;
  /*# t80.vhd:801:49 */
  assign n934 = n933 & n932;
  /*# t80.vhd:802:48 */
  assign n936 = alu_op_r != 4'b0111;
  /*# t80.vhd:802:35 */
  assign n937 = n936 & save_alu_r;
  /*# t80.vhd:801:73 */
  assign n938 = n934 | n937;
  /*# t80.vhd:804:17 */
  assign n940 = read_to_reg_r == 5'b10111;
  /*# t80.vhd:806:17 */
  assign n942 = read_to_reg_r == 5'b10110;
  /*# t80.vhd:808:17 */
  assign n944 = read_to_reg_r == 5'b11000;
  /*# t80.vhd:810:17 */
  assign n946 = read_to_reg_r == 5'b11001;
  /*# t80.vhd:812:17 */
  assign n948 = read_to_reg_r == 5'b11011;
  /*# t80.vhd:803:17 */
  assign n949 = {n948, n946, n944, n942, n940};
  /*# t80.vhd:803:17 */
  always @*
    case (n949)
      5'b10000: n950 = n883;
      5'b01000: n950 = n883;
      5'b00100: n950 = n883;
      5'b00010: n950 = save_mux;
      5'b00001: n950 = n883;
      default: n950 = n883;
    endcase
  /*# t80.vhd:803:17 */
  always @*
    case (n949)
      5'b10000: n951 = n806;
      5'b01000: n951 = n806;
      5'b00100: n951 = n806;
      5'b00010: n951 = n806;
      5'b00001: n951 = save_mux;
      default: n951 = n806;
    endcase
  /*# t80.vhd:141:17 */
  assign n952 = {n907, n922, n924, n920, n927, n903, n866};
  /*# t80.vhd:803:17 */
  always @*
    case (n949)
      5'b10000: n953 = save_mux;
      5'b01000: n953 = n952;
      5'b00100: n953 = n952;
      5'b00010: n953 = n952;
      5'b00001: n953 = n952;
      default: n953 = n952;
    endcase
  /*# t80.vhd:145:12 */
  assign n954 = n735[7:0]; // extract
  /*# t80.vhd:803:17 */
  always @*
    case (n949)
      5'b10000: n955 = n954;
      5'b01000: n955 = n954;
      5'b00100: n955 = save_mux;
      5'b00010: n955 = n954;
      5'b00001: n955 = n954;
      default: n955 = n954;
    endcase
  /*# t80.vhd:145:12 */
  assign n956 = n735[15:8]; // extract
  /*# t80.vhd:803:17 */
  always @*
    case (n949)
      5'b10000: n957 = n956;
      5'b01000: n957 = save_mux;
      5'b00100: n957 = n956;
      5'b00010: n957 = n956;
      5'b00001: n957 = n956;
      default: n957 = n956;
    endcase
  /*# t80.vhd:816:17 */
  assign n958 = xybit_undoc ? alu_q : n950;
  /*# t80.vhd:801:13 */
  assign n959 = n938 ? n958 : n883;
  /*# t80.vhd:801:13 */
  assign n960 = n938 ? n951 : n806;
  /*# t80.vhd:141:17 */
  assign n961 = {n907, n922, n924, n920, n927, n903, n866};
  /*# t80.vhd:801:13 */
  assign n962 = n938 ? n953 : n961;
  /*# t80.vhd:801:13 */
  assign n963 = {n957, n955};
  /*# t80.vhd:801:13 */
  assign n964 = n938 ? n963 : n735;
  /*# t80.vhd:429:12 */
  assign n965 = clken ? n728 : n1876;
  /*# t80.vhd:429:12 */
  assign n966 = clken ? n959 : n1877;
  /*# t80.vhd:429:12 */
  assign n967 = clken ? n960 : acc;
  /*# t80.vhd:429:12 */
  assign n968 = clken ? n962 : f;
  /*# t80.vhd:429:12 */
  assign n969 = clken ? n731 : ap;
  /*# t80.vhd:429:12 */
  assign n970 = clken ? n732 : fp;
  /*# t80.vhd:429:12 */
  assign n971 = n818 & clken;
  /*# t80.vhd:429:12 */
  assign n972 = clken ? n821 : r;
  /*# t80.vhd:429:12 */
  assign n973 = clken ? n964 : sp;
  /*# t80.vhd:429:12 */
  assign n974 = clken ? n736 : pc;
  /*# t80.vhd:429:12 */
  assign n975 = clken ? n737 : alternate;
  /*# t80.vhd:429:12 */
  assign n976 = clken ? n823 : wz;
  /*# t80.vhd:429:12 */
  assign n977 = clken ? n739 : ir;
  /*# t80.vhd:429:12 */
  assign n978 = clken ? n740 : iset;
  /*# t80.vhd:429:12 */
  assign n979 = n321 & clken;
  /*# t80.vhd:429:12 */
  assign n980 = n741 & clken;
  /*# t80.vhd:429:12 */
  assign n981 = clken ? n742 : xy_ind;
  /*# t80.vhd:429:12 */
  assign n982 = clken ? n743 : btr_r;
  /*# t80.vhd:429:12 */
  assign n983 = clken ? n891 : read_to_reg_r;
  /*# t80.vhd:429:12 */
  assign n984 = clken ? arith16 : arith16_r;
  /*# t80.vhd:429:12 */
  assign n985 = clken ? n335 : z16_r;
  /*# t80.vhd:429:12 */
  assign n986 = clken ? n745 : alu_op_r;
  /*# t80.vhd:429:12 */
  assign n987 = clken ? n748 : save_alu_r;
  /*# t80.vhd:429:12 */
  assign n988 = clken ? preservec : preservec_r;
  /*# t80.vhd:429:12 */
  assign n989 = clken ? mcycles_d : mcycles;
  /*# t80.vhd:429:12 */
  assign n990 = n871 & clken;
  /*# t80.vhd:417:12 */
  assign n993 = dirset ? n318 : n965;
  /*# t80.vhd:417:12 */
  assign n994 = dirset ? n1877 : n966;
  /*# t80.vhd:417:12 */
  assign n995 = dirset ? n310 : n967;
  /*# t80.vhd:417:12 */
  assign n996 = dirset ? n311 : n968;
  /*# t80.vhd:417:12 */
  assign n997 = dirset ? n312 : n969;
  /*# t80.vhd:417:12 */
  assign n998 = dirset ? n313 : n970;
  /*# t80.vhd:417:12 */
  assign n999 = dirset ? n314 : n810;
  /*# t80.vhd:417:12 */
  assign n1000 = dirset ? n315 : n972;
  /*# t80.vhd:417:12 */
  assign n1001 = dirset ? n316 : n973;
  /*# t80.vhd:417:12 */
  assign n1002 = dirset ? n317 : n974;
  /*# t80.vhd:417:12 */
  assign n1003 = dirset ? alternate : n975;
  /*# t80.vhd:417:12 */
  assign n1004 = dirset ? wz : n976;
  /*# t80.vhd:417:12 */
  assign n1005 = dirset ? ir : n977;
  /*# t80.vhd:417:12 */
  assign n1006 = dirset ? iset : n978;
  /*# t80.vhd:417:12 */
  assign n1007 = dirset ? n319 : n322;
  /*# t80.vhd:417:12 */
  assign n1008 = dirset ? xy_state : n405;
  /*# t80.vhd:417:12 */
  assign n1009 = dirset ? xy_ind : n981;
  /*# t80.vhd:417:12 */
  assign n1010 = dirset ? btr_r : n982;
  /*# t80.vhd:417:12 */
  assign n1011 = dirset ? read_to_reg_r : n983;
  /*# t80.vhd:417:12 */
  assign n1012 = dirset ? arith16_r : n984;
  /*# t80.vhd:417:12 */
  assign n1013 = dirset ? z16_r : n985;
  /*# t80.vhd:417:12 */
  assign n1014 = dirset ? alu_op_r : n986;
  /*# t80.vhd:417:12 */
  assign n1015 = dirset ? save_alu_r : n987;
  /*# t80.vhd:417:12 */
  assign n1016 = dirset ? preservec_r : n988;
  /*# t80.vhd:417:12 */
  assign n1017 = dirset ? mcycles : n989;
  /*# t80.vhd:417:12 */
  assign n1018 = dirset ? i_rxdd : n884;
  /*# t80.vhd:835:94 */
  assign n1106 = mulu_prod32[3:0]; // extract
  /*# t80.vhd:835:73 */
  assign n1107 = {4'b0, mulu_fakt1};  // uext
  /*# t80.vhd:835:73 */
  assign n1108 = {16'b0, n1106};  // uext
  /*# t80.vhd:835:73 */
  assign n1109 = n1107 * n1108; // umul
  /*# t80.vhd:835:136 */
  assign n1110 = mulu_prod32[31:16]; // extract
  /*# t80.vhd:835:124 */
  assign n1112 = {4'b0000, n1110};
  /*# t80.vhd:835:108 */
  assign n1113 = n1109 + n1112;
  /*# t80.vhd:836:45 */
  assign n1114 = mulu_prod32[15:4]; // extract
  /*# t80.vhd:846:39 */
  assign n1119 = set_busb_to[0]; // extract
  /*# t80.vhd:847:63 */
  assign n1120 = regbusb[7:0]; // extract
  /*# t80.vhd:849:63 */
  assign n1121 = regbusb[15:8]; // extract
  /*# t80.vhd:846:25 */
  assign n1122 = n1119 ? n1120 : n1121;
  /*# t80.vhd:841:21 */
  assign n1124 = {16'b0000000000000000, regbusa};
  /*# t80.vhd:841:21 */
  assign n1125 = {16'b0000000000000000, 8'bX, acc};
  /*# t80.vhd:841:21 */
  assign n1126 = i_mulub ? n1125 : n1124;
  /*# t80.vhd:841:21 */
  assign n1127 = {n1122, 8'b00000000};
  /*# t80.vhd:841:21 */
  assign n1128 = i_mulub ? n1127 : regbusb;
  /*# t80.vhd:840:17 */
  assign n1129 = t_res ? n1126 : mulu_tmp;
  /*# t80.vhd:839:13 */
  assign n1132 = t_res & clken;
  /*# t80.vhd:874:54 */
  assign n1139 = set_busa_to[2:1]; // extract
  /*# t80.vhd:874:41 */
  assign n1140 = {alternate, n1139};
  /*# t80.vhd:875:27 */
  assign n1141 = ~xy_ind;
  /*# t80.vhd:875:46 */
  assign n1143 = xy_state != 2'b00;
  /*# t80.vhd:875:33 */
  assign n1144 = n1143 & n1141;
  /*# t80.vhd:875:69 */
  assign n1145 = set_busa_to[2:1]; // extract
  /*# t80.vhd:875:82 */
  assign n1147 = n1145 == 2'b10;
  /*# t80.vhd:875:54 */
  assign n1148 = n1147 & n1144;
  /*# t80.vhd:876:43 */
  assign n1149 = xy_state[1]; // extract
  /*# t80.vhd:876:47 */
  assign n1151 = {n1149, 2'b11};
  /*# t80.vhd:875:17 */
  assign n1152 = n1148 ? n1151 : n1140;
  /*# t80.vhd:880:54 */
  assign n1153 = set_busb_to[2:1]; // extract
  /*# t80.vhd:880:41 */
  assign n1154 = {alternate, n1153};
  /*# t80.vhd:881:27 */
  assign n1155 = ~xy_ind;
  /*# t80.vhd:881:46 */
  assign n1157 = xy_state != 2'b00;
  /*# t80.vhd:881:33 */
  assign n1158 = n1157 & n1155;
  /*# t80.vhd:881:69 */
  assign n1159 = set_busb_to[2:1]; // extract
  /*# t80.vhd:881:82 */
  assign n1161 = n1159 == 2'b10;
  /*# t80.vhd:881:54 */
  assign n1162 = n1161 & n1158;
  /*# t80.vhd:882:43 */
  assign n1163 = xy_state[1]; // extract
  /*# t80.vhd:882:47 */
  assign n1165 = {n1163, 2'b11};
  /*# t80.vhd:881:17 */
  assign n1166 = n1162 ? n1165 : n1154;
  /*# t80.vhd:886:52 */
  assign n1167 = set_addr_to[1:0]; // extract
  /*# t80.vhd:886:39 */
  assign n1168 = {alternate, n1167};
  /*# t80.vhd:888:34 */
  assign n1169 = jumpxy | ldsphl;
  /*# t80.vhd:889:43 */
  assign n1171 = {alternate, 2'b10};
  /*# t80.vhd:888:17 */
  assign n1172 = n1169 ? n1171 : n1168;
  /*# t80.vhd:891:35 */
  assign n1173 = jumpxy | ldsphl;
  /*# t80.vhd:891:65 */
  assign n1175 = xy_state != 2'b00;
  /*# t80.vhd:891:52 */
  assign n1176 = n1175 & n1173;
  /*# t80.vhd:891:85 */
  assign n1178 = mcycle == 3'b110;
  /*# t80.vhd:891:74 */
  assign n1179 = n1176 | n1178;
  /*# t80.vhd:892:41 */
  assign n1180 = xy_state[1]; // extract
  /*# t80.vhd:892:45 */
  assign n1182 = {n1180, 2'b11};
  /*# t80.vhd:891:17 */
  assign n1183 = n1179 ? n1182 : n1172;
  /*# t80.vhd:895:33 */
  assign n1184 = save_alu_r & i_djnz;
  /*# t80.vhd:895:54 */
  assign n1186 = 1'b1 & n1184;
  /*# t80.vhd:896:37 */
  assign n1187 = f_out[6]; // extract
  /*# t80.vhd:895:17 */
  assign n1188 = n1186 ? n1187 : incdecz;
  /*# t80.vhd:898:28 */
  assign n1189 = {28'b0, tstate};  // uext
  /*# t80.vhd:898:28 */
  assign n1191 = n1189 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:898:43 */
  assign n1192 = {28'b0, tstate};  // uext
  /*# t80.vhd:898:43 */
  assign n1194 = n1192 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:898:58 */
  assign n1196 = mcycle == 3'b001;
  /*# t80.vhd:898:47 */
  assign n1197 = n1196 & n1194;
  /*# t80.vhd:898:32 */
  assign n1198 = n1191 | n1197;
  /*# t80.vhd:898:81 */
  assign n1199 = incdec_16[2:0]; // extract
  /*# t80.vhd:898:94 */
  assign n1201 = n1199 == 3'b100;
  /*# t80.vhd:898:68 */
  assign n1202 = n1201 & n1198;
  /*# t80.vhd:899:29 */
  assign n1203 = {{16{id16[15]}}, id16}; // sext
  /*# t80.vhd:899:29 */
  assign n1205 = n1203 == 32'b00000000000000000000000000000000;
  /*# t80.vhd:899:21 */
  assign n1208 = n1205 ? 1'b0 : 1'b1;
  /*# t80.vhd:898:17 */
  assign n1209 = n1202 ? n1208 : n1188;
  /*# t80.vhd:914:21 */
  assign n1221 = xy_state[1]; // extract
  /*# t80.vhd:914:25 */
  assign n1223 = {n1221, 2'b11};
  /*# t80.vhd:914:45 */
  assign n1224 = {28'b0, tstate};  // uext
  /*# t80.vhd:914:45 */
  assign n1226 = n1224 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:915:25 */
  assign n1227 = {28'b0, tstate};  // uext
  /*# t80.vhd:915:25 */
  assign n1229 = n1227 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:915:40 */
  assign n1231 = mcycle == 3'b001;
  /*# t80.vhd:915:29 */
  assign n1232 = n1231 & n1229;
  /*# t80.vhd:915:61 */
  assign n1233 = incdec_16[2]; // extract
  /*# t80.vhd:915:48 */
  assign n1234 = n1233 & n1232;
  /*# t80.vhd:914:49 */
  assign n1235 = n1226 | n1234;
  /*# t80.vhd:915:86 */
  assign n1237 = xy_state != 2'b00;
  /*# t80.vhd:915:73 */
  assign n1238 = n1237 & n1235;
  /*# t80.vhd:915:107 */
  assign n1239 = incdec_16[1:0]; // extract
  /*# t80.vhd:915:120 */
  assign n1241 = n1239 == 2'b10;
  /*# t80.vhd:915:94 */
  assign n1242 = n1241 & n1238;
  /*# t80.vhd:914:32 */
  assign n1243 = n1242 ? n1223 : n1258;
  /*# t80.vhd:916:34 */
  assign n1244 = incdec_16[1:0]; // extract
  /*# t80.vhd:916:23 */
  assign n1245 = {alternate, n1244};
  /*# t80.vhd:916:60 */
  assign n1246 = {28'b0, tstate};  // uext
  /*# t80.vhd:916:60 */
  assign n1248 = n1246 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:917:25 */
  assign n1249 = {28'b0, tstate};  // uext
  /*# t80.vhd:917:25 */
  assign n1251 = n1249 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:917:40 */
  assign n1253 = mcycle == 3'b001;
  /*# t80.vhd:917:29 */
  assign n1254 = n1253 & n1251;
  /*# t80.vhd:917:61 */
  assign n1255 = incdec_16[2]; // extract
  /*# t80.vhd:917:48 */
  assign n1256 = n1255 & n1254;
  /*# t80.vhd:916:64 */
  assign n1257 = n1248 | n1256;
  /*# t80.vhd:915:127 */
  assign n1258 = n1257 ? n1245 : n1265;
  /*# t80.vhd:919:23 */
  assign n1260 = {alternate, 2'b10};
  /*# t80.vhd:919:63 */
  assign n1261 = {28'b0, tstate};  // uext
  /*# t80.vhd:919:63 */
  assign n1263 = n1261 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:919:52 */
  assign n1264 = n1263 & exchangedh;
  /*# t80.vhd:917:73 */
  assign n1265 = n1264 ? n1260 : n1273;
  /*# t80.vhd:920:23 */
  assign n1267 = {alternate, 2'b01};
  /*# t80.vhd:920:53 */
  assign n1268 = exchangedh | i_mulu;
  /*# t80.vhd:920:81 */
  assign n1269 = {28'b0, tstate};  // uext
  /*# t80.vhd:920:81 */
  assign n1271 = n1269 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:920:70 */
  assign n1272 = n1271 & n1268;
  /*# t80.vhd:919:67 */
  assign n1273 = n1272 ? n1267 : regaddra_r;
  /*# t80.vhd:926:23 */
  assign n1275 = {alternate, 2'b01};
  /*# t80.vhd:926:63 */
  assign n1276 = {28'b0, tstate};  // uext
  /*# t80.vhd:926:63 */
  assign n1278 = n1276 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:926:52 */
  assign n1279 = n1278 & exchangedh;
  /*# t80.vhd:926:30 */
  assign n1280 = n1279 ? n1275 : regaddrb_r;
  /*# t80.vhd:930:29 */
  assign n1282 = regbusa - 16'b0000000000000001;
  /*# t80.vhd:930:47 */
  assign n1283 = incdec_16[3]; // extract
  /*# t80.vhd:930:33 */
  assign n1284 = n1283 ? n1282 : n1286;
  /*# t80.vhd:931:29 */
  assign n1286 = regbusa + 16'b0000000000000001;
  /*# t80.vhd:938:20 */
  assign n1289 = {28'b0, tstate};  // uext
  /*# t80.vhd:938:20 */
  assign n1291 = n1289 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:938:39 */
  assign n1292 = ~save_alu_r;
  /*# t80.vhd:938:24 */
  assign n1293 = n1292 & n1291;
  /*# t80.vhd:938:62 */
  assign n1294 = ~auto_wait_t1;
  /*# t80.vhd:938:45 */
  assign n1295 = n1294 & n1293;
  /*# t80.vhd:939:44 */
  assign n1297 = alu_op_r != 4'b0111;
  /*# t80.vhd:939:31 */
  assign n1298 = n1297 & save_alu_r;
  /*# t80.vhd:938:69 */
  assign n1299 = n1295 | n1298;
  /*# t80.vhd:942:44 */
  assign n1300 = read_to_reg_r[0]; // extract
  /*# t80.vhd:942:27 */
  assign n1301 = ~n1300;
  /*# t80.vhd:943:40 */
  assign n1302 = read_to_reg_r[0]; // extract
  /*# t80.vhd:941:13 */
  assign n1304 = read_to_reg_r == 5'b10000;
  /*# t80.vhd:941:26 */
  assign n1306 = read_to_reg_r == 5'b10001;
  /*# t80.vhd:941:26 */
  assign n1307 = n1304 | n1306;
  /*# t80.vhd:941:36 */
  assign n1309 = read_to_reg_r == 5'b10010;
  /*# t80.vhd:941:36 */
  assign n1310 = n1307 | n1309;
  /*# t80.vhd:941:46 */
  assign n1312 = read_to_reg_r == 5'b10011;
  /*# t80.vhd:941:46 */
  assign n1313 = n1310 | n1312;
  /*# t80.vhd:941:56 */
  assign n1315 = read_to_reg_r == 5'b10100;
  /*# t80.vhd:941:56 */
  assign n1316 = n1313 | n1315;
  /*# t80.vhd:941:66 */
  assign n1318 = read_to_reg_r == 5'b10101;
  /*# t80.vhd:941:66 */
  assign n1319 = n1316 | n1318;
  /*# t80.vhd:940:13 */
  always @*
    case (n1319)
      1'b1: n1321 = n1301;
      default: n1321 = 1'b0;
    endcase
  /*# t80.vhd:940:13 */
  always @*
    case (n1319)
      1'b1: n1323 = n1302;
      default: n1323 = 1'b0;
    endcase
  /*# t80.vhd:938:9 */
  assign n1325 = n1299 ? n1321 : 1'b0;
  /*# t80.vhd:938:9 */
  assign n1328 = n1299 ? n1323 : 1'b0;
  /*# t80.vhd:948:52 */
  assign n1330 = {28'b0, tstate};  // uext
  /*# t80.vhd:948:52 */
  assign n1332 = n1330 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:948:42 */
  assign n1333 = t_res | n1332;
  /*# t80.vhd:948:25 */
  assign n1334 = n1333 & i_mulu;
  /*# t80.vhd:948:9 */
  assign n1336 = n1334 ? 1'b1 : n1325;
  /*# t80.vhd:948:9 */
  assign n1338 = n1334 ? 1'b1 : n1328;
  /*# t80.vhd:952:41 */
  assign n1339 = {28'b0, tstate};  // uext
  /*# t80.vhd:952:41 */
  assign n1341 = n1339 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:952:55 */
  assign n1342 = {28'b0, tstate};  // uext
  /*# t80.vhd:952:55 */
  assign n1344 = n1342 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:952:45 */
  assign n1345 = n1341 | n1344;
  /*# t80.vhd:952:29 */
  assign n1346 = n1345 & exchangedh;
  /*# t80.vhd:952:9 */
  assign n1348 = n1346 ? 1'b1 : n1336;
  /*# t80.vhd:952:9 */
  assign n1350 = n1346 ? 1'b1 : n1338;
  /*# t80.vhd:957:21 */
  assign n1351 = incdec_16[2]; // extract
  /*# t80.vhd:957:44 */
  assign n1352 = {28'b0, tstate};  // uext
  /*# t80.vhd:957:44 */
  assign n1354 = n1352 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:957:48 */
  assign n1355 = wait_n & n1354;
  /*# t80.vhd:957:76 */
  assign n1357 = mcycle != 3'b001;
  /*# t80.vhd:957:65 */
  assign n1358 = n1357 & n1355;
  /*# t80.vhd:957:97 */
  assign n1359 = {28'b0, tstate};  // uext
  /*# t80.vhd:957:97 */
  assign n1361 = n1359 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:957:112 */
  assign n1363 = mcycle == 3'b001;
  /*# t80.vhd:957:101 */
  assign n1364 = n1363 & n1361;
  /*# t80.vhd:957:86 */
  assign n1365 = n1358 | n1364;
  /*# t80.vhd:957:31 */
  assign n1366 = n1365 & n1351;
  /*# t80.vhd:958:27 */
  assign n1367 = incdec_16[1:0]; // extract
  /*# t80.vhd:959:13 */
  assign n1369 = n1367 == 2'b00;
  /*# t80.vhd:959:23 */
  assign n1371 = n1367 == 2'b01;
  /*# t80.vhd:959:23 */
  assign n1372 = n1369 | n1371;
  /*# t80.vhd:959:30 */
  assign n1374 = n1367 == 2'b10;
  /*# t80.vhd:959:30 */
  assign n1375 = n1372 | n1374;
  /*# t80.vhd:958:13 */
  always @*
    case (n1375)
      1'b1: n1377 = 1'b1;
      default: n1377 = n1348;
    endcase
  /*# t80.vhd:958:13 */
  always @*
    case (n1375)
      1'b1: n1379 = 1'b1;
      default: n1379 = n1350;
    endcase
  /*# t80.vhd:957:9 */
  assign n1380 = n1366 ? n1377 : n1348;
  /*# t80.vhd:957:9 */
  assign n1381 = n1366 ? n1379 : n1350;
  /*# t80.vhd:975:38 */
  assign n1385 = mulu_prod32[31:24]; // extract
  /*# t80.vhd:976:38 */
  assign n1386 = mulu_prod32[23:16]; // extract
  /*# t80.vhd:978:35 */
  assign n1387 = mulu_tmp[15:8]; // extract
  /*# t80.vhd:979:35 */
  assign n1388 = mulu_tmp[7:0]; // extract
  /*# t80.vhd:974:13 */
  assign n1389 = t_res ? n1385 : n1387;
  /*# t80.vhd:974:13 */
  assign n1390 = t_res ? n1386 : n1388;
  /*# t80.vhd:973:9 */
  assign n1391 = i_mulu ? n1389 : save_mux;
  /*# t80.vhd:973:9 */
  assign n1392 = i_mulu ? n1390 : save_mux;
  /*# t80.vhd:983:40 */
  assign n1393 = {28'b0, tstate};  // uext
  /*# t80.vhd:983:40 */
  assign n1395 = n1393 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:983:29 */
  assign n1396 = n1395 & exchangedh;
  /*# t80.vhd:984:30 */
  assign n1397 = regbusb[15:8]; // extract
  /*# t80.vhd:985:30 */
  assign n1398 = regbusb[7:0]; // extract
  /*# t80.vhd:983:9 */
  assign n1399 = n1396 ? n1397 : n1391;
  /*# t80.vhd:983:9 */
  assign n1400 = n1396 ? n1398 : n1392;
  /*# t80.vhd:987:40 */
  assign n1401 = {28'b0, tstate};  // uext
  /*# t80.vhd:987:40 */
  assign n1403 = n1401 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:987:29 */
  assign n1404 = n1403 & exchangedh;
  /*# t80.vhd:988:32 */
  assign n1405 = regbusa_r[15:8]; // extract
  /*# t80.vhd:989:32 */
  assign n1406 = regbusa_r[7:0]; // extract
  /*# t80.vhd:987:9 */
  assign n1407 = n1404 ? n1405 : n1399;
  /*# t80.vhd:987:9 */
  assign n1408 = n1404 ? n1406 : n1400;
  /*# t80.vhd:992:21 */
  assign n1409 = incdec_16[2]; // extract
  /*# t80.vhd:992:44 */
  assign n1410 = {28'b0, tstate};  // uext
  /*# t80.vhd:992:44 */
  assign n1412 = n1410 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:992:59 */
  assign n1414 = mcycle != 3'b001;
  /*# t80.vhd:992:48 */
  assign n1415 = n1414 & n1412;
  /*# t80.vhd:992:80 */
  assign n1416 = {28'b0, tstate};  // uext
  /*# t80.vhd:992:80 */
  assign n1418 = n1416 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:992:95 */
  assign n1420 = mcycle == 3'b001;
  /*# t80.vhd:992:84 */
  assign n1421 = n1420 & n1418;
  /*# t80.vhd:992:69 */
  assign n1422 = n1415 | n1421;
  /*# t80.vhd:992:31 */
  assign n1423 = n1422 & n1409;
  /*# t80.vhd:993:44 */
  assign n1424 = id16[15:8]; // extract
  /*# t80.vhd:994:44 */
  assign n1425 = id16[7:0]; // extract
  /*# t80.vhd:992:9 */
  assign n1426 = n1423 ? n1424 : n1407;
  /*# t80.vhd:992:9 */
  assign n1427 = n1423 ? n1425 : n1408;
  /*# t80.vhd:998:9 */
  t80_reg_Brtl regs (
    .clk(clk_n),
    .cen(clken),
    .weh(regweh),
    .wel(regwel),
    .addra(regaddra),
    .addrb(regaddrb),
    .addrc(regaddrc),
    .dih(regdih),
    .dil(regdil),
    .dirset(dirset),
    .dir(n1436),
    .doah(\regs.doah ),
    .doal(\regs.doal ),
    .dobh(\regs.dobh ),
    .dobl(\regs.dobl ),
    .doch(\regs.doch ),
    .docl(\regs.docl ),
    .dor(dor));
  /*# t80.vhd:1017:36 */
  assign n1436 = dir[207:80]; // extract
  /*# t80.vhd:1029:13 */
  assign n1441 = set_busb_to == 4'b0111;
  /*# t80.vhd:1032:31 */
  assign n1442 = set_busb_to[0]; // extract
  /*# t80.vhd:1033:36 */
  assign n1443 = regbusb[7:0]; // extract
  /*# t80.vhd:1035:36 */
  assign n1444 = regbusb[15:8]; // extract
  /*# t80.vhd:1032:17 */
  assign n1445 = n1442 ? n1443 : n1444;
  /*# t80.vhd:1031:13 */
  assign n1447 = set_busb_to == 4'b0000;
  /*# t80.vhd:1031:25 */
  assign n1449 = set_busb_to == 4'b0001;
  /*# t80.vhd:1031:25 */
  assign n1450 = n1447 | n1449;
  /*# t80.vhd:1031:34 */
  assign n1452 = set_busb_to == 4'b0010;
  /*# t80.vhd:1031:34 */
  assign n1453 = n1450 | n1452;
  /*# t80.vhd:1031:43 */
  assign n1455 = set_busb_to == 4'b0011;
  /*# t80.vhd:1031:43 */
  assign n1456 = n1453 | n1455;
  /*# t80.vhd:1031:52 */
  assign n1458 = set_busb_to == 4'b0100;
  /*# t80.vhd:1031:52 */
  assign n1459 = n1456 | n1458;
  /*# t80.vhd:1031:61 */
  assign n1461 = set_busb_to == 4'b0101;
  /*# t80.vhd:1031:61 */
  assign n1462 = n1459 | n1461;
  /*# t80.vhd:1037:13 */
  assign n1464 = set_busb_to == 4'b0110;
  /*# t80.vhd:1040:44 */
  assign n1465 = sp[7:0]; // extract
  /*# t80.vhd:1039:13 */
  assign n1467 = set_busb_to == 4'b1000;
  /*# t80.vhd:1042:44 */
  assign n1468 = sp[15:8]; // extract
  /*# t80.vhd:1041:13 */
  assign n1470 = set_busb_to == 4'b1001;
  /*# t80.vhd:1043:13 */
  assign n1472 = set_busb_to == 4'b1010;
  /*# t80.vhd:1045:13 */
  assign n1474 = set_busb_to == 4'b1011;
  /*# t80.vhd:1048:44 */
  assign n1475 = pc[7:0]; // extract
  /*# t80.vhd:1047:13 */
  assign n1477 = set_busb_to == 4'b1100;
  /*# t80.vhd:1050:44 */
  assign n1478 = pc[15:8]; // extract
  /*# t80.vhd:1049:13 */
  assign n1480 = set_busb_to == 4'b1101;
  /*# t80.vhd:1052:47 */
  assign n1482 = ir == 8'b01110001;
  /*# t80.vhd:1052:55 */
  assign n1483 = out0 & n1482;
  /*# t80.vhd:1052:41 */
  assign n1486 = n1483 ? 8'b11111111 : 8'b00000000;
  /*# t80.vhd:1051:13 */
  assign n1488 = set_busb_to == 4'b1110;
  /*# t80.vhd:1028:13 */
  assign n1489 = {n1488, n1480, n1477, n1474, n1472, n1470, n1467, n1464, n1462, n1441};
  /*# t80.vhd:1028:13 */
  always @*
    case (n1489)
      10'b1000000000: n1492 = n1486;
      10'b0100000000: n1492 = n1478;
      10'b0010000000: n1492 = n1475;
      10'b0001000000: n1492 = f;
      10'b0000100000: n1492 = 8'b00000001;
      10'b0000010000: n1492 = n1468;
      10'b0000001000: n1492 = n1465;
      10'b0000000100: n1492 = di_reg;
      10'b0000000010: n1492 = n1445;
      10'b0000000001: n1492 = acc;
      default: n1492 = 8'bX;
    endcase
  /*# t80.vhd:1062:13 */
  assign n1494 = set_busa_to == 4'b0111;
  /*# t80.vhd:1065:31 */
  assign n1495 = set_busa_to[0]; // extract
  /*# t80.vhd:1066:36 */
  assign n1496 = regbusa[7:0]; // extract
  /*# t80.vhd:1068:36 */
  assign n1497 = regbusa[15:8]; // extract
  /*# t80.vhd:1065:17 */
  assign n1498 = n1495 ? n1496 : n1497;
  /*# t80.vhd:1064:13 */
  assign n1500 = set_busa_to == 4'b0000;
  /*# t80.vhd:1064:25 */
  assign n1502 = set_busa_to == 4'b0001;
  /*# t80.vhd:1064:25 */
  assign n1503 = n1500 | n1502;
  /*# t80.vhd:1064:34 */
  assign n1505 = set_busa_to == 4'b0010;
  /*# t80.vhd:1064:34 */
  assign n1506 = n1503 | n1505;
  /*# t80.vhd:1064:43 */
  assign n1508 = set_busa_to == 4'b0011;
  /*# t80.vhd:1064:43 */
  assign n1509 = n1506 | n1508;
  /*# t80.vhd:1064:52 */
  assign n1511 = set_busa_to == 4'b0100;
  /*# t80.vhd:1064:52 */
  assign n1512 = n1509 | n1511;
  /*# t80.vhd:1064:61 */
  assign n1514 = set_busa_to == 4'b0101;
  /*# t80.vhd:1064:61 */
  assign n1515 = n1512 | n1514;
  /*# t80.vhd:1070:13 */
  assign n1517 = set_busa_to == 4'b0110;
  /*# t80.vhd:1073:44 */
  assign n1518 = sp[7:0]; // extract
  /*# t80.vhd:1072:13 */
  assign n1520 = set_busa_to == 4'b1000;
  /*# t80.vhd:1075:44 */
  assign n1521 = sp[15:8]; // extract
  /*# t80.vhd:1074:13 */
  assign n1523 = set_busa_to == 4'b1001;
  /*# t80.vhd:1076:13 */
  assign n1525 = set_busa_to == 4'b1010;
  /*# t80.vhd:1061:13 */
  assign n1526 = {n1525, n1523, n1520, n1517, n1515, n1494};
  /*# t80.vhd:1061:13 */
  always @*
    case (n1526)
      6'b100000: n1529 = 8'b00000000;
      6'b010000: n1529 = n1521;
      6'b001000: n1529 = n1518;
      6'b000100: n1529 = di_reg;
      6'b000010: n1529 = n1498;
      6'b000001: n1529 = acc;
      default: n1529 = 8'bX;
    endcase
  /*# t80.vhd:1081:13 */
  assign n1530 = xybit_undoc ? di_reg : n1492;
  /*# t80.vhd:1081:13 */
  assign n1531 = xybit_undoc ? di_reg : n1529;
  /*# t80.vhd:1096:20 */
  assign n1539 = ~reset_n;
  /*# t80.vhd:1099:35 */
  assign n1541 = ~dirset;
  /*# t80.vhd:1099:41 */
  assign n1542 = cen & n1541;
  /*# t80.vhd:1100:23 */
  assign n1544 = mcycle == 3'b001;
  /*# t80.vhd:1100:44 */
  assign n1545 = {28'b0, tstate};  // uext
  /*# t80.vhd:1100:44 */
  assign n1547 = n1545 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1100:49 */
  assign n1548 = wait_n & n1547;
  /*# t80.vhd:1100:77 */
  assign n1549 = {28'b0, tstate};  // uext
  /*# t80.vhd:1100:77 */
  assign n1551 = n1549 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1100:67 */
  assign n1552 = n1548 | n1551;
  /*# t80.vhd:1100:31 */
  assign n1553 = n1552 & n1544;
  /*# t80.vhd:1100:13 */
  assign n1556 = n1553 ? 1'b0 : 1'b1;
  /*# t80.vhd:1112:15 */
  assign n1562 = ~halt_ff;
  /*# t80.vhd:1113:16 */
  assign n1563 = ~busack;
  /*# t80.vhd:1114:19 */
  assign n1564 = ~intcycle;
  /*# t80.vhd:1125:26 */
  always @*
    n1565_oldnmi_n = n1936; // (isignal)
  initial
    n1565_oldnmi_n = 1'bX;
  /*# t80.vhd:1127:20 */
  assign n1568 = ~reset_n;
  /*# t80.vhd:1146:48 */
  assign n1570 = dir[211]; // extract
  /*# t80.vhd:1147:48 */
  assign n1571 = dir[210]; // extract
  /*# t80.vhd:1149:42 */
  assign n1572 = ~nmi_n;
  /*# t80.vhd:1149:48 */
  assign n1573 = n1565_oldnmi_n & n1572;
  /*# t80.vhd:1149:33 */
  assign n1575 = n1573 ? 1'b1 : nmi_s;
  /*# t80.vhd:1155:53 */
  assign n1576 = ~busrq_n;
  /*# t80.vhd:1161:43 */
  assign n1577 = auto_wait | iorq_i;
  /*# t80.vhd:1157:13 */
  assign n1579 = t_res ? 1'b0 : n1577;
  /*# t80.vhd:1157:13 */
  assign n1581 = t_res ? 1'b0 : auto_wait_t1;
  /*# t80.vhd:1163:40 */
  assign n1582 = ir[4]; // extract
  /*# t80.vhd:1163:34 */
  assign n1583 = ~n1582;
  /*# t80.vhd:1163:52 */
  assign n1584 = f[2]; // extract
  /*# t80.vhd:1163:47 */
  assign n1585 = ~n1584;
  /*# t80.vhd:1163:44 */
  assign n1586 = n1583 | n1585;
  /*# t80.vhd:1163:29 */
  assign n1587 = i_bt & n1586;
  /*# t80.vhd:1164:38 */
  assign n1588 = ir[4]; // extract
  /*# t80.vhd:1164:32 */
  assign n1589 = ~n1588;
  /*# t80.vhd:1164:46 */
  assign n1590 = f[6]; // extract
  /*# t80.vhd:1164:42 */
  assign n1591 = n1589 | n1590;
  /*# t80.vhd:1164:63 */
  assign n1592 = f[2]; // extract
  /*# t80.vhd:1164:58 */
  assign n1593 = ~n1592;
  /*# t80.vhd:1164:55 */
  assign n1594 = n1591 | n1593;
  /*# t80.vhd:1164:27 */
  assign n1595 = i_bc & n1594;
  /*# t80.vhd:1163:63 */
  assign n1596 = n1587 | n1595;
  /*# t80.vhd:1165:39 */
  assign n1597 = ir[4]; // extract
  /*# t80.vhd:1165:33 */
  assign n1598 = ~n1597;
  /*# t80.vhd:1165:47 */
  assign n1599 = f[6]; // extract
  /*# t80.vhd:1165:43 */
  assign n1600 = n1598 | n1599;
  /*# t80.vhd:1165:28 */
  assign n1601 = i_btr & n1600;
  /*# t80.vhd:1164:74 */
  assign n1602 = n1596 | n1601;
  /*# t80.vhd:1166:23 */
  assign n1603 = {28'b0, tstate};  // uext
  /*# t80.vhd:1166:23 */
  assign n1605 = n1603 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1167:17 */
  assign n1607 = setei ? 1'b1 : inte_ff1;
  /*# t80.vhd:1166:13 */
  assign n1609 = n1612 ? 1'b1 : inte_ff2;
  /*# t80.vhd:1171:17 */
  assign n1610 = i_retn ? inte_ff2 : n1607;
  /*# t80.vhd:1166:13 */
  assign n1611 = n1605 ? n1610 : inte_ff1;
  /*# t80.vhd:1166:13 */
  assign n1612 = setei & n1605;
  /*# t80.vhd:1175:23 */
  assign n1613 = {28'b0, tstate};  // uext
  /*# t80.vhd:1175:23 */
  assign n1615 = n1613 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1175:13 */
  assign n1617 = n1620 ? 1'b0 : n1611;
  /*# t80.vhd:1175:13 */
  assign n1619 = n1621 ? 1'b0 : n1609;
  /*# t80.vhd:1175:13 */
  assign n1620 = setdi & n1615;
  /*# t80.vhd:1175:13 */
  assign n1621 = setdi & n1615;
  /*# t80.vhd:1181:31 */
  assign n1622 = intcycle | nmicycle;
  /*# t80.vhd:1181:13 */
  assign n1624 = n1622 ? 1'b0 : halt_ff;
  /*# t80.vhd:1184:23 */
  assign n1626 = mcycle == 3'b001;
  /*# t80.vhd:1184:42 */
  assign n1627 = {28'b0, tstate};  // uext
  /*# t80.vhd:1184:42 */
  assign n1629 = n1627 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1184:31 */
  assign n1630 = n1629 & n1626;
  /*# t80.vhd:1184:46 */
  assign n1631 = wait_n & n1630;
  /*# t80.vhd:1184:13 */
  assign n1633 = n1631 ? 1'b1 : n1873;
  /*# t80.vhd:1187:31 */
  assign n1634 = busack & busreq_s;
  /*# t80.vhd:1190:27 */
  assign n1635 = {28'b0, tstate};  // uext
  /*# t80.vhd:1190:27 */
  assign n1637 = n1635 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1190:42 */
  assign n1638 = ~wait_n;
  /*# t80.vhd:1190:31 */
  assign n1639 = n1638 & n1637;
  /*# t80.vhd:1191:17 */
  assign n1641 = n1748 ? 1'b1 : n1624;
  /*# t80.vhd:1202:35 */
  assign n1643 = ir == 8'b00110110;
  /*# t80.vhd:1202:48 */
  assign n1645 = 1'b1 & n1643;
  /*# t80.vhd:1202:29 */
  assign n1647 = n1645 ? 3'b010 : mcycle;
  /*# t80.vhd:1205:79 */
  assign n1649 = mcycle == 3'b111;
  /*# t80.vhd:1205:88 */
  assign n1653 = n1649 | 1'b0;
  /*# t80.vhd:1206:77 */
  assign n1655 = pre_xy_f_m + 3'b001;
  /*# t80.vhd:1207:79 */
  assign n1656 = mcycle == mcycles;
  /*# t80.vhd:1207:90 */
  assign n1657 = n1656 | no_btr;
  /*# t80.vhd:1207:117 */
  assign n1659 = mcycle == 3'b010;
  /*# t80.vhd:1207:125 */
  assign n1660 = i_djnz & n1659;
  /*# t80.vhd:1207:142 */
  assign n1661 = incdecz & n1660;
  /*# t80.vhd:1207:106 */
  assign n1662 = n1657 | n1661;
  /*# t80.vhd:1212:55 */
  assign n1664 = prefix == 2'b00;
  /*# t80.vhd:1212:44 */
  assign n1665 = n1664 & nmi_s;
  /*# t80.vhd:1216:103 */
  assign n1666 = ~int_n;
  /*# t80.vhd:1216:94 */
  assign n1667 = n1666 & inte_ff1;
  /*# t80.vhd:1216:119 */
  assign n1669 = prefix == 2'b00;
  /*# t80.vhd:1216:108 */
  assign n1670 = n1669 & n1667;
  /*# t80.vhd:1216:136 */
  assign n1671 = ~setei;
  /*# t80.vhd:1216:126 */
  assign n1672 = n1671 & n1670;
  /*# t80.vhd:1216:73 */
  assign n1674 = n1672 ? 1'b0 : n1617;
  /*# t80.vhd:1216:73 */
  assign n1676 = n1672 ? 1'b0 : n1619;
  /*# t80.vhd:1216:73 */
  assign n1679 = n1672 ? 1'b1 : 1'b0;
  /*# t80.vhd:1212:29 */
  assign n1681 = n1665 ? 1'b0 : n1674;
  /*# t80.vhd:1212:29 */
  assign n1682 = n1665 ? n1619 : n1676;
  /*# t80.vhd:1207:65 */
  assign n1684 = n1700 ? 1'b0 : n1575;
  /*# t80.vhd:1212:29 */
  assign n1686 = n1665 ? 1'b0 : n1679;
  /*# t80.vhd:1212:29 */
  assign n1690 = n1665 ? 1'b1 : 1'b0;
  /*# t80.vhd:1222:73 */
  assign n1693 = mcycle + 3'b001;
  /*# t80.vhd:1207:65 */
  assign n1695 = n1662 ? 1'b0 : n1633;
  /*# t80.vhd:1207:65 */
  assign n1697 = n1662 ? 3'b001 : n1693;
  /*# t80.vhd:1207:65 */
  assign n1698 = n1662 ? n1681 : n1617;
  /*# t80.vhd:1207:65 */
  assign n1699 = n1662 ? n1682 : n1619;
  /*# t80.vhd:1207:65 */
  assign n1700 = n1665 & n1662;
  /*# t80.vhd:1207:65 */
  assign n1701 = n1662 ? n1686 : intcycle;
  /*# t80.vhd:1207:65 */
  assign n1702 = n1662 ? n1690 : nmicycle;
  /*# t80.vhd:1205:65 */
  assign n1703 = n1653 ? n1633 : n1695;
  /*# t80.vhd:1205:65 */
  assign n1704 = n1653 ? n1655 : n1697;
  /*# t80.vhd:1205:65 */
  assign n1705 = n1653 ? n1617 : n1698;
  /*# t80.vhd:1205:65 */
  assign n1706 = n1653 ? n1619 : n1699;
  /*# t80.vhd:1205:65 */
  assign n1707 = n1653 ? n1575 : n1684;
  /*# t80.vhd:1205:65 */
  assign n1708 = n1653 ? intcycle : n1701;
  /*# t80.vhd:1205:65 */
  assign n1709 = n1653 ? nmicycle : n1702;
  /*# t80.vhd:1199:25 */
  assign n1710 = nextis_xy_fetch ? n1633 : n1703;
  /*# t80.vhd:1199:25 */
  assign n1712 = nextis_xy_fetch ? 3'b110 : n1704;
  /*# t80.vhd:1199:25 */
  assign n1713 = nextis_xy_fetch ? n1617 : n1705;
  /*# t80.vhd:1199:25 */
  assign n1714 = nextis_xy_fetch ? n1619 : n1706;
  /*# t80.vhd:1199:25 */
  assign n1715 = nextis_xy_fetch ? n1575 : n1707;
  /*# t80.vhd:1199:25 */
  assign n1716 = nextis_xy_fetch ? n1647 : pre_xy_f_m;
  /*# t80.vhd:1199:25 */
  assign n1717 = nextis_xy_fetch ? intcycle : n1708;
  /*# t80.vhd:1199:25 */
  assign n1718 = nextis_xy_fetch ? nmicycle : n1709;
  /*# t80.vhd:1195:21 */
  assign n1719 = busreq_s ? n1633 : n1710;
  /*# t80.vhd:1195:21 */
  assign n1721 = busreq_s ? tstate : 3'b001;
  /*# t80.vhd:1195:21 */
  assign n1722 = busreq_s ? mcycle : n1712;
  /*# t80.vhd:1195:21 */
  assign n1723 = busreq_s ? n1617 : n1713;
  /*# t80.vhd:1195:21 */
  assign n1724 = busreq_s ? n1619 : n1714;
  /*# t80.vhd:1195:21 */
  assign n1727 = busreq_s ? 1'b1 : 1'b0;
  /*# t80.vhd:1195:21 */
  assign n1728 = busreq_s ? n1575 : n1715;
  /*# t80.vhd:1195:21 */
  assign n1729 = busreq_s ? pre_xy_f_m : n1716;
  /*# t80.vhd:1195:21 */
  assign n1730 = busreq_s ? intcycle : n1717;
  /*# t80.vhd:1195:21 */
  assign n1731 = busreq_s ? nmicycle : n1718;
  /*# t80.vhd:1226:58 */
  assign n1732 = ~auto_wait_t2;
  /*# t80.vhd:1226:41 */
  assign n1733 = n1732 & auto_wait;
  /*# t80.vhd:1227:37 */
  assign n1735 = iorq_i & 1'b1;
  /*# t80.vhd:1227:71 */
  assign n1736 = ~auto_wait_t1;
  /*# t80.vhd:1227:54 */
  assign n1737 = n1736 & n1735;
  /*# t80.vhd:1226:65 */
  assign n1738 = n1733 | n1737;
  /*# t80.vhd:1226:65 */
  assign n1739 = ~n1738;
  /*# t80.vhd:1228:42 */
  assign n1741 = tstate + 3'b001;
  /*# t80.vhd:1226:21 */
  assign n1742 = n1739 ? n1741 : tstate;
  /*# t80.vhd:1191:17 */
  assign n1743 = t_res ? n1719 : n1633;
  /*# t80.vhd:1191:17 */
  assign n1744 = t_res ? n1721 : n1742;
  /*# t80.vhd:1191:17 */
  assign n1745 = t_res ? n1722 : mcycle;
  /*# t80.vhd:1191:17 */
  assign n1746 = t_res ? n1723 : n1617;
  /*# t80.vhd:1191:17 */
  assign n1747 = t_res ? n1724 : n1619;
  /*# t80.vhd:1191:17 */
  assign n1748 = halt & t_res;
  /*# t80.vhd:1191:17 */
  assign n1750 = t_res ? n1727 : 1'b0;
  /*# t80.vhd:1191:17 */
  assign n1751 = t_res ? n1728 : n1575;
  /*# t80.vhd:1191:17 */
  assign n1752 = t_res ? n1729 : pre_xy_f_m;
  /*# t80.vhd:1191:17 */
  assign n1753 = t_res ? n1730 : intcycle;
  /*# t80.vhd:1191:17 */
  assign n1754 = t_res ? n1731 : nmicycle;
  /*# t80.vhd:1190:17 */
  assign n1755 = n1639 ? n1633 : n1743;
  /*# t80.vhd:1190:17 */
  assign n1756 = n1639 ? tstate : n1744;
  /*# t80.vhd:1190:17 */
  assign n1757 = n1639 ? mcycle : n1745;
  /*# t80.vhd:1190:17 */
  assign n1758 = n1639 ? n1617 : n1746;
  /*# t80.vhd:1190:17 */
  assign n1759 = n1639 ? n1619 : n1747;
  /*# t80.vhd:1190:17 */
  assign n1760 = n1639 ? n1624 : n1641;
  /*# t80.vhd:1190:17 */
  assign n1762 = n1639 ? 1'b0 : n1750;
  /*# t80.vhd:1190:17 */
  assign n1764 = n1639 ? n1575 : n1751;
  /*# t80.vhd:1190:17 */
  assign n1765 = n1639 ? pre_xy_f_m : n1752;
  /*# t80.vhd:1190:17 */
  assign n1766 = n1639 ? intcycle : n1753;
  /*# t80.vhd:1190:17 */
  assign n1767 = n1639 ? nmicycle : n1754;
  /*# t80.vhd:1187:13 */
  assign n1768 = n1634 ? n1633 : n1755;
  /*# t80.vhd:1187:13 */
  assign n1769 = n1634 ? tstate : n1756;
  /*# t80.vhd:1187:13 */
  assign n1770 = n1634 ? mcycle : n1757;
  /*# t80.vhd:1187:13 */
  assign n1771 = n1634 ? n1617 : n1758;
  /*# t80.vhd:1187:13 */
  assign n1772 = n1634 ? n1619 : n1759;
  /*# t80.vhd:1187:13 */
  assign n1773 = n1634 ? n1624 : n1760;
  /*# t80.vhd:1187:13 */
  assign n1774 = n1634 ? busack : n1762;
  /*# t80.vhd:1187:13 */
  assign n1775 = n1634 ? n1575 : n1764;
  /*# t80.vhd:1187:13 */
  assign n1776 = n1634 ? pre_xy_f_m : n1765;
  /*# t80.vhd:1187:13 */
  assign n1777 = n1634 ? intcycle : n1766;
  /*# t80.vhd:1187:13 */
  assign n1778 = n1634 ? nmicycle : n1767;
  /*# t80.vhd:1232:23 */
  assign n1779 = {28'b0, tstate};  // uext
  /*# t80.vhd:1232:23 */
  assign n1781 = n1779 == 31'b0000000000000000000000000000000;
  /*# t80.vhd:1232:13 */
  assign n1783 = n1781 ? 1'b0 : n1768;
  /*# t80.vhd:1154:13 */
  assign n1784 = cen ? n1783 : n1873;
  /*# t80.vhd:1154:13 */
  assign n1785 = cen ? n1769 : tstate;
  /*# t80.vhd:1154:13 */
  assign n1786 = cen ? n1770 : mcycle;
  /*# t80.vhd:1154:13 */
  assign n1787 = cen ? n1771 : inte_ff1;
  /*# t80.vhd:1154:13 */
  assign n1788 = cen ? n1772 : inte_ff2;
  /*# t80.vhd:1154:13 */
  assign n1789 = cen ? n1773 : halt_ff;
  /*# t80.vhd:1154:13 */
  assign n1790 = cen ? n1576 : busreq_s;
  /*# t80.vhd:1154:13 */
  assign n1791 = cen ? n1774 : busack;
  /*# t80.vhd:1154:13 */
  assign n1792 = cen ? n1775 : n1575;
  /*# t80.vhd:1154:13 */
  assign n1793 = cen ? n1776 : pre_xy_f_m;
  /*# t80.vhd:1154:13 */
  assign n1794 = cen ? n1602 : no_btr;
  /*# t80.vhd:1154:13 */
  assign n1795 = cen ? n1579 : auto_wait_t1;
  /*# t80.vhd:1154:13 */
  assign n1796 = cen ? n1581 : auto_wait_t2;
  /*# t80.vhd:1154:13 */
  assign n1797 = cen ? n1777 : intcycle;
  /*# t80.vhd:1154:13 */
  assign n1798 = cen ? n1778 : nmicycle;
  /*# t80.vhd:1145:25 */
  assign n1799 = dirset ? n1873 : n1784;
  /*# t80.vhd:1145:25 */
  assign n1800 = dirset ? tstate : n1785;
  /*# t80.vhd:1145:25 */
  assign n1801 = dirset ? mcycle : n1786;
  /*# t80.vhd:1145:25 */
  assign n1802 = dirset ? n1571 : n1787;
  /*# t80.vhd:1145:25 */
  assign n1803 = dirset ? n1570 : n1788;
  /*# t80.vhd:1145:25 */
  assign n1804 = dirset ? halt_ff : n1789;
  /*# t80.vhd:1145:25 */
  assign n1805 = dirset ? busreq_s : n1790;
  /*# t80.vhd:1145:25 */
  assign n1806 = dirset ? busack : n1791;
  /*# t80.vhd:1145:25 */
  assign n1807 = dirset ? nmi_s : n1792;
  /*# t80.vhd:1145:25 */
  assign n1808 = dirset ? pre_xy_f_m : n1793;
  /*# t80.vhd:1145:25 */
  assign n1809 = dirset ? no_btr : n1794;
  /*# t80.vhd:1145:25 */
  assign n1810 = dirset ? auto_wait_t1 : n1795;
  /*# t80.vhd:1145:25 */
  assign n1811 = dirset ? auto_wait_t2 : n1796;
  /*# t80.vhd:1145:25 */
  assign n1812 = dirset ? intcycle : n1797;
  /*# t80.vhd:1145:25 */
  assign n1813 = dirset ? nmicycle : n1798;
  /*# t80.vhd:1145:25 */
  assign n1814 = dirset ? n1565_oldnmi_n : nmi_n;
  /*# t80.vhd:1240:57 */
  assign n1865 = mcycle == 3'b001;
  /*# t80.vhd:1240:46 */
  assign n1866 = n1865 & intcycle;
  /*# t80.vhd:1240:26 */
  assign n1867 = n1866 ? 1'b1 : 1'b0;
  /*# t80.vhd:148:12 */
  assign n1869 = {\regs.doah , \regs.doal };
  /*# t80.vhd:149:12 */
  assign n1870 = {\regs.dobh , \regs.dobl };
  /*# t80.vhd:150:12 */
  assign n1871 = {\regs.doch , \regs.docl };
  /*# t80.vhd:166:12 */
  assign n1872 = {n1113, n1114};
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1873 <= 1'b1;
    else
      n1873 <= n1799;
  /*# t80.vhd:1098:17 */
  assign n1874 = n1542 ? n1556 : n1875;
  /*# t80.vhd:1098:17 */
  always @(posedge clk_n or posedge n1539)
    if (n1539)
      n1875 <= 1'b1;
    else
      n1875 <= n1874;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1876 <= 16'b0000000000000000;
    else
      n1876 <= n993;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1877 <= 8'b00000000;
    else
      n1877 <= n994;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1878 <= 8'b11111111;
    else
      n1878 <= n995;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1879 <= 8'b11111111;
    else
      n1879 <= n996;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1880 <= 8'b11111111;
    else
      n1880 <= n997;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1881 <= 8'b11111111;
    else
      n1881 <= n998;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1882 <= 8'b00000000;
    else
      n1882 <= n999;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1883 <= 8'b00000000;
    else
      n1883 <= n1000;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1884 <= 16'b1111111111111111;
    else
      n1884 <= n1001;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1885 <= 16'b0000000000000000;
    else
      n1885 <= n1002;
  /*# t80.vhd:871:17 */
  assign n1886 = clken ? n1152 : regaddra_r;
  /*# t80.vhd:871:17 */
  always @(posedge clk_n)
    n1887 <= n1886;
  /*# t80.vhd:871:17 */
  assign n1888 = clken ? n1166 : regaddrb_r;
  /*# t80.vhd:871:17 */
  always @(posedge clk_n)
    n1889 <= n1888;
  /*# t80.vhd:871:17 */
  assign n1890 = clken ? n1183 : regaddrc;
  /*# t80.vhd:871:17 */
  always @(posedge clk_n)
    n1891 <= n1890;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1892 <= 1'b0;
    else
      n1892 <= n1003;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1893 <= 16'b0000000000000000;
    else
      n1893 <= n1004;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1894 <= 8'b00000000;
    else
      n1894 <= n1005;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1895 <= 2'b00;
    else
      n1895 <= n1006;
  /*# t80.vhd:871:17 */
  assign n1896 = clken ? regbusa : regbusa_r;
  /*# t80.vhd:871:17 */
  always @(posedge clk_n)
    n1897 <= n1896;
  /*# t80.vhd:838:9 */
  assign n1898 = clken ? n1129 : mulu_prod32;
  /*# t80.vhd:838:9 */
  always @(posedge clk_n)
    n1899 <= n1898;
  /*# t80.vhd:838:9 */
  assign n1900 = n1132 ? n1128 : mulu_fakt1;
  /*# t80.vhd:838:9 */
  always @(posedge clk_n)
    n1901 <= n1900;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1902 <= 3'b000;
    else
      n1902 <= n1800;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1903 <= 3'b001;
    else
      n1903 <= n1801;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1904 <= 1'b0;
    else
      n1904 <= n1802;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1905 <= 1'b0;
    else
      n1905 <= n1803;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1906 <= 1'b0;
    else
      n1906 <= n1804;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1907 <= 1'b0;
    else
      n1907 <= n1805;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1908 <= 1'b0;
    else
      n1908 <= n1806;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1909 <= 1'b0;
    else
      n1909 <= n1807;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1910 <= 2'b00;
    else
      n1910 <= n1007;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1911 <= 2'b00;
    else
      n1911 <= n1008;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1912 <= 3'b000;
    else
      n1912 <= n1808;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1913 <= 1'b0;
    else
      n1913 <= n1009;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1914 <= 1'b0;
    else
      n1914 <= n1809;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1915 <= 1'b0;
    else
      n1915 <= n1010;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1916 <= 1'b0;
    else
      n1916 <= n1810;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1917 <= 1'b0;
    else
      n1917 <= n1811;
  /*# t80.vhd:871:17 */
  assign n1918 = clken ? n1209 : incdecz;
  /*# t80.vhd:871:17 */
  always @(posedge clk_n)
    n1919 <= n1918;
  /*# t80.vhd:1026:17 */
  assign n1920 = clken ? n1530 : busb;
  /*# t80.vhd:1026:17 */
  always @(posedge clk_n)
    n1921 <= n1920;
  /*# t80.vhd:1026:17 */
  assign n1922 = clken ? n1531 : busa;
  /*# t80.vhd:1026:17 */
  always @(posedge clk_n)
    n1923 <= n1922;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1924 <= 5'b00000;
    else
      n1924 <= n1011;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1925 <= 1'b0;
    else
      n1925 <= n1012;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1926 <= 1'b0;
    else
      n1926 <= n1013;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1927 <= 4'b0000;
    else
      n1927 <= n1014;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1928 <= 1'b0;
    else
      n1928 <= n1015;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1929 <= 1'b0;
    else
      n1929 <= n1016;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1930 <= 3'b000;
    else
      n1930 <= n1017;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1931 <= 1'b0;
    else
      n1931 <= n1812;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n or posedge n1568)
    if (n1568)
      n1932 <= 1'b0;
    else
      n1932 <= n1813;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1933 <= 1'b0;
    else
      n1933 <= n1018;
  /*# t80.vhd:1125:26 */
  assign n1934 = ~n1568;
  /*# t80.vhd:1143:17 */
  assign n1935 = n1934 ? n1814 : n1565_oldnmi_n;
  /*# t80.vhd:1143:17 */
  always @(posedge clk_n)
    n1936 <= n1935;
endmodule

module T80pa
  (input  RESET_n,
   input  R800_mode,
   input  CLK,
   input  CEN_p,
   input  CEN_n,
   input  WAIT_n,
   input  INT_n,
   input  NMI_n,
   input  BUSRQ_n,
   output M1_n,
   output MREQ_n,
   output IORQ_n,
   output RD_n,
   output WR_n,
   output RFSH_n,
   output HALT_n,
   output BUSAK_n,
   input  OUT0,
   output [15:0] A,
   input  [7:0] DI,
   output [7:0] DO,
   output [211:0] REG,
   input  DIRSet,
   input  [211:0] DIR);
  wire intcycle_n;
  wire [1:0] intcycled_n;
  wire iorq;
  wire noread;
  wire write;
  wire busak;
  wire [7:0] di_reg;
  wire [2:0] mcycle;
  wire [2:0] tstate;
  wire cen_pol;
  wire [15:0] a_int;
  wire [15:0] a_last;
  wire n11;
  wire n12;
  wire [15:0] n13;
  wire \u0.inte ;
  wire \u0.stop ;
  wire n14;
  wire n15;
  localparam n16 = 1'b1;
  wire n33;
  wire n34;
  wire n35;
  wire n37;
  wire n39;
  wire n41;
  wire n43;
  wire n45;
  wire n47;
  wire n48;
  wire n49;
  wire n51;
  wire n52;
  wire n53;
  wire n54;
  wire n55;
  wire n56;
  wire n57;
  wire n58;
  wire n60;
  wire n61;
  wire n63;
  wire n65;
  wire n66;
  wire [7:0] n67;
  wire n69;
  wire n71;
  wire n72;
  wire [1:0] n73;
  wire n74;
  wire n75;
  wire n76;
  wire n77;
  wire n78;
  wire n79;
  wire [1:0] n80;
  wire [15:0] n81;
  wire n83;
  wire n85;
  wire n87;
  wire [1:0] n89;
  wire n91;
  wire n93;
  wire n94;
  wire n95;
  wire n96;
  wire n98;
  wire n100;
  wire n101;
  wire [15:0] n102;
  wire n103;
  wire n104;
  wire n105;
  wire n107;
  wire n108;
  wire n109;
  wire n111;
  wire n113;
  wire n115;
  wire n117;
  wire n119;
  wire n120;
  wire n121;
  wire n122;
  wire n123;
  wire [1:0] n124;
  wire [15:0] n125;
  wire n126;
  wire n127;
  wire n128;
  wire n129;
  wire n130;
  wire n131;
  wire n132;
  wire [15:0] n133;
  wire n134;
  wire n135;
  wire n136;
  wire n137;
  wire [1:0] n138;
  wire [7:0] n139;
  wire n141;
  wire [15:0] n142;
  wire n144;
  wire n146;
  wire n148;
  wire n150;
  wire [1:0] n151;
  wire [7:0] n153;
  wire n155;
  wire [15:0] n156;
  reg n166;
  reg n167;
  reg n168;
  reg n169;
  reg [1:0] n170;
  reg [7:0] n171;
  reg n172;
  reg [15:0] n173;
  wire [7:0] n7786;
  wire [211:0] n7787;
  assign MREQ_n = n166; //(module output)
  assign IORQ_n = n167; //(module output)
  assign RD_n = n168; //(module output)
  assign WR_n = n169; //(module output)
  assign BUSAK_n = busak; //(module output)
  assign A = n13; //(module output)
  assign DO = n7786; //(module output)
  assign REG = n7787; //(module output)
  /*# t80pa.vhd:98:16 */
  assign intcycled_n = n170; // (signal)
  /*# t80pa.vhd:103:16 */
  assign di_reg = n171; // (signal)
  /*# t80pa.vhd:106:16 */
  assign cen_pol = n172; // (signal)
  /*# t80pa.vhd:108:16 */
  assign a_last = n173; // (signal)
  /*# t80pa.vhd:112:32 */
  assign n11 = ~noread;
  /*# t80pa.vhd:112:38 */
  assign n12 = n11 | write;
  /*# t80pa.vhd:112:20 */
  assign n13 = n12 ? a_int : a_last;
  /*# t80pa.vhd:116:9 */
  t80_Brtl_0_0_1_0_1_2_3_4_5_6_7 u0 (
    .reset_n(RESET_n),
    .clk_n(CLK),
    .cen(n15),
    .wait_n(1'b1),
    .int_n(INT_n),
    .nmi_n(NMI_n),
    .busrq_n(BUSRQ_n),
    .dinst(DI),
    .di(di_reg),
    .r800_mode(R800_mode),
    .out0(OUT0),
    .dirset(DIRSet),
    .dir(DIR),
    .m1_n(M1_n),
    .iorq(iorq),
    .noread(noread),
    .write(write),
    .rfsh_n(RFSH_n),
    .halt_n(HALT_n),
    .busak_n(busak),
    .a(a_int),
    .\do (n7786),
    .mc(mcycle),
    .ts(tstate),
    .intcycle_n(intcycle_n),
    .inte(),
    .stop(),
    .\reg (n7787));
  /*# t80pa.vhd:123:46 */
  assign n14 = ~cen_pol;
  /*# t80pa.vhd:123:42 */
  assign n15 = CEN_p & n14;
  /*# t80pa.vhd:154:36 */
  assign n33 = ~RESET_n;
  /*# t80pa.vhd:161:55 */
  assign n34 = ~cen_pol;
  /*# t80pa.vhd:161:43 */
  assign n35 = n34 & CEN_p;
  /*# t80pa.vhd:163:43 */
  assign n37 = mcycle == 3'b001;
  /*# t80pa.vhd:164:51 */
  assign n39 = tstate == 3'b010;
  /*# t80pa.vhd:163:33 */
  assign n41 = n54 ? 1'b1 : n166;
  /*# t80pa.vhd:164:41 */
  assign n43 = n39 ? 1'b1 : n167;
  /*# t80pa.vhd:164:41 */
  assign n45 = n39 ? 1'b1 : n168;
  /*# t80pa.vhd:170:51 */
  assign n47 = tstate == 3'b001;
  /*# t80pa.vhd:170:59 */
  assign n48 = iorq & n47;
  /*# t80pa.vhd:171:59 */
  assign n49 = ~write;
  /*# t80pa.vhd:170:41 */
  assign n51 = n48 ? 1'b0 : n167;
  /*# t80pa.vhd:170:41 */
  assign n52 = n48 ? write : n168;
  /*# t80pa.vhd:170:41 */
  assign n53 = n48 ? n49 : n169;
  /*# t80pa.vhd:163:33 */
  assign n54 = n39 & n37;
  /*# t80pa.vhd:163:33 */
  assign n55 = n37 ? n43 : n51;
  /*# t80pa.vhd:163:33 */
  assign n56 = n37 ? n45 : n52;
  /*# t80pa.vhd:163:33 */
  assign n57 = n37 ? n169 : n53;
  /*# t80pa.vhd:176:43 */
  assign n58 = cen_pol & CEN_n;
  /*# t80pa.vhd:177:43 */
  assign n60 = tstate == 3'b010;
  /*# t80pa.vhd:178:52 */
  assign n61 = ~WAIT_n;
  /*# t80pa.vhd:177:33 */
  assign n63 = n60 ? n61 : 1'b0;
  /*# t80pa.vhd:182:43 */
  assign n65 = tstate == 3'b011;
  /*# t80pa.vhd:182:51 */
  assign n66 = busak & n65;
  /*# t80pa.vhd:176:25 */
  assign n67 = n131 ? DI : di_reg;
  /*# t80pa.vhd:185:43 */
  assign n69 = mcycle == 3'b001;
  /*# t80pa.vhd:186:51 */
  assign n71 = tstate == 3'b001;
  /*# t80pa.vhd:187:75 */
  assign n72 = intcycled_n[0]; // extract
  /*# t80pa.vhd:187:79 */
  assign n73 = {n72, intcycle_n};
  /*# t80pa.vhd:188:59 */
  assign n74 = ~intcycle_n;
  /*# t80pa.vhd:189:59 */
  assign n75 = ~intcycle_n;
  /*# t80pa.vhd:190:70 */
  assign n76 = intcycled_n[1]; // extract
  /*# t80pa.vhd:186:41 */
  assign n77 = n71 ? n75 : n166;
  /*# t80pa.vhd:186:41 */
  assign n78 = n71 ? n76 : n167;
  /*# t80pa.vhd:186:41 */
  assign n79 = n71 ? n74 : n168;
  /*# t80pa.vhd:186:41 */
  assign n80 = n71 ? n73 : intcycled_n;
  /*# t80pa.vhd:186:41 */
  assign n81 = n71 ? a_int : a_last;
  /*# t80pa.vhd:193:51 */
  assign n83 = tstate == 3'b011;
  /*# t80pa.vhd:193:41 */
  assign n85 = n83 ? 1'b0 : n77;
  /*# t80pa.vhd:193:41 */
  assign n87 = n83 ? 1'b1 : n79;
  /*# t80pa.vhd:193:41 */
  assign n89 = n83 ? 2'b11 : n80;
  /*# t80pa.vhd:198:51 */
  assign n91 = tstate == 3'b100;
  /*# t80pa.vhd:198:41 */
  assign n93 = n91 ? 1'b1 : n85;
  /*# t80pa.vhd:202:51 */
  assign n94 = ~noread;
  /*# t80pa.vhd:202:66 */
  assign n95 = ~iorq;
  /*# t80pa.vhd:202:57 */
  assign n96 = n95 & n94;
  /*# t80pa.vhd:203:59 */
  assign n98 = tstate == 3'b001;
  /*# t80pa.vhd:202:41 */
  assign n100 = n103 ? 1'b0 : n166;
  /*# t80pa.vhd:202:41 */
  assign n101 = n104 ? write : n168;
  /*# t80pa.vhd:202:41 */
  assign n102 = n105 ? a_int : a_last;
  /*# t80pa.vhd:202:41 */
  assign n103 = n98 & n96;
  /*# t80pa.vhd:202:41 */
  assign n104 = n98 & n96;
  /*# t80pa.vhd:202:41 */
  assign n105 = n98 & n96;
  /*# t80pa.vhd:209:51 */
  assign n107 = tstate == 3'b010;
  /*# t80pa.vhd:210:59 */
  assign n108 = ~write;
  /*# t80pa.vhd:209:41 */
  assign n109 = n107 ? n108 : n169;
  /*# t80pa.vhd:212:51 */
  assign n111 = tstate == 3'b011;
  /*# t80pa.vhd:212:41 */
  assign n113 = n111 ? 1'b1 : n100;
  /*# t80pa.vhd:212:41 */
  assign n115 = n111 ? 1'b1 : n167;
  /*# t80pa.vhd:212:41 */
  assign n117 = n111 ? 1'b1 : n101;
  /*# t80pa.vhd:212:41 */
  assign n119 = n111 ? 1'b1 : n109;
  /*# t80pa.vhd:185:33 */
  assign n120 = n69 ? n93 : n113;
  /*# t80pa.vhd:185:33 */
  assign n121 = n69 ? n78 : n115;
  /*# t80pa.vhd:185:33 */
  assign n122 = n69 ? n87 : n117;
  /*# t80pa.vhd:185:33 */
  assign n123 = n69 ? n169 : n119;
  /*# t80pa.vhd:176:25 */
  assign n124 = n130 ? n89 : intcycled_n;
  /*# t80pa.vhd:185:33 */
  assign n125 = n69 ? n81 : n102;
  /*# t80pa.vhd:176:25 */
  assign n126 = n58 ? n120 : n166;
  /*# t80pa.vhd:176:25 */
  assign n127 = n58 ? n121 : n167;
  /*# t80pa.vhd:176:25 */
  assign n128 = n58 ? n122 : n168;
  /*# t80pa.vhd:176:25 */
  assign n129 = n58 ? n123 : n169;
  /*# t80pa.vhd:176:25 */
  assign n130 = n69 & n58;
  /*# t80pa.vhd:176:25 */
  assign n131 = n66 & n58;
  /*# t80pa.vhd:176:25 */
  assign n132 = n58 ? n63 : cen_pol;
  /*# t80pa.vhd:176:25 */
  assign n133 = n58 ? n125 : a_last;
  /*# t80pa.vhd:161:25 */
  assign n134 = n35 ? n41 : n126;
  /*# t80pa.vhd:161:25 */
  assign n135 = n35 ? n55 : n127;
  /*# t80pa.vhd:161:25 */
  assign n136 = n35 ? n56 : n128;
  /*# t80pa.vhd:161:25 */
  assign n137 = n35 ? n57 : n129;
  /*# t80pa.vhd:161:25 */
  assign n138 = n35 ? intcycled_n : n124;
  /*# t80pa.vhd:161:25 */
  assign n139 = n35 ? di_reg : n67;
  /*# t80pa.vhd:161:25 */
  assign n141 = n35 ? 1'b1 : n132;
  /*# t80pa.vhd:161:25 */
  assign n142 = n35 ? a_last : n133;
  /*# t80pa.vhd:154:25 */
  assign n144 = n33 ? 1'b1 : n134;
  /*# t80pa.vhd:154:25 */
  assign n146 = n33 ? 1'b1 : n135;
  /*# t80pa.vhd:154:25 */
  assign n148 = n33 ? 1'b1 : n136;
  /*# t80pa.vhd:154:25 */
  assign n150 = n33 ? 1'b1 : n137;
  /*# t80pa.vhd:154:25 */
  assign n151 = n33 ? intcycled_n : n138;
  /*# t80pa.vhd:154:25 */
  assign n153 = n33 ? 8'b00000000 : n139;
  /*# t80pa.vhd:154:25 */
  assign n155 = n33 ? 1'b0 : n141;
  /*# t80pa.vhd:154:25 */
  assign n156 = n33 ? a_last : n142;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n166 <= n144;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n167 <= n146;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n168 <= n148;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n169 <= n150;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n170 <= n151;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n171 <= n153;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n172 <= n155;
  /*# t80pa.vhd:153:17 */
  always @(posedge CLK)
    n173 <= n156;
endmodule

