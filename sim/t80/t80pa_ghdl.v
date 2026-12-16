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
  wire [7:0] n7597;
  wire [7:0] n7598;
  wire [7:0] n7599;
  wire [7:0] n7600;
  wire [7:0] n7601;
  wire [7:0] n7602;
  wire [7:0] n7603;
  wire [7:0] n7604;
  wire [7:0] n7605;
  wire [7:0] n7606;
  wire [7:0] n7607;
  wire [7:0] n7608;
  wire [7:0] n7609;
  wire [7:0] n7610;
  wire [7:0] n7611;
  wire [7:0] n7612;
  wire [2:0] n7615;
  wire [63:0] n7618;
  wire [2:0] n7621;
  wire [63:0] n7624;
  wire n7625;
  wire n7626;
  wire [63:0] n7627;
  wire [63:0] n7628;
  wire [63:0] n7629;
  wire [63:0] n7630;
  wire [2:0] n7636;
  wire [2:0] n7641;
  wire [2:0] n7646;
  wire [2:0] n7651;
  wire [2:0] n7656;
  wire [2:0] n7661;
  wire [7:0] n7664;
  wire [7:0] n7665;
  wire [15:0] n7666;
  wire [7:0] n7667;
  wire [23:0] n7668;
  wire [7:0] n7669;
  wire [31:0] n7670;
  wire [7:0] n7671;
  wire [39:0] n7672;
  wire [7:0] n7673;
  wire [47:0] n7674;
  wire [7:0] n7675;
  wire [55:0] n7676;
  wire [7:0] n7677;
  wire [63:0] n7678;
  wire [7:0] n7679;
  wire [71:0] n7680;
  wire [7:0] n7681;
  wire [79:0] n7682;
  wire [7:0] n7683;
  wire [87:0] n7684;
  wire [7:0] n7685;
  wire [95:0] n7686;
  wire [7:0] n7687;
  wire [103:0] n7688;
  wire [7:0] n7689;
  wire [111:0] n7690;
  wire [7:0] n7691;
  wire [119:0] n7692;
  wire [7:0] n7693;
  wire [127:0] n7694;
  reg [63:0] n7695;
  reg [63:0] n7696;
  wire n7697;
  wire n7698;
  wire n7699;
  wire n7700;
  wire n7701;
  wire n7702;
  wire n7703;
  wire n7704;
  wire n7705;
  wire n7706;
  wire n7707;
  wire n7708;
  wire n7709;
  wire n7710;
  wire n7711;
  wire n7712;
  wire n7713;
  wire n7714;
  wire [7:0] n7715;
  wire [7:0] n7716;
  wire [7:0] n7717;
  wire [7:0] n7718;
  wire [7:0] n7719;
  wire [7:0] n7720;
  wire [7:0] n7721;
  wire [7:0] n7722;
  wire [7:0] n7723;
  wire [7:0] n7724;
  wire [7:0] n7725;
  wire [7:0] n7726;
  wire [7:0] n7727;
  wire [7:0] n7728;
  wire [7:0] n7729;
  wire [7:0] n7730;
  wire [63:0] n7731;
  wire n7732;
  wire n7733;
  wire n7734;
  wire n7735;
  wire n7736;
  wire n7737;
  wire n7738;
  wire n7739;
  wire n7740;
  wire n7741;
  wire n7742;
  wire n7743;
  wire n7744;
  wire n7745;
  wire n7746;
  wire n7747;
  wire n7748;
  wire n7749;
  wire [7:0] n7750;
  wire [7:0] n7751;
  wire [7:0] n7752;
  wire [7:0] n7753;
  wire [7:0] n7754;
  wire [7:0] n7755;
  wire [7:0] n7756;
  wire [7:0] n7757;
  wire [7:0] n7758;
  wire [7:0] n7759;
  wire [7:0] n7760;
  wire [7:0] n7761;
  wire [7:0] n7762;
  wire [7:0] n7763;
  wire [7:0] n7764;
  wire [7:0] n7765;
  wire [63:0] n7766;
  wire [7:0] n7767;
  wire [7:0] n7768;
  wire [7:0] n7769;
  wire [7:0] n7770;
  wire [7:0] n7771;
  wire [7:0] n7772;
  assign doah = n7767; //(module output)
  assign doal = n7768; //(module output)
  assign dobh = n7769; //(module output)
  assign dobl = n7770; //(module output)
  assign doch = n7771; //(module output)
  assign docl = n7772; //(module output)
  assign dor = n7694; //(module output)
  /*# t80_reg.vhd:101:13 */
  assign regsh = n7695; // (signal)
  /*# t80_reg.vhd:102:13 */
  assign regsl = n7696; // (signal)
  /*# t80_reg.vhd:110:48 */
  assign n7597 = dir[7:0]; // extract
  /*# t80_reg.vhd:111:48 */
  assign n7598 = dir[15:8]; // extract
  /*# t80_reg.vhd:113:48 */
  assign n7599 = dir[23:16]; // extract
  /*# t80_reg.vhd:114:48 */
  assign n7600 = dir[31:24]; // extract
  /*# t80_reg.vhd:116:48 */
  assign n7601 = dir[39:32]; // extract
  /*# t80_reg.vhd:117:48 */
  assign n7602 = dir[47:40]; // extract
  /*# t80_reg.vhd:119:48 */
  assign n7603 = dir[55:48]; // extract
  /*# t80_reg.vhd:120:48 */
  assign n7604 = dir[63:56]; // extract
  /*# t80_reg.vhd:122:48 */
  assign n7605 = dir[71:64]; // extract
  /*# t80_reg.vhd:123:48 */
  assign n7606 = dir[79:72]; // extract
  /*# t80_reg.vhd:125:48 */
  assign n7607 = dir[87:80]; // extract
  /*# t80_reg.vhd:126:48 */
  assign n7608 = dir[95:88]; // extract
  /*# t80_reg.vhd:128:48 */
  assign n7609 = dir[103:96]; // extract
  /*# t80_reg.vhd:129:48 */
  assign n7610 = dir[111:104]; // extract
  /*# t80_reg.vhd:131:48 */
  assign n7611 = dir[119:112]; // extract
  /*# t80_reg.vhd:132:48 */
  assign n7612 = dir[127:120]; // extract
  /*# t80_reg.vhd:135:27 */
  assign n7615 = 3'b111 - addra;
  /*# t80_reg.vhd:133:25 */
  assign n7618 = n7625 ? n7731 : regsh;
  /*# t80_reg.vhd:138:27 */
  assign n7621 = 3'b111 - addra;
  /*# t80_reg.vhd:133:25 */
  assign n7624 = n7626 ? n7766 : regsl;
  /*# t80_reg.vhd:133:25 */
  assign n7625 = weh & cen;
  /*# t80_reg.vhd:133:25 */
  assign n7626 = wel & cen;
  /*# t80_reg.vhd:109:25 */
  assign n7627 = {n7598, n7600, n7602, n7604, n7606, n7608, n7610, n7612};
  /*# t80_reg.vhd:109:25 */
  assign n7628 = dirset ? n7627 : n7618;
  /*# t80_reg.vhd:109:25 */
  assign n7629 = {n7597, n7599, n7601, n7603, n7605, n7607, n7609, n7611};
  /*# t80_reg.vhd:109:25 */
  assign n7630 = dirset ? n7629 : n7624;
  /*# t80_reg.vhd:144:19 */
  assign n7636 = 3'b111 - addra;
  /*# t80_reg.vhd:145:19 */
  assign n7641 = 3'b111 - addra;
  /*# t80_reg.vhd:146:19 */
  assign n7646 = 3'b111 - addrb;
  /*# t80_reg.vhd:147:19 */
  assign n7651 = 3'b111 - addrb;
  /*# t80_reg.vhd:148:19 */
  assign n7656 = 3'b111 - addrc;
  /*# t80_reg.vhd:149:19 */
  assign n7661 = 3'b111 - addrc;
  /*# t80_reg.vhd:150:22 */
  assign n7664 = regsh[7:0]; // extract
  /*# t80_reg.vhd:150:33 */
  assign n7665 = regsl[7:0]; // extract
  /*# t80_reg.vhd:150:26 */
  assign n7666 = {n7664, n7665};
  /*# t80_reg.vhd:150:44 */
  assign n7667 = regsh[15:8]; // extract
  /*# t80_reg.vhd:150:37 */
  assign n7668 = {n7666, n7667};
  /*# t80_reg.vhd:150:55 */
  assign n7669 = regsl[15:8]; // extract
  /*# t80_reg.vhd:150:48 */
  assign n7670 = {n7668, n7669};
  /*# t80_reg.vhd:150:66 */
  assign n7671 = regsh[23:16]; // extract
  /*# t80_reg.vhd:150:59 */
  assign n7672 = {n7670, n7671};
  /*# t80_reg.vhd:150:77 */
  assign n7673 = regsl[23:16]; // extract
  /*# t80_reg.vhd:150:70 */
  assign n7674 = {n7672, n7673};
  /*# t80_reg.vhd:150:88 */
  assign n7675 = regsh[31:24]; // extract
  /*# t80_reg.vhd:150:81 */
  assign n7676 = {n7674, n7675};
  /*# t80_reg.vhd:150:99 */
  assign n7677 = regsl[31:24]; // extract
  /*# t80_reg.vhd:150:92 */
  assign n7678 = {n7676, n7677};
  /*# t80_reg.vhd:150:110 */
  assign n7679 = regsh[39:32]; // extract
  /*# t80_reg.vhd:150:103 */
  assign n7680 = {n7678, n7679};
  /*# t80_reg.vhd:150:121 */
  assign n7681 = regsl[39:32]; // extract
  /*# t80_reg.vhd:150:114 */
  assign n7682 = {n7680, n7681};
  /*# t80_reg.vhd:150:132 */
  assign n7683 = regsh[47:40]; // extract
  /*# t80_reg.vhd:150:125 */
  assign n7684 = {n7682, n7683};
  /*# t80_reg.vhd:150:143 */
  assign n7685 = regsl[47:40]; // extract
  /*# t80_reg.vhd:150:136 */
  assign n7686 = {n7684, n7685};
  /*# t80_reg.vhd:150:154 */
  assign n7687 = regsh[55:48]; // extract
  /*# t80_reg.vhd:150:147 */
  assign n7688 = {n7686, n7687};
  /*# t80_reg.vhd:150:165 */
  assign n7689 = regsl[55:48]; // extract
  /*# t80_reg.vhd:150:158 */
  assign n7690 = {n7688, n7689};
  /*# t80_reg.vhd:150:176 */
  assign n7691 = regsh[63:56]; // extract
  /*# t80_reg.vhd:150:169 */
  assign n7692 = {n7690, n7691};
  /*# t80_reg.vhd:150:187 */
  assign n7693 = regsl[63:56]; // extract
  /*# t80_reg.vhd:150:180 */
  assign n7694 = {n7692, n7693};
  /*# t80_reg.vhd:108:17 */
  always @(posedge clk)
    n7695 <= n7628;
  /*# t80_reg.vhd:108:17 */
  always @(posedge clk)
    n7696 <= n7630;
  /*# t80_reg.vhd:135:21 */
  assign n7697 = n7615[2]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7698 = ~n7697;
  /*# t80_reg.vhd:135:21 */
  assign n7699 = n7615[1]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7700 = ~n7699;
  /*# t80_reg.vhd:135:21 */
  assign n7701 = n7698 & n7700;
  /*# t80_reg.vhd:135:21 */
  assign n7702 = n7698 & n7699;
  /*# t80_reg.vhd:135:21 */
  assign n7703 = n7697 & n7700;
  /*# t80_reg.vhd:135:21 */
  assign n7704 = n7697 & n7699;
  /*# t80_reg.vhd:135:21 */
  assign n7705 = n7615[0]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7706 = ~n7705;
  /*# t80_reg.vhd:135:21 */
  assign n7707 = n7701 & n7706;
  /*# t80_reg.vhd:135:21 */
  assign n7708 = n7701 & n7705;
  /*# t80_reg.vhd:135:21 */
  assign n7709 = n7702 & n7706;
  /*# t80_reg.vhd:135:21 */
  assign n7710 = n7702 & n7705;
  /*# t80_reg.vhd:135:21 */
  assign n7711 = n7703 & n7706;
  /*# t80_reg.vhd:135:21 */
  assign n7712 = n7703 & n7705;
  /*# t80_reg.vhd:135:21 */
  assign n7713 = n7704 & n7706;
  /*# t80_reg.vhd:135:21 */
  assign n7714 = n7704 & n7705;
  /*# t80_reg.vhd:135:21 */
  assign n7715 = regsh[7:0]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7716 = n7707 ? dih : n7715;
  /*# t80_reg.vhd:135:21 */
  assign n7717 = regsh[15:8]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7718 = n7708 ? dih : n7717;
  /*# t80_reg.vhd:135:21 */
  assign n7719 = regsh[23:16]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7720 = n7709 ? dih : n7719;
  /*# t80_reg.vhd:135:21 */
  assign n7721 = regsh[31:24]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7722 = n7710 ? dih : n7721;
  /*# t80_reg.vhd:135:21 */
  assign n7723 = regsh[39:32]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7724 = n7711 ? dih : n7723;
  /*# t80_reg.vhd:135:21 */
  assign n7725 = regsh[47:40]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7726 = n7712 ? dih : n7725;
  /*# t80_reg.vhd:135:21 */
  assign n7727 = regsh[55:48]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7728 = n7713 ? dih : n7727;
  /*# t80_reg.vhd:135:21 */
  assign n7729 = regsh[63:56]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7730 = n7714 ? dih : n7729;
  /*# t80_reg.vhd:135:21 */
  assign n7731 = {n7730, n7728, n7726, n7724, n7722, n7720, n7718, n7716};
  /*# t80_reg.vhd:138:21 */
  assign n7732 = n7621[2]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7733 = ~n7732;
  /*# t80_reg.vhd:138:21 */
  assign n7734 = n7621[1]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7735 = ~n7734;
  /*# t80_reg.vhd:138:21 */
  assign n7736 = n7733 & n7735;
  /*# t80_reg.vhd:138:21 */
  assign n7737 = n7733 & n7734;
  /*# t80_reg.vhd:138:21 */
  assign n7738 = n7732 & n7735;
  /*# t80_reg.vhd:138:21 */
  assign n7739 = n7732 & n7734;
  /*# t80_reg.vhd:138:21 */
  assign n7740 = n7621[0]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7741 = ~n7740;
  /*# t80_reg.vhd:138:21 */
  assign n7742 = n7736 & n7741;
  /*# t80_reg.vhd:138:21 */
  assign n7743 = n7736 & n7740;
  /*# t80_reg.vhd:138:21 */
  assign n7744 = n7737 & n7741;
  /*# t80_reg.vhd:138:21 */
  assign n7745 = n7737 & n7740;
  /*# t80_reg.vhd:138:21 */
  assign n7746 = n7738 & n7741;
  /*# t80_reg.vhd:138:21 */
  assign n7747 = n7738 & n7740;
  /*# t80_reg.vhd:138:21 */
  assign n7748 = n7739 & n7741;
  /*# t80_reg.vhd:138:21 */
  assign n7749 = n7739 & n7740;
  /*# t80_reg.vhd:138:21 */
  assign n7750 = regsl[7:0]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7751 = n7742 ? dil : n7750;
  /*# t80_reg.vhd:138:21 */
  assign n7752 = regsl[15:8]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7753 = n7743 ? dil : n7752;
  /*# t80_reg.vhd:138:21 */
  assign n7754 = regsl[23:16]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7755 = n7744 ? dil : n7754;
  /*# t80_reg.vhd:138:21 */
  assign n7756 = regsl[31:24]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7757 = n7745 ? dil : n7756;
  /*# t80_reg.vhd:138:21 */
  assign n7758 = regsl[39:32]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7759 = n7746 ? dil : n7758;
  /*# t80_reg.vhd:138:21 */
  assign n7760 = regsl[47:40]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7761 = n7747 ? dil : n7760;
  /*# t80_reg.vhd:138:21 */
  assign n7762 = regsl[55:48]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7763 = n7748 ? dil : n7762;
  /*# t80_reg.vhd:138:21 */
  assign n7764 = regsl[63:56]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7765 = n7749 ? dil : n7764;
  /*# t80_reg.vhd:138:21 */
  assign n7766 = {n7765, n7763, n7761, n7759, n7757, n7755, n7753, n7751};
  /*# t80_reg.vhd:144:19 */
  assign n7767 = regsh[n7636 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:145:19 */
  assign n7768 = regsl[n7641 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:146:19 */
  assign n7769 = regsh[n7646 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:147:19 */
  assign n7770 = regsl[n7651 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:148:19 */
  assign n7771 = regsh[n7656 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:149:19 */
  assign n7772 = regsl[n7661 * 8 +: 8]; //(Bmux)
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
  wire [2:0] n7003;
  wire n7006;
  wire n7009;
  wire n7012;
  wire n7015;
  wire n7018;
  wire n7021;
  wire n7024;
  wire [6:0] n7026;
  reg [7:0] n7027;
  wire n7028;
  wire n7029;
  wire n7030;
  wire n7031;
  wire [3:0] n7033;
  wire [3:0] n7034;
  wire n7035;
  wire n7036;
  wire n7037;
  wire n7038;
  wire n7039;
  wire [3:0] n7044;
  wire [3:0] n7045;
  wire [4:0] n7048;
  wire [5:0] n7049;
  wire [4:0] n7051;
  wire [5:0] n7053;
  wire [5:0] n7054;
  wire n7056;
  wire [3:0] n7057;
  wire [2:0] n7059;
  wire [2:0] n7060;
  wire n7061;
  wire [2:0] n7066;
  wire [2:0] n7067;
  wire [3:0] n7070;
  wire [4:0] n7071;
  wire [3:0] n7073;
  wire [4:0] n7075;
  wire [4:0] n7076;
  wire n7078;
  wire [2:0] n7079;
  wire n7081;
  wire n7082;
  wire n7083;
  wire n7088;
  wire n7089;
  wire [1:0] n7092;
  wire [2:0] n7093;
  wire [1:0] n7095;
  wire [2:0] n7097;
  wire [2:0] n7098;
  wire n7100;
  wire n7101;
  wire n7104;
  wire [2:0] n7112;
  wire n7114;
  wire n7116;
  wire n7117;
  wire n7119;
  wire n7120;
  wire n7122;
  wire n7124;
  wire n7125;
  wire n7127;
  wire n7128;
  wire [7:0] n7129;
  wire n7132;
  wire [7:0] n7133;
  wire n7136;
  wire [7:0] n7137;
  wire [3:0] n7139;
  reg n7140;
  reg n7141;
  wire n7142;
  reg n7143;
  reg n7144;
  reg [7:0] n7145;
  wire [2:0] n7146;
  wire n7148;
  wire n7149;
  wire n7150;
  wire n7151;
  wire n7152;
  wire n7153;
  wire n7154;
  wire n7156;
  wire n7158;
  wire n7159;
  wire n7161;
  wire n7162;
  wire [2:0] n7163;
  wire n7165;
  wire n7167;
  wire n7168;
  wire n7170;
  wire n7171;
  wire n7173;
  wire n7174;
  wire n7176;
  wire n7177;
  wire n7178;
  wire n7179;
  wire n7180;
  wire n7181;
  wire n7182;
  wire n7183;
  wire n7184;
  wire n7185;
  wire n7186;
  wire n7187;
  wire n7188;
  wire n7189;
  wire n7190;
  wire n7191;
  wire n7192;
  wire n7193;
  reg n7194;
  wire n7195;
  wire n7196;
  wire n7197;
  wire [1:0] n7198;
  wire n7199;
  wire [1:0] n7200;
  wire [1:0] n7201;
  wire n7203;
  wire n7205;
  wire n7206;
  wire n7208;
  wire n7209;
  wire n7211;
  wire n7212;
  wire n7214;
  wire n7215;
  wire n7217;
  wire n7218;
  wire n7220;
  wire n7221;
  wire n7223;
  wire n7224;
  wire n7225;
  wire n7228;
  wire n7229;
  wire [8:0] n7230;
  wire [3:0] n7231;
  wire [30:0] n7232;
  wire n7234;
  wire n7235;
  wire n7236;
  wire [8:0] n7237;
  wire [3:0] n7238;
  wire [30:0] n7239;
  wire n7241;
  wire n7244;
  wire [8:0] n7245;
  wire [8:0] n7247;
  wire n7248;
  wire [8:0] n7249;
  wire [8:0] n7250;
  wire [4:0] n7251;
  wire [30:0] n7252;
  wire n7254;
  wire n7255;
  wire n7256;
  wire [8:0] n7258;
  wire [8:0] n7259;
  wire [8:0] n7260;
  wire [3:0] n7261;
  wire [30:0] n7262;
  wire n7264;
  wire n7265;
  wire n7266;
  wire [8:0] n7267;
  wire [3:0] n7268;
  wire [30:0] n7269;
  wire n7271;
  wire n7273;
  wire [8:0] n7274;
  wire [7:0] n7275;
  wire [7:0] n7277;
  wire n7278;
  wire [7:0] n7279;
  wire [30:0] n7280;
  wire n7282;
  wire n7283;
  wire n7284;
  wire [8:0] n7285;
  wire [8:0] n7287;
  wire [8:0] n7288;
  wire [8:0] n7289;
  wire n7290;
  wire [8:0] n7291;
  wire n7292;
  wire n7293;
  wire n7294;
  wire n7295;
  wire n7296;
  wire [7:0] n7297;
  wire [7:0] n7298;
  wire n7300;
  wire n7303;
  wire n7304;
  wire n7305;
  wire n7306;
  wire n7307;
  wire n7308;
  wire n7309;
  wire n7310;
  wire n7311;
  wire n7312;
  wire n7313;
  wire n7314;
  wire n7315;
  wire n7316;
  wire n7317;
  wire n7318;
  wire n7319;
  wire n7320;
  wire n7322;
  wire [3:0] n7323;
  wire n7324;
  wire [3:0] n7325;
  wire [3:0] n7326;
  wire [3:0] n7327;
  wire [7:0] n7330;
  wire n7331;
  wire [7:0] n7332;
  wire n7333;
  wire [7:0] n7335;
  wire n7336;
  wire n7339;
  wire [7:0] n7340;
  wire n7341;
  wire [7:0] n7342;
  wire n7343;
  wire [7:0] n7344;
  wire n7345;
  wire n7346;
  wire [7:0] n7347;
  wire n7348;
  wire n7349;
  wire [7:0] n7350;
  wire n7351;
  wire n7352;
  wire [7:0] n7353;
  wire n7354;
  wire n7355;
  wire [7:0] n7356;
  wire n7357;
  wire n7358;
  wire [7:0] n7359;
  wire n7360;
  wire n7361;
  wire [7:0] n7362;
  wire n7363;
  wire n7364;
  wire n7365;
  wire n7367;
  wire n7369;
  wire n7370;
  wire [7:0] n7371;
  wire n7372;
  wire n7374;
  wire n7379;
  wire n7380;
  wire [2:0] n7383;
  wire n7385;
  wire n7387;
  wire n7388;
  wire n7389;
  wire n7390;
  wire n7391;
  wire n7392;
  wire n7393;
  wire n7394;
  wire n7396;
  wire [7:0] n7397;
  wire n7399;
  wire [7:0] n7400;
  wire [7:0] n7401;
  wire n7403;
  wire [2:0] n7404;
  wire [6:0] n7405;
  wire n7406;
  wire n7407;
  wire n7409;
  wire [6:0] n7410;
  wire n7411;
  wire n7412;
  wire n7414;
  wire [6:0] n7415;
  wire n7416;
  wire n7417;
  wire n7419;
  wire [6:0] n7420;
  wire n7421;
  wire n7422;
  wire n7424;
  wire [6:0] n7425;
  wire n7427;
  wire n7429;
  wire [6:0] n7430;
  wire n7432;
  wire n7434;
  wire [6:0] n7435;
  wire n7436;
  wire n7437;
  wire n7439;
  wire [6:0] n7440;
  wire n7442;
  wire [6:0] n7443;
  reg n7444;
  wire n7445;
  wire n7446;
  wire n7447;
  wire n7448;
  reg n7449;
  wire [5:0] n7450;
  wire [5:0] n7451;
  wire [5:0] n7452;
  wire [5:0] n7453;
  wire [5:0] n7454;
  wire [5:0] n7455;
  wire [5:0] n7456;
  wire [5:0] n7457;
  reg [5:0] n7458;
  wire n7459;
  wire n7460;
  wire n7461;
  wire n7462;
  reg n7463;
  wire [7:0] n7466;
  wire n7467;
  wire [7:0] n7468;
  wire n7469;
  wire [7:0] n7470;
  wire n7471;
  wire [7:0] n7473;
  wire n7474;
  wire n7477;
  wire [7:0] n7478;
  wire n7479;
  wire [7:0] n7480;
  wire n7481;
  wire n7482;
  wire [7:0] n7483;
  wire n7484;
  wire n7485;
  wire [7:0] n7486;
  wire n7487;
  wire n7488;
  wire [7:0] n7489;
  wire n7490;
  wire n7491;
  wire [7:0] n7492;
  wire n7493;
  wire n7494;
  wire [7:0] n7495;
  wire n7496;
  wire n7497;
  wire [7:0] n7498;
  wire n7499;
  wire n7500;
  wire n7501;
  wire n7503;
  wire n7504;
  wire n7505;
  wire n7506;
  wire [1:0] n7507;
  wire n7508;
  wire [1:0] n7509;
  wire [1:0] n7510;
  wire n7512;
  wire [6:0] n7513;
  wire n7514;
  reg n7515;
  wire n7516;
  reg n7517;
  wire n7518;
  reg n7519;
  wire n7520;
  reg n7521;
  wire n7522;
  reg n7523;
  wire n7524;
  reg n7525;
  wire n7526;
  wire n7527;
  wire n7528;
  reg n7529;
  wire n7530;
  wire n7531;
  wire n7532;
  reg n7533;
  wire n7541;
  wire n7542;
  wire n7543;
  wire n7544;
  wire n7545;
  wire n7546;
  reg n7548;
  wire [2:0] n7549;
  wire [2:0] n7550;
  wire [2:0] n7551;
  wire [2:0] n7552;
  wire [2:0] n7553;
  wire [2:0] n7554;
  wire [2:0] n7555;
  reg [2:0] n7557;
  wire [2:0] n7558;
  wire [2:0] n7559;
  wire [2:0] n7560;
  wire [2:0] n7561;
  wire [2:0] n7562;
  wire [2:0] n7563;
  wire [2:0] n7564;
  reg [2:0] n7566;
  wire n7567;
  wire n7568;
  wire n7569;
  wire n7570;
  wire n7571;
  wire n7572;
  reg n7574;
  wire [7:0] n7582;
  wire [7:0] n7585;
  wire [7:0] n7586;
  assign q = n7582; //(module output)
  assign f_out = n7586; //(module output)
  /*# t80_alu.vhd:124:13 */
  assign usecarry = n7031; // (signal)
  /*# t80_alu.vhd:125:13 */
  assign carry7_v = n7078; // (signal)
  /*# t80_alu.vhd:126:13 */
  assign overflow_v = n7104; // (signal)
  /*# t80_alu.vhd:127:13 */
  assign halfcarry_v = n7056; // (signal)
  /*# t80_alu.vhd:128:13 */
  assign carry_v = n7100; // (signal)
  /*# t80_alu.vhd:129:13 */
  assign q_v = n7585; // (signal)
  /*# t80_alu.vhd:131:13 */
  assign bitmask = n7027; // (signal)
  /*# t80_alu.vhd:135:12 */
  assign n7003 = ir[5:3]; // extract
  /*# t80_alu.vhd:135:54 */
  assign n7006 = n7003 == 3'b000;
  /*# t80_alu.vhd:136:48 */
  assign n7009 = n7003 == 3'b001;
  /*# t80_alu.vhd:137:48 */
  assign n7012 = n7003 == 3'b010;
  /*# t80_alu.vhd:138:48 */
  assign n7015 = n7003 == 3'b011;
  /*# t80_alu.vhd:139:48 */
  assign n7018 = n7003 == 3'b100;
  /*# t80_alu.vhd:140:48 */
  assign n7021 = n7003 == 3'b101;
  /*# t80_alu.vhd:141:48 */
  assign n7024 = n7003 == 3'b110;
  /*# t80_alu.vhd:135:5 */
  assign n7026 = {n7024, n7021, n7018, n7015, n7012, n7009, n7006};
  /*# t80_alu.vhd:135:5 */
  always @*
    case (n7026)
      7'b1000000: n7027 = 8'b01000000;
      7'b0100000: n7027 = 8'b00100000;
      7'b0010000: n7027 = 8'b00010000;
      7'b0001000: n7027 = 8'b00001000;
      7'b0000100: n7027 = 8'b00000100;
      7'b0000010: n7027 = 8'b00000010;
      7'b0000001: n7027 = 8'b00000001;
      default: n7027 = 8'b10000000;
    endcase
  /*# t80_alu.vhd:144:27 */
  assign n7028 = alu_op[2]; // extract
  /*# t80_alu.vhd:144:17 */
  assign n7029 = ~n7028;
  /*# t80_alu.vhd:144:41 */
  assign n7030 = alu_op[0]; // extract
  /*# t80_alu.vhd:144:31 */
  assign n7031 = n7029 & n7030;
  /*# t80_alu.vhd:145:16 */
  assign n7033 = busa[3:0]; // extract
  /*# t80_alu.vhd:145:34 */
  assign n7034 = busb[3:0]; // extract
  /*# t80_alu.vhd:145:54 */
  assign n7035 = alu_op[1]; // extract
  /*# t80_alu.vhd:145:65 */
  assign n7036 = alu_op[1]; // extract
  /*# t80_alu.vhd:145:91 */
  assign n7037 = f_in[0]; // extract
  /*# t80_alu.vhd:145:83 */
  assign n7038 = usecarry & n7037;
  /*# t80_alu.vhd:145:69 */
  assign n7039 = n7036 ^ n7038;
  /*# t80_alu.vhd:114:20 */
  assign n7044 = ~n7034;
  /*# t80_alu.vhd:113:9 */
  assign n7045 = n7035 ? n7044 : n7034;
  /*# t80_alu.vhd:118:31 */
  assign n7048 = {1'b0, n7033};
  /*# t80_alu.vhd:118:35 */
  assign n7049 = {n7048, n7039};
  /*# t80_alu.vhd:118:62 */
  assign n7051 = {1'b0, n7045};
  /*# t80_alu.vhd:118:68 */
  assign n7053 = {n7051, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7054 = n7049 + n7053;
  /*# t80_alu.vhd:119:23 */
  assign n7056 = n7054[5]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7057 = n7054[4:1]; // extract
  /*# t80_alu.vhd:146:16 */
  assign n7059 = busa[6:4]; // extract
  /*# t80_alu.vhd:146:34 */
  assign n7060 = busb[6:4]; // extract
  /*# t80_alu.vhd:146:54 */
  assign n7061 = alu_op[1]; // extract
  /*# t80_alu.vhd:114:20 */
  assign n7066 = ~n7060;
  /*# t80_alu.vhd:113:9 */
  assign n7067 = n7061 ? n7066 : n7060;
  /*# t80_alu.vhd:118:31 */
  assign n7070 = {1'b0, n7059};
  /*# t80_alu.vhd:118:35 */
  assign n7071 = {n7070, halfcarry_v};
  /*# t80_alu.vhd:118:62 */
  assign n7073 = {1'b0, n7067};
  /*# t80_alu.vhd:118:68 */
  assign n7075 = {n7073, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7076 = n7071 + n7075;
  /*# t80_alu.vhd:119:23 */
  assign n7078 = n7076[4]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7079 = n7076[3:1]; // extract
  /*# t80_alu.vhd:147:16 */
  assign n7081 = busa[7]; // extract
  /*# t80_alu.vhd:147:34 */
  assign n7082 = busb[7]; // extract
  /*# t80_alu.vhd:147:54 */
  assign n7083 = alu_op[1]; // extract
  /*# t80_alu.vhd:114:20 */
  assign n7088 = ~n7082;
  /*# t80_alu.vhd:113:9 */
  assign n7089 = n7083 ? n7088 : n7082;
  /*# t80_alu.vhd:118:31 */
  assign n7092 = {1'b0, n7081};
  /*# t80_alu.vhd:118:35 */
  assign n7093 = {n7092, carry7_v};
  /*# t80_alu.vhd:118:62 */
  assign n7095 = {1'b0, n7089};
  /*# t80_alu.vhd:118:68 */
  assign n7097 = {n7095, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7098 = n7093 + n7097;
  /*# t80_alu.vhd:119:23 */
  assign n7100 = n7098[2]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7101 = n7098[1]; // extract
  /*# t80_alu.vhd:155:47 */
  assign n7104 = carry_v ^ carry7_v;
  /*# t80_alu.vhd:170:24 */
  assign n7112 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:171:13 */
  assign n7114 = n7112 == 3'b000;
  /*# t80_alu.vhd:171:24 */
  assign n7116 = n7112 == 3'b001;
  /*# t80_alu.vhd:171:24 */
  assign n7117 = n7114 | n7116;
  /*# t80_alu.vhd:179:34 */
  assign n7119 = ~carry_v;
  /*# t80_alu.vhd:180:34 */
  assign n7120 = ~halfcarry_v;
  /*# t80_alu.vhd:176:13 */
  assign n7122 = n7112 == 3'b010;
  /*# t80_alu.vhd:176:24 */
  assign n7124 = n7112 == 3'b011;
  /*# t80_alu.vhd:176:24 */
  assign n7125 = n7122 | n7124;
  /*# t80_alu.vhd:176:32 */
  assign n7127 = n7112 == 3'b111;
  /*# t80_alu.vhd:176:32 */
  assign n7128 = n7125 | n7127;
  /*# t80_alu.vhd:183:41 */
  assign n7129 = busa & busb;
  /*# t80_alu.vhd:182:13 */
  assign n7132 = n7112 == 3'b100;
  /*# t80_alu.vhd:186:41 */
  assign n7133 = busa ^ busb;
  /*# t80_alu.vhd:185:13 */
  assign n7136 = n7112 == 3'b101;
  /*# t80_alu.vhd:189:41 */
  assign n7137 = busa | busb;
  /*# t80_alu.vhd:170:13 */
  assign n7139 = {n7136, n7132, n7128, n7117};
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7139)
      4'b1000: n7140 = 1'b0;
      4'b0100: n7140 = 1'b0;
      4'b0010: n7140 = n7119;
      4'b0001: n7140 = carry_v;
      default: n7140 = 1'b0;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7139)
      4'b1000: n7141 = 1'b0;
      4'b0100: n7141 = 1'b0;
      4'b0010: n7141 = 1'b1;
      4'b0001: n7141 = 1'b0;
      default: n7141 = 1'b0;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7142 = f_in[2]; // extract
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7139)
      4'b1000: n7143 = n7142;
      4'b0100: n7143 = n7142;
      4'b0010: n7143 = overflow_v;
      4'b0001: n7143 = overflow_v;
      default: n7143 = n7142;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7139)
      4'b1000: n7144 = 1'b0;
      4'b0100: n7144 = 1'b1;
      4'b0010: n7144 = n7120;
      4'b0001: n7144 = halfcarry_v;
      default: n7144 = 1'b0;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7139)
      4'b1000: n7145 = n7133;
      4'b0100: n7145 = n7129;
      4'b0010: n7145 = q_v;
      4'b0001: n7145 = q_v;
      default: n7145 = n7137;
    endcase
  /*# t80_alu.vhd:192:22 */
  assign n7146 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:192:35 */
  assign n7148 = n7146 == 3'b111;
  /*# t80_alu.vhd:193:42 */
  assign n7149 = busb[3]; // extract
  /*# t80_alu.vhd:194:42 */
  assign n7150 = busb[5]; // extract
  /*# t80_alu.vhd:196:37 */
  assign n7151 = n7145[3]; // extract
  /*# t80_alu.vhd:197:37 */
  assign n7152 = n7145[5]; // extract
  /*# t80_alu.vhd:192:13 */
  assign n7153 = n7148 ? n7149 : n7151;
  /*# t80_alu.vhd:192:13 */
  assign n7154 = n7148 ? n7150 : n7152;
  /*# t80_alu.vhd:199:32 */
  assign n7156 = n7145 == 8'b00000000;
  /*# t80_alu.vhd:202:42 */
  assign n7158 = f_in[6]; // extract
  /*# t80_alu.vhd:201:17 */
  assign n7159 = z16 ? n7158 : 1'b1;
  /*# t80_alu.vhd:199:13 */
  assign n7161 = n7156 ? n7159 : 1'b0;
  /*# t80_alu.vhd:207:33 */
  assign n7162 = n7145[7]; // extract
  /*# t80_alu.vhd:208:24 */
  assign n7163 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:209:13 */
  assign n7165 = n7163 == 3'b000;
  /*# t80_alu.vhd:209:24 */
  assign n7167 = n7163 == 3'b001;
  /*# t80_alu.vhd:209:24 */
  assign n7168 = n7165 | n7167;
  /*# t80_alu.vhd:209:32 */
  assign n7170 = n7163 == 3'b010;
  /*# t80_alu.vhd:209:32 */
  assign n7171 = n7168 | n7170;
  /*# t80_alu.vhd:209:40 */
  assign n7173 = n7163 == 3'b011;
  /*# t80_alu.vhd:209:40 */
  assign n7174 = n7171 | n7173;
  /*# t80_alu.vhd:209:48 */
  assign n7176 = n7163 == 3'b111;
  /*# t80_alu.vhd:209:48 */
  assign n7177 = n7174 | n7176;
  /*# t80_alu.vhd:211:42 */
  assign n7178 = n7145[0]; // extract
  /*# t80_alu.vhd:211:53 */
  assign n7179 = n7145[1]; // extract
  /*# t80_alu.vhd:211:46 */
  assign n7180 = n7178 ^ n7179;
  /*# t80_alu.vhd:211:64 */
  assign n7181 = n7145[2]; // extract
  /*# t80_alu.vhd:211:57 */
  assign n7182 = n7180 ^ n7181;
  /*# t80_alu.vhd:211:75 */
  assign n7183 = n7145[3]; // extract
  /*# t80_alu.vhd:211:68 */
  assign n7184 = n7182 ^ n7183;
  /*# t80_alu.vhd:212:24 */
  assign n7185 = n7145[4]; // extract
  /*# t80_alu.vhd:211:79 */
  assign n7186 = n7184 ^ n7185;
  /*# t80_alu.vhd:212:35 */
  assign n7187 = n7145[5]; // extract
  /*# t80_alu.vhd:212:28 */
  assign n7188 = n7186 ^ n7187;
  /*# t80_alu.vhd:212:46 */
  assign n7189 = n7145[6]; // extract
  /*# t80_alu.vhd:212:39 */
  assign n7190 = n7188 ^ n7189;
  /*# t80_alu.vhd:212:57 */
  assign n7191 = n7145[7]; // extract
  /*# t80_alu.vhd:212:50 */
  assign n7192 = n7190 ^ n7191;
  /*# t80_alu.vhd:211:34 */
  assign n7193 = ~n7192;
  /*# t80_alu.vhd:208:13 */
  always @*
    case (n7177)
      1'b1: n7194 = n7143;
      default: n7194 = n7193;
    endcase
  /*# t80_alu.vhd:215:38 */
  assign n7195 = f_in[7]; // extract
  /*# t80_alu.vhd:216:38 */
  assign n7196 = f_in[6]; // extract
  /*# t80_alu.vhd:217:38 */
  assign n7197 = f_in[2]; // extract
  /*# t80_alu.vhd:214:13 */
  assign n7198 = {n7195, n7196};
  /*# t80_alu.vhd:214:13 */
  assign n7199 = arith16 ? n7197 : n7194;
  /*# t80_alu.vhd:98:9 */
  assign n7200 = {n7162, n7161};
  /*# t80_alu.vhd:214:13 */
  assign n7201 = arith16 ? n7198 : n7200;
  /*# t80_alu.vhd:167:9 */
  assign n7203 = alu_op == 4'b0000;
  /*# t80_alu.vhd:167:21 */
  assign n7205 = alu_op == 4'b0001;
  /*# t80_alu.vhd:167:21 */
  assign n7206 = n7203 | n7205;
  /*# t80_alu.vhd:167:30 */
  assign n7208 = alu_op == 4'b0010;
  /*# t80_alu.vhd:167:30 */
  assign n7209 = n7206 | n7208;
  /*# t80_alu.vhd:167:40 */
  assign n7211 = alu_op == 4'b0011;
  /*# t80_alu.vhd:167:40 */
  assign n7212 = n7209 | n7211;
  /*# t80_alu.vhd:167:49 */
  assign n7214 = alu_op == 4'b0100;
  /*# t80_alu.vhd:167:49 */
  assign n7215 = n7212 | n7214;
  /*# t80_alu.vhd:167:58 */
  assign n7217 = alu_op == 4'b0101;
  /*# t80_alu.vhd:167:58 */
  assign n7218 = n7215 | n7217;
  /*# t80_alu.vhd:167:67 */
  assign n7220 = alu_op == 4'b0110;
  /*# t80_alu.vhd:167:67 */
  assign n7221 = n7218 | n7220;
  /*# t80_alu.vhd:167:76 */
  assign n7223 = alu_op == 4'b0111;
  /*# t80_alu.vhd:167:76 */
  assign n7224 = n7221 | n7223;
  /*# t80_alu.vhd:221:34 */
  assign n7225 = f_in[4]; // extract
  /*# t80_alu.vhd:225:20 */
  assign n7228 = f_in[1]; // extract
  /*# t80_alu.vhd:225:29 */
  assign n7229 = ~n7228;
  /*# t80_alu.vhd:161:18 */
  assign n7230 = {1'b0, busa};
  /*# t80_alu.vhd:228:25 */
  assign n7231 = n7230[3:0]; // extract
  /*# t80_alu.vhd:228:38 */
  assign n7232 = {27'b0, n7231};  // uext
  /*# t80_alu.vhd:228:38 */
  assign n7234 = $unsigned(n7232) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:228:49 */
  assign n7235 = f_in[4]; // extract
  /*# t80_alu.vhd:228:42 */
  assign n7236 = n7234 | n7235;
  /*# t80_alu.vhd:161:18 */
  assign n7237 = {1'b0, busa};
  /*# t80_alu.vhd:229:30 */
  assign n7238 = n7237[3:0]; // extract
  /*# t80_alu.vhd:229:43 */
  assign n7239 = {27'b0, n7238};  // uext
  /*# t80_alu.vhd:229:43 */
  assign n7241 = $unsigned(n7239) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:229:21 */
  assign n7244 = n7241 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:161:18 */
  assign n7245 = {1'b0, busa};
  /*# t80_alu.vhd:234:36 */
  assign n7247 = n7245 + 9'b000000110;
  /*# t80_alu.vhd:228:17 */
  assign n7248 = n7236 ? n7244 : n7225;
  /*# t80_alu.vhd:161:18 */
  assign n7249 = {1'b0, busa};
  /*# t80_alu.vhd:228:17 */
  assign n7250 = n7236 ? n7247 : n7249;
  /*# t80_alu.vhd:237:25 */
  assign n7251 = n7250[8:4]; // extract
  /*# t80_alu.vhd:237:38 */
  assign n7252 = {26'b0, n7251};  // uext
  /*# t80_alu.vhd:237:38 */
  assign n7254 = $unsigned(n7252) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:237:49 */
  assign n7255 = f_in[0]; // extract
  /*# t80_alu.vhd:237:42 */
  assign n7256 = n7254 | n7255;
  /*# t80_alu.vhd:238:36 */
  assign n7258 = n7250 + 9'b001100000;
  /*# t80_alu.vhd:237:17 */
  assign n7259 = n7256 ? n7258 : n7250;
  /*# t80_alu.vhd:161:18 */
  assign n7260 = {1'b0, busa};
  /*# t80_alu.vhd:242:25 */
  assign n7261 = n7260[3:0]; // extract
  /*# t80_alu.vhd:242:38 */
  assign n7262 = {27'b0, n7261};  // uext
  /*# t80_alu.vhd:242:38 */
  assign n7264 = $unsigned(n7262) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:242:49 */
  assign n7265 = f_in[4]; // extract
  /*# t80_alu.vhd:242:42 */
  assign n7266 = n7264 | n7265;
  /*# t80_alu.vhd:161:18 */
  assign n7267 = {1'b0, busa};
  /*# t80_alu.vhd:243:29 */
  assign n7268 = n7267[3:0]; // extract
  /*# t80_alu.vhd:243:42 */
  assign n7269 = {27'b0, n7268};  // uext
  /*# t80_alu.vhd:243:42 */
  assign n7271 = $unsigned(n7269) > $unsigned(31'b0000000000000000000000000000101);
  /*# t80_alu.vhd:242:17 */
  assign n7273 = n7278 ? 1'b0 : n7225;
  /*# t80_alu.vhd:161:18 */
  assign n7274 = {1'b0, busa};
  /*# t80_alu.vhd:246:47 */
  assign n7275 = n7274[7:0]; // extract
  /*# t80_alu.vhd:246:60 */
  assign n7277 = n7275 - 8'b00000110;
  /*# t80_alu.vhd:242:17 */
  assign n7278 = n7271 & n7266;
  /*# t80_alu.vhd:242:17 */
  assign n7279 = n7266 ? n7277 : busa;
  /*# t80_alu.vhd:248:35 */
  assign n7280 = {23'b0, busa};  // uext
  /*# t80_alu.vhd:248:35 */
  assign n7282 = $unsigned(n7280) > $unsigned(31'b0000000000000000000000010011001);
  /*# t80_alu.vhd:248:48 */
  assign n7283 = f_in[0]; // extract
  /*# t80_alu.vhd:248:41 */
  assign n7284 = n7282 | n7283;
  /*# t80_alu.vhd:161:18 */
  assign n7285 = {1'b0, n7279};
  /*# t80_alu.vhd:249:36 */
  assign n7287 = n7285 - 9'b101100000;
  /*# t80_alu.vhd:161:18 */
  assign n7288 = {1'b0, n7279};
  /*# t80_alu.vhd:248:17 */
  assign n7289 = n7284 ? n7287 : n7288;
  /*# t80_alu.vhd:225:13 */
  assign n7290 = n7229 ? n7248 : n7273;
  /*# t80_alu.vhd:225:13 */
  assign n7291 = n7229 ? n7259 : n7289;
  /*# t80_alu.vhd:252:35 */
  assign n7292 = n7291[3]; // extract
  /*# t80_alu.vhd:253:35 */
  assign n7293 = n7291[5]; // extract
  /*# t80_alu.vhd:254:34 */
  assign n7294 = f_in[0]; // extract
  /*# t80_alu.vhd:254:51 */
  assign n7295 = n7291[8]; // extract
  /*# t80_alu.vhd:254:43 */
  assign n7296 = n7294 | n7295;
  /*# t80_alu.vhd:255:42 */
  assign n7297 = n7291[7:0]; // extract
  /*# t80_alu.vhd:256:21 */
  assign n7298 = n7291[7:0]; // extract
  /*# t80_alu.vhd:256:34 */
  assign n7300 = n7298 == 8'b00000000;
  /*# t80_alu.vhd:256:13 */
  assign n7303 = n7300 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:261:35 */
  assign n7304 = n7291[7]; // extract
  /*# t80_alu.vhd:262:40 */
  assign n7305 = n7291[0]; // extract
  /*# t80_alu.vhd:262:53 */
  assign n7306 = n7291[1]; // extract
  /*# t80_alu.vhd:262:44 */
  assign n7307 = n7305 ^ n7306;
  /*# t80_alu.vhd:262:66 */
  assign n7308 = n7291[2]; // extract
  /*# t80_alu.vhd:262:57 */
  assign n7309 = n7307 ^ n7308;
  /*# t80_alu.vhd:262:79 */
  assign n7310 = n7291[3]; // extract
  /*# t80_alu.vhd:262:70 */
  assign n7311 = n7309 ^ n7310;
  /*# t80_alu.vhd:263:22 */
  assign n7312 = n7291[4]; // extract
  /*# t80_alu.vhd:262:83 */
  assign n7313 = n7311 ^ n7312;
  /*# t80_alu.vhd:263:35 */
  assign n7314 = n7291[5]; // extract
  /*# t80_alu.vhd:263:26 */
  assign n7315 = n7313 ^ n7314;
  /*# t80_alu.vhd:263:48 */
  assign n7316 = n7291[6]; // extract
  /*# t80_alu.vhd:263:39 */
  assign n7317 = n7315 ^ n7316;
  /*# t80_alu.vhd:263:61 */
  assign n7318 = n7291[7]; // extract
  /*# t80_alu.vhd:263:52 */
  assign n7319 = n7317 ^ n7318;
  /*# t80_alu.vhd:262:30 */
  assign n7320 = ~n7319;
  /*# t80_alu.vhd:219:9 */
  assign n7322 = alu_op == 4'b1100;
  /*# t80_alu.vhd:266:36 */
  assign n7323 = busa[7:4]; // extract
  /*# t80_alu.vhd:267:22 */
  assign n7324 = alu_op[0]; // extract
  /*# t80_alu.vhd:268:40 */
  assign n7325 = busb[7:4]; // extract
  /*# t80_alu.vhd:270:40 */
  assign n7326 = busb[3:0]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7327 = n7324 ? n7325 : n7326;
  /*# t80_alu.vhd:160:18 */
  assign n7330 = {n7323, n7327};
  /*# t80_alu.vhd:274:33 */
  assign n7331 = n7330[3]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7332 = {n7323, n7327};
  /*# t80_alu.vhd:275:33 */
  assign n7333 = n7332[5]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7335 = {n7323, n7327};
  /*# t80_alu.vhd:276:32 */
  assign n7336 = n7335 == 8'b00000000;
  /*# t80_alu.vhd:276:13 */
  assign n7339 = n7336 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:160:18 */
  assign n7340 = {n7323, n7327};
  /*# t80_alu.vhd:281:33 */
  assign n7341 = n7340[7]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7342 = {n7323, n7327};
  /*# t80_alu.vhd:282:38 */
  assign n7343 = n7342[0]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7344 = {n7323, n7327};
  /*# t80_alu.vhd:282:49 */
  assign n7345 = n7344[1]; // extract
  /*# t80_alu.vhd:282:42 */
  assign n7346 = n7343 ^ n7345;
  /*# t80_alu.vhd:160:18 */
  assign n7347 = {n7323, n7327};
  /*# t80_alu.vhd:282:60 */
  assign n7348 = n7347[2]; // extract
  /*# t80_alu.vhd:282:53 */
  assign n7349 = n7346 ^ n7348;
  /*# t80_alu.vhd:160:18 */
  assign n7350 = {n7323, n7327};
  /*# t80_alu.vhd:282:71 */
  assign n7351 = n7350[3]; // extract
  /*# t80_alu.vhd:282:64 */
  assign n7352 = n7349 ^ n7351;
  /*# t80_alu.vhd:160:18 */
  assign n7353 = {n7323, n7327};
  /*# t80_alu.vhd:283:20 */
  assign n7354 = n7353[4]; // extract
  /*# t80_alu.vhd:282:75 */
  assign n7355 = n7352 ^ n7354;
  /*# t80_alu.vhd:160:18 */
  assign n7356 = {n7323, n7327};
  /*# t80_alu.vhd:283:31 */
  assign n7357 = n7356[5]; // extract
  /*# t80_alu.vhd:283:24 */
  assign n7358 = n7355 ^ n7357;
  /*# t80_alu.vhd:160:18 */
  assign n7359 = {n7323, n7327};
  /*# t80_alu.vhd:283:42 */
  assign n7360 = n7359[6]; // extract
  /*# t80_alu.vhd:283:35 */
  assign n7361 = n7358 ^ n7360;
  /*# t80_alu.vhd:160:18 */
  assign n7362 = {n7323, n7327};
  /*# t80_alu.vhd:283:53 */
  assign n7363 = n7362[7]; // extract
  /*# t80_alu.vhd:283:46 */
  assign n7364 = n7361 ^ n7363;
  /*# t80_alu.vhd:282:30 */
  assign n7365 = ~n7364;
  /*# t80_alu.vhd:264:9 */
  assign n7367 = alu_op == 4'b1101;
  /*# t80_alu.vhd:264:21 */
  assign n7369 = alu_op == 4'b1110;
  /*# t80_alu.vhd:264:21 */
  assign n7370 = n7367 | n7369;
  /*# t80_alu.vhd:286:37 */
  assign n7371 = busb & bitmask;
  /*# t80_alu.vhd:287:33 */
  assign n7372 = n7371[7]; // extract
  /*# t80_alu.vhd:288:32 */
  assign n7374 = n7371 == 8'b00000000;
  /*# t80_alu.vhd:288:13 */
  assign n7379 = n7374 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:288:13 */
  assign n7380 = n7374 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:297:30 */
  assign n7383 = ir[2:0]; // extract
  /*# t80_alu.vhd:297:43 */
  assign n7385 = n7383 == 3'b110;
  /*# t80_alu.vhd:297:63 */
  assign n7387 = xy_state != 2'b00;
  /*# t80_alu.vhd:297:51 */
  assign n7388 = n7385 | n7387;
  /*# t80_alu.vhd:298:52 */
  assign n7389 = wz[11]; // extract
  /*# t80_alu.vhd:299:52 */
  assign n7390 = wz[13]; // extract
  /*# t80_alu.vhd:301:38 */
  assign n7391 = busb[3]; // extract
  /*# t80_alu.vhd:302:38 */
  assign n7392 = busb[5]; // extract
  /*# t80_alu.vhd:297:25 */
  assign n7393 = n7388 ? n7389 : n7391;
  /*# t80_alu.vhd:297:25 */
  assign n7394 = n7388 ? n7390 : n7392;
  /*# t80_alu.vhd:284:9 */
  assign n7396 = alu_op == 4'b1001;
  /*# t80_alu.vhd:306:37 */
  assign n7397 = busb | bitmask;
  /*# t80_alu.vhd:304:9 */
  assign n7399 = alu_op == 4'b1010;
  /*# t80_alu.vhd:309:41 */
  assign n7400 = ~bitmask;
  /*# t80_alu.vhd:309:37 */
  assign n7401 = busb & n7400;
  /*# t80_alu.vhd:307:9 */
  assign n7403 = alu_op == 4'b1011;
  /*# t80_alu.vhd:312:20 */
  assign n7404 = ir[5:3]; // extract
  /*# t80_alu.vhd:314:40 */
  assign n7405 = busa[6:0]; // extract
  /*# t80_alu.vhd:315:31 */
  assign n7406 = busa[7]; // extract
  /*# t80_alu.vhd:316:38 */
  assign n7407 = busa[7]; // extract
  /*# t80_alu.vhd:313:13 */
  assign n7409 = n7404 == 3'b000;
  /*# t80_alu.vhd:318:40 */
  assign n7410 = busa[6:0]; // extract
  /*# t80_alu.vhd:319:31 */
  assign n7411 = f_in[0]; // extract
  /*# t80_alu.vhd:320:38 */
  assign n7412 = busa[7]; // extract
  /*# t80_alu.vhd:317:13 */
  assign n7414 = n7404 == 3'b010;
  /*# t80_alu.vhd:322:40 */
  assign n7415 = busa[7:1]; // extract
  /*# t80_alu.vhd:323:31 */
  assign n7416 = busa[0]; // extract
  /*# t80_alu.vhd:324:38 */
  assign n7417 = busa[0]; // extract
  /*# t80_alu.vhd:321:13 */
  assign n7419 = n7404 == 3'b001;
  /*# t80_alu.vhd:326:40 */
  assign n7420 = busa[7:1]; // extract
  /*# t80_alu.vhd:327:31 */
  assign n7421 = f_in[0]; // extract
  /*# t80_alu.vhd:328:38 */
  assign n7422 = busa[0]; // extract
  /*# t80_alu.vhd:325:13 */
  assign n7424 = n7404 == 3'b011;
  /*# t80_alu.vhd:330:40 */
  assign n7425 = busa[6:0]; // extract
  /*# t80_alu.vhd:332:38 */
  assign n7427 = busa[7]; // extract
  /*# t80_alu.vhd:329:13 */
  assign n7429 = n7404 == 3'b100;
  /*# t80_alu.vhd:339:44 */
  assign n7430 = busa[6:0]; // extract
  /*# t80_alu.vhd:341:42 */
  assign n7432 = busa[7]; // extract
  /*# t80_alu.vhd:333:13 */
  assign n7434 = n7404 == 3'b110;
  /*# t80_alu.vhd:344:40 */
  assign n7435 = busa[7:1]; // extract
  /*# t80_alu.vhd:345:31 */
  assign n7436 = busa[7]; // extract
  /*# t80_alu.vhd:346:38 */
  assign n7437 = busa[0]; // extract
  /*# t80_alu.vhd:343:13 */
  assign n7439 = n7404 == 3'b101;
  /*# t80_alu.vhd:348:40 */
  assign n7440 = busa[7:1]; // extract
  /*# t80_alu.vhd:350:38 */
  assign n7442 = busa[0]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7443 = {n7439, n7434, n7429, n7424, n7419, n7414, n7409};
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7443)
      7'b1000000: n7444 = n7437;
      7'b0100000: n7444 = n7432;
      7'b0010000: n7444 = n7427;
      7'b0001000: n7444 = n7422;
      7'b0000100: n7444 = n7417;
      7'b0000010: n7444 = n7412;
      7'b0000001: n7444 = n7407;
      default: n7444 = n7442;
    endcase
  /*# t80_alu.vhd:322:40 */
  assign n7445 = n7415[0]; // extract
  /*# t80_alu.vhd:326:40 */
  assign n7446 = n7420[0]; // extract
  /*# t80_alu.vhd:344:40 */
  assign n7447 = n7435[0]; // extract
  /*# t80_alu.vhd:348:40 */
  assign n7448 = n7440[0]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7443)
      7'b1000000: n7449 = n7447;
      7'b0100000: n7449 = 1'b1;
      7'b0010000: n7449 = 1'b0;
      7'b0001000: n7449 = n7446;
      7'b0000100: n7449 = n7445;
      7'b0000010: n7449 = n7411;
      7'b0000001: n7449 = n7406;
      default: n7449 = n7448;
    endcase
  /*# t80_alu.vhd:314:40 */
  assign n7450 = n7405[5:0]; // extract
  /*# t80_alu.vhd:318:40 */
  assign n7451 = n7410[5:0]; // extract
  /*# t80_alu.vhd:322:40 */
  assign n7452 = n7415[6:1]; // extract
  /*# t80_alu.vhd:326:40 */
  assign n7453 = n7420[6:1]; // extract
  /*# t80_alu.vhd:330:40 */
  assign n7454 = n7425[5:0]; // extract
  /*# t80_alu.vhd:339:44 */
  assign n7455 = n7430[5:0]; // extract
  /*# t80_alu.vhd:344:40 */
  assign n7456 = n7435[6:1]; // extract
  /*# t80_alu.vhd:348:40 */
  assign n7457 = n7440[6:1]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7443)
      7'b1000000: n7458 = n7456;
      7'b0100000: n7458 = n7455;
      7'b0010000: n7458 = n7454;
      7'b0001000: n7458 = n7453;
      7'b0000100: n7458 = n7452;
      7'b0000010: n7458 = n7451;
      7'b0000001: n7458 = n7450;
      default: n7458 = n7457;
    endcase
  /*# t80_alu.vhd:314:40 */
  assign n7459 = n7405[6]; // extract
  /*# t80_alu.vhd:318:40 */
  assign n7460 = n7410[6]; // extract
  /*# t80_alu.vhd:330:40 */
  assign n7461 = n7425[6]; // extract
  /*# t80_alu.vhd:339:44 */
  assign n7462 = n7430[6]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7443)
      7'b1000000: n7463 = n7436;
      7'b0100000: n7463 = n7462;
      7'b0010000: n7463 = n7461;
      7'b0001000: n7463 = n7421;
      7'b0000100: n7463 = n7416;
      7'b0000010: n7463 = n7460;
      7'b0000001: n7463 = n7459;
      default: n7463 = 1'b0;
    endcase
  /*# t80_alu.vhd:160:18 */
  assign n7466 = {n7463, n7458, n7449};
  /*# t80_alu.vhd:354:33 */
  assign n7467 = n7466[3]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7468 = {n7463, n7458, n7449};
  /*# t80_alu.vhd:355:33 */
  assign n7469 = n7468[5]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7470 = {n7463, n7458, n7449};
  /*# t80_alu.vhd:356:33 */
  assign n7471 = n7470[7]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7473 = {n7463, n7458, n7449};
  /*# t80_alu.vhd:357:32 */
  assign n7474 = n7473 == 8'b00000000;
  /*# t80_alu.vhd:357:13 */
  assign n7477 = n7474 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:160:18 */
  assign n7478 = {n7463, n7458, n7449};
  /*# t80_alu.vhd:362:38 */
  assign n7479 = n7478[0]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7480 = {n7463, n7458, n7449};
  /*# t80_alu.vhd:362:49 */
  assign n7481 = n7480[1]; // extract
  /*# t80_alu.vhd:362:42 */
  assign n7482 = n7479 ^ n7481;
  /*# t80_alu.vhd:160:18 */
  assign n7483 = {n7463, n7458, n7449};
  /*# t80_alu.vhd:362:60 */
  assign n7484 = n7483[2]; // extract
  /*# t80_alu.vhd:362:53 */
  assign n7485 = n7482 ^ n7484;
  /*# t80_alu.vhd:160:18 */
  assign n7486 = {n7463, n7458, n7449};
  /*# t80_alu.vhd:362:71 */
  assign n7487 = n7486[3]; // extract
  /*# t80_alu.vhd:362:64 */
  assign n7488 = n7485 ^ n7487;
  /*# t80_alu.vhd:160:18 */
  assign n7489 = {n7463, n7458, n7449};
  /*# t80_alu.vhd:363:20 */
  assign n7490 = n7489[4]; // extract
  /*# t80_alu.vhd:362:75 */
  assign n7491 = n7488 ^ n7490;
  /*# t80_alu.vhd:160:18 */
  assign n7492 = {n7463, n7458, n7449};
  /*# t80_alu.vhd:363:31 */
  assign n7493 = n7492[5]; // extract
  /*# t80_alu.vhd:363:24 */
  assign n7494 = n7491 ^ n7493;
  /*# t80_alu.vhd:160:18 */
  assign n7495 = {n7463, n7458, n7449};
  /*# t80_alu.vhd:363:42 */
  assign n7496 = n7495[6]; // extract
  /*# t80_alu.vhd:363:35 */
  assign n7497 = n7494 ^ n7496;
  /*# t80_alu.vhd:160:18 */
  assign n7498 = {n7463, n7458, n7449};
  /*# t80_alu.vhd:363:53 */
  assign n7499 = n7498[7]; // extract
  /*# t80_alu.vhd:363:46 */
  assign n7500 = n7497 ^ n7499;
  /*# t80_alu.vhd:362:30 */
  assign n7501 = ~n7500;
  /*# t80_alu.vhd:364:21 */
  assign n7503 = iset == 2'b00;
  /*# t80_alu.vhd:365:38 */
  assign n7504 = f_in[2]; // extract
  /*# t80_alu.vhd:366:38 */
  assign n7505 = f_in[7]; // extract
  /*# t80_alu.vhd:367:38 */
  assign n7506 = f_in[6]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7507 = {n7505, n7506};
  /*# t80_alu.vhd:364:13 */
  assign n7508 = n7503 ? n7504 : n7501;
  /*# t80_alu.vhd:98:9 */
  assign n7509 = {n7471, n7477};
  /*# t80_alu.vhd:364:13 */
  assign n7510 = n7503 ? n7507 : n7509;
  /*# t80_alu.vhd:310:9 */
  assign n7512 = alu_op == 4'b1000;
  /*# t80_alu.vhd:166:9 */
  assign n7513 = {n7512, n7403, n7399, n7396, n7370, n7322, n7224};
  /*# t80_alu.vhd:98:9 */
  assign n7514 = f_in[0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7513)
      7'b1000000: n7515 = n7444;
      7'b0100000: n7515 = n7514;
      7'b0010000: n7515 = n7514;
      7'b0001000: n7515 = n7514;
      7'b0000100: n7515 = n7514;
      7'b0000010: n7515 = n7296;
      7'b0000001: n7515 = n7140;
      default: n7515 = n7514;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7516 = f_in[1]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7513)
      7'b1000000: n7517 = 1'b0;
      7'b0100000: n7517 = n7516;
      7'b0010000: n7517 = n7516;
      7'b0001000: n7517 = 1'b0;
      7'b0000100: n7517 = 1'b0;
      7'b0000010: n7517 = n7516;
      7'b0000001: n7517 = n7141;
      default: n7517 = n7516;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7518 = f_in[2]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7513)
      7'b1000000: n7519 = n7508;
      7'b0100000: n7519 = n7518;
      7'b0010000: n7519 = n7518;
      7'b0001000: n7519 = n7379;
      7'b0000100: n7519 = n7365;
      7'b0000010: n7519 = n7320;
      7'b0000001: n7519 = n7199;
      default: n7519 = n7518;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7520 = f_in[3]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7513)
      7'b1000000: n7521 = n7467;
      7'b0100000: n7521 = n7520;
      7'b0010000: n7521 = n7520;
      7'b0001000: n7521 = n7393;
      7'b0000100: n7521 = n7331;
      7'b0000010: n7521 = n7292;
      7'b0000001: n7521 = n7153;
      default: n7521 = n7520;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7522 = f_in[4]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7513)
      7'b1000000: n7523 = 1'b0;
      7'b0100000: n7523 = n7522;
      7'b0010000: n7523 = n7522;
      7'b0001000: n7523 = 1'b1;
      7'b0000100: n7523 = 1'b0;
      7'b0000010: n7523 = n7290;
      7'b0000001: n7523 = n7144;
      default: n7523 = n7522;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7524 = f_in[5]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7513)
      7'b1000000: n7525 = n7469;
      7'b0100000: n7525 = n7524;
      7'b0010000: n7525 = n7524;
      7'b0001000: n7525 = n7394;
      7'b0000100: n7525 = n7333;
      7'b0000010: n7525 = n7293;
      7'b0000001: n7525 = n7154;
      default: n7525 = n7524;
    endcase
  /*# t80_alu.vhd:214:13 */
  assign n7526 = n7201[0]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7527 = n7510[0]; // extract
  /*# t80_alu.vhd:98:9 */
  assign n7528 = f_in[6]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7513)
      7'b1000000: n7529 = n7527;
      7'b0100000: n7529 = n7528;
      7'b0010000: n7529 = n7528;
      7'b0001000: n7529 = n7380;
      7'b0000100: n7529 = n7339;
      7'b0000010: n7529 = n7303;
      7'b0000001: n7529 = n7526;
      default: n7529 = n7528;
    endcase
  /*# t80_alu.vhd:214:13 */
  assign n7530 = n7201[1]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7531 = n7510[1]; // extract
  /*# t80_alu.vhd:98:9 */
  assign n7532 = f_in[7]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7513)
      7'b1000000: n7533 = n7531;
      7'b0100000: n7533 = n7532;
      7'b0010000: n7533 = n7532;
      7'b0001000: n7533 = n7372;
      7'b0000100: n7533 = n7341;
      7'b0000010: n7533 = n7304;
      7'b0000001: n7533 = n7530;
      default: n7533 = n7532;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7541 = n7145[0]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7542 = n7297[0]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7543 = n7327[0]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7544 = n7371[0]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7545 = n7397[0]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7546 = n7401[0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7513)
      7'b1000000: n7548 = n7449;
      7'b0100000: n7548 = n7546;
      7'b0010000: n7548 = n7545;
      7'b0001000: n7548 = n7544;
      7'b0000100: n7548 = n7543;
      7'b0000010: n7548 = n7542;
      7'b0000001: n7548 = n7541;
      default: n7548 = 1'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7549 = n7145[3:1]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7550 = n7297[3:1]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7551 = n7327[3:1]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7552 = n7371[3:1]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7553 = n7397[3:1]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7554 = n7401[3:1]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7555 = n7458[2:0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7513)
      7'b1000000: n7557 = n7555;
      7'b0100000: n7557 = n7554;
      7'b0010000: n7557 = n7553;
      7'b0001000: n7557 = n7552;
      7'b0000100: n7557 = n7551;
      7'b0000010: n7557 = n7550;
      7'b0000001: n7557 = n7549;
      default: n7557 = 3'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7558 = n7145[6:4]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7559 = n7297[6:4]; // extract
  /*# t80_alu.vhd:266:36 */
  assign n7560 = n7323[2:0]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7561 = n7371[6:4]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7562 = n7397[6:4]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7563 = n7401[6:4]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7564 = n7458[5:3]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7513)
      7'b1000000: n7566 = n7564;
      7'b0100000: n7566 = n7563;
      7'b0010000: n7566 = n7562;
      7'b0001000: n7566 = n7561;
      7'b0000100: n7566 = n7560;
      7'b0000010: n7566 = n7559;
      7'b0000001: n7566 = n7558;
      default: n7566 = 3'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7567 = n7145[7]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7568 = n7297[7]; // extract
  /*# t80_alu.vhd:266:36 */
  assign n7569 = n7323[3]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7570 = n7371[7]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7571 = n7397[7]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7572 = n7401[7]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7513)
      7'b1000000: n7574 = n7463;
      7'b0100000: n7574 = n7572;
      7'b0010000: n7574 = n7571;
      7'b0001000: n7574 = n7570;
      7'b0000100: n7574 = n7569;
      7'b0000010: n7574 = n7568;
      7'b0000001: n7574 = n7567;
      default: n7574 = 1'bX;
    endcase
  /*# t80_alu.vhd:160:18 */
  assign n7582 = {n7574, n7566, n7557, n7548};
  /*# t80_alu.vhd:129:13 */
  assign n7585 = {n7101, n7079, n7057};
  /*# t80_alu.vhd:98:9 */
  assign n7586 = {n7533, n7529, n7525, n7523, n7521, n7519, n7517, n7515};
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
  wire [2:0] n1980;
  wire [2:0] n1981;
  wire [1:0] n1982;
  wire n1984;
  wire [2:0] n1987;
  wire [2:0] n1988;
  wire [3:0] n1990;
  wire n1992;
  wire n1994;
  wire n1995;
  wire n1997;
  wire n1998;
  wire n2000;
  wire n2001;
  wire n2003;
  wire n2004;
  wire n2006;
  wire n2007;
  wire n2009;
  wire n2010;
  wire n2012;
  wire n2013;
  wire n2015;
  wire n2016;
  wire n2018;
  wire n2019;
  wire n2021;
  wire n2022;
  wire n2024;
  wire n2025;
  wire n2027;
  wire n2028;
  wire n2030;
  wire n2031;
  wire n2033;
  wire n2034;
  wire n2036;
  wire n2037;
  wire n2039;
  wire n2040;
  wire n2042;
  wire n2043;
  wire n2045;
  wire n2046;
  wire n2048;
  wire n2049;
  wire n2051;
  wire n2052;
  wire n2054;
  wire n2055;
  wire n2057;
  wire n2058;
  wire n2060;
  wire n2061;
  wire n2063;
  wire n2064;
  wire n2066;
  wire n2067;
  wire n2069;
  wire n2070;
  wire n2072;
  wire n2073;
  wire n2075;
  wire n2076;
  wire n2078;
  wire n2079;
  wire n2081;
  wire n2082;
  wire n2084;
  wire n2085;
  wire n2087;
  wire n2088;
  wire n2090;
  wire n2091;
  wire n2093;
  wire n2094;
  wire n2096;
  wire n2097;
  wire n2099;
  wire n2100;
  wire n2102;
  wire n2103;
  wire n2105;
  wire n2106;
  wire n2108;
  wire n2109;
  wire n2111;
  wire n2112;
  wire n2114;
  wire n2115;
  wire n2117;
  wire n2118;
  wire n2120;
  wire n2121;
  wire n2123;
  wire n2124;
  wire n2126;
  wire n2127;
  wire n2129;
  wire n2130;
  wire n2132;
  wire n2133;
  wire n2135;
  wire n2136;
  wire [30:0] n2137;
  wire n2139;
  reg n2142;
  reg n2145;
  reg [2:0] n2147;
  wire n2149;
  wire n2151;
  wire n2152;
  wire n2154;
  wire n2155;
  wire n2157;
  wire n2158;
  wire n2160;
  wire n2161;
  wire n2163;
  wire n2164;
  wire n2166;
  wire n2167;
  wire [30:0] n2168;
  wire n2170;
  wire n2172;
  wire [1:0] n2173;
  reg n2176;
  reg [2:0] n2178;
  reg [2:0] n2181;
  wire n2183;
  wire n2185;
  wire n2186;
  wire n2188;
  wire n2189;
  wire n2191;
  wire n2192;
  wire n2194;
  wire n2195;
  wire n2197;
  wire n2198;
  wire n2200;
  wire n2201;
  wire [30:0] n2202;
  wire n2205;
  wire n2207;
  wire [1:0] n2208;
  reg [2:0] n2210;
  reg n2212;
  reg [2:0] n2215;
  reg n2218;
  wire n2220;
  wire n2222;
  wire n2223;
  wire n2225;
  wire n2226;
  wire n2228;
  wire n2229;
  wire n2231;
  wire n2232;
  wire n2234;
  wire n2235;
  wire n2237;
  wire n2238;
  wire [30:0] n2239;
  wire n2242;
  wire n2244;
  wire [1:0] n2245;
  reg n2248;
  reg [2:0] n2250;
  reg n2252;
  reg [2:0] n2255;
  reg n2258;
  wire n2260;
  wire [30:0] n2261;
  wire n2263;
  wire n2265;
  wire [1:0] n2266;
  reg n2269;
  reg [2:0] n2272;
  wire n2274;
  wire [30:0] n2275;
  wire n2277;
  wire n2279;
  wire [1:0] n2280;
  reg n2283;
  reg [2:0] n2286;
  wire n2288;
  wire [30:0] n2289;
  wire n2291;
  wire n2293;
  wire n2295;
  wire [2:0] n2296;
  reg n2300;
  reg n2303;
  reg [2:0] n2306;
  reg n2309;
  wire n2311;
  wire [30:0] n2312;
  wire n2314;
  wire n2316;
  wire [1:0] n2317;
  reg [3:0] n2320;
  reg [2:0] n2323;
  reg [1:0] n2326;
  reg n2329;
  wire n2331;
  wire [30:0] n2332;
  wire n2334;
  wire n2336;
  wire [1:0] n2337;
  reg [3:0] n2340;
  reg [2:0] n2343;
  reg [1:0] n2346;
  reg n2349;
  wire n2351;
  wire [30:0] n2352;
  wire n2354;
  wire n2356;
  wire n2358;
  wire [2:0] n2359;
  reg n2363;
  reg [3:0] n2366;
  reg [2:0] n2369;
  reg n2372;
  reg [1:0] n2375;
  reg n2378;
  wire n2380;
  wire [30:0] n2381;
  wire n2383;
  wire [2:0] n2385;
  wire [2:0] n2387;
  wire n2390;
  wire n2392;
  wire n2394;
  wire [2:0] n2396;
  wire [2:0] n2398;
  wire n2401;
  wire n2403;
  wire [1:0] n2404;
  reg n2408;
  reg n2412;
  reg [2:0] n2414;
  reg n2416;
  wire n2418;
  wire n2420;
  wire n2421;
  wire n2423;
  wire n2424;
  wire n2426;
  wire n2427;
  wire [30:0] n2428;
  wire n2430;
  wire n2432;
  wire n2435;
  wire n2438;
  wire [3:0] n2439;
  reg n2443;
  reg n2446;
  reg n2450;
  reg [2:0] n2452;
  reg [2:0] n2456;
  reg n2459;
  reg n2462;
  wire n2464;
  wire [30:0] n2465;
  wire n2467;
  wire n2469;
  wire n2471;
  wire n2473;
  wire [3:0] n2474;
  reg n2478;
  reg n2481;
  reg [3:0] n2485;
  reg [2:0] n2489;
  reg n2492;
  reg n2495;
  reg n2499;
  wire n2501;
  wire n2503;
  wire [30:0] n2504;
  wire n2506;
  wire [3:0] n2509;
  wire [3:0] n2511;
  wire n2513;
  wire n2515;
  wire [3:0] n2518;
  wire [3:0] n2520;
  wire n2522;
  wire n2524;
  wire [2:0] n2525;
  reg [2:0] n2527;
  reg [3:0] n2531;
  reg [3:0] n2533;
  reg [2:0] n2537;
  reg n2541;
  wire n2543;
  wire n2545;
  wire n2546;
  wire n2548;
  wire n2549;
  wire n2551;
  wire n2552;
  wire [30:0] n2553;
  wire n2555;
  wire n2557;
  wire [2:0] n2559;
  wire [2:0] n2561;
  wire n2564;
  wire n2566;
  wire n2568;
  wire [2:0] n2570;
  wire [2:0] n2572;
  wire n2575;
  wire n2577;
  wire [2:0] n2578;
  reg [3:0] n2582;
  reg n2586;
  reg [2:0] n2588;
  reg n2590;
  reg [2:0] n2594;
  wire n2596;
  wire n2598;
  wire n2599;
  wire n2601;
  wire n2602;
  wire n2604;
  wire n2605;
  wire n2607;
  wire n2609;
  wire n2611;
  wire [30:0] n2612;
  wire n2614;
  wire n2616;
  wire n2618;
  wire n2620;
  wire n2622;
  wire [4:0] n2623;
  reg [2:0] n2626;
  reg [3:0] n2630;
  reg n2634;
  reg [3:0] n2638;
  reg [3:0] n2642;
  reg [2:0] n2648;
  reg n2651;
  reg n2654;
  reg n2658;
  wire n2660;
  wire n2663;
  wire n2665;
  wire n2666;
  wire n2668;
  wire n2669;
  wire n2671;
  wire n2672;
  wire n2674;
  wire n2675;
  wire n2677;
  wire n2678;
  wire n2680;
  wire n2681;
  wire n2683;
  wire n2684;
  wire n2686;
  wire n2687;
  wire n2689;
  wire n2690;
  wire n2692;
  wire n2693;
  wire n2695;
  wire n2696;
  wire n2698;
  wire n2699;
  wire n2701;
  wire n2702;
  wire n2704;
  wire n2705;
  wire n2707;
  wire n2708;
  wire n2710;
  wire n2711;
  wire n2713;
  wire n2714;
  wire n2716;
  wire n2717;
  wire n2719;
  wire n2720;
  wire n2722;
  wire n2723;
  wire n2725;
  wire n2726;
  wire n2728;
  wire n2729;
  wire n2731;
  wire n2732;
  wire n2734;
  wire n2735;
  wire n2737;
  wire n2738;
  wire n2740;
  wire n2741;
  wire n2743;
  wire n2744;
  wire n2746;
  wire n2747;
  wire n2749;
  wire n2750;
  wire n2752;
  wire n2753;
  wire n2755;
  wire n2756;
  wire n2758;
  wire n2759;
  wire n2761;
  wire n2762;
  wire n2764;
  wire n2765;
  wire n2767;
  wire n2768;
  wire n2770;
  wire n2771;
  wire n2773;
  wire n2774;
  wire n2776;
  wire n2777;
  wire n2779;
  wire n2780;
  wire n2782;
  wire n2783;
  wire n2785;
  wire n2786;
  wire n2788;
  wire n2789;
  wire n2791;
  wire n2792;
  wire n2794;
  wire n2795;
  wire n2797;
  wire n2798;
  wire n2800;
  wire n2801;
  wire n2803;
  wire n2804;
  wire n2806;
  wire n2807;
  wire n2809;
  wire n2810;
  wire n2812;
  wire n2813;
  wire n2815;
  wire n2816;
  wire n2818;
  wire n2819;
  wire n2821;
  wire n2822;
  wire n2824;
  wire n2825;
  wire n2827;
  wire n2828;
  wire [30:0] n2829;
  wire n2831;
  wire n2834;
  wire [1:0] n2835;
  reg n2838;
  reg [2:0] n2840;
  reg [2:0] n2842;
  reg n2845;
  reg [2:0] n2848;
  wire n2850;
  wire n2852;
  wire n2853;
  wire n2855;
  wire n2856;
  wire n2858;
  wire n2859;
  wire n2861;
  wire n2862;
  wire n2864;
  wire n2865;
  wire n2867;
  wire n2868;
  wire n2870;
  wire n2871;
  wire n2873;
  wire n2877;
  wire n2880;
  wire [2:0] n2882;
  wire [2:0] n2884;
  wire n2887;
  wire n2889;
  wire n2891;
  wire n2892;
  wire n2894;
  wire n2895;
  wire n2897;
  wire n2898;
  wire n2900;
  wire n2901;
  wire n2903;
  wire n2904;
  wire n2906;
  wire n2907;
  wire n2909;
  wire n2910;
  wire n2912;
  wire n2914;
  wire n2915;
  wire n2917;
  wire n2918;
  wire n2920;
  wire n2921;
  wire n2923;
  wire n2924;
  wire n2926;
  wire n2927;
  wire n2929;
  wire n2930;
  wire [30:0] n2931;
  wire n2933;
  wire n2935;
  wire n2937;
  wire [2:0] n2938;
  reg [2:0] n2940;
  reg n2943;
  reg [2:0] n2945;
  reg [3:0] n2948;
  reg [3:0] n2950;
  reg n2953;
  reg n2956;
  reg [2:0] n2960;
  reg n2963;
  wire n2965;
  wire n2967;
  wire n2969;
  wire n2970;
  wire n2972;
  wire n2973;
  wire n2975;
  wire n2976;
  wire n2978;
  wire n2979;
  wire n2981;
  wire n2982;
  wire n2984;
  wire n2985;
  wire [30:0] n2986;
  wire n2988;
  wire n2990;
  wire n2992;
  wire [2:0] n2993;
  reg [2:0] n2995;
  reg n2998;
  reg [2:0] n3000;
  reg [3:0] n3003;
  reg [3:0] n3005;
  reg n3008;
  reg n3011;
  reg [2:0] n3015;
  reg n3018;
  wire n3020;
  wire n3023;
  wire n3025;
  wire n3027;
  wire n3029;
  wire [30:0] n3030;
  wire n3032;
  wire n3034;
  wire n3036;
  wire [2:0] n3037;
  reg [2:0] n3039;
  reg [3:0] n3043;
  reg [3:0] n3047;
  reg [2:0] n3051;
  reg n3055;
  wire [30:0] n3056;
  wire n3058;
  wire n3060;
  wire n3062;
  wire n3064;
  wire n3066;
  wire [4:0] n3067;
  reg [2:0] n3069;
  reg n3072;
  reg [3:0] n3076;
  reg [3:0] n3080;
  reg [2:0] n3084;
  reg n3087;
  reg n3091;
  reg n3095;
  wire [2:0] n3098;
  wire [2:0] n3099;
  wire n3101;
  wire [3:0] n3103;
  wire [3:0] n3105;
  wire [2:0] n3107;
  wire n3109;
  wire n3111;
  wire n3113;
  wire [2:0] n3115;
  wire [2:0] n3116;
  wire n3118;
  wire [3:0] n3119;
  wire [3:0] n3120;
  wire [2:0] n3121;
  wire n3123;
  wire n3125;
  wire n3126;
  wire n3128;
  wire n3130;
  wire n3132;
  wire n3134;
  wire [30:0] n3135;
  wire [1:0] n3137;
  wire [30:0] n3138;
  wire [1:0] n3139;
  wire n3142;
  wire n3144;
  wire n3145;
  wire n3147;
  wire n3148;
  reg n3150;
  reg [1:0] n3152;
  reg n3155;
  wire n3157;
  wire [1:0] n3159;
  wire [30:0] n3160;
  wire [1:0] n3161;
  wire n3163;
  wire n3165;
  wire n3166;
  wire n3168;
  wire n3169;
  reg n3172;
  reg [1:0] n3174;
  reg n3177;
  wire n3179;
  wire [1:0] n3180;
  reg [2:0] n3182;
  reg n3186;
  reg [2:0] n3188;
  reg n3190;
  reg [1:0] n3192;
  reg n3194;
  reg [3:0] n3197;
  reg n3201;
  reg n3205;
  reg [1:0] n3208;
  reg n3212;
  wire n3214;
  wire n3216;
  wire n3217;
  wire n3219;
  wire n3220;
  wire n3222;
  wire n3223;
  wire n3226;
  wire n3228;
  wire n3229;
  wire n3231;
  wire n3232;
  wire n3234;
  wire n3235;
  wire n3238;
  wire n3240;
  wire n3241;
  wire n3243;
  wire n3244;
  wire n3246;
  wire n3247;
  wire n3250;
  wire n3252;
  wire n3253;
  wire n3255;
  wire n3256;
  wire n3258;
  wire n3259;
  wire [30:0] n3260;
  wire n3262;
  wire n3264;
  wire [1:0] n3265;
  reg n3269;
  reg n3272;
  reg n3275;
  reg n3278;
  wire n3280;
  wire [30:0] n3282;
  wire n3284;
  wire [2:0] n3286;
  wire n3291;
  wire n3292;
  wire n3294;
  wire n3295;
  wire n3297;
  wire n3298;
  wire n3299;
  wire n3301;
  wire n3302;
  wire n3304;
  wire n3305;
  wire n3306;
  wire n3308;
  wire n3309;
  wire n3311;
  wire n3312;
  wire n3313;
  wire n3315;
  wire n3316;
  wire n3318;
  wire [7:0] n3319;
  reg n3321;
  wire n3324;
  wire n3326;
  wire [1:0] n3327;
  reg n3331;
  reg n3333;
  reg n3336;
  reg n3339;
  wire n3341;
  wire n3343;
  wire n3344;
  wire n3346;
  wire n3347;
  wire n3349;
  wire n3350;
  wire n3352;
  wire n3353;
  wire n3355;
  wire n3356;
  wire n3358;
  wire n3359;
  wire n3361;
  wire n3362;
  wire [30:0] n3363;
  wire n3365;
  wire n3367;
  wire [1:0] n3368;
  reg [2:0] n3370;
  reg n3373;
  reg n3376;
  reg n3379;
  wire n3381;
  wire [30:0] n3382;
  wire n3383;
  wire n3384;
  wire [2:0] n3387;
  wire n3389;
  wire n3391;
  wire [1:0] n3392;
  reg [2:0] n3394;
  reg [2:0] n3397;
  reg n3400;
  reg n3403;
  reg n3406;
  wire n3408;
  wire [30:0] n3409;
  wire n3410;
  wire [2:0] n3413;
  wire n3415;
  wire n3417;
  wire [1:0] n3418;
  reg [2:0] n3420;
  reg [2:0] n3423;
  reg n3426;
  reg n3429;
  reg n3432;
  wire n3434;
  wire [30:0] n3435;
  wire n3436;
  wire n3437;
  wire [2:0] n3440;
  wire n3442;
  wire n3444;
  wire [1:0] n3445;
  reg [2:0] n3447;
  reg [2:0] n3450;
  reg n3453;
  reg n3456;
  reg n3459;
  wire n3461;
  wire [30:0] n3462;
  wire n3463;
  wire [2:0] n3466;
  wire n3468;
  wire n3470;
  wire [1:0] n3471;
  reg [2:0] n3473;
  reg [2:0] n3476;
  reg n3479;
  reg n3482;
  reg n3485;
  wire n3487;
  wire n3489;
  wire [30:0] n3490;
  wire n3493;
  wire n3495;
  wire n3497;
  wire [2:0] n3498;
  reg [2:0] n3501;
  reg n3504;
  reg n3507;
  reg [2:0] n3509;
  reg [3:0] n3512;
  reg [3:0] n3514;
  reg n3517;
  reg n3520;
  reg n3524;
  reg n3527;
  wire n3529;
  wire [30:0] n3530;
  wire n3532;
  wire n3534;
  wire n3536;
  wire n3538;
  wire [3:0] n3539;
  reg [2:0] n3541;
  reg n3545;
  reg [3:0] n3549;
  reg [3:0] n3553;
  reg [2:0] n3557;
  reg n3560;
  reg n3563;
  reg n3566;
  reg n3570;
  wire n3572;
  wire [30:0] n3575;
  wire n3577;
  wire [2:0] n3579;
  wire n3584;
  wire n3585;
  wire n3587;
  wire n3588;
  wire n3590;
  wire n3591;
  wire n3592;
  wire n3594;
  wire n3595;
  wire n3597;
  wire n3598;
  wire n3599;
  wire n3601;
  wire n3602;
  wire n3604;
  wire n3605;
  wire n3606;
  wire n3608;
  wire n3609;
  wire n3611;
  wire [7:0] n3612;
  reg n3614;
  wire [2:0] n3617;
  wire [2:0] n3619;
  wire [3:0] n3622;
  wire [3:0] n3625;
  wire [2:0] n3628;
  wire n3630;
  wire n3632;
  wire n3634;
  wire [3:0] n3635;
  reg [2:0] n3637;
  reg [2:0] n3639;
  reg n3643;
  reg [3:0] n3646;
  reg [3:0] n3649;
  reg [2:0] n3652;
  reg n3655;
  reg n3658;
  reg n3661;
  reg n3665;
  wire n3667;
  wire n3669;
  wire n3670;
  wire n3672;
  wire n3673;
  wire n3675;
  wire n3676;
  wire n3678;
  wire n3679;
  wire n3681;
  wire n3682;
  wire n3684;
  wire n3685;
  wire n3687;
  wire n3688;
  wire [30:0] n3689;
  wire n3691;
  wire n3693;
  wire n3695;
  wire [2:0] n3696;
  reg [3:0] n3700;
  reg [2:0] n3704;
  reg n3707;
  reg n3710;
  wire n3712;
  wire [30:0] n3714;
  wire [2:0] n3716;
  wire n3721;
  wire n3722;
  wire n3724;
  wire n3725;
  wire n3727;
  wire n3728;
  wire n3729;
  wire n3731;
  wire n3732;
  wire n3734;
  wire n3735;
  wire n3736;
  wire n3738;
  wire n3739;
  wire n3741;
  wire n3742;
  wire n3743;
  wire n3745;
  wire n3746;
  wire n3748;
  wire [7:0] n3749;
  reg n3751;
  wire [2:0] n3754;
  wire [2:0] n3757;
  wire n3759;
  wire n3761;
  wire n3763;
  wire [2:0] n3764;
  reg [2:0] n3766;
  reg [2:0] n3769;
  reg [3:0] n3773;
  reg [2:0] n3776;
  reg n3779;
  reg n3782;
  wire n3784;
  wire n3786;
  wire n3787;
  wire n3789;
  wire n3790;
  wire n3792;
  wire n3793;
  wire n3795;
  wire n3796;
  wire n3798;
  wire n3799;
  wire n3801;
  wire n3802;
  wire n3804;
  wire n3805;
  wire [30:0] n3806;
  wire n3808;
  wire n3810;
  wire n3812;
  wire [2:0] n3813;
  reg [2:0] n3815;
  reg [3:0] n3819;
  reg [3:0] n3823;
  reg [2:0] n3827;
  reg n3830;
  reg n3834;
  wire n3836;
  wire n3838;
  wire n3839;
  wire n3841;
  wire n3842;
  wire n3844;
  wire n3845;
  wire n3847;
  wire n3848;
  wire n3850;
  wire n3851;
  wire n3853;
  wire n3854;
  wire n3856;
  wire n3857;
  wire [30:0] n3858;
  wire n3860;
  wire n3862;
  wire [1:0] n3863;
  reg n3866;
  reg n3869;
  reg [2:0] n3872;
  reg n3875;
  wire n3877;
  wire [30:0] n3878;
  wire n3880;
  wire n3882;
  wire [1:0] n3883;
  reg n3886;
  reg [3:0] n3889;
  reg [2:0] n3892;
  reg n3895;
  reg n3898;
  wire n3900;
  wire n3902;
  wire n3904;
  wire n3906;
  wire n3908;
  wire n3909;
  wire [58:0] n3910;
  reg [2:0] n3943;
  reg [2:0] n3948;
  reg [1:0] n3954;
  reg n3957;
  reg n3960;
  wire [1:0] n3961;
  wire [1:0] n3962;
  wire [1:0] n3963;
  wire [1:0] n3964;
  wire [1:0] n3965;
  wire [1:0] n3966;
  wire [1:0] n3967;
  wire [1:0] n3968;
  wire [1:0] n3969;
  reg [1:0] n3972;
  wire [1:0] n3973;
  wire [1:0] n3974;
  wire [1:0] n3975;
  wire [1:0] n3976;
  wire [1:0] n3977;
  wire [1:0] n3978;
  wire [1:0] n3979;
  wire [1:0] n3980;
  wire [1:0] n3981;
  reg [1:0] n3984;
  reg n3993;
  reg n3996;
  wire [2:0] n3997;
  reg [2:0] n4000;
  wire n4001;
  reg n4004;
  wire n4005;
  wire n4006;
  wire n4007;
  wire n4008;
  wire n4009;
  wire n4010;
  wire n4011;
  wire n4012;
  wire n4013;
  wire n4014;
  wire n4015;
  wire n4016;
  wire n4018;
  wire n4020;
  wire n4021;
  wire n4022;
  wire n4023;
  wire n4024;
  wire n4025;
  wire n4026;
  reg n4029;
  wire [1:0] n4030;
  wire [1:0] n4031;
  wire [1:0] n4032;
  wire [1:0] n4033;
  wire [1:0] n4034;
  wire [1:0] n4035;
  wire [1:0] n4036;
  wire [1:0] n4037;
  wire [1:0] n4038;
  wire [1:0] n4039;
  wire [1:0] n4040;
  wire [1:0] n4041;
  wire [1:0] n4043;
  wire [1:0] n4045;
  wire [1:0] n4046;
  wire [1:0] n4047;
  wire [1:0] n4048;
  wire [1:0] n4049;
  wire [1:0] n4050;
  wire [1:0] n4051;
  reg [1:0] n4054;
  wire n4055;
  wire n4056;
  wire n4057;
  wire n4058;
  wire n4059;
  wire n4060;
  wire n4062;
  wire n4064;
  wire n4065;
  wire n4066;
  wire n4067;
  wire n4068;
  wire n4069;
  wire n4070;
  reg n4073;
  reg [3:0] n4079;
  reg n4087;
  reg n4092;
  reg n4095;
  reg [2:0] n4098;
  reg n4101;
  reg n4104;
  reg n4107;
  reg n4111;
  reg n4114;
  reg n4117;
  reg n4120;
  reg n4123;
  reg n4127;
  reg n4131;
  reg n4135;
  reg n4139;
  reg n4143;
  reg n4146;
  reg n4150;
  reg n4154;
  reg n4158;
  reg [1:0] n4161;
  reg n4165;
  reg n4169;
  reg n4173;
  reg n4176;
  reg n4179;
  wire n4181;
  wire [2:0] n4182;
  wire [2:0] n4183;
  wire n4185;
  wire n4187;
  wire n4190;
  wire [3:0] n4192;
  wire n4195;
  wire [30:0] n4196;
  wire n4198;
  wire n4200;
  wire n4201;
  wire n4203;
  wire n4205;
  wire [2:0] n4206;
  reg [2:0] n4208;
  reg n4211;
  reg [3:0] n4213;
  reg n4216;
  reg [2:0] n4220;
  reg n4223;
  wire [2:0] n4226;
  wire [2:0] n4227;
  wire n4228;
  wire [3:0] n4229;
  wire n4230;
  wire [2:0] n4232;
  wire n4234;
  wire n4237;
  wire n4239;
  wire n4241;
  wire n4242;
  wire n4244;
  wire n4245;
  wire n4247;
  wire n4248;
  wire n4250;
  wire n4251;
  wire n4253;
  wire n4254;
  wire n4256;
  wire n4257;
  wire n4259;
  wire n4260;
  wire n4262;
  wire n4263;
  wire n4265;
  wire n4266;
  wire n4268;
  wire n4269;
  wire n4271;
  wire n4272;
  wire n4274;
  wire n4275;
  wire n4277;
  wire n4278;
  wire n4280;
  wire n4281;
  wire n4283;
  wire n4284;
  wire n4286;
  wire n4287;
  wire n4289;
  wire n4290;
  wire n4292;
  wire n4293;
  wire n4295;
  wire n4296;
  wire n4298;
  wire n4299;
  wire n4301;
  wire n4302;
  wire n4304;
  wire n4305;
  wire n4307;
  wire n4308;
  wire n4310;
  wire n4311;
  wire n4313;
  wire n4314;
  wire n4316;
  wire n4317;
  wire n4319;
  wire n4320;
  wire n4322;
  wire n4323;
  wire n4325;
  wire n4326;
  wire n4328;
  wire n4329;
  wire n4331;
  wire n4332;
  wire n4334;
  wire n4335;
  wire n4337;
  wire n4338;
  wire n4340;
  wire n4341;
  wire n4343;
  wire n4344;
  wire n4346;
  wire n4347;
  wire n4349;
  wire n4350;
  wire n4352;
  wire n4353;
  wire n4355;
  wire n4356;
  wire n4358;
  wire n4359;
  wire n4361;
  wire n4362;
  wire n4364;
  wire n4365;
  wire n4367;
  wire n4368;
  wire n4370;
  wire n4371;
  wire n4373;
  wire n4374;
  wire n4376;
  wire n4377;
  wire n4379;
  wire n4380;
  wire n4382;
  wire n4383;
  wire n4385;
  wire n4386;
  wire n4388;
  wire n4389;
  wire n4391;
  wire n4392;
  wire n4394;
  wire n4395;
  wire n4397;
  wire n4398;
  wire n4400;
  wire n4401;
  wire n4403;
  wire n4404;
  wire [30:0] n4405;
  wire n4407;
  wire n4409;
  wire n4410;
  wire n4412;
  wire n4414;
  wire [2:0] n4415;
  reg [2:0] n4417;
  reg n4420;
  reg [3:0] n4422;
  reg n4425;
  reg [2:0] n4429;
  reg n4432;
  wire n4434;
  wire n4436;
  wire n4437;
  wire n4439;
  wire n4440;
  wire n4442;
  wire n4443;
  wire n4445;
  wire n4446;
  wire n4448;
  wire n4449;
  wire n4451;
  wire n4452;
  wire n4454;
  wire n4455;
  wire n4457;
  wire n4459;
  wire [2:0] n4460;
  wire [2:0] n4461;
  wire [3:0] n4463;
  wire [30:0] n4464;
  wire n4466;
  wire n4468;
  wire n4469;
  wire n4471;
  wire [1:0] n4472;
  reg [2:0] n4474;
  reg [3:0] n4476;
  reg [2:0] n4479;
  wire [2:0] n4482;
  wire [2:0] n4483;
  wire n4484;
  wire [3:0] n4485;
  wire [2:0] n4487;
  wire n4490;
  wire n4492;
  wire n4494;
  wire n4495;
  wire n4497;
  wire n4498;
  wire n4500;
  wire n4501;
  wire n4503;
  wire n4504;
  wire n4506;
  wire n4507;
  wire n4509;
  wire n4510;
  wire n4512;
  wire n4513;
  wire n4515;
  wire n4516;
  wire n4518;
  wire n4519;
  wire n4521;
  wire n4522;
  wire n4524;
  wire n4525;
  wire n4527;
  wire n4528;
  wire n4530;
  wire n4531;
  wire n4533;
  wire n4534;
  wire n4536;
  wire n4537;
  wire n4539;
  wire n4540;
  wire n4542;
  wire n4543;
  wire n4545;
  wire n4546;
  wire n4548;
  wire n4549;
  wire n4551;
  wire n4552;
  wire n4554;
  wire n4555;
  wire n4557;
  wire n4558;
  wire n4560;
  wire n4561;
  wire n4563;
  wire n4564;
  wire n4566;
  wire n4567;
  wire n4569;
  wire n4570;
  wire n4572;
  wire n4573;
  wire n4575;
  wire n4576;
  wire n4578;
  wire n4579;
  wire n4581;
  wire n4582;
  wire n4584;
  wire n4585;
  wire n4587;
  wire n4588;
  wire n4590;
  wire n4591;
  wire n4593;
  wire n4594;
  wire n4596;
  wire n4597;
  wire n4599;
  wire n4600;
  wire n4602;
  wire n4603;
  wire n4605;
  wire n4606;
  wire n4608;
  wire n4609;
  wire n4611;
  wire n4612;
  wire n4614;
  wire n4615;
  wire n4617;
  wire n4618;
  wire n4620;
  wire n4621;
  wire n4623;
  wire n4624;
  wire n4626;
  wire n4627;
  wire n4629;
  wire n4630;
  wire n4632;
  wire n4633;
  wire n4635;
  wire n4636;
  wire n4638;
  wire n4639;
  wire n4641;
  wire n4642;
  wire n4644;
  wire n4645;
  wire n4647;
  wire n4648;
  wire n4650;
  wire n4651;
  wire n4653;
  wire n4654;
  wire n4656;
  wire n4657;
  wire [30:0] n4658;
  wire n4660;
  wire n4662;
  wire n4663;
  wire n4665;
  wire [1:0] n4666;
  reg [2:0] n4668;
  reg [3:0] n4670;
  reg [2:0] n4673;
  wire n4675;
  wire n4677;
  wire n4678;
  wire n4680;
  wire n4681;
  wire n4683;
  wire n4684;
  wire n4686;
  wire n4687;
  wire n4689;
  wire n4690;
  wire n4692;
  wire n4693;
  wire n4695;
  wire n4696;
  wire n4698;
  wire n4700;
  wire n4703;
  wire [3:0] n4705;
  wire n4708;
  wire [30:0] n4709;
  wire n4711;
  wire n4713;
  wire n4714;
  wire n4716;
  wire n4718;
  wire [2:0] n4719;
  reg [2:0] n4721;
  reg n4724;
  reg [3:0] n4726;
  reg n4729;
  reg [2:0] n4733;
  reg n4736;
  wire [2:0] n4739;
  wire [2:0] n4740;
  wire n4741;
  wire [3:0] n4742;
  wire n4743;
  wire [2:0] n4745;
  wire n4747;
  wire n4750;
  wire n4752;
  wire n4754;
  wire n4755;
  wire n4757;
  wire n4758;
  wire n4760;
  wire n4761;
  wire n4763;
  wire n4764;
  wire n4766;
  wire n4767;
  wire n4769;
  wire n4770;
  wire n4772;
  wire n4773;
  wire n4775;
  wire n4776;
  wire n4778;
  wire n4779;
  wire n4781;
  wire n4782;
  wire n4784;
  wire n4785;
  wire n4787;
  wire n4788;
  wire n4790;
  wire n4791;
  wire n4793;
  wire n4794;
  wire n4796;
  wire n4797;
  wire n4799;
  wire n4800;
  wire n4802;
  wire n4803;
  wire n4805;
  wire n4806;
  wire n4808;
  wire n4809;
  wire n4811;
  wire n4812;
  wire n4814;
  wire n4815;
  wire n4817;
  wire n4818;
  wire n4820;
  wire n4821;
  wire n4823;
  wire n4824;
  wire n4826;
  wire n4827;
  wire n4829;
  wire n4830;
  wire n4832;
  wire n4833;
  wire n4835;
  wire n4836;
  wire n4838;
  wire n4839;
  wire n4841;
  wire n4842;
  wire n4844;
  wire n4845;
  wire n4847;
  wire n4848;
  wire n4850;
  wire n4851;
  wire n4853;
  wire n4854;
  wire n4856;
  wire n4857;
  wire n4859;
  wire n4860;
  wire n4862;
  wire n4863;
  wire n4865;
  wire n4866;
  wire n4868;
  wire n4869;
  wire n4871;
  wire n4872;
  wire n4874;
  wire n4875;
  wire n4877;
  wire n4878;
  wire n4880;
  wire n4881;
  wire n4883;
  wire n4884;
  wire n4886;
  wire n4887;
  wire n4889;
  wire n4890;
  wire n4892;
  wire n4893;
  wire n4895;
  wire n4896;
  wire n4898;
  wire n4899;
  wire n4901;
  wire n4902;
  wire n4904;
  wire n4905;
  wire n4907;
  wire n4908;
  wire n4910;
  wire n4911;
  wire n4913;
  wire n4914;
  wire n4916;
  wire n4917;
  wire [30:0] n4918;
  wire n4920;
  wire n4922;
  wire n4923;
  wire n4925;
  wire n4927;
  wire [2:0] n4928;
  reg [2:0] n4930;
  reg n4933;
  reg [3:0] n4935;
  reg n4938;
  reg [2:0] n4942;
  reg n4945;
  wire n4947;
  wire n4949;
  wire n4950;
  wire n4952;
  wire n4953;
  wire n4955;
  wire n4956;
  wire n4958;
  wire n4959;
  wire n4961;
  wire n4962;
  wire n4964;
  wire n4965;
  wire n4967;
  wire n4968;
  wire n4970;
  wire n4972;
  wire n4975;
  wire [3:0] n4977;
  wire n4980;
  wire [30:0] n4981;
  wire n4983;
  wire n4985;
  wire n4986;
  wire n4988;
  wire n4990;
  wire [2:0] n4991;
  reg [2:0] n4993;
  reg n4996;
  reg [3:0] n4998;
  reg n5001;
  reg [2:0] n5005;
  reg n5008;
  wire [2:0] n5011;
  wire [2:0] n5012;
  wire n5013;
  wire [3:0] n5014;
  wire n5015;
  wire [2:0] n5017;
  wire n5019;
  wire n5022;
  wire n5024;
  wire n5026;
  wire n5027;
  wire n5029;
  wire n5030;
  wire n5032;
  wire n5033;
  wire n5035;
  wire n5036;
  wire n5038;
  wire n5039;
  wire n5041;
  wire n5042;
  wire n5044;
  wire n5045;
  wire n5047;
  wire n5048;
  wire n5050;
  wire n5051;
  wire n5053;
  wire n5054;
  wire n5056;
  wire n5057;
  wire n5059;
  wire n5060;
  wire n5062;
  wire n5063;
  wire n5065;
  wire n5066;
  wire n5068;
  wire n5069;
  wire n5071;
  wire n5072;
  wire n5074;
  wire n5075;
  wire n5077;
  wire n5078;
  wire n5080;
  wire n5081;
  wire n5083;
  wire n5084;
  wire n5086;
  wire n5087;
  wire n5089;
  wire n5090;
  wire n5092;
  wire n5093;
  wire n5095;
  wire n5096;
  wire n5098;
  wire n5099;
  wire n5101;
  wire n5102;
  wire n5104;
  wire n5105;
  wire n5107;
  wire n5108;
  wire n5110;
  wire n5111;
  wire n5113;
  wire n5114;
  wire n5116;
  wire n5117;
  wire n5119;
  wire n5120;
  wire n5122;
  wire n5123;
  wire n5125;
  wire n5126;
  wire n5128;
  wire n5129;
  wire n5131;
  wire n5132;
  wire n5134;
  wire n5135;
  wire n5137;
  wire n5138;
  wire n5140;
  wire n5141;
  wire n5143;
  wire n5144;
  wire n5146;
  wire n5147;
  wire n5149;
  wire n5150;
  wire n5152;
  wire n5153;
  wire n5155;
  wire n5156;
  wire n5158;
  wire n5159;
  wire n5161;
  wire n5162;
  wire n5164;
  wire n5165;
  wire n5167;
  wire n5168;
  wire n5170;
  wire n5171;
  wire n5173;
  wire n5174;
  wire n5176;
  wire n5177;
  wire n5179;
  wire n5180;
  wire n5182;
  wire n5183;
  wire n5185;
  wire n5186;
  wire n5188;
  wire n5189;
  wire [30:0] n5190;
  wire n5192;
  wire n5194;
  wire n5195;
  wire n5197;
  wire n5199;
  wire [2:0] n5200;
  reg [2:0] n5202;
  reg n5205;
  reg [3:0] n5207;
  reg n5210;
  reg [2:0] n5214;
  reg n5217;
  wire n5219;
  wire n5221;
  wire n5222;
  wire n5224;
  wire n5225;
  wire n5227;
  wire n5228;
  wire n5230;
  wire n5231;
  wire n5233;
  wire n5234;
  wire n5236;
  wire n5237;
  wire n5239;
  wire n5240;
  wire [7:0] n5241;
  reg [2:0] n5247;
  reg [2:0] n5249;
  reg n5252;
  reg [2:0] n5254;
  reg [3:0] n5256;
  reg n5259;
  reg [2:0] n5261;
  reg n5264;
  reg n5267;
  wire n5269;
  wire n5271;
  wire n5273;
  wire n5274;
  wire n5276;
  wire n5277;
  wire n5279;
  wire n5280;
  wire n5282;
  wire n5283;
  wire n5285;
  wire n5286;
  wire n5288;
  wire n5289;
  wire n5291;
  wire n5292;
  wire n5294;
  wire n5295;
  wire n5297;
  wire n5298;
  wire n5300;
  wire n5301;
  wire n5303;
  wire n5304;
  wire n5306;
  wire n5307;
  wire n5309;
  wire n5310;
  wire n5312;
  wire n5313;
  wire n5315;
  wire n5316;
  wire n5318;
  wire n5319;
  wire n5321;
  wire n5322;
  wire n5324;
  wire n5325;
  wire n5327;
  wire n5328;
  wire n5330;
  wire n5331;
  wire n5333;
  wire n5334;
  wire n5336;
  wire n5337;
  wire n5339;
  wire n5340;
  wire n5342;
  wire n5343;
  wire n5345;
  wire n5346;
  wire n5348;
  wire n5349;
  wire n5351;
  wire n5352;
  wire n5354;
  wire n5355;
  wire n5357;
  wire n5358;
  wire n5360;
  wire n5361;
  wire n5363;
  wire n5364;
  wire n5366;
  wire n5367;
  wire n5369;
  wire n5370;
  wire n5372;
  wire n5373;
  wire n5375;
  wire n5376;
  wire n5378;
  wire n5379;
  wire n5381;
  wire n5382;
  wire n5384;
  wire n5385;
  wire n5387;
  wire n5388;
  wire n5390;
  wire n5391;
  wire n5393;
  wire n5394;
  wire n5396;
  wire n5397;
  wire n5399;
  wire n5400;
  wire n5402;
  wire n5403;
  wire n5405;
  wire n5406;
  wire n5408;
  wire n5409;
  wire n5411;
  wire n5412;
  wire n5414;
  wire n5415;
  wire n5417;
  wire n5418;
  wire n5420;
  wire n5421;
  wire n5423;
  wire n5424;
  wire n5426;
  wire n5427;
  wire n5429;
  wire n5430;
  wire n5432;
  wire n5433;
  wire n5435;
  wire n5436;
  wire n5438;
  wire n5439;
  wire n5441;
  wire n5442;
  wire n5444;
  wire n5445;
  wire n5447;
  wire n5448;
  wire n5450;
  wire n5451;
  wire n5453;
  wire n5454;
  wire n5456;
  wire n5457;
  wire n5459;
  wire n5460;
  wire n5462;
  wire n5463;
  wire n5465;
  wire n5466;
  wire n5468;
  wire n5469;
  wire n5471;
  wire n5472;
  wire n5474;
  wire n5475;
  wire n5477;
  wire n5478;
  wire n5480;
  wire n5481;
  wire n5483;
  wire n5484;
  wire n5486;
  wire n5487;
  wire n5489;
  wire n5490;
  wire n5492;
  wire n5493;
  wire n5495;
  wire n5496;
  wire n5498;
  wire n5499;
  wire n5501;
  wire n5502;
  wire n5504;
  wire n5505;
  wire n5507;
  wire n5508;
  wire n5510;
  wire n5511;
  wire n5513;
  wire n5514;
  wire n5516;
  wire n5517;
  wire n5519;
  wire n5520;
  wire n5522;
  wire n5523;
  wire n5525;
  wire n5526;
  wire n5528;
  wire n5529;
  wire n5531;
  wire n5532;
  wire n5534;
  wire n5535;
  wire n5537;
  wire n5538;
  wire n5540;
  wire n5541;
  wire n5543;
  wire n5544;
  wire n5546;
  wire n5547;
  wire n5549;
  wire n5550;
  wire n5552;
  wire n5553;
  wire n5555;
  wire n5556;
  wire n5558;
  wire n5559;
  wire n5561;
  wire n5562;
  wire n5564;
  wire n5565;
  wire n5567;
  wire n5568;
  wire n5570;
  wire n5571;
  wire n5573;
  wire n5574;
  wire n5576;
  wire n5577;
  wire n5579;
  wire n5580;
  wire n5582;
  wire n5583;
  wire n5585;
  wire n5586;
  wire n5588;
  wire n5589;
  wire n5591;
  wire n5592;
  wire n5594;
  wire n5595;
  wire n5597;
  wire n5598;
  wire n5600;
  wire n5601;
  wire n5603;
  wire n5604;
  wire n5606;
  wire n5607;
  wire n5609;
  wire n5610;
  wire n5612;
  wire n5613;
  wire n5615;
  wire n5616;
  wire n5618;
  wire n5619;
  wire n5621;
  wire n5622;
  wire n5624;
  wire n5625;
  wire n5627;
  wire n5628;
  wire n5630;
  wire n5631;
  wire n5633;
  wire n5634;
  wire n5636;
  wire n5637;
  wire n5639;
  wire n5640;
  wire n5642;
  wire n5643;
  wire n5645;
  wire n5646;
  wire n5648;
  wire n5649;
  wire n5651;
  wire n5652;
  wire n5654;
  wire n5655;
  wire n5657;
  wire n5658;
  wire n5660;
  wire n5661;
  wire n5663;
  wire n5664;
  wire n5666;
  wire n5667;
  wire n5669;
  wire n5670;
  wire n5672;
  wire n5673;
  wire n5675;
  wire n5676;
  wire n5678;
  wire n5679;
  wire n5681;
  wire n5682;
  wire n5684;
  wire n5685;
  wire n5687;
  wire n5688;
  wire n5690;
  wire n5691;
  wire n5693;
  wire n5694;
  wire n5696;
  wire n5697;
  wire n5699;
  wire n5700;
  wire n5702;
  wire n5703;
  wire n5705;
  wire n5706;
  wire n5708;
  wire n5709;
  wire n5711;
  wire n5712;
  wire n5714;
  wire n5715;
  wire n5717;
  wire n5718;
  wire n5720;
  wire n5721;
  wire n5723;
  wire n5724;
  wire n5726;
  wire n5727;
  wire n5729;
  wire n5730;
  wire n5732;
  wire n5733;
  wire n5735;
  wire n5736;
  wire n5738;
  wire n5739;
  wire n5741;
  wire n5742;
  wire n5744;
  wire n5745;
  wire n5747;
  wire n5748;
  wire n5750;
  wire n5751;
  wire n5753;
  wire n5754;
  wire n5756;
  wire n5757;
  wire n5759;
  wire n5760;
  wire n5762;
  wire n5763;
  wire n5765;
  wire n5766;
  wire n5768;
  wire n5769;
  wire n5771;
  wire n5772;
  wire n5774;
  wire n5775;
  wire n5777;
  wire n5778;
  wire n5780;
  wire n5782;
  wire n5783;
  wire n5785;
  wire n5787;
  wire n5789;
  wire n5791;
  wire [30:0] n5792;
  wire n5794;
  wire n5796;
  wire [1:0] n5797;
  wire n5799;
  wire [1:0] n5800;
  wire [2:0] n5802;
  wire [2:0] n5804;
  wire n5807;
  wire n5809;
  wire [1:0] n5810;
  wire n5812;
  wire [1:0] n5813;
  wire [2:0] n5815;
  wire [2:0] n5817;
  wire n5820;
  wire n5822;
  wire [3:0] n5823;
  reg n5827;
  reg n5830;
  reg n5834;
  reg [2:0] n5836;
  reg n5838;
  reg [2:0] n5842;
  reg n5845;
  reg n5848;
  wire n5850;
  wire n5852;
  wire n5853;
  wire n5855;
  wire n5856;
  wire n5858;
  wire n5859;
  wire [30:0] n5860;
  wire n5862;
  wire [1:0] n5863;
  wire n5865;
  wire [1:0] n5866;
  wire [3:0] n5869;
  wire [3:0] n5871;
  wire n5873;
  wire [1:0] n5874;
  wire n5876;
  wire [1:0] n5877;
  wire [3:0] n5880;
  wire [3:0] n5882;
  wire n5884;
  wire n5886;
  wire [3:0] n5887;
  reg n5891;
  reg n5894;
  reg [3:0] n5896;
  reg [2:0] n5900;
  reg n5903;
  reg n5906;
  reg n5910;
  wire n5912;
  wire n5914;
  wire n5915;
  wire n5917;
  wire n5918;
  wire n5920;
  wire n5921;
  wire [30:0] n5922;
  wire n5924;
  wire n5926;
  wire n5927;
  wire [3:0] n5930;
  wire n5932;
  wire n5933;
  wire n5934;
  wire [3:0] n5937;
  wire n5939;
  wire n5941;
  wire [3:0] n5942;
  reg [2:0] n5945;
  reg [3:0] n5948;
  reg [2:0] n5950;
  reg [3:0] n5953;
  reg [3:0] n5955;
  reg [2:0] n5959;
  reg n5962;
  reg n5965;
  reg n5968;
  wire n5970;
  wire n5972;
  wire n5973;
  wire n5975;
  wire n5976;
  wire n5978;
  wire n5979;
  wire [30:0] n5980;
  wire n5982;
  wire n5984;
  wire n5985;
  wire [3:0] n5988;
  wire n5990;
  wire n5992;
  wire n5994;
  wire [3:0] n5995;
  reg [2:0] n5998;
  reg [3:0] n6001;
  reg [2:0] n6003;
  reg [3:0] n6006;
  reg [3:0] n6008;
  reg n6011;
  reg n6014;
  reg [2:0] n6017;
  reg n6020;
  reg n6024;
  wire n6026;
  wire n6028;
  wire n6029;
  wire n6031;
  wire n6032;
  wire n6034;
  wire n6035;
  wire n6037;
  wire n6039;
  wire n6040;
  wire n6042;
  wire n6043;
  wire n6045;
  wire n6046;
  wire n6048;
  wire n6049;
  wire n6051;
  wire n6052;
  wire n6054;
  wire n6055;
  wire n6057;
  wire n6058;
  wire n6060;
  wire n6062;
  wire n6063;
  wire n6065;
  wire n6066;
  wire n6068;
  wire n6069;
  wire n6071;
  wire n6073;
  wire n6074;
  wire n6076;
  wire n6078;
  wire n6079;
  wire [30:0] n6080;
  wire [1:0] n6082;
  wire [30:0] n6083;
  wire [1:0] n6084;
  wire n6087;
  wire n6089;
  wire n6090;
  wire n6092;
  wire n6093;
  reg n6095;
  reg [1:0] n6097;
  reg n6100;
  wire n6102;
  wire [1:0] n6104;
  wire [30:0] n6105;
  wire [1:0] n6106;
  wire n6109;
  wire n6111;
  wire n6112;
  wire n6114;
  wire n6115;
  reg n6117;
  reg [1:0] n6119;
  reg n6122;
  wire n6124;
  wire [1:0] n6125;
  reg [2:0] n6127;
  reg n6131;
  reg [2:0] n6133;
  reg n6135;
  reg [1:0] n6137;
  reg n6139;
  reg [3:0] n6142;
  reg n6146;
  reg [1:0] n6149;
  reg n6153;
  wire n6155;
  wire n6157;
  wire n6158;
  wire n6160;
  wire n6161;
  wire n6163;
  wire n6164;
  wire [30:0] n6165;
  wire [1:0] n6167;
  wire [30:0] n6168;
  wire [1:0] n6169;
  wire n6172;
  wire n6174;
  wire n6175;
  wire n6177;
  wire n6178;
  reg n6180;
  reg [1:0] n6182;
  reg n6185;
  wire n6187;
  wire [1:0] n6189;
  wire [30:0] n6190;
  wire [1:0] n6191;
  wire n6193;
  wire n6195;
  wire n6196;
  wire n6198;
  wire n6199;
  reg n6202;
  reg [1:0] n6204;
  reg n6207;
  wire n6209;
  wire [1:0] n6210;
  reg [2:0] n6212;
  reg n6216;
  reg [2:0] n6218;
  reg n6220;
  reg [1:0] n6222;
  reg n6224;
  reg [3:0] n6227;
  reg n6231;
  reg [1:0] n6234;
  reg n6238;
  wire n6240;
  wire n6242;
  wire n6243;
  wire n6245;
  wire n6246;
  wire n6248;
  wire n6249;
  wire [30:0] n6250;
  wire n6252;
  wire n6256;
  wire n6258;
  wire n6260;
  wire [3:0] n6261;
  reg [2:0] n6263;
  reg n6266;
  reg [2:0] n6268;
  reg [2:0] n6270;
  reg [3:0] n6272;
  reg n6275;
  reg [2:0] n6279;
  reg n6282;
  reg n6285;
  reg n6288;
  wire n6290;
  wire [30:0] n6291;
  wire n6293;
  wire n6297;
  wire n6299;
  wire n6301;
  wire [3:0] n6302;
  reg [2:0] n6304;
  reg n6307;
  reg [2:0] n6309;
  reg [2:0] n6311;
  reg [3:0] n6313;
  reg n6316;
  reg [2:0] n6320;
  reg n6323;
  reg n6326;
  reg n6329;
  wire n6331;
  wire [30:0] n6332;
  wire n6334;
  wire n6336;
  wire n6338;
  wire [2:0] n6339;
  reg [3:0] n6343;
  reg [2:0] n6347;
  reg n6350;
  reg n6353;
  reg n6356;
  reg n6359;
  wire n6361;
  wire n6363;
  wire n6364;
  wire n6366;
  wire n6367;
  wire n6369;
  wire n6370;
  wire n6372;
  wire n6373;
  wire n6375;
  wire n6376;
  wire n6378;
  wire n6379;
  wire n6381;
  wire n6382;
  wire [30:0] n6383;
  wire n6385;
  wire [2:0] n6386;
  wire n6388;
  wire [2:0] n6389;
  wire n6392;
  wire [2:0] n6394;
  wire n6396;
  wire [1:0] n6397;
  reg n6399;
  reg [2:0] n6401;
  reg [2:0] n6404;
  reg n6407;
  reg n6410;
  reg [1:0] n6413;
  wire n6415;
  wire n6417;
  wire n6418;
  wire n6420;
  wire n6421;
  wire n6423;
  wire n6424;
  wire n6426;
  wire n6427;
  wire n6429;
  wire n6430;
  wire n6432;
  wire n6433;
  wire n6435;
  wire n6436;
  wire [30:0] n6437;
  wire [2:0] n6438;
  wire [2:0] n6439;
  wire n6441;
  wire n6444;
  wire n6446;
  wire n6448;
  wire [1:0] n6449;
  reg [2:0] n6451;
  reg n6453;
  reg [2:0] n6456;
  reg n6459;
  reg [1:0] n6462;
  reg n6465;
  wire n6467;
  wire n6469;
  wire n6470;
  wire n6472;
  wire n6473;
  wire n6475;
  wire n6476;
  wire n6478;
  wire n6479;
  wire n6481;
  wire n6482;
  wire n6484;
  wire n6485;
  wire n6487;
  wire n6488;
  wire [30:0] n6489;
  wire n6490;
  wire n6492;
  wire n6494;
  wire n6495;
  wire n6496;
  wire [3:0] n6499;
  wire n6501;
  wire n6503;
  wire [3:0] n6504;
  reg [2:0] n6507;
  wire [2:0] n6508;
  reg [2:0] n6510;
  wire n6511;
  reg n6513;
  reg n6516;
  reg [3:0] n6519;
  reg [3:0] n6523;
  reg [3:0] n6525;
  reg n6528;
  reg [2:0] n6532;
  reg n6535;
  reg n6538;
  reg [1:0] n6541;
  reg n6544;
  reg n6547;
  wire n6549;
  wire n6551;
  wire n6552;
  wire n6554;
  wire n6555;
  wire n6557;
  wire n6558;
  wire [30:0] n6559;
  wire n6561;
  wire n6562;
  wire n6564;
  wire n6565;
  wire n6566;
  wire [3:0] n6569;
  wire n6571;
  wire n6573;
  wire [3:0] n6574;
  reg [2:0] n6577;
  wire [2:0] n6578;
  reg [2:0] n6580;
  wire n6581;
  reg n6583;
  reg n6586;
  reg [3:0] n6589;
  reg [3:0] n6593;
  reg [3:0] n6595;
  reg n6598;
  reg [2:0] n6602;
  reg n6605;
  reg n6608;
  reg [1:0] n6611;
  reg n6614;
  reg n6617;
  wire n6619;
  wire n6621;
  wire n6622;
  wire n6624;
  wire n6625;
  wire n6627;
  wire n6628;
  wire n6630;
  wire n6632;
  wire n6633;
  wire n6635;
  wire n6636;
  wire n6638;
  wire n6639;
  wire n6641;
  wire n6643;
  wire n6644;
  wire [24:0] n6645;
  reg [2:0] n6661;
  reg [2:0] n6667;
  reg n6670;
  reg n6673;
  wire [2:0] n6674;
  wire [2:0] n6675;
  wire [2:0] n6676;
  reg [2:0] n6679;
  wire n6680;
  wire n6681;
  wire n6682;
  reg n6685;
  reg n6688;
  reg n6692;
  wire [2:0] n6694;
  wire [2:0] n6695;
  reg [2:0] n6698;
  wire n6700;
  wire n6701;
  reg n6704;
  wire n6705;
  wire n6706;
  wire n6707;
  wire n6709;
  wire n6710;
  wire n6711;
  wire n6712;
  wire n6713;
  reg n6716;
  wire [1:0] n6717;
  wire [1:0] n6718;
  wire [1:0] n6719;
  wire [1:0] n6721;
  wire [1:0] n6722;
  wire [1:0] n6723;
  wire [1:0] n6724;
  wire [1:0] n6725;
  reg [1:0] n6728;
  wire n6729;
  wire n6730;
  wire n6731;
  wire n6733;
  wire n6734;
  reg n6737;
  reg [3:0] n6740;
  reg n6744;
  reg n6747;
  reg [2:0] n6750;
  reg n6753;
  reg n6756;
  reg n6759;
  reg n6762;
  reg [2:0] n6769;
  reg n6772;
  reg n6775;
  reg n6778;
  reg n6781;
  reg n6784;
  reg n6787;
  reg n6790;
  reg [1:0] n6793;
  reg [1:0] n6799;
  reg n6802;
  reg n6805;
  wire [1:0] n6806;
  reg [2:0] n6807;
  reg [2:0] n6809;
  reg [1:0] n6811;
  reg n6814;
  reg n6817;
  wire [1:0] n6819;
  reg [1:0] n6821;
  wire n6822;
  wire n6823;
  reg n6825;
  wire n6826;
  reg n6828;
  reg n6832;
  reg n6835;
  reg [2:0] n6837;
  reg n6839;
  wire n6842;
  reg n6843;
  wire [1:0] n6844;
  reg [1:0] n6845;
  reg n6847;
  reg [3:0] n6851;
  reg n6852;
  reg n6855;
  reg n6858;
  reg [2:0] n6860;
  reg n6863;
  reg n6866;
  reg n6869;
  reg n6872;
  reg n6875;
  reg n6878;
  reg n6881;
  reg n6884;
  reg n6887;
  reg [2:0] n6890;
  reg n6893;
  reg n6896;
  reg n6899;
  reg n6902;
  reg n6905;
  reg n6908;
  reg n6911;
  reg n6914;
  reg n6917;
  reg n6920;
  reg n6923;
  reg n6926;
  reg n6929;
  reg n6932;
  reg n6935;
  reg [1:0] n6938;
  reg n6941;
  reg n6944;
  reg [1:0] n6947;
  reg n6950;
  reg n6953;
  reg n6955;
  reg n6958;
  wire n6961;
  wire n6963;
  wire n6965;
  wire n6966;
  wire [2:0] n6968;
  wire n6970;
  wire n6971;
  wire n6973;
  wire n6975;
  wire [2:0] n6977;
  wire n6980;
  wire n6982;
  wire n6983;
  wire n6985;
  wire n6987;
  wire [2:0] n6989;
  wire n6990;
  wire [3:0] n6991;
  wire [3:0] n6992;
  wire [3:0] n6993;
  wire n6994;
  wire n6995;
  localparam n6997 = 1'b0;
  localparam n6998 = 1'b0;
  wire [3:0] n6999;
  wire [3:0] n7000;
  assign mcycles = n6807; //(module output)
  assign tstates = n6989; //(module output)
  assign prefix = n6811; //(module output)
  assign inc_pc = n6985; //(module output)
  assign inc_wz = n6817; //(module output)
  assign incdec_16 = n6999; //(module output)
  assign read_to_reg = n6832; //(module output)
  assign read_to_acc = n6835; //(module output)
  assign set_busa_to = n7000; //(module output)
  assign set_busb_to = n6993; //(module output)
  assign alu_op = n6851; //(module output)
  assign save_alu = n6852; //(module output)
  assign preservec = n6855; //(module output)
  assign arith16 = n6858; //(module output)
  assign set_addr_to = n6977; //(module output)
  assign iorq = n6863; //(module output)
  assign jump = n6866; //(module output)
  assign jumpe = n6869; //(module output)
  assign jumpxy = n6872; //(module output)
  assign call = n6875; //(module output)
  assign rstp = n6878; //(module output)
  assign ldz = n6881; //(module output)
  assign ldw = n6884; //(module output)
  assign ldsphl = n6887; //(module output)
  assign special_ld = n6890; //(module output)
  assign exchangedh = n6893; //(module output)
  assign exchangerp = n6896; //(module output)
  assign exchangeaf = n6899; //(module output)
  assign exchangers = n6902; //(module output)
  assign i_djnz = n6905; //(module output)
  assign i_cpl = n6908; //(module output)
  assign i_ccf = n6911; //(module output)
  assign i_scf = n6914; //(module output)
  assign i_retn = n6917; //(module output)
  assign i_bt = n6920; //(module output)
  assign i_bc = n6923; //(module output)
  assign i_btr = n6926; //(module output)
  assign i_rld = n6929; //(module output)
  assign i_rrd = n6932; //(module output)
  assign i_inrc = n6935; //(module output)
  assign i_mulub = n6997; //(module output)
  assign i_mulu = n6998; //(module output)
  assign setwz = n6938; //(module output)
  assign setdi = n6941; //(module output)
  assign setei = n6944; //(module output)
  assign imode = n6947; //(module output)
  assign halt = n6950; //(module output)
  assign noread = n6995; //(module output)
  assign write = n6955; //(module output)
  assign xybit_undoc = n6958; //(module output)
  /*# t80_mcode.vhd:202:26 */
  assign n1980 = ir[5:3]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n1981 = ir[2:0]; // extract
  /*# t80_mcode.vhd:204:28 */
  assign n1982 = ir[5:4]; // extract
  /*# t80_mcode.vhd:208:27 */
  assign n1984 = mcycle == 3'b001;
  /*# t80_mcode.vhd:208:17 */
  assign n1987 = n1984 ? 3'b100 : 3'b011;
  /*# t80_mcode.vhd:221:35 */
  assign n1988 = ir[5:3]; // extract
  /*# t80_mcode.vhd:221:31 */
  assign n1990 = {1'b0, n1988};
  /*# t80_mcode.vhd:273:17 */
  assign n1992 = ir == 8'b01000000;
  /*# t80_mcode.vhd:273:32 */
  assign n1994 = ir == 8'b01000001;
  /*# t80_mcode.vhd:273:32 */
  assign n1995 = n1992 | n1994;
  /*# t80_mcode.vhd:273:43 */
  assign n1997 = ir == 8'b01000010;
  /*# t80_mcode.vhd:273:43 */
  assign n1998 = n1995 | n1997;
  /*# t80_mcode.vhd:273:54 */
  assign n2000 = ir == 8'b01000011;
  /*# t80_mcode.vhd:273:54 */
  assign n2001 = n1998 | n2000;
  /*# t80_mcode.vhd:273:65 */
  assign n2003 = ir == 8'b01000100;
  /*# t80_mcode.vhd:273:65 */
  assign n2004 = n2001 | n2003;
  /*# t80_mcode.vhd:273:76 */
  assign n2006 = ir == 8'b01000101;
  /*# t80_mcode.vhd:273:76 */
  assign n2007 = n2004 | n2006;
  /*# t80_mcode.vhd:273:87 */
  assign n2009 = ir == 8'b01000111;
  /*# t80_mcode.vhd:273:87 */
  assign n2010 = n2007 | n2009;
  /*# t80_mcode.vhd:274:25 */
  assign n2012 = ir == 8'b01001000;
  /*# t80_mcode.vhd:274:25 */
  assign n2013 = n2010 | n2012;
  /*# t80_mcode.vhd:274:36 */
  assign n2015 = ir == 8'b01001001;
  /*# t80_mcode.vhd:274:36 */
  assign n2016 = n2013 | n2015;
  /*# t80_mcode.vhd:274:47 */
  assign n2018 = ir == 8'b01001010;
  /*# t80_mcode.vhd:274:47 */
  assign n2019 = n2016 | n2018;
  /*# t80_mcode.vhd:274:58 */
  assign n2021 = ir == 8'b01001011;
  /*# t80_mcode.vhd:274:58 */
  assign n2022 = n2019 | n2021;
  /*# t80_mcode.vhd:274:69 */
  assign n2024 = ir == 8'b01001100;
  /*# t80_mcode.vhd:274:69 */
  assign n2025 = n2022 | n2024;
  /*# t80_mcode.vhd:274:80 */
  assign n2027 = ir == 8'b01001101;
  /*# t80_mcode.vhd:274:80 */
  assign n2028 = n2025 | n2027;
  /*# t80_mcode.vhd:274:91 */
  assign n2030 = ir == 8'b01001111;
  /*# t80_mcode.vhd:274:91 */
  assign n2031 = n2028 | n2030;
  /*# t80_mcode.vhd:275:25 */
  assign n2033 = ir == 8'b01010000;
  /*# t80_mcode.vhd:275:25 */
  assign n2034 = n2031 | n2033;
  /*# t80_mcode.vhd:275:36 */
  assign n2036 = ir == 8'b01010001;
  /*# t80_mcode.vhd:275:36 */
  assign n2037 = n2034 | n2036;
  /*# t80_mcode.vhd:275:47 */
  assign n2039 = ir == 8'b01010010;
  /*# t80_mcode.vhd:275:47 */
  assign n2040 = n2037 | n2039;
  /*# t80_mcode.vhd:275:58 */
  assign n2042 = ir == 8'b01010011;
  /*# t80_mcode.vhd:275:58 */
  assign n2043 = n2040 | n2042;
  /*# t80_mcode.vhd:275:69 */
  assign n2045 = ir == 8'b01010100;
  /*# t80_mcode.vhd:275:69 */
  assign n2046 = n2043 | n2045;
  /*# t80_mcode.vhd:275:80 */
  assign n2048 = ir == 8'b01010101;
  /*# t80_mcode.vhd:275:80 */
  assign n2049 = n2046 | n2048;
  /*# t80_mcode.vhd:275:91 */
  assign n2051 = ir == 8'b01010111;
  /*# t80_mcode.vhd:275:91 */
  assign n2052 = n2049 | n2051;
  /*# t80_mcode.vhd:276:25 */
  assign n2054 = ir == 8'b01011000;
  /*# t80_mcode.vhd:276:25 */
  assign n2055 = n2052 | n2054;
  /*# t80_mcode.vhd:276:36 */
  assign n2057 = ir == 8'b01011001;
  /*# t80_mcode.vhd:276:36 */
  assign n2058 = n2055 | n2057;
  /*# t80_mcode.vhd:276:47 */
  assign n2060 = ir == 8'b01011010;
  /*# t80_mcode.vhd:276:47 */
  assign n2061 = n2058 | n2060;
  /*# t80_mcode.vhd:276:58 */
  assign n2063 = ir == 8'b01011011;
  /*# t80_mcode.vhd:276:58 */
  assign n2064 = n2061 | n2063;
  /*# t80_mcode.vhd:276:69 */
  assign n2066 = ir == 8'b01011100;
  /*# t80_mcode.vhd:276:69 */
  assign n2067 = n2064 | n2066;
  /*# t80_mcode.vhd:276:80 */
  assign n2069 = ir == 8'b01011101;
  /*# t80_mcode.vhd:276:80 */
  assign n2070 = n2067 | n2069;
  /*# t80_mcode.vhd:276:91 */
  assign n2072 = ir == 8'b01011111;
  /*# t80_mcode.vhd:276:91 */
  assign n2073 = n2070 | n2072;
  /*# t80_mcode.vhd:277:25 */
  assign n2075 = ir == 8'b01100000;
  /*# t80_mcode.vhd:277:25 */
  assign n2076 = n2073 | n2075;
  /*# t80_mcode.vhd:277:36 */
  assign n2078 = ir == 8'b01100001;
  /*# t80_mcode.vhd:277:36 */
  assign n2079 = n2076 | n2078;
  /*# t80_mcode.vhd:277:47 */
  assign n2081 = ir == 8'b01100010;
  /*# t80_mcode.vhd:277:47 */
  assign n2082 = n2079 | n2081;
  /*# t80_mcode.vhd:277:58 */
  assign n2084 = ir == 8'b01100011;
  /*# t80_mcode.vhd:277:58 */
  assign n2085 = n2082 | n2084;
  /*# t80_mcode.vhd:277:69 */
  assign n2087 = ir == 8'b01100100;
  /*# t80_mcode.vhd:277:69 */
  assign n2088 = n2085 | n2087;
  /*# t80_mcode.vhd:277:80 */
  assign n2090 = ir == 8'b01100101;
  /*# t80_mcode.vhd:277:80 */
  assign n2091 = n2088 | n2090;
  /*# t80_mcode.vhd:277:91 */
  assign n2093 = ir == 8'b01100111;
  /*# t80_mcode.vhd:277:91 */
  assign n2094 = n2091 | n2093;
  /*# t80_mcode.vhd:278:25 */
  assign n2096 = ir == 8'b01101000;
  /*# t80_mcode.vhd:278:25 */
  assign n2097 = n2094 | n2096;
  /*# t80_mcode.vhd:278:36 */
  assign n2099 = ir == 8'b01101001;
  /*# t80_mcode.vhd:278:36 */
  assign n2100 = n2097 | n2099;
  /*# t80_mcode.vhd:278:47 */
  assign n2102 = ir == 8'b01101010;
  /*# t80_mcode.vhd:278:47 */
  assign n2103 = n2100 | n2102;
  /*# t80_mcode.vhd:278:58 */
  assign n2105 = ir == 8'b01101011;
  /*# t80_mcode.vhd:278:58 */
  assign n2106 = n2103 | n2105;
  /*# t80_mcode.vhd:278:69 */
  assign n2108 = ir == 8'b01101100;
  /*# t80_mcode.vhd:278:69 */
  assign n2109 = n2106 | n2108;
  /*# t80_mcode.vhd:278:80 */
  assign n2111 = ir == 8'b01101101;
  /*# t80_mcode.vhd:278:80 */
  assign n2112 = n2109 | n2111;
  /*# t80_mcode.vhd:278:91 */
  assign n2114 = ir == 8'b01101111;
  /*# t80_mcode.vhd:278:91 */
  assign n2115 = n2112 | n2114;
  /*# t80_mcode.vhd:279:25 */
  assign n2117 = ir == 8'b01111000;
  /*# t80_mcode.vhd:279:25 */
  assign n2118 = n2115 | n2117;
  /*# t80_mcode.vhd:279:36 */
  assign n2120 = ir == 8'b01111001;
  /*# t80_mcode.vhd:279:36 */
  assign n2121 = n2118 | n2120;
  /*# t80_mcode.vhd:279:47 */
  assign n2123 = ir == 8'b01111010;
  /*# t80_mcode.vhd:279:47 */
  assign n2124 = n2121 | n2123;
  /*# t80_mcode.vhd:279:58 */
  assign n2126 = ir == 8'b01111011;
  /*# t80_mcode.vhd:279:58 */
  assign n2127 = n2124 | n2126;
  /*# t80_mcode.vhd:279:69 */
  assign n2129 = ir == 8'b01111100;
  /*# t80_mcode.vhd:279:69 */
  assign n2130 = n2127 | n2129;
  /*# t80_mcode.vhd:279:80 */
  assign n2132 = ir == 8'b01111101;
  /*# t80_mcode.vhd:279:80 */
  assign n2133 = n2130 | n2132;
  /*# t80_mcode.vhd:279:91 */
  assign n2135 = ir == 8'b01111111;
  /*# t80_mcode.vhd:279:91 */
  assign n2136 = n2133 | n2135;
  /*# t80_mcode.vhd:288:30 */
  assign n2137 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:289:25 */
  assign n2139 = n2137 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2139)
      1'b1: n2142 = 1'b1;
      default: n2142 = 1'b0;
    endcase
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2139)
      1'b1: n2145 = 1'b1;
      default: n2145 = 1'b0;
    endcase
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2139)
      1'b1: n2147 = n1980;
      default: n2147 = 3'b000;
    endcase
  /*# t80_mcode.vhd:285:17 */
  assign n2149 = ir == 8'b00000110;
  /*# t80_mcode.vhd:285:32 */
  assign n2151 = ir == 8'b00001110;
  /*# t80_mcode.vhd:285:32 */
  assign n2152 = n2149 | n2151;
  /*# t80_mcode.vhd:285:43 */
  assign n2154 = ir == 8'b00010110;
  /*# t80_mcode.vhd:285:43 */
  assign n2155 = n2152 | n2154;
  /*# t80_mcode.vhd:285:54 */
  assign n2157 = ir == 8'b00011110;
  /*# t80_mcode.vhd:285:54 */
  assign n2158 = n2155 | n2157;
  /*# t80_mcode.vhd:285:65 */
  assign n2160 = ir == 8'b00100110;
  /*# t80_mcode.vhd:285:65 */
  assign n2161 = n2158 | n2160;
  /*# t80_mcode.vhd:285:76 */
  assign n2163 = ir == 8'b00101110;
  /*# t80_mcode.vhd:285:76 */
  assign n2164 = n2161 | n2163;
  /*# t80_mcode.vhd:285:87 */
  assign n2166 = ir == 8'b00111110;
  /*# t80_mcode.vhd:285:87 */
  assign n2167 = n2164 | n2166;
  /*# t80_mcode.vhd:298:30 */
  assign n2168 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:299:25 */
  assign n2170 = n2168 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:301:25 */
  assign n2172 = n2168 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:298:25 */
  assign n2173 = {n2172, n2170};
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2173)
      2'b10: n2176 = 1'b1;
      2'b01: n2176 = 1'b0;
      default: n2176 = 1'b0;
    endcase
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2173)
      2'b10: n2178 = n1980;
      2'b01: n2178 = 3'b000;
      default: n2178 = 3'b000;
    endcase
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2173)
      2'b10: n2181 = 3'b111;
      2'b01: n2181 = 3'b010;
      default: n2181 = 3'b111;
    endcase
  /*# t80_mcode.vhd:295:17 */
  assign n2183 = ir == 8'b01000110;
  /*# t80_mcode.vhd:295:32 */
  assign n2185 = ir == 8'b01001110;
  /*# t80_mcode.vhd:295:32 */
  assign n2186 = n2183 | n2185;
  /*# t80_mcode.vhd:295:43 */
  assign n2188 = ir == 8'b01010110;
  /*# t80_mcode.vhd:295:43 */
  assign n2189 = n2186 | n2188;
  /*# t80_mcode.vhd:295:54 */
  assign n2191 = ir == 8'b01011110;
  /*# t80_mcode.vhd:295:54 */
  assign n2192 = n2189 | n2191;
  /*# t80_mcode.vhd:295:65 */
  assign n2194 = ir == 8'b01100110;
  /*# t80_mcode.vhd:295:65 */
  assign n2195 = n2192 | n2194;
  /*# t80_mcode.vhd:295:76 */
  assign n2197 = ir == 8'b01101110;
  /*# t80_mcode.vhd:295:76 */
  assign n2198 = n2195 | n2197;
  /*# t80_mcode.vhd:295:87 */
  assign n2200 = ir == 8'b01111110;
  /*# t80_mcode.vhd:295:87 */
  assign n2201 = n2198 | n2200;
  /*# t80_mcode.vhd:309:30 */
  assign n2202 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:310:25 */
  assign n2205 = n2202 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:314:25 */
  assign n2207 = n2202 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:309:25 */
  assign n2208 = {n2207, n2205};
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2208)
      2'b10: n2210 = 3'b000;
      2'b01: n2210 = n1981;
      default: n2210 = 3'b000;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2208)
      2'b10: n2212 = 1'b0;
      2'b01: n2212 = 1'b0;
      default: n2212 = 1'b0;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2208)
      2'b10: n2215 = 3'b111;
      2'b01: n2215 = 3'b010;
      default: n2215 = 3'b111;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2208)
      2'b10: n2218 = 1'b1;
      2'b01: n2218 = 1'b0;
      default: n2218 = 1'b0;
    endcase
  /*# t80_mcode.vhd:306:17 */
  assign n2220 = ir == 8'b01110000;
  /*# t80_mcode.vhd:306:32 */
  assign n2222 = ir == 8'b01110001;
  /*# t80_mcode.vhd:306:32 */
  assign n2223 = n2220 | n2222;
  /*# t80_mcode.vhd:306:43 */
  assign n2225 = ir == 8'b01110010;
  /*# t80_mcode.vhd:306:43 */
  assign n2226 = n2223 | n2225;
  /*# t80_mcode.vhd:306:54 */
  assign n2228 = ir == 8'b01110011;
  /*# t80_mcode.vhd:306:54 */
  assign n2229 = n2226 | n2228;
  /*# t80_mcode.vhd:306:65 */
  assign n2231 = ir == 8'b01110100;
  /*# t80_mcode.vhd:306:65 */
  assign n2232 = n2229 | n2231;
  /*# t80_mcode.vhd:306:76 */
  assign n2234 = ir == 8'b01110101;
  /*# t80_mcode.vhd:306:76 */
  assign n2235 = n2232 | n2234;
  /*# t80_mcode.vhd:306:87 */
  assign n2237 = ir == 8'b01110111;
  /*# t80_mcode.vhd:306:87 */
  assign n2238 = n2235 | n2237;
  /*# t80_mcode.vhd:321:30 */
  assign n2239 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:322:25 */
  assign n2242 = n2239 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:327:25 */
  assign n2244 = n2239 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:321:25 */
  assign n2245 = {n2244, n2242};
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2245)
      2'b10: n2248 = 1'b0;
      2'b01: n2248 = 1'b1;
      default: n2248 = 1'b0;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2245)
      2'b10: n2250 = 3'b000;
      2'b01: n2250 = n1981;
      default: n2250 = 3'b000;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2245)
      2'b10: n2252 = 1'b0;
      2'b01: n2252 = 1'b0;
      default: n2252 = 1'b0;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2245)
      2'b10: n2255 = 3'b111;
      2'b01: n2255 = 3'b010;
      default: n2255 = 3'b111;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2245)
      2'b10: n2258 = 1'b1;
      2'b01: n2258 = 1'b0;
      default: n2258 = 1'b0;
    endcase
  /*# t80_mcode.vhd:318:17 */
  assign n2260 = ir == 8'b00110110;
  /*# t80_mcode.vhd:334:30 */
  assign n2261 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:335:25 */
  assign n2263 = n2261 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:337:25 */
  assign n2265 = n2261 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:334:25 */
  assign n2266 = {n2265, n2263};
  /*# t80_mcode.vhd:334:25 */
  always @*
    case (n2266)
      2'b10: n2269 = 1'b1;
      2'b01: n2269 = 1'b0;
      default: n2269 = 1'b0;
    endcase
  /*# t80_mcode.vhd:334:25 */
  always @*
    case (n2266)
      2'b10: n2272 = 3'b111;
      2'b01: n2272 = 3'b000;
      default: n2272 = 3'b111;
    endcase
  /*# t80_mcode.vhd:331:17 */
  assign n2274 = ir == 8'b00001010;
  /*# t80_mcode.vhd:344:30 */
  assign n2275 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:345:25 */
  assign n2277 = n2275 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:347:25 */
  assign n2279 = n2275 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:344:25 */
  assign n2280 = {n2279, n2277};
  /*# t80_mcode.vhd:344:25 */
  always @*
    case (n2280)
      2'b10: n2283 = 1'b1;
      2'b01: n2283 = 1'b0;
      default: n2283 = 1'b0;
    endcase
  /*# t80_mcode.vhd:344:25 */
  always @*
    case (n2280)
      2'b10: n2286 = 3'b111;
      2'b01: n2286 = 3'b001;
      default: n2286 = 3'b111;
    endcase
  /*# t80_mcode.vhd:341:17 */
  assign n2288 = ir == 8'b00011010;
  /*# t80_mcode.vhd:366:38 */
  assign n2289 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:367:33 */
  assign n2291 = n2289 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:370:33 */
  assign n2293 = n2289 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:373:33 */
  assign n2295 = n2289 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:366:33 */
  assign n2296 = {n2295, n2293, n2291};
  /*# t80_mcode.vhd:366:33 */
  always @*
    case (n2296)
      3'b100: n2300 = 1'b0;
      3'b010: n2300 = 1'b1;
      3'b001: n2300 = 1'b1;
      default: n2300 = 1'b0;
    endcase
  /*# t80_mcode.vhd:366:33 */
  always @*
    case (n2296)
      3'b100: n2303 = 1'b1;
      3'b010: n2303 = 1'b0;
      3'b001: n2303 = 1'b0;
      default: n2303 = 1'b0;
    endcase
  /*# t80_mcode.vhd:366:33 */
  always @*
    case (n2296)
      3'b100: n2306 = 3'b111;
      3'b010: n2306 = 3'b110;
      3'b001: n2306 = 3'b111;
      default: n2306 = 3'b111;
    endcase
  /*# t80_mcode.vhd:366:33 */
  always @*
    case (n2296)
      3'b100: n2309 = 1'b0;
      3'b010: n2309 = 1'b0;
      3'b001: n2309 = 1'b1;
      default: n2309 = 1'b0;
    endcase
  /*# t80_mcode.vhd:351:17 */
  assign n2311 = ir == 8'b00111010;
  /*# t80_mcode.vhd:381:30 */
  assign n2312 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:382:25 */
  assign n2314 = n2312 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:386:25 */
  assign n2316 = n2312 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:381:25 */
  assign n2317 = {n2316, n2314};
  /*# t80_mcode.vhd:381:25 */
  always @*
    case (n2317)
      2'b10: n2320 = 4'b0000;
      2'b01: n2320 = 4'b0111;
      default: n2320 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:381:25 */
  always @*
    case (n2317)
      2'b10: n2323 = 3'b111;
      2'b01: n2323 = 3'b000;
      default: n2323 = 3'b111;
    endcase
  /*# t80_mcode.vhd:381:25 */
  always @*
    case (n2317)
      2'b10: n2326 = 2'b00;
      2'b01: n2326 = 2'b10;
      default: n2326 = 2'b00;
    endcase
  /*# t80_mcode.vhd:381:25 */
  always @*
    case (n2317)
      2'b10: n2329 = 1'b1;
      2'b01: n2329 = 1'b0;
      default: n2329 = 1'b0;
    endcase
  /*# t80_mcode.vhd:378:17 */
  assign n2331 = ir == 8'b00000010;
  /*# t80_mcode.vhd:393:30 */
  assign n2332 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:394:25 */
  assign n2334 = n2332 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:398:25 */
  assign n2336 = n2332 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:393:25 */
  assign n2337 = {n2336, n2334};
  /*# t80_mcode.vhd:393:25 */
  always @*
    case (n2337)
      2'b10: n2340 = 4'b0000;
      2'b01: n2340 = 4'b0111;
      default: n2340 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:393:25 */
  always @*
    case (n2337)
      2'b10: n2343 = 3'b111;
      2'b01: n2343 = 3'b001;
      default: n2343 = 3'b111;
    endcase
  /*# t80_mcode.vhd:393:25 */
  always @*
    case (n2337)
      2'b10: n2346 = 2'b00;
      2'b01: n2346 = 2'b10;
      default: n2346 = 2'b00;
    endcase
  /*# t80_mcode.vhd:393:25 */
  always @*
    case (n2337)
      2'b10: n2349 = 1'b1;
      2'b01: n2349 = 1'b0;
      default: n2349 = 1'b0;
    endcase
  /*# t80_mcode.vhd:390:17 */
  assign n2351 = ir == 8'b00010010;
  /*# t80_mcode.vhd:418:38 */
  assign n2352 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:419:33 */
  assign n2354 = n2352 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:422:33 */
  assign n2356 = n2352 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:427:33 */
  assign n2358 = n2352 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:418:33 */
  assign n2359 = {n2358, n2356, n2354};
  /*# t80_mcode.vhd:418:33 */
  always @*
    case (n2359)
      3'b100: n2363 = 1'b0;
      3'b010: n2363 = 1'b1;
      3'b001: n2363 = 1'b1;
      default: n2363 = 1'b0;
    endcase
  /*# t80_mcode.vhd:418:33 */
  always @*
    case (n2359)
      3'b100: n2366 = 4'b0000;
      3'b010: n2366 = 4'b0111;
      3'b001: n2366 = 4'b0000;
      default: n2366 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:418:33 */
  always @*
    case (n2359)
      3'b100: n2369 = 3'b111;
      3'b010: n2369 = 3'b110;
      3'b001: n2369 = 3'b111;
      default: n2369 = 3'b111;
    endcase
  /*# t80_mcode.vhd:418:33 */
  always @*
    case (n2359)
      3'b100: n2372 = 1'b0;
      3'b010: n2372 = 1'b0;
      3'b001: n2372 = 1'b1;
      default: n2372 = 1'b0;
    endcase
  /*# t80_mcode.vhd:418:33 */
  always @*
    case (n2359)
      3'b100: n2375 = 2'b00;
      3'b010: n2375 = 2'b10;
      3'b001: n2375 = 2'b00;
      default: n2375 = 2'b00;
    endcase
  /*# t80_mcode.vhd:418:33 */
  always @*
    case (n2359)
      3'b100: n2378 = 1'b1;
      3'b010: n2378 = 1'b0;
      3'b001: n2378 = 1'b0;
      default: n2378 = 1'b0;
    endcase
  /*# t80_mcode.vhd:402:17 */
  assign n2380 = ir == 8'b00110010;
  /*# t80_mcode.vhd:437:30 */
  assign n2381 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:441:42 */
  assign n2383 = n1982 == 2'b11;
  /*# t80_mcode.vhd:441:33 */
  assign n2385 = {n1982, 1'b1};
  /*# t80_mcode.vhd:441:33 */
  assign n2387 = n2383 ? 3'b000 : n2385;
  /*# t80_mcode.vhd:441:33 */
  assign n2390 = n2383 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:438:25 */
  assign n2392 = n2381 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:450:42 */
  assign n2394 = n1982 == 2'b11;
  /*# t80_mcode.vhd:450:33 */
  assign n2396 = {n1982, 1'b0};
  /*# t80_mcode.vhd:450:33 */
  assign n2398 = n2394 ? 3'b001 : n2396;
  /*# t80_mcode.vhd:450:33 */
  assign n2401 = n2394 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:447:25 */
  assign n2403 = n2381 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:437:25 */
  assign n2404 = {n2403, n2392};
  /*# t80_mcode.vhd:437:25 */
  always @*
    case (n2404)
      2'b10: n2408 = 1'b1;
      2'b01: n2408 = 1'b1;
      default: n2408 = 1'b0;
    endcase
  /*# t80_mcode.vhd:437:25 */
  always @*
    case (n2404)
      2'b10: n2412 = 1'b1;
      2'b01: n2412 = 1'b1;
      default: n2412 = 1'b0;
    endcase
  /*# t80_mcode.vhd:437:25 */
  always @*
    case (n2404)
      2'b10: n2414 = n2398;
      2'b01: n2414 = n2387;
      default: n2414 = 3'b000;
    endcase
  /*# t80_mcode.vhd:437:25 */
  always @*
    case (n2404)
      2'b10: n2416 = n2401;
      2'b01: n2416 = n2390;
      default: n2416 = 1'b0;
    endcase
  /*# t80_mcode.vhd:434:17 */
  assign n2418 = ir == 8'b00000001;
  /*# t80_mcode.vhd:434:32 */
  assign n2420 = ir == 8'b00010001;
  /*# t80_mcode.vhd:434:32 */
  assign n2421 = n2418 | n2420;
  /*# t80_mcode.vhd:434:43 */
  assign n2423 = ir == 8'b00100001;
  /*# t80_mcode.vhd:434:43 */
  assign n2424 = n2421 | n2423;
  /*# t80_mcode.vhd:434:54 */
  assign n2426 = ir == 8'b00110001;
  /*# t80_mcode.vhd:434:54 */
  assign n2427 = n2424 | n2426;
  /*# t80_mcode.vhd:473:38 */
  assign n2428 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:474:33 */
  assign n2430 = n2428 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:477:33 */
  assign n2432 = n2428 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:481:33 */
  assign n2435 = n2428 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:486:33 */
  assign n2438 = n2428 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:473:33 */
  assign n2439 = {n2438, n2435, n2432, n2430};
  /*# t80_mcode.vhd:473:33 */
  always @*
    case (n2439)
      4'b1000: n2443 = 1'b0;
      4'b0100: n2443 = 1'b0;
      4'b0010: n2443 = 1'b1;
      4'b0001: n2443 = 1'b1;
      default: n2443 = 1'b0;
    endcase
  /*# t80_mcode.vhd:473:33 */
  always @*
    case (n2439)
      4'b1000: n2446 = 1'b0;
      4'b0100: n2446 = 1'b1;
      4'b0010: n2446 = 1'b0;
      4'b0001: n2446 = 1'b0;
      default: n2446 = 1'b0;
    endcase
  /*# t80_mcode.vhd:473:33 */
  always @*
    case (n2439)
      4'b1000: n2450 = 1'b1;
      4'b0100: n2450 = 1'b1;
      4'b0010: n2450 = 1'b0;
      4'b0001: n2450 = 1'b0;
      default: n2450 = 1'b0;
    endcase
  /*# t80_mcode.vhd:473:33 */
  always @*
    case (n2439)
      4'b1000: n2452 = 3'b100;
      4'b0100: n2452 = 3'b101;
      4'b0010: n2452 = 3'b000;
      4'b0001: n2452 = 3'b000;
      default: n2452 = 3'b000;
    endcase
  /*# t80_mcode.vhd:473:33 */
  always @*
    case (n2439)
      4'b1000: n2456 = 3'b111;
      4'b0100: n2456 = 3'b110;
      4'b0010: n2456 = 3'b110;
      4'b0001: n2456 = 3'b111;
      default: n2456 = 3'b111;
    endcase
  /*# t80_mcode.vhd:473:33 */
  always @*
    case (n2439)
      4'b1000: n2459 = 1'b0;
      4'b0100: n2459 = 1'b0;
      4'b0010: n2459 = 1'b0;
      4'b0001: n2459 = 1'b1;
      default: n2459 = 1'b0;
    endcase
  /*# t80_mcode.vhd:473:33 */
  always @*
    case (n2439)
      4'b1000: n2462 = 1'b0;
      4'b0100: n2462 = 1'b0;
      4'b0010: n2462 = 1'b1;
      4'b0001: n2462 = 1'b0;
      default: n2462 = 1'b0;
    endcase
  /*# t80_mcode.vhd:458:17 */
  assign n2464 = ir == 8'b00101010;
  /*# t80_mcode.vhd:508:38 */
  assign n2465 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:509:33 */
  assign n2467 = n2465 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:512:33 */
  assign n2469 = n2465 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:517:33 */
  assign n2471 = n2465 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:522:33 */
  assign n2473 = n2465 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:508:33 */
  assign n2474 = {n2473, n2471, n2469, n2467};
  /*# t80_mcode.vhd:508:33 */
  always @*
    case (n2474)
      4'b1000: n2478 = 1'b0;
      4'b0100: n2478 = 1'b0;
      4'b0010: n2478 = 1'b1;
      4'b0001: n2478 = 1'b1;
      default: n2478 = 1'b0;
    endcase
  /*# t80_mcode.vhd:508:33 */
  always @*
    case (n2474)
      4'b1000: n2481 = 1'b0;
      4'b0100: n2481 = 1'b1;
      4'b0010: n2481 = 1'b0;
      4'b0001: n2481 = 1'b0;
      default: n2481 = 1'b0;
    endcase
  /*# t80_mcode.vhd:508:33 */
  always @*
    case (n2474)
      4'b1000: n2485 = 4'b0000;
      4'b0100: n2485 = 4'b0100;
      4'b0010: n2485 = 4'b0101;
      4'b0001: n2485 = 4'b0000;
      default: n2485 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:508:33 */
  always @*
    case (n2474)
      4'b1000: n2489 = 3'b111;
      4'b0100: n2489 = 3'b110;
      4'b0010: n2489 = 3'b110;
      4'b0001: n2489 = 3'b111;
      default: n2489 = 3'b111;
    endcase
  /*# t80_mcode.vhd:508:33 */
  always @*
    case (n2474)
      4'b1000: n2492 = 1'b0;
      4'b0100: n2492 = 1'b0;
      4'b0010: n2492 = 1'b0;
      4'b0001: n2492 = 1'b1;
      default: n2492 = 1'b0;
    endcase
  /*# t80_mcode.vhd:508:33 */
  always @*
    case (n2474)
      4'b1000: n2495 = 1'b0;
      4'b0100: n2495 = 1'b0;
      4'b0010: n2495 = 1'b1;
      4'b0001: n2495 = 1'b0;
      default: n2495 = 1'b0;
    endcase
  /*# t80_mcode.vhd:508:33 */
  always @*
    case (n2474)
      4'b1000: n2499 = 1'b1;
      4'b0100: n2499 = 1'b1;
      4'b0010: n2499 = 1'b0;
      4'b0001: n2499 = 1'b0;
      default: n2499 = 1'b0;
    endcase
  /*# t80_mcode.vhd:492:17 */
  assign n2501 = ir == 8'b00100010;
  /*# t80_mcode.vhd:527:17 */
  assign n2503 = ir == 8'b11111001;
  /*# t80_mcode.vhd:534:30 */
  assign n2504 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:539:42 */
  assign n2506 = n1982 == 2'b11;
  /*# t80_mcode.vhd:539:33 */
  assign n2509 = {1'b0, n1982, 1'b0};
  /*# t80_mcode.vhd:539:33 */
  assign n2511 = n2506 ? 4'b0111 : n2509;
  /*# t80_mcode.vhd:535:25 */
  assign n2513 = n2504 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:549:42 */
  assign n2515 = n1982 == 2'b11;
  /*# t80_mcode.vhd:549:33 */
  assign n2518 = {1'b0, n1982, 1'b1};
  /*# t80_mcode.vhd:549:33 */
  assign n2520 = n2515 ? 4'b1011 : n2518;
  /*# t80_mcode.vhd:546:25 */
  assign n2522 = n2504 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:557:25 */
  assign n2524 = n2504 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:534:25 */
  assign n2525 = {n2524, n2522, n2513};
  /*# t80_mcode.vhd:534:25 */
  always @*
    case (n2525)
      3'b100: n2527 = n1987;
      3'b010: n2527 = n1987;
      3'b001: n2527 = 3'b101;
      default: n2527 = n1987;
    endcase
  /*# t80_mcode.vhd:534:25 */
  always @*
    case (n2525)
      3'b100: n2531 = 4'b0000;
      3'b010: n2531 = 4'b1111;
      3'b001: n2531 = 4'b1111;
      default: n2531 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:534:25 */
  always @*
    case (n2525)
      3'b100: n2533 = 4'b0000;
      3'b010: n2533 = n2520;
      3'b001: n2533 = n2511;
      default: n2533 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:534:25 */
  always @*
    case (n2525)
      3'b100: n2537 = 3'b111;
      3'b010: n2537 = 3'b101;
      3'b001: n2537 = 3'b101;
      default: n2537 = 3'b111;
    endcase
  /*# t80_mcode.vhd:534:25 */
  always @*
    case (n2525)
      3'b100: n2541 = 1'b1;
      3'b010: n2541 = 1'b1;
      3'b001: n2541 = 1'b0;
      default: n2541 = 1'b0;
    endcase
  /*# t80_mcode.vhd:531:17 */
  assign n2543 = ir == 8'b11000101;
  /*# t80_mcode.vhd:531:32 */
  assign n2545 = ir == 8'b11010101;
  /*# t80_mcode.vhd:531:32 */
  assign n2546 = n2543 | n2545;
  /*# t80_mcode.vhd:531:43 */
  assign n2548 = ir == 8'b11100101;
  /*# t80_mcode.vhd:531:43 */
  assign n2549 = n2546 | n2548;
  /*# t80_mcode.vhd:531:54 */
  assign n2551 = ir == 8'b11110101;
  /*# t80_mcode.vhd:531:54 */
  assign n2552 = n2549 | n2551;
  /*# t80_mcode.vhd:564:30 */
  assign n2553 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:565:25 */
  assign n2555 = n2553 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:571:42 */
  assign n2557 = n1982 == 2'b11;
  /*# t80_mcode.vhd:571:33 */
  assign n2559 = {n1982, 1'b1};
  /*# t80_mcode.vhd:571:33 */
  assign n2561 = n2557 ? 3'b011 : n2559;
  /*# t80_mcode.vhd:571:33 */
  assign n2564 = n2557 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:567:25 */
  assign n2566 = n2553 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:580:42 */
  assign n2568 = n1982 == 2'b11;
  /*# t80_mcode.vhd:580:33 */
  assign n2570 = {n1982, 1'b0};
  /*# t80_mcode.vhd:580:33 */
  assign n2572 = n2568 ? 3'b111 : n2570;
  /*# t80_mcode.vhd:580:33 */
  assign n2575 = n2568 ? 1'b0 : 1'b0;
  /*# t80_mcode.vhd:577:25 */
  assign n2577 = n2553 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:564:25 */
  assign n2578 = {n2577, n2566, n2555};
  /*# t80_mcode.vhd:564:25 */
  always @*
    case (n2578)
      3'b100: n2582 = 4'b0111;
      3'b010: n2582 = 4'b0111;
      3'b001: n2582 = 4'b0000;
      default: n2582 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:564:25 */
  always @*
    case (n2578)
      3'b100: n2586 = 1'b1;
      3'b010: n2586 = 1'b1;
      3'b001: n2586 = 1'b0;
      default: n2586 = 1'b0;
    endcase
  /*# t80_mcode.vhd:564:25 */
  always @*
    case (n2578)
      3'b100: n2588 = n2572;
      3'b010: n2588 = n2561;
      3'b001: n2588 = 3'b000;
      default: n2588 = 3'b000;
    endcase
  /*# t80_mcode.vhd:564:25 */
  always @*
    case (n2578)
      3'b100: n2590 = n2575;
      3'b010: n2590 = n2564;
      3'b001: n2590 = 1'b0;
      default: n2590 = 1'b0;
    endcase
  /*# t80_mcode.vhd:564:25 */
  always @*
    case (n2578)
      3'b100: n2594 = 3'b111;
      3'b010: n2594 = 3'b101;
      3'b001: n2594 = 3'b101;
      default: n2594 = 3'b111;
    endcase
  /*# t80_mcode.vhd:561:17 */
  assign n2596 = ir == 8'b11000001;
  /*# t80_mcode.vhd:561:32 */
  assign n2598 = ir == 8'b11010001;
  /*# t80_mcode.vhd:561:32 */
  assign n2599 = n2596 | n2598;
  /*# t80_mcode.vhd:561:43 */
  assign n2601 = ir == 8'b11100001;
  /*# t80_mcode.vhd:561:43 */
  assign n2602 = n2599 | n2601;
  /*# t80_mcode.vhd:561:54 */
  assign n2604 = ir == 8'b11110001;
  /*# t80_mcode.vhd:561:54 */
  assign n2605 = n2602 | n2604;
  /*# t80_mcode.vhd:590:17 */
  assign n2607 = ir == 8'b11101011;
  /*# t80_mcode.vhd:595:17 */
  assign n2609 = ir == 8'b00001000;
  /*# t80_mcode.vhd:621:17 */
  assign n2611 = ir == 8'b11011001;
  /*# t80_mcode.vhd:647:38 */
  assign n2612 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:648:33 */
  assign n2614 = n2612 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:650:33 */
  assign n2616 = n2612 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:656:33 */
  assign n2618 = n2612 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:661:33 */
  assign n2620 = n2612 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:667:33 */
  assign n2622 = n2612 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:647:33 */
  assign n2623 = {n2622, n2620, n2618, n2616, n2614};
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2623)
      5'b10000: n2626 = 3'b101;
      5'b01000: n2626 = n1987;
      5'b00100: n2626 = 3'b100;
      5'b00010: n2626 = n1987;
      5'b00001: n2626 = n1987;
      default: n2626 = n1987;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2623)
      5'b10000: n2630 = 4'b1111;
      5'b01000: n2630 = 4'b0000;
      5'b00100: n2630 = 4'b0111;
      5'b00010: n2630 = 4'b0000;
      5'b00001: n2630 = 4'b0000;
      default: n2630 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2623)
      5'b10000: n2634 = 1'b0;
      5'b01000: n2634 = 1'b1;
      5'b00100: n2634 = 1'b0;
      5'b00010: n2634 = 1'b1;
      5'b00001: n2634 = 1'b0;
      default: n2634 = 1'b0;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2623)
      5'b10000: n2638 = 4'b0000;
      5'b01000: n2638 = 4'b0100;
      5'b00100: n2638 = 4'b0000;
      5'b00010: n2638 = 4'b0101;
      5'b00001: n2638 = 4'b0000;
      default: n2638 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2623)
      5'b10000: n2642 = 4'b0000;
      5'b01000: n2642 = 4'b0100;
      5'b00100: n2642 = 4'b0000;
      5'b00010: n2642 = 4'b0101;
      5'b00001: n2642 = 4'b0000;
      default: n2642 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2623)
      5'b10000: n2648 = 3'b111;
      5'b01000: n2648 = 3'b101;
      5'b00100: n2648 = 3'b101;
      5'b00010: n2648 = 3'b101;
      5'b00001: n2648 = 3'b101;
      default: n2648 = 3'b111;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2623)
      5'b10000: n2651 = 1'b0;
      5'b01000: n2651 = 1'b0;
      5'b00100: n2651 = 1'b0;
      5'b00010: n2651 = 1'b1;
      5'b00001: n2651 = 1'b0;
      default: n2651 = 1'b0;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2623)
      5'b10000: n2654 = 1'b0;
      5'b01000: n2654 = 1'b1;
      5'b00100: n2654 = 1'b0;
      5'b00010: n2654 = 1'b0;
      5'b00001: n2654 = 1'b0;
      default: n2654 = 1'b0;
    endcase
  /*# t80_mcode.vhd:647:33 */
  always @*
    case (n2623)
      5'b10000: n2658 = 1'b1;
      5'b01000: n2658 = 1'b0;
      5'b00100: n2658 = 1'b1;
      5'b00010: n2658 = 1'b0;
      5'b00001: n2658 = 1'b0;
      default: n2658 = 1'b0;
    endcase
  /*# t80_mcode.vhd:643:17 */
  assign n2660 = ir == 8'b11100011;
  /*# t80_mcode.vhd:676:17 */
  assign n2663 = ir == 8'b10000000;
  /*# t80_mcode.vhd:676:32 */
  assign n2665 = ir == 8'b10000001;
  /*# t80_mcode.vhd:676:32 */
  assign n2666 = n2663 | n2665;
  /*# t80_mcode.vhd:676:43 */
  assign n2668 = ir == 8'b10000010;
  /*# t80_mcode.vhd:676:43 */
  assign n2669 = n2666 | n2668;
  /*# t80_mcode.vhd:676:54 */
  assign n2671 = ir == 8'b10000011;
  /*# t80_mcode.vhd:676:54 */
  assign n2672 = n2669 | n2671;
  /*# t80_mcode.vhd:676:65 */
  assign n2674 = ir == 8'b10000100;
  /*# t80_mcode.vhd:676:65 */
  assign n2675 = n2672 | n2674;
  /*# t80_mcode.vhd:676:76 */
  assign n2677 = ir == 8'b10000101;
  /*# t80_mcode.vhd:676:76 */
  assign n2678 = n2675 | n2677;
  /*# t80_mcode.vhd:676:87 */
  assign n2680 = ir == 8'b10000111;
  /*# t80_mcode.vhd:676:87 */
  assign n2681 = n2678 | n2680;
  /*# t80_mcode.vhd:677:25 */
  assign n2683 = ir == 8'b10001000;
  /*# t80_mcode.vhd:677:25 */
  assign n2684 = n2681 | n2683;
  /*# t80_mcode.vhd:677:36 */
  assign n2686 = ir == 8'b10001001;
  /*# t80_mcode.vhd:677:36 */
  assign n2687 = n2684 | n2686;
  /*# t80_mcode.vhd:677:47 */
  assign n2689 = ir == 8'b10001010;
  /*# t80_mcode.vhd:677:47 */
  assign n2690 = n2687 | n2689;
  /*# t80_mcode.vhd:677:58 */
  assign n2692 = ir == 8'b10001011;
  /*# t80_mcode.vhd:677:58 */
  assign n2693 = n2690 | n2692;
  /*# t80_mcode.vhd:677:69 */
  assign n2695 = ir == 8'b10001100;
  /*# t80_mcode.vhd:677:69 */
  assign n2696 = n2693 | n2695;
  /*# t80_mcode.vhd:677:80 */
  assign n2698 = ir == 8'b10001101;
  /*# t80_mcode.vhd:677:80 */
  assign n2699 = n2696 | n2698;
  /*# t80_mcode.vhd:677:91 */
  assign n2701 = ir == 8'b10001111;
  /*# t80_mcode.vhd:677:91 */
  assign n2702 = n2699 | n2701;
  /*# t80_mcode.vhd:678:25 */
  assign n2704 = ir == 8'b10010000;
  /*# t80_mcode.vhd:678:25 */
  assign n2705 = n2702 | n2704;
  /*# t80_mcode.vhd:678:36 */
  assign n2707 = ir == 8'b10010001;
  /*# t80_mcode.vhd:678:36 */
  assign n2708 = n2705 | n2707;
  /*# t80_mcode.vhd:678:47 */
  assign n2710 = ir == 8'b10010010;
  /*# t80_mcode.vhd:678:47 */
  assign n2711 = n2708 | n2710;
  /*# t80_mcode.vhd:678:58 */
  assign n2713 = ir == 8'b10010011;
  /*# t80_mcode.vhd:678:58 */
  assign n2714 = n2711 | n2713;
  /*# t80_mcode.vhd:678:69 */
  assign n2716 = ir == 8'b10010100;
  /*# t80_mcode.vhd:678:69 */
  assign n2717 = n2714 | n2716;
  /*# t80_mcode.vhd:678:80 */
  assign n2719 = ir == 8'b10010101;
  /*# t80_mcode.vhd:678:80 */
  assign n2720 = n2717 | n2719;
  /*# t80_mcode.vhd:678:91 */
  assign n2722 = ir == 8'b10010111;
  /*# t80_mcode.vhd:678:91 */
  assign n2723 = n2720 | n2722;
  /*# t80_mcode.vhd:679:25 */
  assign n2725 = ir == 8'b10011000;
  /*# t80_mcode.vhd:679:25 */
  assign n2726 = n2723 | n2725;
  /*# t80_mcode.vhd:679:36 */
  assign n2728 = ir == 8'b10011001;
  /*# t80_mcode.vhd:679:36 */
  assign n2729 = n2726 | n2728;
  /*# t80_mcode.vhd:679:47 */
  assign n2731 = ir == 8'b10011010;
  /*# t80_mcode.vhd:679:47 */
  assign n2732 = n2729 | n2731;
  /*# t80_mcode.vhd:679:58 */
  assign n2734 = ir == 8'b10011011;
  /*# t80_mcode.vhd:679:58 */
  assign n2735 = n2732 | n2734;
  /*# t80_mcode.vhd:679:69 */
  assign n2737 = ir == 8'b10011100;
  /*# t80_mcode.vhd:679:69 */
  assign n2738 = n2735 | n2737;
  /*# t80_mcode.vhd:679:80 */
  assign n2740 = ir == 8'b10011101;
  /*# t80_mcode.vhd:679:80 */
  assign n2741 = n2738 | n2740;
  /*# t80_mcode.vhd:679:91 */
  assign n2743 = ir == 8'b10011111;
  /*# t80_mcode.vhd:679:91 */
  assign n2744 = n2741 | n2743;
  /*# t80_mcode.vhd:680:25 */
  assign n2746 = ir == 8'b10100000;
  /*# t80_mcode.vhd:680:25 */
  assign n2747 = n2744 | n2746;
  /*# t80_mcode.vhd:680:36 */
  assign n2749 = ir == 8'b10100001;
  /*# t80_mcode.vhd:680:36 */
  assign n2750 = n2747 | n2749;
  /*# t80_mcode.vhd:680:47 */
  assign n2752 = ir == 8'b10100010;
  /*# t80_mcode.vhd:680:47 */
  assign n2753 = n2750 | n2752;
  /*# t80_mcode.vhd:680:58 */
  assign n2755 = ir == 8'b10100011;
  /*# t80_mcode.vhd:680:58 */
  assign n2756 = n2753 | n2755;
  /*# t80_mcode.vhd:680:69 */
  assign n2758 = ir == 8'b10100100;
  /*# t80_mcode.vhd:680:69 */
  assign n2759 = n2756 | n2758;
  /*# t80_mcode.vhd:680:80 */
  assign n2761 = ir == 8'b10100101;
  /*# t80_mcode.vhd:680:80 */
  assign n2762 = n2759 | n2761;
  /*# t80_mcode.vhd:680:91 */
  assign n2764 = ir == 8'b10100111;
  /*# t80_mcode.vhd:680:91 */
  assign n2765 = n2762 | n2764;
  /*# t80_mcode.vhd:681:25 */
  assign n2767 = ir == 8'b10101000;
  /*# t80_mcode.vhd:681:25 */
  assign n2768 = n2765 | n2767;
  /*# t80_mcode.vhd:681:36 */
  assign n2770 = ir == 8'b10101001;
  /*# t80_mcode.vhd:681:36 */
  assign n2771 = n2768 | n2770;
  /*# t80_mcode.vhd:681:47 */
  assign n2773 = ir == 8'b10101010;
  /*# t80_mcode.vhd:681:47 */
  assign n2774 = n2771 | n2773;
  /*# t80_mcode.vhd:681:58 */
  assign n2776 = ir == 8'b10101011;
  /*# t80_mcode.vhd:681:58 */
  assign n2777 = n2774 | n2776;
  /*# t80_mcode.vhd:681:69 */
  assign n2779 = ir == 8'b10101100;
  /*# t80_mcode.vhd:681:69 */
  assign n2780 = n2777 | n2779;
  /*# t80_mcode.vhd:681:80 */
  assign n2782 = ir == 8'b10101101;
  /*# t80_mcode.vhd:681:80 */
  assign n2783 = n2780 | n2782;
  /*# t80_mcode.vhd:681:91 */
  assign n2785 = ir == 8'b10101111;
  /*# t80_mcode.vhd:681:91 */
  assign n2786 = n2783 | n2785;
  /*# t80_mcode.vhd:682:25 */
  assign n2788 = ir == 8'b10110000;
  /*# t80_mcode.vhd:682:25 */
  assign n2789 = n2786 | n2788;
  /*# t80_mcode.vhd:682:36 */
  assign n2791 = ir == 8'b10110001;
  /*# t80_mcode.vhd:682:36 */
  assign n2792 = n2789 | n2791;
  /*# t80_mcode.vhd:682:47 */
  assign n2794 = ir == 8'b10110010;
  /*# t80_mcode.vhd:682:47 */
  assign n2795 = n2792 | n2794;
  /*# t80_mcode.vhd:682:58 */
  assign n2797 = ir == 8'b10110011;
  /*# t80_mcode.vhd:682:58 */
  assign n2798 = n2795 | n2797;
  /*# t80_mcode.vhd:682:69 */
  assign n2800 = ir == 8'b10110100;
  /*# t80_mcode.vhd:682:69 */
  assign n2801 = n2798 | n2800;
  /*# t80_mcode.vhd:682:80 */
  assign n2803 = ir == 8'b10110101;
  /*# t80_mcode.vhd:682:80 */
  assign n2804 = n2801 | n2803;
  /*# t80_mcode.vhd:682:91 */
  assign n2806 = ir == 8'b10110111;
  /*# t80_mcode.vhd:682:91 */
  assign n2807 = n2804 | n2806;
  /*# t80_mcode.vhd:683:25 */
  assign n2809 = ir == 8'b10111000;
  /*# t80_mcode.vhd:683:25 */
  assign n2810 = n2807 | n2809;
  /*# t80_mcode.vhd:683:36 */
  assign n2812 = ir == 8'b10111001;
  /*# t80_mcode.vhd:683:36 */
  assign n2813 = n2810 | n2812;
  /*# t80_mcode.vhd:683:47 */
  assign n2815 = ir == 8'b10111010;
  /*# t80_mcode.vhd:683:47 */
  assign n2816 = n2813 | n2815;
  /*# t80_mcode.vhd:683:58 */
  assign n2818 = ir == 8'b10111011;
  /*# t80_mcode.vhd:683:58 */
  assign n2819 = n2816 | n2818;
  /*# t80_mcode.vhd:683:69 */
  assign n2821 = ir == 8'b10111100;
  /*# t80_mcode.vhd:683:69 */
  assign n2822 = n2819 | n2821;
  /*# t80_mcode.vhd:683:80 */
  assign n2824 = ir == 8'b10111101;
  /*# t80_mcode.vhd:683:80 */
  assign n2825 = n2822 | n2824;
  /*# t80_mcode.vhd:683:91 */
  assign n2827 = ir == 8'b10111111;
  /*# t80_mcode.vhd:683:91 */
  assign n2828 = n2825 | n2827;
  /*# t80_mcode.vhd:706:30 */
  assign n2829 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:707:25 */
  assign n2831 = n2829 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:709:25 */
  assign n2834 = n2829 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:706:25 */
  assign n2835 = {n2834, n2831};
  /*# t80_mcode.vhd:706:25 */
  always @*
    case (n2835)
      2'b10: n2838 = 1'b1;
      2'b01: n2838 = 1'b0;
      default: n2838 = 1'b0;
    endcase
  /*# t80_mcode.vhd:706:25 */
  always @*
    case (n2835)
      2'b10: n2840 = 3'b111;
      2'b01: n2840 = 3'b000;
      default: n2840 = 3'b000;
    endcase
  /*# t80_mcode.vhd:706:25 */
  always @*
    case (n2835)
      2'b10: n2842 = n1981;
      2'b01: n2842 = 3'b000;
      default: n2842 = 3'b000;
    endcase
  /*# t80_mcode.vhd:706:25 */
  always @*
    case (n2835)
      2'b10: n2845 = 1'b1;
      2'b01: n2845 = 1'b0;
      default: n2845 = 1'b0;
    endcase
  /*# t80_mcode.vhd:706:25 */
  always @*
    case (n2835)
      2'b10: n2848 = 3'b111;
      2'b01: n2848 = 3'b010;
      default: n2848 = 3'b111;
    endcase
  /*# t80_mcode.vhd:696:17 */
  assign n2850 = ir == 8'b10000110;
  /*# t80_mcode.vhd:696:32 */
  assign n2852 = ir == 8'b10001110;
  /*# t80_mcode.vhd:696:32 */
  assign n2853 = n2850 | n2852;
  /*# t80_mcode.vhd:696:43 */
  assign n2855 = ir == 8'b10010110;
  /*# t80_mcode.vhd:696:43 */
  assign n2856 = n2853 | n2855;
  /*# t80_mcode.vhd:696:54 */
  assign n2858 = ir == 8'b10011110;
  /*# t80_mcode.vhd:696:54 */
  assign n2859 = n2856 | n2858;
  /*# t80_mcode.vhd:696:65 */
  assign n2861 = ir == 8'b10100110;
  /*# t80_mcode.vhd:696:65 */
  assign n2862 = n2859 | n2861;
  /*# t80_mcode.vhd:696:76 */
  assign n2864 = ir == 8'b10101110;
  /*# t80_mcode.vhd:696:76 */
  assign n2865 = n2862 | n2864;
  /*# t80_mcode.vhd:696:87 */
  assign n2867 = ir == 8'b10110110;
  /*# t80_mcode.vhd:696:87 */
  assign n2868 = n2865 | n2867;
  /*# t80_mcode.vhd:696:98 */
  assign n2870 = ir == 8'b10111110;
  /*# t80_mcode.vhd:696:98 */
  assign n2871 = n2868 | n2870;
  /*# t80_mcode.vhd:726:35 */
  assign n2873 = mcycle == 3'b010;
  /*# t80_mcode.vhd:726:25 */
  assign n2877 = n2873 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:726:25 */
  assign n2880 = n2873 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:726:25 */
  assign n2882 = n2873 ? 3'b111 : 3'b000;
  /*# t80_mcode.vhd:726:25 */
  assign n2884 = n2873 ? n1981 : 3'b000;
  /*# t80_mcode.vhd:726:25 */
  assign n2887 = n2873 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:716:17 */
  assign n2889 = ir == 8'b11000110;
  /*# t80_mcode.vhd:716:32 */
  assign n2891 = ir == 8'b11001110;
  /*# t80_mcode.vhd:716:32 */
  assign n2892 = n2889 | n2891;
  /*# t80_mcode.vhd:716:43 */
  assign n2894 = ir == 8'b11010110;
  /*# t80_mcode.vhd:716:43 */
  assign n2895 = n2892 | n2894;
  /*# t80_mcode.vhd:716:54 */
  assign n2897 = ir == 8'b11011110;
  /*# t80_mcode.vhd:716:54 */
  assign n2898 = n2895 | n2897;
  /*# t80_mcode.vhd:716:65 */
  assign n2900 = ir == 8'b11100110;
  /*# t80_mcode.vhd:716:65 */
  assign n2901 = n2898 | n2900;
  /*# t80_mcode.vhd:716:76 */
  assign n2903 = ir == 8'b11101110;
  /*# t80_mcode.vhd:716:76 */
  assign n2904 = n2901 | n2903;
  /*# t80_mcode.vhd:716:87 */
  assign n2906 = ir == 8'b11110110;
  /*# t80_mcode.vhd:716:87 */
  assign n2907 = n2904 | n2906;
  /*# t80_mcode.vhd:716:98 */
  assign n2909 = ir == 8'b11111110;
  /*# t80_mcode.vhd:716:98 */
  assign n2910 = n2907 | n2909;
  /*# t80_mcode.vhd:733:17 */
  assign n2912 = ir == 8'b00000100;
  /*# t80_mcode.vhd:733:32 */
  assign n2914 = ir == 8'b00001100;
  /*# t80_mcode.vhd:733:32 */
  assign n2915 = n2912 | n2914;
  /*# t80_mcode.vhd:733:43 */
  assign n2917 = ir == 8'b00010100;
  /*# t80_mcode.vhd:733:43 */
  assign n2918 = n2915 | n2917;
  /*# t80_mcode.vhd:733:54 */
  assign n2920 = ir == 8'b00011100;
  /*# t80_mcode.vhd:733:54 */
  assign n2921 = n2918 | n2920;
  /*# t80_mcode.vhd:733:65 */
  assign n2923 = ir == 8'b00100100;
  /*# t80_mcode.vhd:733:65 */
  assign n2924 = n2921 | n2923;
  /*# t80_mcode.vhd:733:76 */
  assign n2926 = ir == 8'b00101100;
  /*# t80_mcode.vhd:733:76 */
  assign n2927 = n2924 | n2926;
  /*# t80_mcode.vhd:733:87 */
  assign n2929 = ir == 8'b00111100;
  /*# t80_mcode.vhd:733:87 */
  assign n2930 = n2927 | n2929;
  /*# t80_mcode.vhd:744:30 */
  assign n2931 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:745:25 */
  assign n2933 = n2931 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:747:25 */
  assign n2935 = n2931 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:756:25 */
  assign n2937 = n2931 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:744:25 */
  assign n2938 = {n2937, n2935, n2933};
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2938)
      3'b100: n2940 = n1987;
      3'b010: n2940 = 3'b100;
      3'b001: n2940 = n1987;
      default: n2940 = n1987;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2938)
      3'b100: n2943 = 1'b0;
      3'b010: n2943 = 1'b1;
      3'b001: n2943 = 1'b0;
      default: n2943 = 1'b0;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2938)
      3'b100: n2945 = 3'b000;
      3'b010: n2945 = n1980;
      3'b001: n2945 = 3'b000;
      default: n2945 = 3'b000;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2938)
      3'b100: n2948 = 4'b0000;
      3'b010: n2948 = 4'b1010;
      3'b001: n2948 = 4'b0000;
      default: n2948 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2938)
      3'b100: n2950 = n1990;
      3'b010: n2950 = 4'b0000;
      3'b001: n2950 = n1990;
      default: n2950 = n1990;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2938)
      3'b100: n2953 = 1'b0;
      3'b010: n2953 = 1'b1;
      3'b001: n2953 = 1'b0;
      default: n2953 = 1'b0;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2938)
      3'b100: n2956 = 1'b0;
      3'b010: n2956 = 1'b1;
      3'b001: n2956 = 1'b0;
      default: n2956 = 1'b0;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2938)
      3'b100: n2960 = 3'b111;
      3'b010: n2960 = 3'b010;
      3'b001: n2960 = 3'b010;
      default: n2960 = 3'b111;
    endcase
  /*# t80_mcode.vhd:744:25 */
  always @*
    case (n2938)
      3'b100: n2963 = 1'b1;
      3'b010: n2963 = 1'b0;
      3'b001: n2963 = 1'b0;
      default: n2963 = 1'b0;
    endcase
  /*# t80_mcode.vhd:741:17 */
  assign n2965 = ir == 8'b00110100;
  /*# t80_mcode.vhd:760:17 */
  assign n2967 = ir == 8'b00000101;
  /*# t80_mcode.vhd:760:32 */
  assign n2969 = ir == 8'b00001101;
  /*# t80_mcode.vhd:760:32 */
  assign n2970 = n2967 | n2969;
  /*# t80_mcode.vhd:760:43 */
  assign n2972 = ir == 8'b00010101;
  /*# t80_mcode.vhd:760:43 */
  assign n2973 = n2970 | n2972;
  /*# t80_mcode.vhd:760:54 */
  assign n2975 = ir == 8'b00011101;
  /*# t80_mcode.vhd:760:54 */
  assign n2976 = n2973 | n2975;
  /*# t80_mcode.vhd:760:65 */
  assign n2978 = ir == 8'b00100101;
  /*# t80_mcode.vhd:760:65 */
  assign n2979 = n2976 | n2978;
  /*# t80_mcode.vhd:760:76 */
  assign n2981 = ir == 8'b00101101;
  /*# t80_mcode.vhd:760:76 */
  assign n2982 = n2979 | n2981;
  /*# t80_mcode.vhd:760:87 */
  assign n2984 = ir == 8'b00111101;
  /*# t80_mcode.vhd:760:87 */
  assign n2985 = n2982 | n2984;
  /*# t80_mcode.vhd:771:30 */
  assign n2986 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:772:25 */
  assign n2988 = n2986 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:774:25 */
  assign n2990 = n2986 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:783:25 */
  assign n2992 = n2986 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:771:25 */
  assign n2993 = {n2992, n2990, n2988};
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n2993)
      3'b100: n2995 = n1987;
      3'b010: n2995 = 3'b100;
      3'b001: n2995 = n1987;
      default: n2995 = n1987;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n2993)
      3'b100: n2998 = 1'b0;
      3'b010: n2998 = 1'b1;
      3'b001: n2998 = 1'b0;
      default: n2998 = 1'b0;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n2993)
      3'b100: n3000 = 3'b000;
      3'b010: n3000 = n1980;
      3'b001: n3000 = 3'b000;
      default: n3000 = 3'b000;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n2993)
      3'b100: n3003 = 4'b0000;
      3'b010: n3003 = 4'b1010;
      3'b001: n3003 = 4'b0000;
      default: n3003 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n2993)
      3'b100: n3005 = n1990;
      3'b010: n3005 = 4'b0010;
      3'b001: n3005 = n1990;
      default: n3005 = n1990;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n2993)
      3'b100: n3008 = 1'b0;
      3'b010: n3008 = 1'b1;
      3'b001: n3008 = 1'b0;
      default: n3008 = 1'b0;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n2993)
      3'b100: n3011 = 1'b0;
      3'b010: n3011 = 1'b1;
      3'b001: n3011 = 1'b0;
      default: n3011 = 1'b0;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n2993)
      3'b100: n3015 = 3'b111;
      3'b010: n3015 = 3'b010;
      3'b001: n3015 = 3'b010;
      default: n3015 = 3'b111;
    endcase
  /*# t80_mcode.vhd:771:25 */
  always @*
    case (n2993)
      3'b100: n3018 = 1'b1;
      3'b010: n3018 = 1'b0;
      3'b001: n3018 = 1'b0;
      default: n3018 = 1'b0;
    endcase
  /*# t80_mcode.vhd:768:17 */
  assign n3020 = ir == 8'b00110101;
  /*# t80_mcode.vhd:789:17 */
  assign n3023 = ir == 8'b00100111;
  /*# t80_mcode.vhd:795:17 */
  assign n3025 = ir == 8'b00101111;
  /*# t80_mcode.vhd:798:17 */
  assign n3027 = ir == 8'b00111111;
  /*# t80_mcode.vhd:801:17 */
  assign n3029 = ir == 8'b00110111;
  /*# t80_mcode.vhd:808:38 */
  assign n3030 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:809:33 */
  assign n3032 = n3030 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:814:33 */
  assign n3034 = n3030 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:819:33 */
  assign n3036 = n3030 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:808:33 */
  assign n3037 = {n3036, n3034, n3032};
  /*# t80_mcode.vhd:808:33 */
  always @*
    case (n3037)
      3'b100: n3039 = n1987;
      3'b010: n3039 = n1987;
      3'b001: n3039 = 3'b101;
      default: n3039 = n1987;
    endcase
  /*# t80_mcode.vhd:808:33 */
  always @*
    case (n3037)
      3'b100: n3043 = 4'b0000;
      3'b010: n3043 = 4'b1111;
      3'b001: n3043 = 4'b1111;
      default: n3043 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:808:33 */
  always @*
    case (n3037)
      3'b100: n3047 = 4'b0000;
      3'b010: n3047 = 4'b1100;
      3'b001: n3047 = 4'b1101;
      default: n3047 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:808:33 */
  always @*
    case (n3037)
      3'b100: n3051 = 3'b111;
      3'b010: n3051 = 3'b101;
      3'b001: n3051 = 3'b101;
      default: n3051 = 3'b111;
    endcase
  /*# t80_mcode.vhd:808:33 */
  always @*
    case (n3037)
      3'b100: n3055 = 1'b1;
      3'b010: n3055 = 1'b1;
      3'b001: n3055 = 1'b0;
      default: n3055 = 1'b0;
    endcase
  /*# t80_mcode.vhd:826:38 */
  assign n3056 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:827:33 */
  assign n3058 = n3056 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:833:33 */
  assign n3060 = n3056 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:839:33 */
  assign n3062 = n3056 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:842:33 */
  assign n3064 = n3056 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:845:33 */
  assign n3066 = n3056 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:826:33 */
  assign n3067 = {n3066, n3064, n3062, n3060, n3058};
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3067)
      5'b10000: n3069 = n1987;
      5'b01000: n3069 = n1987;
      5'b00100: n3069 = n1987;
      5'b00010: n3069 = n1987;
      5'b00001: n3069 = 3'b101;
      default: n3069 = n1987;
    endcase
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3067)
      5'b10000: n3072 = 1'b0;
      5'b01000: n3072 = 1'b1;
      5'b00100: n3072 = 1'b0;
      5'b00010: n3072 = 1'b0;
      5'b00001: n3072 = 1'b0;
      default: n3072 = 1'b0;
    endcase
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3067)
      5'b10000: n3076 = 4'b0000;
      5'b01000: n3076 = 4'b0000;
      5'b00100: n3076 = 4'b0000;
      5'b00010: n3076 = 4'b1111;
      5'b00001: n3076 = 4'b1111;
      default: n3076 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3067)
      5'b10000: n3080 = 4'b0000;
      5'b01000: n3080 = 4'b0000;
      5'b00100: n3080 = 4'b0000;
      5'b00010: n3080 = 4'b1100;
      5'b00001: n3080 = 4'b1101;
      default: n3080 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3067)
      5'b10000: n3084 = 3'b111;
      5'b01000: n3084 = 3'b111;
      5'b00100: n3084 = 3'b111;
      5'b00010: n3084 = 3'b101;
      5'b00001: n3084 = 3'b101;
      default: n3084 = 3'b111;
    endcase
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3067)
      5'b10000: n3087 = 1'b1;
      5'b01000: n3087 = 1'b0;
      5'b00100: n3087 = 1'b0;
      5'b00010: n3087 = 1'b0;
      5'b00001: n3087 = 1'b0;
      default: n3087 = 1'b0;
    endcase
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3067)
      5'b10000: n3091 = 1'b0;
      5'b01000: n3091 = 1'b1;
      5'b00100: n3091 = 1'b0;
      5'b00010: n3091 = 1'b0;
      5'b00001: n3091 = 1'b1;
      default: n3091 = 1'b0;
    endcase
  /*# t80_mcode.vhd:826:33 */
  always @*
    case (n3067)
      5'b10000: n3095 = 1'b0;
      5'b01000: n3095 = 1'b0;
      5'b00100: n3095 = 1'b1;
      5'b00010: n3095 = 1'b1;
      5'b00001: n3095 = 1'b0;
      default: n3095 = 1'b0;
    endcase
  /*# t80_mcode.vhd:823:25 */
  assign n3098 = intcycle ? 3'b101 : 3'b001;
  /*# t80_mcode.vhd:823:25 */
  assign n3099 = intcycle ? n3069 : n1987;
  /*# t80_mcode.vhd:823:25 */
  assign n3101 = intcycle ? n3072 : 1'b0;
  /*# t80_mcode.vhd:823:25 */
  assign n3103 = intcycle ? n3076 : 4'b0000;
  /*# t80_mcode.vhd:823:25 */
  assign n3105 = intcycle ? n3080 : 4'b0000;
  /*# t80_mcode.vhd:823:25 */
  assign n3107 = intcycle ? n3084 : 3'b111;
  /*# t80_mcode.vhd:823:25 */
  assign n3109 = intcycle ? n3087 : 1'b0;
  /*# t80_mcode.vhd:823:25 */
  assign n3111 = intcycle ? n3091 : 1'b0;
  /*# t80_mcode.vhd:823:25 */
  assign n3113 = intcycle ? n3095 : 1'b0;
  /*# t80_mcode.vhd:805:25 */
  assign n3115 = nmicycle ? 3'b011 : n3098;
  /*# t80_mcode.vhd:805:25 */
  assign n3116 = nmicycle ? n3039 : n3099;
  /*# t80_mcode.vhd:805:25 */
  assign n3118 = nmicycle ? 1'b0 : n3101;
  /*# t80_mcode.vhd:805:25 */
  assign n3119 = nmicycle ? n3043 : n3103;
  /*# t80_mcode.vhd:805:25 */
  assign n3120 = nmicycle ? n3047 : n3105;
  /*# t80_mcode.vhd:805:25 */
  assign n3121 = nmicycle ? n3051 : n3107;
  /*# t80_mcode.vhd:805:25 */
  assign n3123 = nmicycle ? 1'b0 : n3109;
  /*# t80_mcode.vhd:805:25 */
  assign n3125 = nmicycle ? 1'b0 : n3111;
  /*# t80_mcode.vhd:805:25 */
  assign n3126 = nmicycle ? n3055 : n3113;
  /*# t80_mcode.vhd:804:17 */
  assign n3128 = ir == 8'b00000000;
  /*# t80_mcode.vhd:852:17 */
  assign n3130 = ir == 8'b01110110;
  /*# t80_mcode.vhd:855:17 */
  assign n3132 = ir == 8'b11110011;
  /*# t80_mcode.vhd:858:17 */
  assign n3134 = ir == 8'b11111011;
  /*# t80_mcode.vhd:866:30 */
  assign n3135 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:873:60 */
  assign n3137 = ir[5:4]; // extract
  /*# t80_mcode.vhd:873:38 */
  assign n3138 = {29'b0, n3137};  // uext
  /*# t80_mcode.vhd:875:70 */
  assign n3139 = ir[5:4]; // extract
  /*# t80_mcode.vhd:874:33 */
  assign n3142 = n3138 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:874:39 */
  assign n3144 = n3138 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:874:39 */
  assign n3145 = n3142 | n3144;
  /*# t80_mcode.vhd:874:41 */
  assign n3147 = n3138 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:874:41 */
  assign n3148 = n3145 | n3147;
  /*# t80_mcode.vhd:873:33 */
  always @*
    case (n3148)
      1'b1: n3150 = 1'b1;
      default: n3150 = 1'b0;
    endcase
  /*# t80_mcode.vhd:873:33 */
  always @*
    case (n3148)
      1'b1: n3152 = n3139;
      default: n3152 = 2'b00;
    endcase
  /*# t80_mcode.vhd:873:33 */
  always @*
    case (n3148)
      1'b1: n3155 = 1'b0;
      default: n3155 = 1'b1;
    endcase
  /*# t80_mcode.vhd:867:25 */
  assign n3157 = n3135 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:889:60 */
  assign n3159 = ir[5:4]; // extract
  /*# t80_mcode.vhd:889:38 */
  assign n3160 = {29'b0, n3159};  // uext
  /*# t80_mcode.vhd:891:70 */
  assign n3161 = ir[5:4]; // extract
  /*# t80_mcode.vhd:890:33 */
  assign n3163 = n3160 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:890:39 */
  assign n3165 = n3160 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:890:39 */
  assign n3166 = n3163 | n3165;
  /*# t80_mcode.vhd:890:41 */
  assign n3168 = n3160 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:890:41 */
  assign n3169 = n3166 | n3168;
  /*# t80_mcode.vhd:889:33 */
  always @*
    case (n3169)
      1'b1: n3172 = 1'b0;
      default: n3172 = 1'b1;
    endcase
  /*# t80_mcode.vhd:889:33 */
  always @*
    case (n3169)
      1'b1: n3174 = n3161;
      default: n3174 = 2'b00;
    endcase
  /*# t80_mcode.vhd:889:33 */
  always @*
    case (n3169)
      1'b1: n3177 = 1'b0;
      default: n3177 = 1'b1;
    endcase
  /*# t80_mcode.vhd:883:25 */
  assign n3179 = n3135 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:866:25 */
  assign n3180 = {n3179, n3157};
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3180)
      2'b10: n3182 = n1987;
      2'b01: n3182 = 3'b100;
      default: n3182 = n1987;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3180)
      2'b10: n3186 = 1'b1;
      2'b01: n3186 = 1'b1;
      default: n3186 = 1'b0;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3180)
      2'b10: n3188 = 3'b100;
      2'b01: n3188 = 3'b101;
      default: n3188 = 3'b000;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3180)
      2'b10: n3190 = n3172;
      2'b01: n3190 = n3150;
      default: n3190 = 1'b0;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3180)
      2'b10: n3192 = n3174;
      2'b01: n3192 = n3152;
      default: n3192 = 2'b00;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3180)
      2'b10: n3194 = n3177;
      2'b01: n3194 = n3155;
      default: n3194 = 1'b0;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3180)
      2'b10: n3197 = 4'b0001;
      2'b01: n3197 = 4'b0000;
      default: n3197 = n1990;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3180)
      2'b10: n3201 = 1'b1;
      2'b01: n3201 = 1'b1;
      default: n3201 = 1'b0;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3180)
      2'b10: n3205 = 1'b1;
      2'b01: n3205 = 1'b1;
      default: n3205 = 1'b0;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3180)
      2'b10: n3208 = 2'b00;
      2'b01: n3208 = 2'b11;
      default: n3208 = 2'b00;
    endcase
  /*# t80_mcode.vhd:866:25 */
  always @*
    case (n3180)
      2'b10: n3212 = 1'b1;
      2'b01: n3212 = 1'b1;
      default: n3212 = 1'b0;
    endcase
  /*# t80_mcode.vhd:863:17 */
  assign n3214 = ir == 8'b00001001;
  /*# t80_mcode.vhd:863:32 */
  assign n3216 = ir == 8'b00011001;
  /*# t80_mcode.vhd:863:32 */
  assign n3217 = n3214 | n3216;
  /*# t80_mcode.vhd:863:43 */
  assign n3219 = ir == 8'b00101001;
  /*# t80_mcode.vhd:863:43 */
  assign n3220 = n3217 | n3219;
  /*# t80_mcode.vhd:863:54 */
  assign n3222 = ir == 8'b00111001;
  /*# t80_mcode.vhd:863:54 */
  assign n3223 = n3220 | n3222;
  /*# t80_mcode.vhd:898:17 */
  assign n3226 = ir == 8'b00000011;
  /*# t80_mcode.vhd:898:32 */
  assign n3228 = ir == 8'b00010011;
  /*# t80_mcode.vhd:898:32 */
  assign n3229 = n3226 | n3228;
  /*# t80_mcode.vhd:898:43 */
  assign n3231 = ir == 8'b00100011;
  /*# t80_mcode.vhd:898:43 */
  assign n3232 = n3229 | n3231;
  /*# t80_mcode.vhd:898:54 */
  assign n3234 = ir == 8'b00110011;
  /*# t80_mcode.vhd:898:54 */
  assign n3235 = n3232 | n3234;
  /*# t80_mcode.vhd:903:17 */
  assign n3238 = ir == 8'b00001011;
  /*# t80_mcode.vhd:903:32 */
  assign n3240 = ir == 8'b00011011;
  /*# t80_mcode.vhd:903:32 */
  assign n3241 = n3238 | n3240;
  /*# t80_mcode.vhd:903:43 */
  assign n3243 = ir == 8'b00101011;
  /*# t80_mcode.vhd:903:43 */
  assign n3244 = n3241 | n3243;
  /*# t80_mcode.vhd:903:54 */
  assign n3246 = ir == 8'b00111011;
  /*# t80_mcode.vhd:903:54 */
  assign n3247 = n3244 | n3246;
  /*# t80_mcode.vhd:910:17 */
  assign n3250 = ir == 8'b00000111;
  /*# t80_mcode.vhd:912:25 */
  assign n3252 = ir == 8'b00010111;
  /*# t80_mcode.vhd:912:25 */
  assign n3253 = n3250 | n3252;
  /*# t80_mcode.vhd:914:25 */
  assign n3255 = ir == 8'b00001111;
  /*# t80_mcode.vhd:914:25 */
  assign n3256 = n3253 | n3255;
  /*# t80_mcode.vhd:916:25 */
  assign n3258 = ir == 8'b00011111;
  /*# t80_mcode.vhd:916:25 */
  assign n3259 = n3256 | n3258;
  /*# t80_mcode.vhd:927:30 */
  assign n3260 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:928:25 */
  assign n3262 = n3260 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:931:25 */
  assign n3264 = n3260 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:927:25 */
  assign n3265 = {n3264, n3262};
  /*# t80_mcode.vhd:927:25 */
  always @*
    case (n3265)
      2'b10: n3269 = 1'b1;
      2'b01: n3269 = 1'b1;
      default: n3269 = 1'b0;
    endcase
  /*# t80_mcode.vhd:927:25 */
  always @*
    case (n3265)
      2'b10: n3272 = 1'b1;
      2'b01: n3272 = 1'b0;
      default: n3272 = 1'b0;
    endcase
  /*# t80_mcode.vhd:927:25 */
  always @*
    case (n3265)
      2'b10: n3275 = 1'b0;
      2'b01: n3275 = 1'b1;
      default: n3275 = 1'b0;
    endcase
  /*# t80_mcode.vhd:927:25 */
  always @*
    case (n3265)
      2'b10: n3278 = 1'b1;
      2'b01: n3278 = 1'b0;
      default: n3278 = 1'b0;
    endcase
  /*# t80_mcode.vhd:924:17 */
  assign n3280 = ir == 8'b11000011;
  /*# t80_mcode.vhd:996:38 */
  assign n3282 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:997:33 */
  assign n3284 = n3282 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1003:73 */
  assign n3286 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3291 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3292 = ~n3291;
  /*# t80_mcode.vhd:182:25 */
  assign n3294 = n3286 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3295 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3297 = n3286 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3298 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3299 = ~n3298;
  /*# t80_mcode.vhd:184:25 */
  assign n3301 = n3286 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3302 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3304 = n3286 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3305 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3306 = ~n3305;
  /*# t80_mcode.vhd:186:25 */
  assign n3308 = n3286 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3309 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3311 = n3286 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3312 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3313 = ~n3312;
  /*# t80_mcode.vhd:188:25 */
  assign n3315 = n3286 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3316 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3318 = n3286 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3319 = {n3318, n3315, n3311, n3308, n3304, n3301, n3297, n3294};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3319)
      8'b10000000: n3321 = n3316;
      8'b01000000: n3321 = n3313;
      8'b00100000: n3321 = n3309;
      8'b00010000: n3321 = n3306;
      8'b00001000: n3321 = n3302;
      8'b00000100: n3321 = n3299;
      8'b00000010: n3321 = n3295;
      8'b00000001: n3321 = n3292;
      default: n3321 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1003:41 */
  assign n3324 = n3321 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1000:33 */
  assign n3326 = n3282 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:996:33 */
  assign n3327 = {n3326, n3284};
  /*# t80_mcode.vhd:996:33 */
  always @*
    case (n3327)
      2'b10: n3331 = 1'b1;
      2'b01: n3331 = 1'b1;
      default: n3331 = 1'b0;
    endcase
  /*# t80_mcode.vhd:996:33 */
  always @*
    case (n3327)
      2'b10: n3333 = n3324;
      2'b01: n3333 = 1'b0;
      default: n3333 = 1'b0;
    endcase
  /*# t80_mcode.vhd:996:33 */
  always @*
    case (n3327)
      2'b10: n3336 = 1'b0;
      2'b01: n3336 = 1'b1;
      default: n3336 = 1'b0;
    endcase
  /*# t80_mcode.vhd:996:33 */
  always @*
    case (n3327)
      2'b10: n3339 = 1'b1;
      2'b01: n3339 = 1'b0;
      default: n3339 = 1'b0;
    endcase
  /*# t80_mcode.vhd:937:17 */
  assign n3341 = ir == 8'b11000010;
  /*# t80_mcode.vhd:937:32 */
  assign n3343 = ir == 8'b11001010;
  /*# t80_mcode.vhd:937:32 */
  assign n3344 = n3341 | n3343;
  /*# t80_mcode.vhd:937:43 */
  assign n3346 = ir == 8'b11010010;
  /*# t80_mcode.vhd:937:43 */
  assign n3347 = n3344 | n3346;
  /*# t80_mcode.vhd:937:54 */
  assign n3349 = ir == 8'b11011010;
  /*# t80_mcode.vhd:937:54 */
  assign n3350 = n3347 | n3349;
  /*# t80_mcode.vhd:937:65 */
  assign n3352 = ir == 8'b11100010;
  /*# t80_mcode.vhd:937:65 */
  assign n3353 = n3350 | n3352;
  /*# t80_mcode.vhd:937:76 */
  assign n3355 = ir == 8'b11101010;
  /*# t80_mcode.vhd:937:76 */
  assign n3356 = n3353 | n3355;
  /*# t80_mcode.vhd:937:87 */
  assign n3358 = ir == 8'b11110010;
  /*# t80_mcode.vhd:937:87 */
  assign n3359 = n3356 | n3358;
  /*# t80_mcode.vhd:937:98 */
  assign n3361 = ir == 8'b11111010;
  /*# t80_mcode.vhd:937:98 */
  assign n3362 = n3359 | n3361;
  /*# t80_mcode.vhd:1013:38 */
  assign n3363 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1014:33 */
  assign n3365 = n3363 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1016:33 */
  assign n3367 = n3363 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1013:33 */
  assign n3368 = {n3367, n3365};
  /*# t80_mcode.vhd:1013:33 */
  always @*
    case (n3368)
      2'b10: n3370 = 3'b101;
      2'b01: n3370 = n1987;
      default: n3370 = n1987;
    endcase
  /*# t80_mcode.vhd:1013:33 */
  always @*
    case (n3368)
      2'b10: n3373 = 1'b0;
      2'b01: n3373 = 1'b1;
      default: n3373 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1013:33 */
  always @*
    case (n3368)
      2'b10: n3376 = 1'b1;
      2'b01: n3376 = 1'b0;
      default: n3376 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1013:33 */
  always @*
    case (n3368)
      2'b10: n3379 = 1'b1;
      2'b01: n3379 = 1'b0;
      default: n3379 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1009:17 */
  assign n3381 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1027:38 */
  assign n3382 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1030:45 */
  assign n3383 = f[0]; // extract
  /*# t80_mcode.vhd:1030:54 */
  assign n3384 = ~n3383;
  /*# t80_mcode.vhd:1030:41 */
  assign n3387 = n3384 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1028:33 */
  assign n3389 = n3382 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1033:33 */
  assign n3391 = n3382 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1027:33 */
  assign n3392 = {n3391, n3389};
  /*# t80_mcode.vhd:1027:33 */
  always @*
    case (n3392)
      2'b10: n3394 = 3'b011;
      2'b01: n3394 = n3387;
      default: n3394 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1027:33 */
  always @*
    case (n3392)
      2'b10: n3397 = 3'b101;
      2'b01: n3397 = n1987;
      default: n3397 = n1987;
    endcase
  /*# t80_mcode.vhd:1027:33 */
  always @*
    case (n3392)
      2'b10: n3400 = 1'b0;
      2'b01: n3400 = 1'b1;
      default: n3400 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1027:33 */
  always @*
    case (n3392)
      2'b10: n3403 = 1'b1;
      2'b01: n3403 = 1'b0;
      default: n3403 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1027:33 */
  always @*
    case (n3392)
      2'b10: n3406 = 1'b1;
      2'b01: n3406 = 1'b0;
      default: n3406 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1023:17 */
  assign n3408 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1044:38 */
  assign n3409 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1047:45 */
  assign n3410 = f[0]; // extract
  /*# t80_mcode.vhd:1047:41 */
  assign n3413 = n3410 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1045:33 */
  assign n3415 = n3409 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1050:33 */
  assign n3417 = n3409 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1044:33 */
  assign n3418 = {n3417, n3415};
  /*# t80_mcode.vhd:1044:33 */
  always @*
    case (n3418)
      2'b10: n3420 = 3'b011;
      2'b01: n3420 = n3413;
      default: n3420 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1044:33 */
  always @*
    case (n3418)
      2'b10: n3423 = 3'b101;
      2'b01: n3423 = n1987;
      default: n3423 = n1987;
    endcase
  /*# t80_mcode.vhd:1044:33 */
  always @*
    case (n3418)
      2'b10: n3426 = 1'b0;
      2'b01: n3426 = 1'b1;
      default: n3426 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1044:33 */
  always @*
    case (n3418)
      2'b10: n3429 = 1'b1;
      2'b01: n3429 = 1'b0;
      default: n3429 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1044:33 */
  always @*
    case (n3418)
      2'b10: n3432 = 1'b1;
      2'b01: n3432 = 1'b0;
      default: n3432 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1040:17 */
  assign n3434 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1061:38 */
  assign n3435 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1064:45 */
  assign n3436 = f[6]; // extract
  /*# t80_mcode.vhd:1064:54 */
  assign n3437 = ~n3436;
  /*# t80_mcode.vhd:1064:41 */
  assign n3440 = n3437 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1062:33 */
  assign n3442 = n3435 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1067:33 */
  assign n3444 = n3435 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1061:33 */
  assign n3445 = {n3444, n3442};
  /*# t80_mcode.vhd:1061:33 */
  always @*
    case (n3445)
      2'b10: n3447 = 3'b011;
      2'b01: n3447 = n3440;
      default: n3447 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1061:33 */
  always @*
    case (n3445)
      2'b10: n3450 = 3'b101;
      2'b01: n3450 = n1987;
      default: n3450 = n1987;
    endcase
  /*# t80_mcode.vhd:1061:33 */
  always @*
    case (n3445)
      2'b10: n3453 = 1'b0;
      2'b01: n3453 = 1'b1;
      default: n3453 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1061:33 */
  always @*
    case (n3445)
      2'b10: n3456 = 1'b1;
      2'b01: n3456 = 1'b0;
      default: n3456 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1061:33 */
  always @*
    case (n3445)
      2'b10: n3459 = 1'b1;
      2'b01: n3459 = 1'b0;
      default: n3459 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1057:17 */
  assign n3461 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1078:38 */
  assign n3462 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1081:45 */
  assign n3463 = f[6]; // extract
  /*# t80_mcode.vhd:1081:41 */
  assign n3466 = n3463 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1079:33 */
  assign n3468 = n3462 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1084:33 */
  assign n3470 = n3462 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1078:33 */
  assign n3471 = {n3470, n3468};
  /*# t80_mcode.vhd:1078:33 */
  always @*
    case (n3471)
      2'b10: n3473 = 3'b011;
      2'b01: n3473 = n3466;
      default: n3473 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1078:33 */
  always @*
    case (n3471)
      2'b10: n3476 = 3'b101;
      2'b01: n3476 = n1987;
      default: n3476 = n1987;
    endcase
  /*# t80_mcode.vhd:1078:33 */
  always @*
    case (n3471)
      2'b10: n3479 = 1'b0;
      2'b01: n3479 = 1'b1;
      default: n3479 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1078:33 */
  always @*
    case (n3471)
      2'b10: n3482 = 1'b1;
      2'b01: n3482 = 1'b0;
      default: n3482 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1078:33 */
  always @*
    case (n3471)
      2'b10: n3485 = 1'b1;
      2'b01: n3485 = 1'b0;
      default: n3485 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1074:17 */
  assign n3487 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1091:17 */
  assign n3489 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1100:38 */
  assign n3490 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1101:33 */
  assign n3493 = n3490 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1109:33 */
  assign n3495 = n3490 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1112:33 */
  assign n3497 = n3490 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1100:33 */
  assign n3498 = {n3497, n3495, n3493};
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3498)
      3'b100: n3501 = 3'b101;
      3'b010: n3501 = n1987;
      3'b001: n3501 = 3'b101;
      default: n3501 = n1987;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3498)
      3'b100: n3504 = 1'b0;
      3'b010: n3504 = 1'b1;
      3'b001: n3504 = 1'b0;
      default: n3504 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3498)
      3'b100: n3507 = 1'b0;
      3'b010: n3507 = 1'b0;
      3'b001: n3507 = 1'b1;
      default: n3507 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3498)
      3'b100: n3509 = 3'b000;
      3'b010: n3509 = 3'b000;
      3'b001: n3509 = 3'b000;
      default: n3509 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3498)
      3'b100: n3512 = 4'b0000;
      3'b010: n3512 = 4'b0000;
      3'b001: n3512 = 4'b1010;
      default: n3512 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3498)
      3'b100: n3514 = n1990;
      3'b010: n3514 = n1990;
      3'b001: n3514 = 4'b0010;
      default: n3514 = n1990;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3498)
      3'b100: n3517 = 1'b0;
      3'b010: n3517 = 1'b0;
      3'b001: n3517 = 1'b1;
      default: n3517 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3498)
      3'b100: n3520 = 1'b1;
      3'b010: n3520 = 1'b0;
      3'b001: n3520 = 1'b0;
      default: n3520 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3498)
      3'b100: n3524 = 1'b0;
      3'b010: n3524 = 1'b1;
      3'b001: n3524 = 1'b1;
      default: n3524 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1100:33 */
  always @*
    case (n3498)
      3'b100: n3527 = 1'b1;
      3'b010: n3527 = 1'b0;
      3'b001: n3527 = 1'b0;
      default: n3527 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1094:17 */
  assign n3529 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1124:30 */
  assign n3530 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1125:25 */
  assign n3532 = n3530 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1128:25 */
  assign n3534 = n3530 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1135:25 */
  assign n3536 = n3530 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1140:25 */
  assign n3538 = n3530 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1124:25 */
  assign n3539 = {n3538, n3536, n3534, n3532};
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3539)
      4'b1000: n3541 = n1987;
      4'b0100: n3541 = n1987;
      4'b0010: n3541 = 3'b100;
      4'b0001: n3541 = n1987;
      default: n3541 = n1987;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3539)
      4'b1000: n3545 = 1'b0;
      4'b0100: n3545 = 1'b0;
      4'b0010: n3545 = 1'b1;
      4'b0001: n3545 = 1'b1;
      default: n3545 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3539)
      4'b1000: n3549 = 4'b0000;
      4'b0100: n3549 = 4'b1111;
      4'b0010: n3549 = 4'b1111;
      4'b0001: n3549 = 4'b0000;
      default: n3549 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3539)
      4'b1000: n3553 = 4'b0000;
      4'b0100: n3553 = 4'b1100;
      4'b0010: n3553 = 4'b1101;
      4'b0001: n3553 = 4'b0000;
      default: n3553 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3539)
      4'b1000: n3557 = 3'b111;
      4'b0100: n3557 = 3'b101;
      4'b0010: n3557 = 3'b101;
      4'b0001: n3557 = 3'b111;
      default: n3557 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3539)
      4'b1000: n3560 = 1'b1;
      4'b0100: n3560 = 1'b0;
      4'b0010: n3560 = 1'b0;
      4'b0001: n3560 = 1'b0;
      default: n3560 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3539)
      4'b1000: n3563 = 1'b0;
      4'b0100: n3563 = 1'b0;
      4'b0010: n3563 = 1'b0;
      4'b0001: n3563 = 1'b1;
      default: n3563 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3539)
      4'b1000: n3566 = 1'b0;
      4'b0100: n3566 = 1'b0;
      4'b0010: n3566 = 1'b1;
      4'b0001: n3566 = 1'b0;
      default: n3566 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1124:25 */
  always @*
    case (n3539)
      4'b1000: n3570 = 1'b1;
      4'b0100: n3570 = 1'b1;
      4'b0010: n3570 = 1'b0;
      4'b0001: n3570 = 1'b0;
      default: n3570 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1121:17 */
  assign n3572 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1149:38 */
  assign n3575 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1150:33 */
  assign n3577 = n3575 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1156:73 */
  assign n3579 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3584 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3585 = ~n3584;
  /*# t80_mcode.vhd:182:25 */
  assign n3587 = n3579 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3588 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3590 = n3579 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3591 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3592 = ~n3591;
  /*# t80_mcode.vhd:184:25 */
  assign n3594 = n3579 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3595 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3597 = n3579 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3598 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3599 = ~n3598;
  /*# t80_mcode.vhd:186:25 */
  assign n3601 = n3579 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3602 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3604 = n3579 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3605 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3606 = ~n3605;
  /*# t80_mcode.vhd:188:25 */
  assign n3608 = n3579 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3609 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3611 = n3579 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3612 = {n3611, n3608, n3604, n3601, n3597, n3594, n3590, n3587};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3612)
      8'b10000000: n3614 = n3609;
      8'b01000000: n3614 = n3606;
      8'b00100000: n3614 = n3602;
      8'b00010000: n3614 = n3599;
      8'b00001000: n3614 = n3595;
      8'b00000100: n3614 = n3592;
      8'b00000010: n3614 = n3588;
      8'b00000001: n3614 = n3585;
      default: n3614 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1156:41 */
  assign n3617 = n3614 ? 3'b101 : 3'b011;
  /*# t80_mcode.vhd:1156:41 */
  assign n3619 = n3614 ? 3'b100 : n1987;
  /*# t80_mcode.vhd:1156:41 */
  assign n3622 = n3614 ? 4'b1111 : 4'b0000;
  /*# t80_mcode.vhd:1156:41 */
  assign n3625 = n3614 ? 4'b1101 : 4'b0000;
  /*# t80_mcode.vhd:1156:41 */
  assign n3628 = n3614 ? 3'b101 : 3'b111;
  /*# t80_mcode.vhd:1153:33 */
  assign n3630 = n3575 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1164:33 */
  assign n3632 = n3575 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1169:33 */
  assign n3634 = n3575 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1149:33 */
  assign n3635 = {n3634, n3632, n3630, n3577};
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3635)
      4'b1000: n3637 = 3'b101;
      4'b0100: n3637 = 3'b101;
      4'b0010: n3637 = n3617;
      4'b0001: n3637 = 3'b101;
      default: n3637 = 3'b101;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3635)
      4'b1000: n3639 = n1987;
      4'b0100: n3639 = n1987;
      4'b0010: n3639 = n3619;
      4'b0001: n3639 = n1987;
      default: n3639 = n1987;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3635)
      4'b1000: n3643 = 1'b0;
      4'b0100: n3643 = 1'b0;
      4'b0010: n3643 = 1'b1;
      4'b0001: n3643 = 1'b1;
      default: n3643 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3635)
      4'b1000: n3646 = 4'b0000;
      4'b0100: n3646 = 4'b1111;
      4'b0010: n3646 = n3622;
      4'b0001: n3646 = 4'b0000;
      default: n3646 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3635)
      4'b1000: n3649 = 4'b0000;
      4'b0100: n3649 = 4'b1100;
      4'b0010: n3649 = n3625;
      4'b0001: n3649 = 4'b0000;
      default: n3649 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3635)
      4'b1000: n3652 = 3'b111;
      4'b0100: n3652 = 3'b101;
      4'b0010: n3652 = n3628;
      4'b0001: n3652 = 3'b111;
      default: n3652 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3635)
      4'b1000: n3655 = 1'b1;
      4'b0100: n3655 = 1'b0;
      4'b0010: n3655 = 1'b0;
      4'b0001: n3655 = 1'b0;
      default: n3655 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3635)
      4'b1000: n3658 = 1'b0;
      4'b0100: n3658 = 1'b0;
      4'b0010: n3658 = 1'b0;
      4'b0001: n3658 = 1'b1;
      default: n3658 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3635)
      4'b1000: n3661 = 1'b0;
      4'b0100: n3661 = 1'b0;
      4'b0010: n3661 = 1'b1;
      4'b0001: n3661 = 1'b0;
      default: n3661 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1149:33 */
  always @*
    case (n3635)
      4'b1000: n3665 = 1'b1;
      4'b0100: n3665 = 1'b1;
      4'b0010: n3665 = 1'b0;
      4'b0001: n3665 = 1'b0;
      default: n3665 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1145:17 */
  assign n3667 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1145:32 */
  assign n3669 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1145:32 */
  assign n3670 = n3667 | n3669;
  /*# t80_mcode.vhd:1145:43 */
  assign n3672 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1145:43 */
  assign n3673 = n3670 | n3672;
  /*# t80_mcode.vhd:1145:54 */
  assign n3675 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1145:54 */
  assign n3676 = n3673 | n3675;
  /*# t80_mcode.vhd:1145:65 */
  assign n3678 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1145:65 */
  assign n3679 = n3676 | n3678;
  /*# t80_mcode.vhd:1145:76 */
  assign n3681 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1145:76 */
  assign n3682 = n3679 | n3681;
  /*# t80_mcode.vhd:1145:87 */
  assign n3684 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1145:87 */
  assign n3685 = n3682 | n3684;
  /*# t80_mcode.vhd:1145:98 */
  assign n3687 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1145:98 */
  assign n3688 = n3685 | n3687;
  /*# t80_mcode.vhd:1178:30 */
  assign n3689 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1179:25 */
  assign n3691 = n3689 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1182:25 */
  assign n3693 = n3689 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1186:25 */
  assign n3695 = n3689 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1178:25 */
  assign n3696 = {n3695, n3693, n3691};
  /*# t80_mcode.vhd:1178:25 */
  always @*
    case (n3696)
      3'b100: n3700 = 4'b0111;
      3'b010: n3700 = 4'b0111;
      3'b001: n3700 = 4'b0000;
      default: n3700 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1178:25 */
  always @*
    case (n3696)
      3'b100: n3704 = 3'b111;
      3'b010: n3704 = 3'b101;
      3'b001: n3704 = 3'b101;
      default: n3704 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1178:25 */
  always @*
    case (n3696)
      3'b100: n3707 = 1'b1;
      3'b010: n3707 = 1'b0;
      3'b001: n3707 = 1'b0;
      default: n3707 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1178:25 */
  always @*
    case (n3696)
      3'b100: n3710 = 1'b0;
      3'b010: n3710 = 1'b1;
      3'b001: n3710 = 1'b0;
      default: n3710 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1175:17 */
  assign n3712 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1262:38 */
  assign n3714 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1264:73 */
  assign n3716 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3721 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3722 = ~n3721;
  /*# t80_mcode.vhd:182:25 */
  assign n3724 = n3716 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3725 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3727 = n3716 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3728 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3729 = ~n3728;
  /*# t80_mcode.vhd:184:25 */
  assign n3731 = n3716 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3732 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3734 = n3716 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3735 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3736 = ~n3735;
  /*# t80_mcode.vhd:186:25 */
  assign n3738 = n3716 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3739 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3741 = n3716 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3742 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3743 = ~n3742;
  /*# t80_mcode.vhd:188:25 */
  assign n3745 = n3716 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3746 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3748 = n3716 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3749 = {n3748, n3745, n3741, n3738, n3734, n3731, n3727, n3724};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3749)
      8'b10000000: n3751 = n3746;
      8'b01000000: n3751 = n3743;
      8'b00100000: n3751 = n3739;
      8'b00010000: n3751 = n3736;
      8'b00001000: n3751 = n3732;
      8'b00000100: n3751 = n3729;
      8'b00000010: n3751 = n3725;
      8'b00000001: n3751 = n3722;
      default: n3751 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1264:41 */
  assign n3754 = n3751 ? 3'b011 : 3'b001;
  /*# t80_mcode.vhd:1264:41 */
  assign n3757 = n3751 ? 3'b101 : 3'b111;
  /*# t80_mcode.vhd:1263:33 */
  assign n3759 = n3714 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1270:33 */
  assign n3761 = n3714 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1274:33 */
  assign n3763 = n3714 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1262:33 */
  assign n3764 = {n3763, n3761, n3759};
  /*# t80_mcode.vhd:1262:33 */
  always @*
    case (n3764)
      3'b100: n3766 = 3'b011;
      3'b010: n3766 = 3'b011;
      3'b001: n3766 = n3754;
      default: n3766 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1262:33 */
  always @*
    case (n3764)
      3'b100: n3769 = n1987;
      3'b010: n3769 = n1987;
      3'b001: n3769 = 3'b101;
      default: n3769 = n1987;
    endcase
  /*# t80_mcode.vhd:1262:33 */
  always @*
    case (n3764)
      3'b100: n3773 = 4'b0111;
      3'b010: n3773 = 4'b0111;
      3'b001: n3773 = 4'b0000;
      default: n3773 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1262:33 */
  always @*
    case (n3764)
      3'b100: n3776 = 3'b111;
      3'b010: n3776 = 3'b101;
      3'b001: n3776 = n3757;
      default: n3776 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1262:33 */
  always @*
    case (n3764)
      3'b100: n3779 = 1'b1;
      3'b010: n3779 = 1'b0;
      3'b001: n3779 = 1'b0;
      default: n3779 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1262:33 */
  always @*
    case (n3764)
      3'b100: n3782 = 1'b0;
      3'b010: n3782 = 1'b1;
      3'b001: n3782 = 1'b0;
      default: n3782 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1191:17 */
  assign n3784 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1191:32 */
  assign n3786 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1191:32 */
  assign n3787 = n3784 | n3786;
  /*# t80_mcode.vhd:1191:43 */
  assign n3789 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1191:43 */
  assign n3790 = n3787 | n3789;
  /*# t80_mcode.vhd:1191:54 */
  assign n3792 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1191:54 */
  assign n3793 = n3790 | n3792;
  /*# t80_mcode.vhd:1191:65 */
  assign n3795 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1191:65 */
  assign n3796 = n3793 | n3795;
  /*# t80_mcode.vhd:1191:76 */
  assign n3798 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1191:76 */
  assign n3799 = n3796 | n3798;
  /*# t80_mcode.vhd:1191:87 */
  assign n3801 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1191:87 */
  assign n3802 = n3799 | n3801;
  /*# t80_mcode.vhd:1191:98 */
  assign n3804 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1191:98 */
  assign n3805 = n3802 | n3804;
  /*# t80_mcode.vhd:1283:30 */
  assign n3806 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1284:25 */
  assign n3808 = n3806 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1289:25 */
  assign n3810 = n3806 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1294:25 */
  assign n3812 = n3806 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1283:25 */
  assign n3813 = {n3812, n3810, n3808};
  /*# t80_mcode.vhd:1283:25 */
  always @*
    case (n3813)
      3'b100: n3815 = n1987;
      3'b010: n3815 = n1987;
      3'b001: n3815 = 3'b101;
      default: n3815 = n1987;
    endcase
  /*# t80_mcode.vhd:1283:25 */
  always @*
    case (n3813)
      3'b100: n3819 = 4'b0000;
      3'b010: n3819 = 4'b1111;
      3'b001: n3819 = 4'b1111;
      default: n3819 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1283:25 */
  always @*
    case (n3813)
      3'b100: n3823 = 4'b0000;
      3'b010: n3823 = 4'b1100;
      3'b001: n3823 = 4'b1101;
      default: n3823 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1283:25 */
  always @*
    case (n3813)
      3'b100: n3827 = 3'b111;
      3'b010: n3827 = 3'b101;
      3'b001: n3827 = 3'b101;
      default: n3827 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1283:25 */
  always @*
    case (n3813)
      3'b100: n3830 = 1'b1;
      3'b010: n3830 = 1'b0;
      3'b001: n3830 = 1'b0;
      default: n3830 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1283:25 */
  always @*
    case (n3813)
      3'b100: n3834 = 1'b1;
      3'b010: n3834 = 1'b1;
      3'b001: n3834 = 1'b0;
      default: n3834 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1280:17 */
  assign n3836 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1280:32 */
  assign n3838 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1280:32 */
  assign n3839 = n3836 | n3838;
  /*# t80_mcode.vhd:1280:43 */
  assign n3841 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1280:43 */
  assign n3842 = n3839 | n3841;
  /*# t80_mcode.vhd:1280:54 */
  assign n3844 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1280:54 */
  assign n3845 = n3842 | n3844;
  /*# t80_mcode.vhd:1280:65 */
  assign n3847 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1280:65 */
  assign n3848 = n3845 | n3847;
  /*# t80_mcode.vhd:1280:76 */
  assign n3850 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1280:76 */
  assign n3851 = n3848 | n3850;
  /*# t80_mcode.vhd:1280:87 */
  assign n3853 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1280:87 */
  assign n3854 = n3851 | n3853;
  /*# t80_mcode.vhd:1280:98 */
  assign n3856 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1280:98 */
  assign n3857 = n3854 | n3856;
  /*# t80_mcode.vhd:1305:38 */
  assign n3858 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1306:33 */
  assign n3860 = n3858 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1309:33 */
  assign n3862 = n3858 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1305:33 */
  assign n3863 = {n3862, n3860};
  /*# t80_mcode.vhd:1305:33 */
  always @*
    case (n3863)
      2'b10: n3866 = 1'b0;
      2'b01: n3866 = 1'b1;
      default: n3866 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1305:33 */
  always @*
    case (n3863)
      2'b10: n3869 = 1'b1;
      2'b01: n3869 = 1'b0;
      default: n3869 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1305:33 */
  always @*
    case (n3863)
      2'b10: n3872 = 3'b111;
      2'b01: n3872 = 3'b100;
      default: n3872 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1305:33 */
  always @*
    case (n3863)
      2'b10: n3875 = 1'b1;
      2'b01: n3875 = 1'b0;
      default: n3875 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1301:17 */
  assign n3877 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1319:38 */
  assign n3878 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1320:33 */
  assign n3880 = n3878 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1324:33 */
  assign n3882 = n3878 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1319:33 */
  assign n3883 = {n3882, n3880};
  /*# t80_mcode.vhd:1319:33 */
  always @*
    case (n3883)
      2'b10: n3886 = 1'b0;
      2'b01: n3886 = 1'b1;
      default: n3886 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1319:33 */
  always @*
    case (n3883)
      2'b10: n3889 = 4'b0000;
      2'b01: n3889 = 4'b0111;
      default: n3889 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1319:33 */
  always @*
    case (n3883)
      2'b10: n3892 = 3'b111;
      2'b01: n3892 = 3'b100;
      default: n3892 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1319:33 */
  always @*
    case (n3883)
      2'b10: n3895 = 1'b1;
      2'b01: n3895 = 1'b0;
      default: n3895 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1319:33 */
  always @*
    case (n3883)
      2'b10: n3898 = 1'b1;
      2'b01: n3898 = 1'b0;
      default: n3898 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1315:17 */
  assign n3900 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1337:17 */
  assign n3902 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1342:17 */
  assign n3904 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1347:17 */
  assign n3906 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1347:32 */
  assign n3908 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1347:32 */
  assign n3909 = n3906 | n3908;
  /*# t80_mcode.vhd:271:17 */
  assign n3910 = {n3909, n3904, n3902, n3900, n3877, n3857, n3805, n3712, n3688, n3572, n3529, n3489, n3487, n3461, n3434, n3408, n3381, n3362, n3280, n3259, n3247, n3235, n3223, n3134, n3132, n3130, n3128, n3029, n3027, n3025, n3023, n3020, n2985, n2965, n2930, n2910, n2871, n2828, n2660, n2611, n2609, n2607, n2605, n2552, n2503, n2501, n2464, n2427, n2380, n2351, n2331, n2311, n2288, n2274, n2260, n2238, n2201, n2167, n2136};
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n3943 = 3'b001;
      59'b01000000000000000000000000000000000000000000000000000000000: n3943 = 3'b001;
      59'b00100000000000000000000000000000000000000000000000000000000: n3943 = 3'b001;
      59'b00010000000000000000000000000000000000000000000000000000000: n3943 = 3'b011;
      59'b00001000000000000000000000000000000000000000000000000000000: n3943 = 3'b011;
      59'b00000100000000000000000000000000000000000000000000000000000: n3943 = 3'b011;
      59'b00000010000000000000000000000000000000000000000000000000000: n3943 = n3766;
      59'b00000001000000000000000000000000000000000000000000000000000: n3943 = 3'b011;
      59'b00000000100000000000000000000000000000000000000000000000000: n3943 = n3637;
      59'b00000000010000000000000000000000000000000000000000000000000: n3943 = 3'b101;
      59'b00000000001000000000000000000000000000000000000000000000000: n3943 = 3'b011;
      59'b00000000000100000000000000000000000000000000000000000000000: n3943 = 3'b001;
      59'b00000000000010000000000000000000000000000000000000000000000: n3943 = n3473;
      59'b00000000000001000000000000000000000000000000000000000000000: n3943 = n3447;
      59'b00000000000000100000000000000000000000000000000000000000000: n3943 = n3420;
      59'b00000000000000010000000000000000000000000000000000000000000: n3943 = n3394;
      59'b00000000000000001000000000000000000000000000000000000000000: n3943 = 3'b011;
      59'b00000000000000000100000000000000000000000000000000000000000: n3943 = 3'b011;
      59'b00000000000000000010000000000000000000000000000000000000000: n3943 = 3'b011;
      59'b00000000000000000001000000000000000000000000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000100000000000000000000000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000010000000000000000000000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000001000000000000000000000000000000000000: n3943 = 3'b011;
      59'b00000000000000000000000100000000000000000000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000000010000000000000000000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000000001000000000000000000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000000000100000000000000000000000000000000: n3943 = n3115;
      59'b00000000000000000000000000010000000000000000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000000000001000000000000000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000000000000100000000000000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000000000000010000000000000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000000000000001000000000000000000000000000: n3943 = 3'b011;
      59'b00000000000000000000000000000000100000000000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000000000000000010000000000000000000000000: n3943 = 3'b011;
      59'b00000000000000000000000000000000001000000000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000000000000000000100000000000000000000000: n3943 = 3'b010;
      59'b00000000000000000000000000000000000010000000000000000000000: n3943 = 3'b010;
      59'b00000000000000000000000000000000000001000000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000000000000000000000100000000000000000000: n3943 = 3'b101;
      59'b00000000000000000000000000000000000000010000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000000000000000000000001000000000000000000: n3943 = 3'b001;
      59'b00000000000000000000000000000000000000000100000000000000000: n3943 = 3'b001;
      59'b00000000000000000000000000000000000000000010000000000000000: n3943 = 3'b011;
      59'b00000000000000000000000000000000000000000001000000000000000: n3943 = 3'b011;
      59'b00000000000000000000000000000000000000000000100000000000000: n3943 = 3'b001;
      59'b00000000000000000000000000000000000000000000010000000000000: n3943 = 3'b101;
      59'b00000000000000000000000000000000000000000000001000000000000: n3943 = 3'b101;
      59'b00000000000000000000000000000000000000000000000100000000000: n3943 = 3'b011;
      59'b00000000000000000000000000000000000000000000000010000000000: n3943 = 3'b100;
      59'b00000000000000000000000000000000000000000000000001000000000: n3943 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000100000000: n3943 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000010000000: n3943 = 3'b100;
      59'b00000000000000000000000000000000000000000000000000001000000: n3943 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000100000: n3943 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000010000: n3943 = 3'b011;
      59'b00000000000000000000000000000000000000000000000000000001000: n3943 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000100: n3943 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000010: n3943 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000001: n3943 = 3'b001;
      default: n3943 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n3948 = n1987;
      59'b01000000000000000000000000000000000000000000000000000000000: n3948 = n1987;
      59'b00100000000000000000000000000000000000000000000000000000000: n3948 = n1987;
      59'b00010000000000000000000000000000000000000000000000000000000: n3948 = n1987;
      59'b00001000000000000000000000000000000000000000000000000000000: n3948 = n1987;
      59'b00000100000000000000000000000000000000000000000000000000000: n3948 = n3815;
      59'b00000010000000000000000000000000000000000000000000000000000: n3948 = n3769;
      59'b00000001000000000000000000000000000000000000000000000000000: n3948 = n1987;
      59'b00000000100000000000000000000000000000000000000000000000000: n3948 = n3639;
      59'b00000000010000000000000000000000000000000000000000000000000: n3948 = n3541;
      59'b00000000001000000000000000000000000000000000000000000000000: n3948 = n3501;
      59'b00000000000100000000000000000000000000000000000000000000000: n3948 = n1987;
      59'b00000000000010000000000000000000000000000000000000000000000: n3948 = n3476;
      59'b00000000000001000000000000000000000000000000000000000000000: n3948 = n3450;
      59'b00000000000000100000000000000000000000000000000000000000000: n3948 = n3423;
      59'b00000000000000010000000000000000000000000000000000000000000: n3948 = n3397;
      59'b00000000000000001000000000000000000000000000000000000000000: n3948 = n3370;
      59'b00000000000000000100000000000000000000000000000000000000000: n3948 = n1987;
      59'b00000000000000000010000000000000000000000000000000000000000: n3948 = n1987;
      59'b00000000000000000001000000000000000000000000000000000000000: n3948 = n1987;
      59'b00000000000000000000100000000000000000000000000000000000000: n3948 = 3'b110;
      59'b00000000000000000000010000000000000000000000000000000000000: n3948 = 3'b110;
      59'b00000000000000000000001000000000000000000000000000000000000: n3948 = n3182;
      59'b00000000000000000000000100000000000000000000000000000000000: n3948 = n1987;
      59'b00000000000000000000000010000000000000000000000000000000000: n3948 = n1987;
      59'b00000000000000000000000001000000000000000000000000000000000: n3948 = n1987;
      59'b00000000000000000000000000100000000000000000000000000000000: n3948 = n3116;
      59'b00000000000000000000000000010000000000000000000000000000000: n3948 = n1987;
      59'b00000000000000000000000000001000000000000000000000000000000: n3948 = n1987;
      59'b00000000000000000000000000000100000000000000000000000000000: n3948 = n1987;
      59'b00000000000000000000000000000010000000000000000000000000000: n3948 = n1987;
      59'b00000000000000000000000000000001000000000000000000000000000: n3948 = n2995;
      59'b00000000000000000000000000000000100000000000000000000000000: n3948 = n1987;
      59'b00000000000000000000000000000000010000000000000000000000000: n3948 = n2940;
      59'b00000000000000000000000000000000001000000000000000000000000: n3948 = n1987;
      59'b00000000000000000000000000000000000100000000000000000000000: n3948 = n1987;
      59'b00000000000000000000000000000000000010000000000000000000000: n3948 = n1987;
      59'b00000000000000000000000000000000000001000000000000000000000: n3948 = n1987;
      59'b00000000000000000000000000000000000000100000000000000000000: n3948 = n2626;
      59'b00000000000000000000000000000000000000010000000000000000000: n3948 = n1987;
      59'b00000000000000000000000000000000000000001000000000000000000: n3948 = n1987;
      59'b00000000000000000000000000000000000000000100000000000000000: n3948 = n1987;
      59'b00000000000000000000000000000000000000000010000000000000000: n3948 = n1987;
      59'b00000000000000000000000000000000000000000001000000000000000: n3948 = n2527;
      59'b00000000000000000000000000000000000000000000100000000000000: n3948 = 3'b110;
      59'b00000000000000000000000000000000000000000000010000000000000: n3948 = n1987;
      59'b00000000000000000000000000000000000000000000001000000000000: n3948 = n1987;
      59'b00000000000000000000000000000000000000000000000100000000000: n3948 = n1987;
      59'b00000000000000000000000000000000000000000000000010000000000: n3948 = n1987;
      59'b00000000000000000000000000000000000000000000000001000000000: n3948 = n1987;
      59'b00000000000000000000000000000000000000000000000000100000000: n3948 = n1987;
      59'b00000000000000000000000000000000000000000000000000010000000: n3948 = n1987;
      59'b00000000000000000000000000000000000000000000000000001000000: n3948 = n1987;
      59'b00000000000000000000000000000000000000000000000000000100000: n3948 = n1987;
      59'b00000000000000000000000000000000000000000000000000000010000: n3948 = n1987;
      59'b00000000000000000000000000000000000000000000000000000001000: n3948 = n1987;
      59'b00000000000000000000000000000000000000000000000000000000100: n3948 = n1987;
      59'b00000000000000000000000000000000000000000000000000000000010: n3948 = n1987;
      59'b00000000000000000000000000000000000000000000000000000000001: n3948 = n1987;
      default: n3948 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n3954 = 2'b11;
      59'b01000000000000000000000000000000000000000000000000000000000: n3954 = 2'b10;
      59'b00100000000000000000000000000000000000000000000000000000000: n3954 = 2'b01;
      59'b00010000000000000000000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000010000000000000000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000010000000000000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000001000000000000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000010000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000010000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000100000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n3954 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n3954 = 2'b00;
      default: n3954 = 2'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n3957 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3957 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3957 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3957 = n3886;
      59'b00001000000000000000000000000000000000000000000000000000000: n3957 = n3866;
      59'b00000100000000000000000000000000000000000000000000000000000: n3957 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3957 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3957 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3957 = n3643;
      59'b00000000010000000000000000000000000000000000000000000000000: n3957 = n3545;
      59'b00000000001000000000000000000000000000000000000000000000000: n3957 = n3504;
      59'b00000000000100000000000000000000000000000000000000000000000: n3957 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3957 = n3479;
      59'b00000000000001000000000000000000000000000000000000000000000: n3957 = n3453;
      59'b00000000000000100000000000000000000000000000000000000000000: n3957 = n3426;
      59'b00000000000000010000000000000000000000000000000000000000000: n3957 = n3400;
      59'b00000000000000001000000000000000000000000000000000000000000: n3957 = n3373;
      59'b00000000000000000100000000000000000000000000000000000000000: n3957 = n3331;
      59'b00000000000000000010000000000000000000000000000000000000000: n3957 = n3269;
      59'b00000000000000000001000000000000000000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3957 = n3118;
      59'b00000000000000000000000000010000000000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3957 = n2877;
      59'b00000000000000000000000000000000000010000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3957 = n2478;
      59'b00000000000000000000000000000000000000000000001000000000000: n3957 = n2443;
      59'b00000000000000000000000000000000000000000000000100000000000: n3957 = n2408;
      59'b00000000000000000000000000000000000000000000000010000000000: n3957 = n2363;
      59'b00000000000000000000000000000000000000000000000001000000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3957 = n2300;
      59'b00000000000000000000000000000000000000000000000000001000000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3957 = n2248;
      59'b00000000000000000000000000000000000000000000000000000001000: n3957 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3957 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3957 = n2142;
      59'b00000000000000000000000000000000000000000000000000000000001: n3957 = 1'b0;
      default: n3957 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3960 = n2481;
      59'b00000000000000000000000000000000000000000000001000000000000: n3960 = n2446;
      59'b00000000000000000000000000000000000000000000000100000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3960 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3960 = 1'b0;
      default: n3960 = 1'bX;
    endcase
  /*# t80_mcode.vhd:534:25 */
  assign n3961 = n2531[1:0]; // extract
  /*# t80_mcode.vhd:564:25 */
  assign n3962 = n2582[1:0]; // extract
  /*# t80_mcode.vhd:647:33 */
  assign n3963 = n2630[1:0]; // extract
  /*# t80_mcode.vhd:805:25 */
  assign n3964 = n3119[1:0]; // extract
  /*# t80_mcode.vhd:1124:25 */
  assign n3965 = n3549[1:0]; // extract
  /*# t80_mcode.vhd:1149:33 */
  assign n3966 = n3646[1:0]; // extract
  /*# t80_mcode.vhd:1178:25 */
  assign n3967 = n3700[1:0]; // extract
  /*# t80_mcode.vhd:1262:33 */
  assign n3968 = n3773[1:0]; // extract
  /*# t80_mcode.vhd:1283:25 */
  assign n3969 = n3819[1:0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n3972 = n3969;
      59'b00000010000000000000000000000000000000000000000000000000000: n3972 = n3968;
      59'b00000001000000000000000000000000000000000000000000000000000: n3972 = n3967;
      59'b00000000100000000000000000000000000000000000000000000000000: n3972 = n3966;
      59'b00000000010000000000000000000000000000000000000000000000000: n3972 = n3965;
      59'b00000000001000000000000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n3972 = n1982;
      59'b00000000000000000000010000000000000000000000000000000000000: n3972 = n1982;
      59'b00000000000000000000001000000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n3972 = n3964;
      59'b00000000000000000000000000010000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n3972 = n3963;
      59'b00000000000000000000000000000000000000010000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n3972 = n3962;
      59'b00000000000000000000000000000000000000000001000000000000000: n3972 = n3961;
      59'b00000000000000000000000000000000000000000000100000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n3972 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n3972 = 2'b00;
      default: n3972 = 2'bX;
    endcase
  /*# t80_mcode.vhd:534:25 */
  assign n3973 = n2531[3:2]; // extract
  /*# t80_mcode.vhd:564:25 */
  assign n3974 = n2582[3:2]; // extract
  /*# t80_mcode.vhd:647:33 */
  assign n3975 = n2630[3:2]; // extract
  /*# t80_mcode.vhd:805:25 */
  assign n3976 = n3119[3:2]; // extract
  /*# t80_mcode.vhd:1124:25 */
  assign n3977 = n3549[3:2]; // extract
  /*# t80_mcode.vhd:1149:33 */
  assign n3978 = n3646[3:2]; // extract
  /*# t80_mcode.vhd:1178:25 */
  assign n3979 = n3700[3:2]; // extract
  /*# t80_mcode.vhd:1262:33 */
  assign n3980 = n3773[3:2]; // extract
  /*# t80_mcode.vhd:1283:25 */
  assign n3981 = n3819[3:2]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n3984 = n3981;
      59'b00000010000000000000000000000000000000000000000000000000000: n3984 = n3980;
      59'b00000001000000000000000000000000000000000000000000000000000: n3984 = n3979;
      59'b00000000100000000000000000000000000000000000000000000000000: n3984 = n3978;
      59'b00000000010000000000000000000000000000000000000000000000000: n3984 = n3977;
      59'b00000000001000000000000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n3984 = 2'b11;
      59'b00000000000000000000010000000000000000000000000000000000000: n3984 = 2'b01;
      59'b00000000000000000000001000000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n3984 = n3976;
      59'b00000000000000000000000000010000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n3984 = n3975;
      59'b00000000000000000000000000000000000000010000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n3984 = n3974;
      59'b00000000000000000000000000000000000000000001000000000000000: n3984 = n3973;
      59'b00000000000000000000000000000000000000000000100000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n3984 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n3984 = 2'b00;
      default: n3984 = 2'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3993 = n3507;
      59'b00000000000100000000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3993 = 1'b1;
      59'b00000000000000000000100000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3993 = n3186;
      59'b00000000000000000000000100000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3993 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3993 = 1'b1;
      59'b00000000000000000000000000000001000000000000000000000000000: n3993 = n2998;
      59'b00000000000000000000000000000000100000000000000000000000000: n3993 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n3993 = n2943;
      59'b00000000000000000000000000000000001000000000000000000000000: n3993 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n3993 = n2880;
      59'b00000000000000000000000000000000000010000000000000000000000: n3993 = n2838;
      59'b00000000000000000000000000000000000001000000000000000000000: n3993 = 1'b1;
      59'b00000000000000000000000000000000000000100000000000000000000: n3993 = n2634;
      59'b00000000000000000000000000000000000000010000000000000000000: n3993 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3993 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3993 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3993 = n2586;
      59'b00000000000000000000000000000000000000000001000000000000000: n3993 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3993 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3993 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3993 = n2450;
      59'b00000000000000000000000000000000000000000000000100000000000: n3993 = n2412;
      59'b00000000000000000000000000000000000000000000000010000000000: n3993 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3993 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3993 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3993 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n3993 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n3993 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n3993 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3993 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3993 = n2176;
      59'b00000000000000000000000000000000000000000000000000000000010: n3993 = n2145;
      59'b00000000000000000000000000000000000000000000000000000000001: n3993 = 1'b1;
      default: n3993 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n3996 = n3869;
      59'b00000100000000000000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n3996 = n2303;
      59'b00000000000000000000000000000000000000000000000000001000000: n3996 = n2283;
      59'b00000000000000000000000000000000000000000000000000000100000: n3996 = n2269;
      59'b00000000000000000000000000000000000000000000000000000010000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n3996 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n3996 = 1'b0;
      default: n3996 = 1'bX;
    endcase
  /*# t80_mcode.vhd:647:33 */
  assign n3997 = n2638[2:0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b01000000000000000000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00100000000000000000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00010000000000000000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00001000000000000000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000100000000000000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000010000000000000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000001000000000000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000100000000000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000010000000000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000001000000000000000000000000000000000000000000000000: n4000 = n3509;
      59'b00000000000100000000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000010000000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000001000000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000100000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000010000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000001000000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000000100000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000000010000000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000000001000000000000000000000000000000000000000: n4000 = 3'b111;
      59'b00000000000000000000100000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000000000010000000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000000000001000000000000000000000000000000000000: n4000 = n3188;
      59'b00000000000000000000000100000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000000000000010000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000000000000001000000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000000000000000100000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000000000000000010000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000000000000000001000000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000000000000000000100000000000000000000000000000: n4000 = 3'b000;
      59'b00000000000000000000000000000010000000000000000000000000000: n4000 = 3'b111;
      59'b00000000000000000000000000000001000000000000000000000000000: n4000 = n3000;
      59'b00000000000000000000000000000000100000000000000000000000000: n4000 = n1980;
      59'b00000000000000000000000000000000010000000000000000000000000: n4000 = n2945;
      59'b00000000000000000000000000000000001000000000000000000000000: n4000 = n1980;
      59'b00000000000000000000000000000000000100000000000000000000000: n4000 = n2882;
      59'b00000000000000000000000000000000000010000000000000000000000: n4000 = n2840;
      59'b00000000000000000000000000000000000001000000000000000000000: n4000 = 3'b111;
      59'b00000000000000000000000000000000000000100000000000000000000: n4000 = n3997;
      59'b00000000000000000000000000000000000000010000000000000000000: n4000 = 3'b000;
      59'b00000000000000000000000000000000000000001000000000000000000: n4000 = 3'b000;
      59'b00000000000000000000000000000000000000000100000000000000000: n4000 = 3'b000;
      59'b00000000000000000000000000000000000000000010000000000000000: n4000 = n2588;
      59'b00000000000000000000000000000000000000000001000000000000000: n4000 = 3'b000;
      59'b00000000000000000000000000000000000000000000100000000000000: n4000 = 3'b000;
      59'b00000000000000000000000000000000000000000000010000000000000: n4000 = 3'b000;
      59'b00000000000000000000000000000000000000000000001000000000000: n4000 = n2452;
      59'b00000000000000000000000000000000000000000000000100000000000: n4000 = n2414;
      59'b00000000000000000000000000000000000000000000000010000000000: n4000 = 3'b000;
      59'b00000000000000000000000000000000000000000000000001000000000: n4000 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000100000000: n4000 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000010000000: n4000 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000001000000: n4000 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000100000: n4000 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000010000: n4000 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000001000: n4000 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000000100: n4000 = n2178;
      59'b00000000000000000000000000000000000000000000000000000000010: n4000 = n2147;
      59'b00000000000000000000000000000000000000000000000000000000001: n4000 = n1980;
      default: n4000 = 3'bX;
    endcase
  /*# t80_mcode.vhd:647:33 */
  assign n4001 = n2638[3]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4004 = n4001;
      59'b00000000000000000000000000000000000000010000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4004 = n2590;
      59'b00000000000000000000000000000000000000000001000000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4004 = n2416;
      59'b00000000000000000000000000000000000000000000000010000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4004 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4004 = 1'b0;
      default: n4004 = 1'bX;
    endcase
  /*# t80_mcode.vhd:203:26 */
  assign n4005 = n1981[0]; // extract
  /*# t80_mcode.vhd:309:25 */
  assign n4006 = n2210[0]; // extract
  /*# t80_mcode.vhd:321:25 */
  assign n4007 = n2250[0]; // extract
  /*# t80_mcode.vhd:381:25 */
  assign n4008 = n2320[0]; // extract
  /*# t80_mcode.vhd:393:25 */
  assign n4009 = n2340[0]; // extract
  /*# t80_mcode.vhd:418:33 */
  assign n4010 = n2366[0]; // extract
  /*# t80_mcode.vhd:508:33 */
  assign n4011 = n2485[0]; // extract
  /*# t80_mcode.vhd:534:25 */
  assign n4012 = n2533[0]; // extract
  /*# t80_mcode.vhd:647:33 */
  assign n4013 = n2642[0]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n4014 = n1981[0]; // extract
  /*# t80_mcode.vhd:706:25 */
  assign n4015 = n2842[0]; // extract
  /*# t80_mcode.vhd:726:25 */
  assign n4016 = n2884[0]; // extract
  /*# t80_mcode.vhd:744:25 */
  assign n4018 = n2948[0]; // extract
  /*# t80_mcode.vhd:771:25 */
  assign n4020 = n3003[0]; // extract
  /*# t80_mcode.vhd:805:25 */
  assign n4021 = n3120[0]; // extract
  /*# t80_mcode.vhd:1100:33 */
  assign n4022 = n3512[0]; // extract
  /*# t80_mcode.vhd:1124:25 */
  assign n4023 = n3553[0]; // extract
  /*# t80_mcode.vhd:1149:33 */
  assign n4024 = n3649[0]; // extract
  /*# t80_mcode.vhd:1283:25 */
  assign n4025 = n3823[0]; // extract
  /*# t80_mcode.vhd:1319:33 */
  assign n4026 = n3889[0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4029 = n4026;
      59'b00001000000000000000000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4029 = n4025;
      59'b00000010000000000000000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4029 = n4024;
      59'b00000000010000000000000000000000000000000000000000000000000: n4029 = n4023;
      59'b00000000001000000000000000000000000000000000000000000000000: n4029 = n4022;
      59'b00000000000100000000000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4029 = n3190;
      59'b00000000000000000000000100000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4029 = n4021;
      59'b00000000000000000000000000010000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4029 = n4020;
      59'b00000000000000000000000000000000100000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4029 = n4018;
      59'b00000000000000000000000000000000001000000000000000000000000: n4029 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4029 = n4016;
      59'b00000000000000000000000000000000000010000000000000000000000: n4029 = n4015;
      59'b00000000000000000000000000000000000001000000000000000000000: n4029 = n4014;
      59'b00000000000000000000000000000000000000100000000000000000000: n4029 = n4013;
      59'b00000000000000000000000000000000000000010000000000000000000: n4029 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4029 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4029 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4029 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4029 = n4012;
      59'b00000000000000000000000000000000000000000000100000000000000: n4029 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4029 = n4011;
      59'b00000000000000000000000000000000000000000000001000000000000: n4029 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4029 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4029 = n4010;
      59'b00000000000000000000000000000000000000000000000001000000000: n4029 = n4009;
      59'b00000000000000000000000000000000000000000000000000100000000: n4029 = n4008;
      59'b00000000000000000000000000000000000000000000000000010000000: n4029 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4029 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4029 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4029 = n4007;
      59'b00000000000000000000000000000000000000000000000000000001000: n4029 = n4006;
      59'b00000000000000000000000000000000000000000000000000000000100: n4029 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4029 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4029 = n4005;
      default: n4029 = 1'bX;
    endcase
  /*# t80_mcode.vhd:203:26 */
  assign n4030 = n1981[2:1]; // extract
  /*# t80_mcode.vhd:309:25 */
  assign n4031 = n2210[2:1]; // extract
  /*# t80_mcode.vhd:321:25 */
  assign n4032 = n2250[2:1]; // extract
  /*# t80_mcode.vhd:381:25 */
  assign n4033 = n2320[2:1]; // extract
  /*# t80_mcode.vhd:393:25 */
  assign n4034 = n2340[2:1]; // extract
  /*# t80_mcode.vhd:418:33 */
  assign n4035 = n2366[2:1]; // extract
  /*# t80_mcode.vhd:508:33 */
  assign n4036 = n2485[2:1]; // extract
  /*# t80_mcode.vhd:534:25 */
  assign n4037 = n2533[2:1]; // extract
  /*# t80_mcode.vhd:647:33 */
  assign n4038 = n2642[2:1]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n4039 = n1981[2:1]; // extract
  /*# t80_mcode.vhd:706:25 */
  assign n4040 = n2842[2:1]; // extract
  /*# t80_mcode.vhd:726:25 */
  assign n4041 = n2884[2:1]; // extract
  /*# t80_mcode.vhd:744:25 */
  assign n4043 = n2948[2:1]; // extract
  /*# t80_mcode.vhd:771:25 */
  assign n4045 = n3003[2:1]; // extract
  /*# t80_mcode.vhd:805:25 */
  assign n4046 = n3120[2:1]; // extract
  /*# t80_mcode.vhd:1100:33 */
  assign n4047 = n3512[2:1]; // extract
  /*# t80_mcode.vhd:1124:25 */
  assign n4048 = n3553[2:1]; // extract
  /*# t80_mcode.vhd:1149:33 */
  assign n4049 = n3649[2:1]; // extract
  /*# t80_mcode.vhd:1283:25 */
  assign n4050 = n3823[2:1]; // extract
  /*# t80_mcode.vhd:1319:33 */
  assign n4051 = n3889[2:1]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4054 = n4051;
      59'b00001000000000000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4054 = n4050;
      59'b00000010000000000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n4054 = n4049;
      59'b00000000010000000000000000000000000000000000000000000000000: n4054 = n4048;
      59'b00000000001000000000000000000000000000000000000000000000000: n4054 = n4047;
      59'b00000000000100000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n4054 = n3192;
      59'b00000000000000000000000100000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4054 = n4046;
      59'b00000000000000000000000000010000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4054 = n4045;
      59'b00000000000000000000000000000000100000000000000000000000000: n4054 = 2'b01;
      59'b00000000000000000000000000000000010000000000000000000000000: n4054 = n4043;
      59'b00000000000000000000000000000000001000000000000000000000000: n4054 = 2'b01;
      59'b00000000000000000000000000000000000100000000000000000000000: n4054 = n4041;
      59'b00000000000000000000000000000000000010000000000000000000000: n4054 = n4040;
      59'b00000000000000000000000000000000000001000000000000000000000: n4054 = n4039;
      59'b00000000000000000000000000000000000000100000000000000000000: n4054 = n4038;
      59'b00000000000000000000000000000000000000010000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n4054 = n4037;
      59'b00000000000000000000000000000000000000000000100000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4054 = n4036;
      59'b00000000000000000000000000000000000000000000001000000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4054 = n4035;
      59'b00000000000000000000000000000000000000000000000001000000000: n4054 = n4034;
      59'b00000000000000000000000000000000000000000000000000100000000: n4054 = n4033;
      59'b00000000000000000000000000000000000000000000000000010000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4054 = n4032;
      59'b00000000000000000000000000000000000000000000000000000001000: n4054 = n4031;
      59'b00000000000000000000000000000000000000000000000000000000100: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4054 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4054 = n4030;
      default: n4054 = 2'bX;
    endcase
  /*# t80_mcode.vhd:381:25 */
  assign n4055 = n2320[3]; // extract
  /*# t80_mcode.vhd:393:25 */
  assign n4056 = n2340[3]; // extract
  /*# t80_mcode.vhd:418:33 */
  assign n4057 = n2366[3]; // extract
  /*# t80_mcode.vhd:508:33 */
  assign n4058 = n2485[3]; // extract
  /*# t80_mcode.vhd:534:25 */
  assign n4059 = n2533[3]; // extract
  /*# t80_mcode.vhd:647:33 */
  assign n4060 = n2642[3]; // extract
  /*# t80_mcode.vhd:744:25 */
  assign n4062 = n2948[3]; // extract
  /*# t80_mcode.vhd:771:25 */
  assign n4064 = n3003[3]; // extract
  /*# t80_mcode.vhd:805:25 */
  assign n4065 = n3120[3]; // extract
  /*# t80_mcode.vhd:1100:33 */
  assign n4066 = n3512[3]; // extract
  /*# t80_mcode.vhd:1124:25 */
  assign n4067 = n3553[3]; // extract
  /*# t80_mcode.vhd:1149:33 */
  assign n4068 = n3649[3]; // extract
  /*# t80_mcode.vhd:1283:25 */
  assign n4069 = n3823[3]; // extract
  /*# t80_mcode.vhd:1319:33 */
  assign n4070 = n3889[3]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4073 = n4070;
      59'b00001000000000000000000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4073 = n4069;
      59'b00000010000000000000000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4073 = n4068;
      59'b00000000010000000000000000000000000000000000000000000000000: n4073 = n4067;
      59'b00000000001000000000000000000000000000000000000000000000000: n4073 = n4066;
      59'b00000000000100000000000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4073 = n3194;
      59'b00000000000000000000000100000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4073 = n4065;
      59'b00000000000000000000000000010000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4073 = n4064;
      59'b00000000000000000000000000000000100000000000000000000000000: n4073 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4073 = n4062;
      59'b00000000000000000000000000000000001000000000000000000000000: n4073 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4073 = n4060;
      59'b00000000000000000000000000000000000000010000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4073 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4073 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4073 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4073 = n4059;
      59'b00000000000000000000000000000000000000000000100000000000000: n4073 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4073 = n4058;
      59'b00000000000000000000000000000000000000000000001000000000000: n4073 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4073 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4073 = n4057;
      59'b00000000000000000000000000000000000000000000000001000000000: n4073 = n4056;
      59'b00000000000000000000000000000000000000000000000000100000000: n4073 = n4055;
      59'b00000000000000000000000000000000000000000000000000010000000: n4073 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4073 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4073 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4073 = n2252;
      59'b00000000000000000000000000000000000000000000000000000001000: n4073 = n2212;
      59'b00000000000000000000000000000000000000000000000000000000100: n4073 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4073 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4073 = 1'b0;
      default: n4073 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4079 = n1990;
      59'b01000000000000000000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00100000000000000000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00010000000000000000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00001000000000000000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00000100000000000000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00000010000000000000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00000001000000000000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00000000100000000000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00000000010000000000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00000000001000000000000000000000000000000000000000000000000: n4079 = n3514;
      59'b00000000000100000000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00000000000010000000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00000000000001000000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00000000000000100000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00000000000000010000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00000000000000001000000000000000000000000000000000000000000: n4079 = n1990;
      59'b00000000000000000100000000000000000000000000000000000000000: n4079 = n1990;
      59'b00000000000000000010000000000000000000000000000000000000000: n4079 = n1990;
      59'b00000000000000000001000000000000000000000000000000000000000: n4079 = 4'b1000;
      59'b00000000000000000000100000000000000000000000000000000000000: n4079 = n1990;
      59'b00000000000000000000010000000000000000000000000000000000000: n4079 = n1990;
      59'b00000000000000000000001000000000000000000000000000000000000: n4079 = n3197;
      59'b00000000000000000000000100000000000000000000000000000000000: n4079 = n1990;
      59'b00000000000000000000000010000000000000000000000000000000000: n4079 = n1990;
      59'b00000000000000000000000001000000000000000000000000000000000: n4079 = n1990;
      59'b00000000000000000000000000100000000000000000000000000000000: n4079 = n1990;
      59'b00000000000000000000000000010000000000000000000000000000000: n4079 = n1990;
      59'b00000000000000000000000000001000000000000000000000000000000: n4079 = n1990;
      59'b00000000000000000000000000000100000000000000000000000000000: n4079 = n1990;
      59'b00000000000000000000000000000010000000000000000000000000000: n4079 = 4'b1100;
      59'b00000000000000000000000000000001000000000000000000000000000: n4079 = n3005;
      59'b00000000000000000000000000000000100000000000000000000000000: n4079 = 4'b0010;
      59'b00000000000000000000000000000000010000000000000000000000000: n4079 = n2950;
      59'b00000000000000000000000000000000001000000000000000000000000: n4079 = 4'b0000;
      59'b00000000000000000000000000000000000100000000000000000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000010000000000000000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000001000000000000000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000100000000000000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000010000000000000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000001000000000000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000100000000000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000010000000000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000001000000000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000100000000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000010000000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000001000000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000000100000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000000010000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000000001000000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000000000100000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000000000010000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000000000001000000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000000000000100000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000000000000010000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000000000000001000: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000000000000000100: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000000000000000010: n4079 = n1990;
      59'b00000000000000000000000000000000000000000000000000000000001: n4079 = n1990;
      default: n4079 = 4'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4087 = n3517;
      59'b00000000000100000000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4087 = 1'b1;
      59'b00000000000000000000100000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4087 = n3201;
      59'b00000000000000000000000100000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4087 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4087 = 1'b1;
      59'b00000000000000000000000000000001000000000000000000000000000: n4087 = n3008;
      59'b00000000000000000000000000000000100000000000000000000000000: n4087 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4087 = n2953;
      59'b00000000000000000000000000000000001000000000000000000000000: n4087 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4087 = n2887;
      59'b00000000000000000000000000000000000010000000000000000000000: n4087 = n2845;
      59'b00000000000000000000000000000000000001000000000000000000000: n4087 = 1'b1;
      59'b00000000000000000000000000000000000000100000000000000000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4087 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4087 = 1'b0;
      default: n4087 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4092 = n3011;
      59'b00000000000000000000000000000000100000000000000000000000000: n4092 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4092 = n2956;
      59'b00000000000000000000000000000000001000000000000000000000000: n4092 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4092 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4092 = 1'b0;
      default: n4092 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4095 = n3205;
      59'b00000000000000000000000100000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4095 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4095 = 1'b0;
      default: n4095 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4098 = 3'b111;
      59'b01000000000000000000000000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00100000000000000000000000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00010000000000000000000000000000000000000000000000000000000: n4098 = n3892;
      59'b00001000000000000000000000000000000000000000000000000000000: n4098 = n3872;
      59'b00000100000000000000000000000000000000000000000000000000000: n4098 = n3827;
      59'b00000010000000000000000000000000000000000000000000000000000: n4098 = n3776;
      59'b00000001000000000000000000000000000000000000000000000000000: n4098 = n3704;
      59'b00000000100000000000000000000000000000000000000000000000000: n4098 = n3652;
      59'b00000000010000000000000000000000000000000000000000000000000: n4098 = n3557;
      59'b00000000001000000000000000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000100000000000000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000010000000000000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000001000000000000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000100000000000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000010000000000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000001000000000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000100000000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000010000000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000001000000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000100000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000010000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000001000000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000100000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000010000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000001000000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000000100000000000000000000000000000000: n4098 = n3121;
      59'b00000000000000000000000000010000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000000001000000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000000000100000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000000000010000000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000000000001000000000000000000000000000: n4098 = n3015;
      59'b00000000000000000000000000000000100000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000000000000010000000000000000000000000: n4098 = n2960;
      59'b00000000000000000000000000000000001000000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000000000000000100000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000000000000000010000000000000000000000: n4098 = n2848;
      59'b00000000000000000000000000000000000001000000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000000000000000000100000000000000000000: n4098 = n2648;
      59'b00000000000000000000000000000000000000010000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000000000000000000001000000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000000000000000000000100000000000000000: n4098 = 3'b111;
      59'b00000000000000000000000000000000000000000010000000000000000: n4098 = n2594;
      59'b00000000000000000000000000000000000000000001000000000000000: n4098 = n2537;
      59'b00000000000000000000000000000000000000000000100000000000000: n4098 = 3'b111;
      59'b00000000000000000000000000000000000000000000010000000000000: n4098 = n2489;
      59'b00000000000000000000000000000000000000000000001000000000000: n4098 = n2456;
      59'b00000000000000000000000000000000000000000000000100000000000: n4098 = 3'b111;
      59'b00000000000000000000000000000000000000000000000010000000000: n4098 = n2369;
      59'b00000000000000000000000000000000000000000000000001000000000: n4098 = n2343;
      59'b00000000000000000000000000000000000000000000000000100000000: n4098 = n2323;
      59'b00000000000000000000000000000000000000000000000000010000000: n4098 = n2306;
      59'b00000000000000000000000000000000000000000000000000001000000: n4098 = n2286;
      59'b00000000000000000000000000000000000000000000000000000100000: n4098 = n2272;
      59'b00000000000000000000000000000000000000000000000000000010000: n4098 = n2255;
      59'b00000000000000000000000000000000000000000000000000000001000: n4098 = n2215;
      59'b00000000000000000000000000000000000000000000000000000000100: n4098 = n2181;
      59'b00000000000000000000000000000000000000000000000000000000010: n4098 = 3'b111;
      59'b00000000000000000000000000000000000000000000000000000000001: n4098 = 3'b111;
      default: n4098 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4101 = n3895;
      59'b00001000000000000000000000000000000000000000000000000000000: n4101 = n3875;
      59'b00000100000000000000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4101 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4101 = 1'b0;
      default: n4101 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4104 = n3779;
      59'b00000001000000000000000000000000000000000000000000000000000: n4104 = n3707;
      59'b00000000100000000000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4104 = n3333;
      59'b00000000000000000010000000000000000000000000000000000000000: n4104 = n3272;
      59'b00000000000000000001000000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4104 = n3123;
      59'b00000000000000000000000000010000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4104 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4104 = 1'b0;
      default: n4104 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4107 = n3520;
      59'b00000000000100000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4107 = n3482;
      59'b00000000000001000000000000000000000000000000000000000000000: n4107 = n3456;
      59'b00000000000000100000000000000000000000000000000000000000000: n4107 = n3429;
      59'b00000000000000010000000000000000000000000000000000000000000: n4107 = n3403;
      59'b00000000000000001000000000000000000000000000000000000000000: n4107 = n3376;
      59'b00000000000000000100000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4107 = 1'b0;
      default: n4107 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4111 = 1'b1;
      59'b00000000000010000000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4111 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4111 = 1'b0;
      default: n4111 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4114 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4114 = n3655;
      59'b00000000010000000000000000000000000000000000000000000000000: n4114 = n3560;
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
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4117 = n3830;
      59'b00000010000000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4117 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4117 = 1'b0;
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
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4120 = n3782;
      59'b00000001000000000000000000000000000000000000000000000000000: n4120 = n3710;
      59'b00000000100000000000000000000000000000000000000000000000000: n4120 = n3658;
      59'b00000000010000000000000000000000000000000000000000000000000: n4120 = n3563;
      59'b00000000001000000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4120 = n3336;
      59'b00000000000000000010000000000000000000000000000000000000000: n4120 = n3275;
      59'b00000000000000000001000000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4120 = n3125;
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
      59'b00000000000000000000000000000000000000100000000000000000000: n4120 = n2651;
      59'b00000000000000000000000000000000000000010000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4120 = n2492;
      59'b00000000000000000000000000000000000000000000001000000000000: n4120 = n2459;
      59'b00000000000000000000000000000000000000000000000100000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4120 = n2372;
      59'b00000000000000000000000000000000000000000000000001000000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4120 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4120 = n2309;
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
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4123 = n3661;
      59'b00000000010000000000000000000000000000000000000000000000000: n4123 = n3566;
      59'b00000000001000000000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4123 = n3339;
      59'b00000000000000000010000000000000000000000000000000000000000: n4123 = n3278;
      59'b00000000000000000001000000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4123 = n2654;
      59'b00000000000000000000000000000000000000010000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4123 = n2495;
      59'b00000000000000000000000000000000000000000000001000000000000: n4123 = n2462;
      59'b00000000000000000000000000000000000000000000000100000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4123 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4123 = 1'b0;
      default: n4123 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4127 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4127 = 1'b0;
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
      59'b00000000000000000000000000000000000000000000100000000000000: n4127 = 1'b1;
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
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4131 = 1'b1;
      59'b00000000000000000000000000000000000000000010000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4131 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4131 = 1'b0;
      default: n4131 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4135 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4135 = 1'b1;
      default: n4135 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4139 = 1'b1;
      59'b00000000000000000000000000000000000000000100000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4139 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4139 = 1'b0;
      default: n4139 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4143 = 1'b1;
      59'b00000000000000000000000000000000000000001000000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4143 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4143 = 1'b0;
      default: n4143 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4146 = n3524;
      59'b00000000000100000000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4146 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4146 = 1'b0;
      default: n4146 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4150 = 1'b1;
      59'b00000000000000000000000000000010000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4150 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4150 = 1'b0;
      default: n4150 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4154 = 1'b1;
      59'b00000000000000000000000000000100000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4154 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4154 = 1'b0;
      default: n4154 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4158 = 1'b1;
      59'b00000000000000000000000000001000000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4158 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4158 = 1'b0;
      default: n4158 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000010000000000000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000010000000000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000001000000000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n4161 = n3208;
      59'b00000000000000000000000100000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000010000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000010000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000000100000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4161 = n2375;
      59'b00000000000000000000000000000000000000000000000001000000000: n4161 = n2346;
      59'b00000000000000000000000000000000000000000000000000100000000: n4161 = n2326;
      59'b00000000000000000000000000000000000000000000000000010000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4161 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4161 = 2'b00;
      default: n4161 = 2'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4165 = 1'b1;
      59'b00000000000000000000000001000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4165 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4165 = 1'b0;
      default: n4165 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4169 = 1'b1;
      59'b00000000000000000000000010000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4169 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4169 = 1'b0;
      default: n4169 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4173 = 1'b1;
      59'b00000000000000000000000000100000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4173 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4173 = 1'b0;
      default: n4173 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4176 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4176 = n3527;
      59'b00000000000100000000000000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4176 = n3485;
      59'b00000000000001000000000000000000000000000000000000000000000: n4176 = n3459;
      59'b00000000000000100000000000000000000000000000000000000000000: n4176 = n3432;
      59'b00000000000000010000000000000000000000000000000000000000000: n4176 = n3406;
      59'b00000000000000001000000000000000000000000000000000000000000: n4176 = n3379;
      59'b00000000000000000100000000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4176 = n3212;
      59'b00000000000000000000000100000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4176 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4176 = 1'b0;
      default: n4176 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3910)
      59'b10000000000000000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4179 = n3898;
      59'b00001000000000000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4179 = n3834;
      59'b00000010000000000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4179 = n3665;
      59'b00000000010000000000000000000000000000000000000000000000000: n4179 = n3570;
      59'b00000000001000000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4179 = n3126;
      59'b00000000000000000000000000010000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4179 = n3018;
      59'b00000000000000000000000000000000100000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4179 = n2963;
      59'b00000000000000000000000000000000001000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4179 = n2658;
      59'b00000000000000000000000000000000000000010000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4179 = n2541;
      59'b00000000000000000000000000000000000000000000100000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4179 = n2499;
      59'b00000000000000000000000000000000000000000000001000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4179 = n2378;
      59'b00000000000000000000000000000000000000000000000001000000000: n4179 = n2349;
      59'b00000000000000000000000000000000000000000000000000100000000: n4179 = n2329;
      59'b00000000000000000000000000000000000000000000000000010000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4179 = n2258;
      59'b00000000000000000000000000000000000000000000000000000001000: n4179 = n2218;
      59'b00000000000000000000000000000000000000000000000000000000100: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4179 = 1'b0;
      default: n4179 = 1'bX;
    endcase
  /*# t80_mcode.vhd:263:17 */
  assign n4181 = iset == 2'b00;
  /*# t80_mcode.vhd:1362:42 */
  assign n4182 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1363:42 */
  assign n4183 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1382:28 */
  assign n4185 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1383:31 */
  assign n4187 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1383:21 */
  assign n4190 = n4187 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1383:21 */
  assign n4192 = n4187 ? 4'b1000 : n1990;
  /*# t80_mcode.vhd:1383:21 */
  assign n4195 = n4187 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1392:26 */
  assign n4196 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1393:21 */
  assign n4198 = n4196 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1393:28 */
  assign n4200 = n4196 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1393:28 */
  assign n4201 = n4198 | n4200;
  /*# t80_mcode.vhd:1395:21 */
  assign n4203 = n4196 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1401:21 */
  assign n4205 = n4196 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1392:21 */
  assign n4206 = {n4205, n4203, n4201};
  /*# t80_mcode.vhd:1392:21 */
  always @*
    case (n4206)
      3'b100: n4208 = n1987;
      3'b010: n4208 = 3'b100;
      3'b001: n4208 = n1987;
      default: n4208 = n1987;
    endcase
  /*# t80_mcode.vhd:1392:21 */
  always @*
    case (n4206)
      3'b100: n4211 = 1'b0;
      3'b010: n4211 = 1'b1;
      3'b001: n4211 = 1'b0;
      default: n4211 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1392:21 */
  always @*
    case (n4206)
      3'b100: n4213 = n1990;
      3'b010: n4213 = 4'b1000;
      3'b001: n4213 = n1990;
      default: n4213 = n1990;
    endcase
  /*# t80_mcode.vhd:1392:21 */
  always @*
    case (n4206)
      3'b100: n4216 = 1'b0;
      3'b010: n4216 = 1'b1;
      3'b001: n4216 = 1'b0;
      default: n4216 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1392:21 */
  always @*
    case (n4206)
      3'b100: n4220 = 3'b111;
      3'b010: n4220 = 3'b010;
      3'b001: n4220 = 3'b010;
      default: n4220 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1392:21 */
  always @*
    case (n4206)
      3'b100: n4223 = 1'b1;
      3'b010: n4223 = 1'b0;
      3'b001: n4223 = 1'b0;
      default: n4223 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1382:17 */
  assign n4226 = n4185 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1382:17 */
  assign n4227 = n4185 ? n1987 : n4208;
  /*# t80_mcode.vhd:1382:17 */
  assign n4228 = n4185 ? n4190 : n4211;
  /*# t80_mcode.vhd:1382:17 */
  assign n4229 = n4185 ? n4192 : n4213;
  /*# t80_mcode.vhd:1382:17 */
  assign n4230 = n4185 ? n4195 : n4216;
  /*# t80_mcode.vhd:1382:17 */
  assign n4232 = n4185 ? 3'b111 : n4220;
  /*# t80_mcode.vhd:1382:17 */
  assign n4234 = n4185 ? 1'b0 : n4223;
  /*# t80_mcode.vhd:1382:17 */
  assign n4237 = n4185 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1366:13 */
  assign n4239 = ir == 8'b00000000;
  /*# t80_mcode.vhd:1366:28 */
  assign n4241 = ir == 8'b00000001;
  /*# t80_mcode.vhd:1366:28 */
  assign n4242 = n4239 | n4241;
  /*# t80_mcode.vhd:1366:39 */
  assign n4244 = ir == 8'b00000010;
  /*# t80_mcode.vhd:1366:39 */
  assign n4245 = n4242 | n4244;
  /*# t80_mcode.vhd:1366:50 */
  assign n4247 = ir == 8'b00000011;
  /*# t80_mcode.vhd:1366:50 */
  assign n4248 = n4245 | n4247;
  /*# t80_mcode.vhd:1366:61 */
  assign n4250 = ir == 8'b00000100;
  /*# t80_mcode.vhd:1366:61 */
  assign n4251 = n4248 | n4250;
  /*# t80_mcode.vhd:1366:72 */
  assign n4253 = ir == 8'b00000101;
  /*# t80_mcode.vhd:1366:72 */
  assign n4254 = n4251 | n4253;
  /*# t80_mcode.vhd:1366:83 */
  assign n4256 = ir == 8'b00000111;
  /*# t80_mcode.vhd:1366:83 */
  assign n4257 = n4254 | n4256;
  /*# t80_mcode.vhd:1367:17 */
  assign n4259 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1367:17 */
  assign n4260 = n4257 | n4259;
  /*# t80_mcode.vhd:1367:28 */
  assign n4262 = ir == 8'b00010001;
  /*# t80_mcode.vhd:1367:28 */
  assign n4263 = n4260 | n4262;
  /*# t80_mcode.vhd:1367:39 */
  assign n4265 = ir == 8'b00010010;
  /*# t80_mcode.vhd:1367:39 */
  assign n4266 = n4263 | n4265;
  /*# t80_mcode.vhd:1367:50 */
  assign n4268 = ir == 8'b00010011;
  /*# t80_mcode.vhd:1367:50 */
  assign n4269 = n4266 | n4268;
  /*# t80_mcode.vhd:1367:61 */
  assign n4271 = ir == 8'b00010100;
  /*# t80_mcode.vhd:1367:61 */
  assign n4272 = n4269 | n4271;
  /*# t80_mcode.vhd:1367:72 */
  assign n4274 = ir == 8'b00010101;
  /*# t80_mcode.vhd:1367:72 */
  assign n4275 = n4272 | n4274;
  /*# t80_mcode.vhd:1367:83 */
  assign n4277 = ir == 8'b00010111;
  /*# t80_mcode.vhd:1367:83 */
  assign n4278 = n4275 | n4277;
  /*# t80_mcode.vhd:1368:17 */
  assign n4280 = ir == 8'b00001000;
  /*# t80_mcode.vhd:1368:17 */
  assign n4281 = n4278 | n4280;
  /*# t80_mcode.vhd:1368:28 */
  assign n4283 = ir == 8'b00001001;
  /*# t80_mcode.vhd:1368:28 */
  assign n4284 = n4281 | n4283;
  /*# t80_mcode.vhd:1368:39 */
  assign n4286 = ir == 8'b00001010;
  /*# t80_mcode.vhd:1368:39 */
  assign n4287 = n4284 | n4286;
  /*# t80_mcode.vhd:1368:50 */
  assign n4289 = ir == 8'b00001011;
  /*# t80_mcode.vhd:1368:50 */
  assign n4290 = n4287 | n4289;
  /*# t80_mcode.vhd:1368:61 */
  assign n4292 = ir == 8'b00001100;
  /*# t80_mcode.vhd:1368:61 */
  assign n4293 = n4290 | n4292;
  /*# t80_mcode.vhd:1368:72 */
  assign n4295 = ir == 8'b00001101;
  /*# t80_mcode.vhd:1368:72 */
  assign n4296 = n4293 | n4295;
  /*# t80_mcode.vhd:1368:83 */
  assign n4298 = ir == 8'b00001111;
  /*# t80_mcode.vhd:1368:83 */
  assign n4299 = n4296 | n4298;
  /*# t80_mcode.vhd:1369:17 */
  assign n4301 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1369:17 */
  assign n4302 = n4299 | n4301;
  /*# t80_mcode.vhd:1369:28 */
  assign n4304 = ir == 8'b00011001;
  /*# t80_mcode.vhd:1369:28 */
  assign n4305 = n4302 | n4304;
  /*# t80_mcode.vhd:1369:39 */
  assign n4307 = ir == 8'b00011010;
  /*# t80_mcode.vhd:1369:39 */
  assign n4308 = n4305 | n4307;
  /*# t80_mcode.vhd:1369:50 */
  assign n4310 = ir == 8'b00011011;
  /*# t80_mcode.vhd:1369:50 */
  assign n4311 = n4308 | n4310;
  /*# t80_mcode.vhd:1369:61 */
  assign n4313 = ir == 8'b00011100;
  /*# t80_mcode.vhd:1369:61 */
  assign n4314 = n4311 | n4313;
  /*# t80_mcode.vhd:1369:72 */
  assign n4316 = ir == 8'b00011101;
  /*# t80_mcode.vhd:1369:72 */
  assign n4317 = n4314 | n4316;
  /*# t80_mcode.vhd:1369:83 */
  assign n4319 = ir == 8'b00011111;
  /*# t80_mcode.vhd:1369:83 */
  assign n4320 = n4317 | n4319;
  /*# t80_mcode.vhd:1370:17 */
  assign n4322 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1370:17 */
  assign n4323 = n4320 | n4322;
  /*# t80_mcode.vhd:1370:28 */
  assign n4325 = ir == 8'b00100001;
  /*# t80_mcode.vhd:1370:28 */
  assign n4326 = n4323 | n4325;
  /*# t80_mcode.vhd:1370:39 */
  assign n4328 = ir == 8'b00100010;
  /*# t80_mcode.vhd:1370:39 */
  assign n4329 = n4326 | n4328;
  /*# t80_mcode.vhd:1370:50 */
  assign n4331 = ir == 8'b00100011;
  /*# t80_mcode.vhd:1370:50 */
  assign n4332 = n4329 | n4331;
  /*# t80_mcode.vhd:1370:61 */
  assign n4334 = ir == 8'b00100100;
  /*# t80_mcode.vhd:1370:61 */
  assign n4335 = n4332 | n4334;
  /*# t80_mcode.vhd:1370:72 */
  assign n4337 = ir == 8'b00100101;
  /*# t80_mcode.vhd:1370:72 */
  assign n4338 = n4335 | n4337;
  /*# t80_mcode.vhd:1370:83 */
  assign n4340 = ir == 8'b00100111;
  /*# t80_mcode.vhd:1370:83 */
  assign n4341 = n4338 | n4340;
  /*# t80_mcode.vhd:1371:17 */
  assign n4343 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1371:17 */
  assign n4344 = n4341 | n4343;
  /*# t80_mcode.vhd:1371:28 */
  assign n4346 = ir == 8'b00101001;
  /*# t80_mcode.vhd:1371:28 */
  assign n4347 = n4344 | n4346;
  /*# t80_mcode.vhd:1371:39 */
  assign n4349 = ir == 8'b00101010;
  /*# t80_mcode.vhd:1371:39 */
  assign n4350 = n4347 | n4349;
  /*# t80_mcode.vhd:1371:50 */
  assign n4352 = ir == 8'b00101011;
  /*# t80_mcode.vhd:1371:50 */
  assign n4353 = n4350 | n4352;
  /*# t80_mcode.vhd:1371:61 */
  assign n4355 = ir == 8'b00101100;
  /*# t80_mcode.vhd:1371:61 */
  assign n4356 = n4353 | n4355;
  /*# t80_mcode.vhd:1371:72 */
  assign n4358 = ir == 8'b00101101;
  /*# t80_mcode.vhd:1371:72 */
  assign n4359 = n4356 | n4358;
  /*# t80_mcode.vhd:1371:83 */
  assign n4361 = ir == 8'b00101111;
  /*# t80_mcode.vhd:1371:83 */
  assign n4362 = n4359 | n4361;
  /*# t80_mcode.vhd:1372:17 */
  assign n4364 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1372:17 */
  assign n4365 = n4362 | n4364;
  /*# t80_mcode.vhd:1372:28 */
  assign n4367 = ir == 8'b00110001;
  /*# t80_mcode.vhd:1372:28 */
  assign n4368 = n4365 | n4367;
  /*# t80_mcode.vhd:1372:39 */
  assign n4370 = ir == 8'b00110010;
  /*# t80_mcode.vhd:1372:39 */
  assign n4371 = n4368 | n4370;
  /*# t80_mcode.vhd:1372:50 */
  assign n4373 = ir == 8'b00110011;
  /*# t80_mcode.vhd:1372:50 */
  assign n4374 = n4371 | n4373;
  /*# t80_mcode.vhd:1372:61 */
  assign n4376 = ir == 8'b00110100;
  /*# t80_mcode.vhd:1372:61 */
  assign n4377 = n4374 | n4376;
  /*# t80_mcode.vhd:1372:72 */
  assign n4379 = ir == 8'b00110101;
  /*# t80_mcode.vhd:1372:72 */
  assign n4380 = n4377 | n4379;
  /*# t80_mcode.vhd:1372:83 */
  assign n4382 = ir == 8'b00110111;
  /*# t80_mcode.vhd:1372:83 */
  assign n4383 = n4380 | n4382;
  /*# t80_mcode.vhd:1373:17 */
  assign n4385 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1373:17 */
  assign n4386 = n4383 | n4385;
  /*# t80_mcode.vhd:1373:28 */
  assign n4388 = ir == 8'b00111001;
  /*# t80_mcode.vhd:1373:28 */
  assign n4389 = n4386 | n4388;
  /*# t80_mcode.vhd:1373:39 */
  assign n4391 = ir == 8'b00111010;
  /*# t80_mcode.vhd:1373:39 */
  assign n4392 = n4389 | n4391;
  /*# t80_mcode.vhd:1373:50 */
  assign n4394 = ir == 8'b00111011;
  /*# t80_mcode.vhd:1373:50 */
  assign n4395 = n4392 | n4394;
  /*# t80_mcode.vhd:1373:61 */
  assign n4397 = ir == 8'b00111100;
  /*# t80_mcode.vhd:1373:61 */
  assign n4398 = n4395 | n4397;
  /*# t80_mcode.vhd:1373:72 */
  assign n4400 = ir == 8'b00111101;
  /*# t80_mcode.vhd:1373:72 */
  assign n4401 = n4398 | n4400;
  /*# t80_mcode.vhd:1373:83 */
  assign n4403 = ir == 8'b00111111;
  /*# t80_mcode.vhd:1373:83 */
  assign n4404 = n4401 | n4403;
  /*# t80_mcode.vhd:1417:22 */
  assign n4405 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1418:17 */
  assign n4407 = n4405 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1418:24 */
  assign n4409 = n4405 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1418:24 */
  assign n4410 = n4407 | n4409;
  /*# t80_mcode.vhd:1420:17 */
  assign n4412 = n4405 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1426:17 */
  assign n4414 = n4405 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1417:17 */
  assign n4415 = {n4414, n4412, n4410};
  /*# t80_mcode.vhd:1417:17 */
  always @*
    case (n4415)
      3'b100: n4417 = n1987;
      3'b010: n4417 = 3'b100;
      3'b001: n4417 = n1987;
      default: n4417 = n1987;
    endcase
  /*# t80_mcode.vhd:1417:17 */
  always @*
    case (n4415)
      3'b100: n4420 = 1'b0;
      3'b010: n4420 = 1'b1;
      3'b001: n4420 = 1'b0;
      default: n4420 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1417:17 */
  always @*
    case (n4415)
      3'b100: n4422 = n1990;
      3'b010: n4422 = 4'b1000;
      3'b001: n4422 = n1990;
      default: n4422 = n1990;
    endcase
  /*# t80_mcode.vhd:1417:17 */
  always @*
    case (n4415)
      3'b100: n4425 = 1'b0;
      3'b010: n4425 = 1'b1;
      3'b001: n4425 = 1'b0;
      default: n4425 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1417:17 */
  always @*
    case (n4415)
      3'b100: n4429 = 3'b111;
      3'b010: n4429 = 3'b010;
      3'b001: n4429 = 3'b010;
      default: n4429 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1417:17 */
  always @*
    case (n4415)
      3'b100: n4432 = 1'b1;
      3'b010: n4432 = 1'b0;
      3'b001: n4432 = 1'b0;
      default: n4432 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1407:13 */
  assign n4434 = ir == 8'b00000110;
  /*# t80_mcode.vhd:1407:28 */
  assign n4436 = ir == 8'b00010110;
  /*# t80_mcode.vhd:1407:28 */
  assign n4437 = n4434 | n4436;
  /*# t80_mcode.vhd:1407:39 */
  assign n4439 = ir == 8'b00001110;
  /*# t80_mcode.vhd:1407:39 */
  assign n4440 = n4437 | n4439;
  /*# t80_mcode.vhd:1407:50 */
  assign n4442 = ir == 8'b00011110;
  /*# t80_mcode.vhd:1407:50 */
  assign n4443 = n4440 | n4442;
  /*# t80_mcode.vhd:1407:61 */
  assign n4445 = ir == 8'b00101110;
  /*# t80_mcode.vhd:1407:61 */
  assign n4446 = n4443 | n4445;
  /*# t80_mcode.vhd:1407:72 */
  assign n4448 = ir == 8'b00111110;
  /*# t80_mcode.vhd:1407:72 */
  assign n4449 = n4446 | n4448;
  /*# t80_mcode.vhd:1407:83 */
  assign n4451 = ir == 8'b00100110;
  /*# t80_mcode.vhd:1407:83 */
  assign n4452 = n4449 | n4451;
  /*# t80_mcode.vhd:1407:94 */
  assign n4454 = ir == 8'b00110110;
  /*# t80_mcode.vhd:1407:94 */
  assign n4455 = n4452 | n4454;
  /*# t80_mcode.vhd:1439:28 */
  assign n4457 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1440:31 */
  assign n4459 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1441:52 */
  assign n4460 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1439:17 */
  assign n4461 = n4484 ? n4460 : n4183;
  /*# t80_mcode.vhd:1440:21 */
  assign n4463 = n4459 ? 4'b1001 : n1990;
  /*# t80_mcode.vhd:1448:26 */
  assign n4464 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1449:21 */
  assign n4466 = n4464 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1449:28 */
  assign n4468 = n4464 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1449:28 */
  assign n4469 = n4466 | n4468;
  /*# t80_mcode.vhd:1451:21 */
  assign n4471 = n4464 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1448:21 */
  assign n4472 = {n4471, n4469};
  /*# t80_mcode.vhd:1448:21 */
  always @*
    case (n4472)
      2'b10: n4474 = 3'b100;
      2'b01: n4474 = n1987;
      default: n4474 = n1987;
    endcase
  /*# t80_mcode.vhd:1448:21 */
  always @*
    case (n4472)
      2'b10: n4476 = 4'b1001;
      2'b01: n4476 = n1990;
      default: n4476 = n1990;
    endcase
  /*# t80_mcode.vhd:1448:21 */
  always @*
    case (n4472)
      2'b10: n4479 = 3'b111;
      2'b01: n4479 = 3'b010;
      default: n4479 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1439:17 */
  assign n4482 = n4457 ? 3'b001 : 3'b010;
  /*# t80_mcode.vhd:1439:17 */
  assign n4483 = n4457 ? n1987 : n4474;
  /*# t80_mcode.vhd:1439:17 */
  assign n4484 = n4459 & n4457;
  /*# t80_mcode.vhd:1439:17 */
  assign n4485 = n4457 ? n4463 : n4476;
  /*# t80_mcode.vhd:1439:17 */
  assign n4487 = n4457 ? 3'b111 : n4479;
  /*# t80_mcode.vhd:1439:17 */
  assign n4490 = n4457 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1430:13 */
  assign n4492 = ir == 8'b01000000;
  /*# t80_mcode.vhd:1430:28 */
  assign n4494 = ir == 8'b01000001;
  /*# t80_mcode.vhd:1430:28 */
  assign n4495 = n4492 | n4494;
  /*# t80_mcode.vhd:1430:39 */
  assign n4497 = ir == 8'b01000010;
  /*# t80_mcode.vhd:1430:39 */
  assign n4498 = n4495 | n4497;
  /*# t80_mcode.vhd:1430:50 */
  assign n4500 = ir == 8'b01000011;
  /*# t80_mcode.vhd:1430:50 */
  assign n4501 = n4498 | n4500;
  /*# t80_mcode.vhd:1430:61 */
  assign n4503 = ir == 8'b01000100;
  /*# t80_mcode.vhd:1430:61 */
  assign n4504 = n4501 | n4503;
  /*# t80_mcode.vhd:1430:72 */
  assign n4506 = ir == 8'b01000101;
  /*# t80_mcode.vhd:1430:72 */
  assign n4507 = n4504 | n4506;
  /*# t80_mcode.vhd:1430:83 */
  assign n4509 = ir == 8'b01000111;
  /*# t80_mcode.vhd:1430:83 */
  assign n4510 = n4507 | n4509;
  /*# t80_mcode.vhd:1431:17 */
  assign n4512 = ir == 8'b01001000;
  /*# t80_mcode.vhd:1431:17 */
  assign n4513 = n4510 | n4512;
  /*# t80_mcode.vhd:1431:28 */
  assign n4515 = ir == 8'b01001001;
  /*# t80_mcode.vhd:1431:28 */
  assign n4516 = n4513 | n4515;
  /*# t80_mcode.vhd:1431:39 */
  assign n4518 = ir == 8'b01001010;
  /*# t80_mcode.vhd:1431:39 */
  assign n4519 = n4516 | n4518;
  /*# t80_mcode.vhd:1431:50 */
  assign n4521 = ir == 8'b01001011;
  /*# t80_mcode.vhd:1431:50 */
  assign n4522 = n4519 | n4521;
  /*# t80_mcode.vhd:1431:61 */
  assign n4524 = ir == 8'b01001100;
  /*# t80_mcode.vhd:1431:61 */
  assign n4525 = n4522 | n4524;
  /*# t80_mcode.vhd:1431:72 */
  assign n4527 = ir == 8'b01001101;
  /*# t80_mcode.vhd:1431:72 */
  assign n4528 = n4525 | n4527;
  /*# t80_mcode.vhd:1431:83 */
  assign n4530 = ir == 8'b01001111;
  /*# t80_mcode.vhd:1431:83 */
  assign n4531 = n4528 | n4530;
  /*# t80_mcode.vhd:1432:17 */
  assign n4533 = ir == 8'b01010000;
  /*# t80_mcode.vhd:1432:17 */
  assign n4534 = n4531 | n4533;
  /*# t80_mcode.vhd:1432:28 */
  assign n4536 = ir == 8'b01010001;
  /*# t80_mcode.vhd:1432:28 */
  assign n4537 = n4534 | n4536;
  /*# t80_mcode.vhd:1432:39 */
  assign n4539 = ir == 8'b01010010;
  /*# t80_mcode.vhd:1432:39 */
  assign n4540 = n4537 | n4539;
  /*# t80_mcode.vhd:1432:50 */
  assign n4542 = ir == 8'b01010011;
  /*# t80_mcode.vhd:1432:50 */
  assign n4543 = n4540 | n4542;
  /*# t80_mcode.vhd:1432:61 */
  assign n4545 = ir == 8'b01010100;
  /*# t80_mcode.vhd:1432:61 */
  assign n4546 = n4543 | n4545;
  /*# t80_mcode.vhd:1432:72 */
  assign n4548 = ir == 8'b01010101;
  /*# t80_mcode.vhd:1432:72 */
  assign n4549 = n4546 | n4548;
  /*# t80_mcode.vhd:1432:83 */
  assign n4551 = ir == 8'b01010111;
  /*# t80_mcode.vhd:1432:83 */
  assign n4552 = n4549 | n4551;
  /*# t80_mcode.vhd:1433:17 */
  assign n4554 = ir == 8'b01011000;
  /*# t80_mcode.vhd:1433:17 */
  assign n4555 = n4552 | n4554;
  /*# t80_mcode.vhd:1433:28 */
  assign n4557 = ir == 8'b01011001;
  /*# t80_mcode.vhd:1433:28 */
  assign n4558 = n4555 | n4557;
  /*# t80_mcode.vhd:1433:39 */
  assign n4560 = ir == 8'b01011010;
  /*# t80_mcode.vhd:1433:39 */
  assign n4561 = n4558 | n4560;
  /*# t80_mcode.vhd:1433:50 */
  assign n4563 = ir == 8'b01011011;
  /*# t80_mcode.vhd:1433:50 */
  assign n4564 = n4561 | n4563;
  /*# t80_mcode.vhd:1433:61 */
  assign n4566 = ir == 8'b01011100;
  /*# t80_mcode.vhd:1433:61 */
  assign n4567 = n4564 | n4566;
  /*# t80_mcode.vhd:1433:72 */
  assign n4569 = ir == 8'b01011101;
  /*# t80_mcode.vhd:1433:72 */
  assign n4570 = n4567 | n4569;
  /*# t80_mcode.vhd:1433:83 */
  assign n4572 = ir == 8'b01011111;
  /*# t80_mcode.vhd:1433:83 */
  assign n4573 = n4570 | n4572;
  /*# t80_mcode.vhd:1434:17 */
  assign n4575 = ir == 8'b01100000;
  /*# t80_mcode.vhd:1434:17 */
  assign n4576 = n4573 | n4575;
  /*# t80_mcode.vhd:1434:28 */
  assign n4578 = ir == 8'b01100001;
  /*# t80_mcode.vhd:1434:28 */
  assign n4579 = n4576 | n4578;
  /*# t80_mcode.vhd:1434:39 */
  assign n4581 = ir == 8'b01100010;
  /*# t80_mcode.vhd:1434:39 */
  assign n4582 = n4579 | n4581;
  /*# t80_mcode.vhd:1434:50 */
  assign n4584 = ir == 8'b01100011;
  /*# t80_mcode.vhd:1434:50 */
  assign n4585 = n4582 | n4584;
  /*# t80_mcode.vhd:1434:61 */
  assign n4587 = ir == 8'b01100100;
  /*# t80_mcode.vhd:1434:61 */
  assign n4588 = n4585 | n4587;
  /*# t80_mcode.vhd:1434:72 */
  assign n4590 = ir == 8'b01100101;
  /*# t80_mcode.vhd:1434:72 */
  assign n4591 = n4588 | n4590;
  /*# t80_mcode.vhd:1434:83 */
  assign n4593 = ir == 8'b01100111;
  /*# t80_mcode.vhd:1434:83 */
  assign n4594 = n4591 | n4593;
  /*# t80_mcode.vhd:1435:17 */
  assign n4596 = ir == 8'b01101000;
  /*# t80_mcode.vhd:1435:17 */
  assign n4597 = n4594 | n4596;
  /*# t80_mcode.vhd:1435:28 */
  assign n4599 = ir == 8'b01101001;
  /*# t80_mcode.vhd:1435:28 */
  assign n4600 = n4597 | n4599;
  /*# t80_mcode.vhd:1435:39 */
  assign n4602 = ir == 8'b01101010;
  /*# t80_mcode.vhd:1435:39 */
  assign n4603 = n4600 | n4602;
  /*# t80_mcode.vhd:1435:50 */
  assign n4605 = ir == 8'b01101011;
  /*# t80_mcode.vhd:1435:50 */
  assign n4606 = n4603 | n4605;
  /*# t80_mcode.vhd:1435:61 */
  assign n4608 = ir == 8'b01101100;
  /*# t80_mcode.vhd:1435:61 */
  assign n4609 = n4606 | n4608;
  /*# t80_mcode.vhd:1435:72 */
  assign n4611 = ir == 8'b01101101;
  /*# t80_mcode.vhd:1435:72 */
  assign n4612 = n4609 | n4611;
  /*# t80_mcode.vhd:1435:83 */
  assign n4614 = ir == 8'b01101111;
  /*# t80_mcode.vhd:1435:83 */
  assign n4615 = n4612 | n4614;
  /*# t80_mcode.vhd:1436:17 */
  assign n4617 = ir == 8'b01110000;
  /*# t80_mcode.vhd:1436:17 */
  assign n4618 = n4615 | n4617;
  /*# t80_mcode.vhd:1436:28 */
  assign n4620 = ir == 8'b01110001;
  /*# t80_mcode.vhd:1436:28 */
  assign n4621 = n4618 | n4620;
  /*# t80_mcode.vhd:1436:39 */
  assign n4623 = ir == 8'b01110010;
  /*# t80_mcode.vhd:1436:39 */
  assign n4624 = n4621 | n4623;
  /*# t80_mcode.vhd:1436:50 */
  assign n4626 = ir == 8'b01110011;
  /*# t80_mcode.vhd:1436:50 */
  assign n4627 = n4624 | n4626;
  /*# t80_mcode.vhd:1436:61 */
  assign n4629 = ir == 8'b01110100;
  /*# t80_mcode.vhd:1436:61 */
  assign n4630 = n4627 | n4629;
  /*# t80_mcode.vhd:1436:72 */
  assign n4632 = ir == 8'b01110101;
  /*# t80_mcode.vhd:1436:72 */
  assign n4633 = n4630 | n4632;
  /*# t80_mcode.vhd:1436:83 */
  assign n4635 = ir == 8'b01110111;
  /*# t80_mcode.vhd:1436:83 */
  assign n4636 = n4633 | n4635;
  /*# t80_mcode.vhd:1437:17 */
  assign n4638 = ir == 8'b01111000;
  /*# t80_mcode.vhd:1437:17 */
  assign n4639 = n4636 | n4638;
  /*# t80_mcode.vhd:1437:28 */
  assign n4641 = ir == 8'b01111001;
  /*# t80_mcode.vhd:1437:28 */
  assign n4642 = n4639 | n4641;
  /*# t80_mcode.vhd:1437:39 */
  assign n4644 = ir == 8'b01111010;
  /*# t80_mcode.vhd:1437:39 */
  assign n4645 = n4642 | n4644;
  /*# t80_mcode.vhd:1437:50 */
  assign n4647 = ir == 8'b01111011;
  /*# t80_mcode.vhd:1437:50 */
  assign n4648 = n4645 | n4647;
  /*# t80_mcode.vhd:1437:61 */
  assign n4650 = ir == 8'b01111100;
  /*# t80_mcode.vhd:1437:61 */
  assign n4651 = n4648 | n4650;
  /*# t80_mcode.vhd:1437:72 */
  assign n4653 = ir == 8'b01111101;
  /*# t80_mcode.vhd:1437:72 */
  assign n4654 = n4651 | n4653;
  /*# t80_mcode.vhd:1437:83 */
  assign n4656 = ir == 8'b01111111;
  /*# t80_mcode.vhd:1437:83 */
  assign n4657 = n4654 | n4656;
  /*# t80_mcode.vhd:1460:22 */
  assign n4658 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1461:17 */
  assign n4660 = n4658 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1461:24 */
  assign n4662 = n4658 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1461:24 */
  assign n4663 = n4660 | n4662;
  /*# t80_mcode.vhd:1463:17 */
  assign n4665 = n4658 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1460:17 */
  assign n4666 = {n4665, n4663};
  /*# t80_mcode.vhd:1460:17 */
  always @*
    case (n4666)
      2'b10: n4668 = 3'b100;
      2'b01: n4668 = n1987;
      default: n4668 = n1987;
    endcase
  /*# t80_mcode.vhd:1460:17 */
  always @*
    case (n4666)
      2'b10: n4670 = 4'b1001;
      2'b01: n4670 = n1990;
      default: n4670 = n1990;
    endcase
  /*# t80_mcode.vhd:1460:17 */
  always @*
    case (n4666)
      2'b10: n4673 = 3'b111;
      2'b01: n4673 = 3'b010;
      default: n4673 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1457:13 */
  assign n4675 = ir == 8'b01000110;
  /*# t80_mcode.vhd:1457:28 */
  assign n4677 = ir == 8'b01001110;
  /*# t80_mcode.vhd:1457:28 */
  assign n4678 = n4675 | n4677;
  /*# t80_mcode.vhd:1457:39 */
  assign n4680 = ir == 8'b01010110;
  /*# t80_mcode.vhd:1457:39 */
  assign n4681 = n4678 | n4680;
  /*# t80_mcode.vhd:1457:50 */
  assign n4683 = ir == 8'b01011110;
  /*# t80_mcode.vhd:1457:50 */
  assign n4684 = n4681 | n4683;
  /*# t80_mcode.vhd:1457:61 */
  assign n4686 = ir == 8'b01100110;
  /*# t80_mcode.vhd:1457:61 */
  assign n4687 = n4684 | n4686;
  /*# t80_mcode.vhd:1457:72 */
  assign n4689 = ir == 8'b01101110;
  /*# t80_mcode.vhd:1457:72 */
  assign n4690 = n4687 | n4689;
  /*# t80_mcode.vhd:1457:83 */
  assign n4692 = ir == 8'b01110110;
  /*# t80_mcode.vhd:1457:83 */
  assign n4693 = n4690 | n4692;
  /*# t80_mcode.vhd:1457:94 */
  assign n4695 = ir == 8'b01111110;
  /*# t80_mcode.vhd:1457:94 */
  assign n4696 = n4693 | n4695;
  /*# t80_mcode.vhd:1477:28 */
  assign n4698 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1478:31 */
  assign n4700 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1478:21 */
  assign n4703 = n4700 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1478:21 */
  assign n4705 = n4700 ? 4'b1010 : n1990;
  /*# t80_mcode.vhd:1478:21 */
  assign n4708 = n4700 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1487:26 */
  assign n4709 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1488:21 */
  assign n4711 = n4709 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1488:28 */
  assign n4713 = n4709 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1488:28 */
  assign n4714 = n4711 | n4713;
  /*# t80_mcode.vhd:1490:21 */
  assign n4716 = n4709 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1496:21 */
  assign n4718 = n4709 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1487:21 */
  assign n4719 = {n4718, n4716, n4714};
  /*# t80_mcode.vhd:1487:21 */
  always @*
    case (n4719)
      3'b100: n4721 = n1987;
      3'b010: n4721 = 3'b100;
      3'b001: n4721 = n1987;
      default: n4721 = n1987;
    endcase
  /*# t80_mcode.vhd:1487:21 */
  always @*
    case (n4719)
      3'b100: n4724 = 1'b0;
      3'b010: n4724 = 1'b1;
      3'b001: n4724 = 1'b0;
      default: n4724 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1487:21 */
  always @*
    case (n4719)
      3'b100: n4726 = n1990;
      3'b010: n4726 = 4'b1010;
      3'b001: n4726 = n1990;
      default: n4726 = n1990;
    endcase
  /*# t80_mcode.vhd:1487:21 */
  always @*
    case (n4719)
      3'b100: n4729 = 1'b0;
      3'b010: n4729 = 1'b1;
      3'b001: n4729 = 1'b0;
      default: n4729 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1487:21 */
  always @*
    case (n4719)
      3'b100: n4733 = 3'b111;
      3'b010: n4733 = 3'b010;
      3'b001: n4733 = 3'b010;
      default: n4733 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1487:21 */
  always @*
    case (n4719)
      3'b100: n4736 = 1'b1;
      3'b010: n4736 = 1'b0;
      3'b001: n4736 = 1'b0;
      default: n4736 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1477:17 */
  assign n4739 = n4698 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1477:17 */
  assign n4740 = n4698 ? n1987 : n4721;
  /*# t80_mcode.vhd:1477:17 */
  assign n4741 = n4698 ? n4703 : n4724;
  /*# t80_mcode.vhd:1477:17 */
  assign n4742 = n4698 ? n4705 : n4726;
  /*# t80_mcode.vhd:1477:17 */
  assign n4743 = n4698 ? n4708 : n4729;
  /*# t80_mcode.vhd:1477:17 */
  assign n4745 = n4698 ? 3'b111 : n4733;
  /*# t80_mcode.vhd:1477:17 */
  assign n4747 = n4698 ? 1'b0 : n4736;
  /*# t80_mcode.vhd:1477:17 */
  assign n4750 = n4698 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1468:13 */
  assign n4752 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1468:28 */
  assign n4754 = ir == 8'b11000001;
  /*# t80_mcode.vhd:1468:28 */
  assign n4755 = n4752 | n4754;
  /*# t80_mcode.vhd:1468:39 */
  assign n4757 = ir == 8'b11000010;
  /*# t80_mcode.vhd:1468:39 */
  assign n4758 = n4755 | n4757;
  /*# t80_mcode.vhd:1468:50 */
  assign n4760 = ir == 8'b11000011;
  /*# t80_mcode.vhd:1468:50 */
  assign n4761 = n4758 | n4760;
  /*# t80_mcode.vhd:1468:61 */
  assign n4763 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1468:61 */
  assign n4764 = n4761 | n4763;
  /*# t80_mcode.vhd:1468:72 */
  assign n4766 = ir == 8'b11000101;
  /*# t80_mcode.vhd:1468:72 */
  assign n4767 = n4764 | n4766;
  /*# t80_mcode.vhd:1468:83 */
  assign n4769 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1468:83 */
  assign n4770 = n4767 | n4769;
  /*# t80_mcode.vhd:1469:17 */
  assign n4772 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1469:17 */
  assign n4773 = n4770 | n4772;
  /*# t80_mcode.vhd:1469:28 */
  assign n4775 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1469:28 */
  assign n4776 = n4773 | n4775;
  /*# t80_mcode.vhd:1469:39 */
  assign n4778 = ir == 8'b11001010;
  /*# t80_mcode.vhd:1469:39 */
  assign n4779 = n4776 | n4778;
  /*# t80_mcode.vhd:1469:50 */
  assign n4781 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1469:50 */
  assign n4782 = n4779 | n4781;
  /*# t80_mcode.vhd:1469:61 */
  assign n4784 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1469:61 */
  assign n4785 = n4782 | n4784;
  /*# t80_mcode.vhd:1469:72 */
  assign n4787 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1469:72 */
  assign n4788 = n4785 | n4787;
  /*# t80_mcode.vhd:1469:83 */
  assign n4790 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1469:83 */
  assign n4791 = n4788 | n4790;
  /*# t80_mcode.vhd:1470:17 */
  assign n4793 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1470:17 */
  assign n4794 = n4791 | n4793;
  /*# t80_mcode.vhd:1470:28 */
  assign n4796 = ir == 8'b11010001;
  /*# t80_mcode.vhd:1470:28 */
  assign n4797 = n4794 | n4796;
  /*# t80_mcode.vhd:1470:39 */
  assign n4799 = ir == 8'b11010010;
  /*# t80_mcode.vhd:1470:39 */
  assign n4800 = n4797 | n4799;
  /*# t80_mcode.vhd:1470:50 */
  assign n4802 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1470:50 */
  assign n4803 = n4800 | n4802;
  /*# t80_mcode.vhd:1470:61 */
  assign n4805 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1470:61 */
  assign n4806 = n4803 | n4805;
  /*# t80_mcode.vhd:1470:72 */
  assign n4808 = ir == 8'b11010101;
  /*# t80_mcode.vhd:1470:72 */
  assign n4809 = n4806 | n4808;
  /*# t80_mcode.vhd:1470:83 */
  assign n4811 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1470:83 */
  assign n4812 = n4809 | n4811;
  /*# t80_mcode.vhd:1471:17 */
  assign n4814 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1471:17 */
  assign n4815 = n4812 | n4814;
  /*# t80_mcode.vhd:1471:28 */
  assign n4817 = ir == 8'b11011001;
  /*# t80_mcode.vhd:1471:28 */
  assign n4818 = n4815 | n4817;
  /*# t80_mcode.vhd:1471:39 */
  assign n4820 = ir == 8'b11011010;
  /*# t80_mcode.vhd:1471:39 */
  assign n4821 = n4818 | n4820;
  /*# t80_mcode.vhd:1471:50 */
  assign n4823 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1471:50 */
  assign n4824 = n4821 | n4823;
  /*# t80_mcode.vhd:1471:61 */
  assign n4826 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1471:61 */
  assign n4827 = n4824 | n4826;
  /*# t80_mcode.vhd:1471:72 */
  assign n4829 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1471:72 */
  assign n4830 = n4827 | n4829;
  /*# t80_mcode.vhd:1471:83 */
  assign n4832 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1471:83 */
  assign n4833 = n4830 | n4832;
  /*# t80_mcode.vhd:1472:17 */
  assign n4835 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1472:17 */
  assign n4836 = n4833 | n4835;
  /*# t80_mcode.vhd:1472:28 */
  assign n4838 = ir == 8'b11100001;
  /*# t80_mcode.vhd:1472:28 */
  assign n4839 = n4836 | n4838;
  /*# t80_mcode.vhd:1472:39 */
  assign n4841 = ir == 8'b11100010;
  /*# t80_mcode.vhd:1472:39 */
  assign n4842 = n4839 | n4841;
  /*# t80_mcode.vhd:1472:50 */
  assign n4844 = ir == 8'b11100011;
  /*# t80_mcode.vhd:1472:50 */
  assign n4845 = n4842 | n4844;
  /*# t80_mcode.vhd:1472:61 */
  assign n4847 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1472:61 */
  assign n4848 = n4845 | n4847;
  /*# t80_mcode.vhd:1472:72 */
  assign n4850 = ir == 8'b11100101;
  /*# t80_mcode.vhd:1472:72 */
  assign n4851 = n4848 | n4850;
  /*# t80_mcode.vhd:1472:83 */
  assign n4853 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1472:83 */
  assign n4854 = n4851 | n4853;
  /*# t80_mcode.vhd:1473:17 */
  assign n4856 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1473:17 */
  assign n4857 = n4854 | n4856;
  /*# t80_mcode.vhd:1473:28 */
  assign n4859 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1473:28 */
  assign n4860 = n4857 | n4859;
  /*# t80_mcode.vhd:1473:39 */
  assign n4862 = ir == 8'b11101010;
  /*# t80_mcode.vhd:1473:39 */
  assign n4863 = n4860 | n4862;
  /*# t80_mcode.vhd:1473:50 */
  assign n4865 = ir == 8'b11101011;
  /*# t80_mcode.vhd:1473:50 */
  assign n4866 = n4863 | n4865;
  /*# t80_mcode.vhd:1473:61 */
  assign n4868 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1473:61 */
  assign n4869 = n4866 | n4868;
  /*# t80_mcode.vhd:1473:72 */
  assign n4871 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1473:72 */
  assign n4872 = n4869 | n4871;
  /*# t80_mcode.vhd:1473:83 */
  assign n4874 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1473:83 */
  assign n4875 = n4872 | n4874;
  /*# t80_mcode.vhd:1474:17 */
  assign n4877 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1474:17 */
  assign n4878 = n4875 | n4877;
  /*# t80_mcode.vhd:1474:28 */
  assign n4880 = ir == 8'b11110001;
  /*# t80_mcode.vhd:1474:28 */
  assign n4881 = n4878 | n4880;
  /*# t80_mcode.vhd:1474:39 */
  assign n4883 = ir == 8'b11110010;
  /*# t80_mcode.vhd:1474:39 */
  assign n4884 = n4881 | n4883;
  /*# t80_mcode.vhd:1474:50 */
  assign n4886 = ir == 8'b11110011;
  /*# t80_mcode.vhd:1474:50 */
  assign n4887 = n4884 | n4886;
  /*# t80_mcode.vhd:1474:61 */
  assign n4889 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1474:61 */
  assign n4890 = n4887 | n4889;
  /*# t80_mcode.vhd:1474:72 */
  assign n4892 = ir == 8'b11110101;
  /*# t80_mcode.vhd:1474:72 */
  assign n4893 = n4890 | n4892;
  /*# t80_mcode.vhd:1474:83 */
  assign n4895 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1474:83 */
  assign n4896 = n4893 | n4895;
  /*# t80_mcode.vhd:1475:17 */
  assign n4898 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1475:17 */
  assign n4899 = n4896 | n4898;
  /*# t80_mcode.vhd:1475:28 */
  assign n4901 = ir == 8'b11111001;
  /*# t80_mcode.vhd:1475:28 */
  assign n4902 = n4899 | n4901;
  /*# t80_mcode.vhd:1475:39 */
  assign n4904 = ir == 8'b11111010;
  /*# t80_mcode.vhd:1475:39 */
  assign n4905 = n4902 | n4904;
  /*# t80_mcode.vhd:1475:50 */
  assign n4907 = ir == 8'b11111011;
  /*# t80_mcode.vhd:1475:50 */
  assign n4908 = n4905 | n4907;
  /*# t80_mcode.vhd:1475:61 */
  assign n4910 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1475:61 */
  assign n4911 = n4908 | n4910;
  /*# t80_mcode.vhd:1475:72 */
  assign n4913 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1475:72 */
  assign n4914 = n4911 | n4913;
  /*# t80_mcode.vhd:1475:83 */
  assign n4916 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1475:83 */
  assign n4917 = n4914 | n4916;
  /*# t80_mcode.vhd:1504:22 */
  assign n4918 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1505:17 */
  assign n4920 = n4918 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1505:24 */
  assign n4922 = n4918 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1505:24 */
  assign n4923 = n4920 | n4922;
  /*# t80_mcode.vhd:1507:17 */
  assign n4925 = n4918 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1513:17 */
  assign n4927 = n4918 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1504:17 */
  assign n4928 = {n4927, n4925, n4923};
  /*# t80_mcode.vhd:1504:17 */
  always @*
    case (n4928)
      3'b100: n4930 = n1987;
      3'b010: n4930 = 3'b100;
      3'b001: n4930 = n1987;
      default: n4930 = n1987;
    endcase
  /*# t80_mcode.vhd:1504:17 */
  always @*
    case (n4928)
      3'b100: n4933 = 1'b0;
      3'b010: n4933 = 1'b1;
      3'b001: n4933 = 1'b0;
      default: n4933 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1504:17 */
  always @*
    case (n4928)
      3'b100: n4935 = n1990;
      3'b010: n4935 = 4'b1010;
      3'b001: n4935 = n1990;
      default: n4935 = n1990;
    endcase
  /*# t80_mcode.vhd:1504:17 */
  always @*
    case (n4928)
      3'b100: n4938 = 1'b0;
      3'b010: n4938 = 1'b1;
      3'b001: n4938 = 1'b0;
      default: n4938 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1504:17 */
  always @*
    case (n4928)
      3'b100: n4942 = 3'b111;
      3'b010: n4942 = 3'b010;
      3'b001: n4942 = 3'b010;
      default: n4942 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1504:17 */
  always @*
    case (n4928)
      3'b100: n4945 = 1'b1;
      3'b010: n4945 = 1'b0;
      3'b001: n4945 = 1'b0;
      default: n4945 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1501:13 */
  assign n4947 = ir == 8'b11000110;
  /*# t80_mcode.vhd:1501:28 */
  assign n4949 = ir == 8'b11001110;
  /*# t80_mcode.vhd:1501:28 */
  assign n4950 = n4947 | n4949;
  /*# t80_mcode.vhd:1501:39 */
  assign n4952 = ir == 8'b11010110;
  /*# t80_mcode.vhd:1501:39 */
  assign n4953 = n4950 | n4952;
  /*# t80_mcode.vhd:1501:50 */
  assign n4955 = ir == 8'b11011110;
  /*# t80_mcode.vhd:1501:50 */
  assign n4956 = n4953 | n4955;
  /*# t80_mcode.vhd:1501:61 */
  assign n4958 = ir == 8'b11100110;
  /*# t80_mcode.vhd:1501:61 */
  assign n4959 = n4956 | n4958;
  /*# t80_mcode.vhd:1501:72 */
  assign n4961 = ir == 8'b11101110;
  /*# t80_mcode.vhd:1501:72 */
  assign n4962 = n4959 | n4961;
  /*# t80_mcode.vhd:1501:83 */
  assign n4964 = ir == 8'b11110110;
  /*# t80_mcode.vhd:1501:83 */
  assign n4965 = n4962 | n4964;
  /*# t80_mcode.vhd:1501:94 */
  assign n4967 = ir == 8'b11111110;
  /*# t80_mcode.vhd:1501:94 */
  assign n4968 = n4965 | n4967;
  /*# t80_mcode.vhd:1526:28 */
  assign n4970 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1527:31 */
  assign n4972 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1527:21 */
  assign n4975 = n4972 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1527:21 */
  assign n4977 = n4972 ? 4'b1011 : n1990;
  /*# t80_mcode.vhd:1527:21 */
  assign n4980 = n4972 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1536:26 */
  assign n4981 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1537:21 */
  assign n4983 = n4981 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1537:28 */
  assign n4985 = n4981 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1537:28 */
  assign n4986 = n4983 | n4985;
  /*# t80_mcode.vhd:1539:21 */
  assign n4988 = n4981 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1545:21 */
  assign n4990 = n4981 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1536:21 */
  assign n4991 = {n4990, n4988, n4986};
  /*# t80_mcode.vhd:1536:21 */
  always @*
    case (n4991)
      3'b100: n4993 = n1987;
      3'b010: n4993 = 3'b100;
      3'b001: n4993 = n1987;
      default: n4993 = n1987;
    endcase
  /*# t80_mcode.vhd:1536:21 */
  always @*
    case (n4991)
      3'b100: n4996 = 1'b0;
      3'b010: n4996 = 1'b1;
      3'b001: n4996 = 1'b0;
      default: n4996 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1536:21 */
  always @*
    case (n4991)
      3'b100: n4998 = n1990;
      3'b010: n4998 = 4'b1011;
      3'b001: n4998 = n1990;
      default: n4998 = n1990;
    endcase
  /*# t80_mcode.vhd:1536:21 */
  always @*
    case (n4991)
      3'b100: n5001 = 1'b0;
      3'b010: n5001 = 1'b1;
      3'b001: n5001 = 1'b0;
      default: n5001 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1536:21 */
  always @*
    case (n4991)
      3'b100: n5005 = 3'b111;
      3'b010: n5005 = 3'b010;
      3'b001: n5005 = 3'b010;
      default: n5005 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1536:21 */
  always @*
    case (n4991)
      3'b100: n5008 = 1'b1;
      3'b010: n5008 = 1'b0;
      3'b001: n5008 = 1'b0;
      default: n5008 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1526:17 */
  assign n5011 = n4970 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1526:17 */
  assign n5012 = n4970 ? n1987 : n4993;
  /*# t80_mcode.vhd:1526:17 */
  assign n5013 = n4970 ? n4975 : n4996;
  /*# t80_mcode.vhd:1526:17 */
  assign n5014 = n4970 ? n4977 : n4998;
  /*# t80_mcode.vhd:1526:17 */
  assign n5015 = n4970 ? n4980 : n5001;
  /*# t80_mcode.vhd:1526:17 */
  assign n5017 = n4970 ? 3'b111 : n5005;
  /*# t80_mcode.vhd:1526:17 */
  assign n5019 = n4970 ? 1'b0 : n5008;
  /*# t80_mcode.vhd:1526:17 */
  assign n5022 = n4970 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1517:13 */
  assign n5024 = ir == 8'b10000000;
  /*# t80_mcode.vhd:1517:28 */
  assign n5026 = ir == 8'b10000001;
  /*# t80_mcode.vhd:1517:28 */
  assign n5027 = n5024 | n5026;
  /*# t80_mcode.vhd:1517:39 */
  assign n5029 = ir == 8'b10000010;
  /*# t80_mcode.vhd:1517:39 */
  assign n5030 = n5027 | n5029;
  /*# t80_mcode.vhd:1517:50 */
  assign n5032 = ir == 8'b10000011;
  /*# t80_mcode.vhd:1517:50 */
  assign n5033 = n5030 | n5032;
  /*# t80_mcode.vhd:1517:61 */
  assign n5035 = ir == 8'b10000100;
  /*# t80_mcode.vhd:1517:61 */
  assign n5036 = n5033 | n5035;
  /*# t80_mcode.vhd:1517:72 */
  assign n5038 = ir == 8'b10000101;
  /*# t80_mcode.vhd:1517:72 */
  assign n5039 = n5036 | n5038;
  /*# t80_mcode.vhd:1517:83 */
  assign n5041 = ir == 8'b10000111;
  /*# t80_mcode.vhd:1517:83 */
  assign n5042 = n5039 | n5041;
  /*# t80_mcode.vhd:1518:17 */
  assign n5044 = ir == 8'b10001000;
  /*# t80_mcode.vhd:1518:17 */
  assign n5045 = n5042 | n5044;
  /*# t80_mcode.vhd:1518:28 */
  assign n5047 = ir == 8'b10001001;
  /*# t80_mcode.vhd:1518:28 */
  assign n5048 = n5045 | n5047;
  /*# t80_mcode.vhd:1518:39 */
  assign n5050 = ir == 8'b10001010;
  /*# t80_mcode.vhd:1518:39 */
  assign n5051 = n5048 | n5050;
  /*# t80_mcode.vhd:1518:50 */
  assign n5053 = ir == 8'b10001011;
  /*# t80_mcode.vhd:1518:50 */
  assign n5054 = n5051 | n5053;
  /*# t80_mcode.vhd:1518:61 */
  assign n5056 = ir == 8'b10001100;
  /*# t80_mcode.vhd:1518:61 */
  assign n5057 = n5054 | n5056;
  /*# t80_mcode.vhd:1518:72 */
  assign n5059 = ir == 8'b10001101;
  /*# t80_mcode.vhd:1518:72 */
  assign n5060 = n5057 | n5059;
  /*# t80_mcode.vhd:1518:83 */
  assign n5062 = ir == 8'b10001111;
  /*# t80_mcode.vhd:1518:83 */
  assign n5063 = n5060 | n5062;
  /*# t80_mcode.vhd:1519:17 */
  assign n5065 = ir == 8'b10010000;
  /*# t80_mcode.vhd:1519:17 */
  assign n5066 = n5063 | n5065;
  /*# t80_mcode.vhd:1519:28 */
  assign n5068 = ir == 8'b10010001;
  /*# t80_mcode.vhd:1519:28 */
  assign n5069 = n5066 | n5068;
  /*# t80_mcode.vhd:1519:39 */
  assign n5071 = ir == 8'b10010010;
  /*# t80_mcode.vhd:1519:39 */
  assign n5072 = n5069 | n5071;
  /*# t80_mcode.vhd:1519:50 */
  assign n5074 = ir == 8'b10010011;
  /*# t80_mcode.vhd:1519:50 */
  assign n5075 = n5072 | n5074;
  /*# t80_mcode.vhd:1519:61 */
  assign n5077 = ir == 8'b10010100;
  /*# t80_mcode.vhd:1519:61 */
  assign n5078 = n5075 | n5077;
  /*# t80_mcode.vhd:1519:72 */
  assign n5080 = ir == 8'b10010101;
  /*# t80_mcode.vhd:1519:72 */
  assign n5081 = n5078 | n5080;
  /*# t80_mcode.vhd:1519:83 */
  assign n5083 = ir == 8'b10010111;
  /*# t80_mcode.vhd:1519:83 */
  assign n5084 = n5081 | n5083;
  /*# t80_mcode.vhd:1520:17 */
  assign n5086 = ir == 8'b10011000;
  /*# t80_mcode.vhd:1520:17 */
  assign n5087 = n5084 | n5086;
  /*# t80_mcode.vhd:1520:28 */
  assign n5089 = ir == 8'b10011001;
  /*# t80_mcode.vhd:1520:28 */
  assign n5090 = n5087 | n5089;
  /*# t80_mcode.vhd:1520:39 */
  assign n5092 = ir == 8'b10011010;
  /*# t80_mcode.vhd:1520:39 */
  assign n5093 = n5090 | n5092;
  /*# t80_mcode.vhd:1520:50 */
  assign n5095 = ir == 8'b10011011;
  /*# t80_mcode.vhd:1520:50 */
  assign n5096 = n5093 | n5095;
  /*# t80_mcode.vhd:1520:61 */
  assign n5098 = ir == 8'b10011100;
  /*# t80_mcode.vhd:1520:61 */
  assign n5099 = n5096 | n5098;
  /*# t80_mcode.vhd:1520:72 */
  assign n5101 = ir == 8'b10011101;
  /*# t80_mcode.vhd:1520:72 */
  assign n5102 = n5099 | n5101;
  /*# t80_mcode.vhd:1520:83 */
  assign n5104 = ir == 8'b10011111;
  /*# t80_mcode.vhd:1520:83 */
  assign n5105 = n5102 | n5104;
  /*# t80_mcode.vhd:1521:17 */
  assign n5107 = ir == 8'b10100000;
  /*# t80_mcode.vhd:1521:17 */
  assign n5108 = n5105 | n5107;
  /*# t80_mcode.vhd:1521:28 */
  assign n5110 = ir == 8'b10100001;
  /*# t80_mcode.vhd:1521:28 */
  assign n5111 = n5108 | n5110;
  /*# t80_mcode.vhd:1521:39 */
  assign n5113 = ir == 8'b10100010;
  /*# t80_mcode.vhd:1521:39 */
  assign n5114 = n5111 | n5113;
  /*# t80_mcode.vhd:1521:50 */
  assign n5116 = ir == 8'b10100011;
  /*# t80_mcode.vhd:1521:50 */
  assign n5117 = n5114 | n5116;
  /*# t80_mcode.vhd:1521:61 */
  assign n5119 = ir == 8'b10100100;
  /*# t80_mcode.vhd:1521:61 */
  assign n5120 = n5117 | n5119;
  /*# t80_mcode.vhd:1521:72 */
  assign n5122 = ir == 8'b10100101;
  /*# t80_mcode.vhd:1521:72 */
  assign n5123 = n5120 | n5122;
  /*# t80_mcode.vhd:1521:83 */
  assign n5125 = ir == 8'b10100111;
  /*# t80_mcode.vhd:1521:83 */
  assign n5126 = n5123 | n5125;
  /*# t80_mcode.vhd:1522:17 */
  assign n5128 = ir == 8'b10101000;
  /*# t80_mcode.vhd:1522:17 */
  assign n5129 = n5126 | n5128;
  /*# t80_mcode.vhd:1522:28 */
  assign n5131 = ir == 8'b10101001;
  /*# t80_mcode.vhd:1522:28 */
  assign n5132 = n5129 | n5131;
  /*# t80_mcode.vhd:1522:39 */
  assign n5134 = ir == 8'b10101010;
  /*# t80_mcode.vhd:1522:39 */
  assign n5135 = n5132 | n5134;
  /*# t80_mcode.vhd:1522:50 */
  assign n5137 = ir == 8'b10101011;
  /*# t80_mcode.vhd:1522:50 */
  assign n5138 = n5135 | n5137;
  /*# t80_mcode.vhd:1522:61 */
  assign n5140 = ir == 8'b10101100;
  /*# t80_mcode.vhd:1522:61 */
  assign n5141 = n5138 | n5140;
  /*# t80_mcode.vhd:1522:72 */
  assign n5143 = ir == 8'b10101101;
  /*# t80_mcode.vhd:1522:72 */
  assign n5144 = n5141 | n5143;
  /*# t80_mcode.vhd:1522:83 */
  assign n5146 = ir == 8'b10101111;
  /*# t80_mcode.vhd:1522:83 */
  assign n5147 = n5144 | n5146;
  /*# t80_mcode.vhd:1523:17 */
  assign n5149 = ir == 8'b10110000;
  /*# t80_mcode.vhd:1523:17 */
  assign n5150 = n5147 | n5149;
  /*# t80_mcode.vhd:1523:28 */
  assign n5152 = ir == 8'b10110001;
  /*# t80_mcode.vhd:1523:28 */
  assign n5153 = n5150 | n5152;
  /*# t80_mcode.vhd:1523:39 */
  assign n5155 = ir == 8'b10110010;
  /*# t80_mcode.vhd:1523:39 */
  assign n5156 = n5153 | n5155;
  /*# t80_mcode.vhd:1523:50 */
  assign n5158 = ir == 8'b10110011;
  /*# t80_mcode.vhd:1523:50 */
  assign n5159 = n5156 | n5158;
  /*# t80_mcode.vhd:1523:61 */
  assign n5161 = ir == 8'b10110100;
  /*# t80_mcode.vhd:1523:61 */
  assign n5162 = n5159 | n5161;
  /*# t80_mcode.vhd:1523:72 */
  assign n5164 = ir == 8'b10110101;
  /*# t80_mcode.vhd:1523:72 */
  assign n5165 = n5162 | n5164;
  /*# t80_mcode.vhd:1523:83 */
  assign n5167 = ir == 8'b10110111;
  /*# t80_mcode.vhd:1523:83 */
  assign n5168 = n5165 | n5167;
  /*# t80_mcode.vhd:1524:17 */
  assign n5170 = ir == 8'b10111000;
  /*# t80_mcode.vhd:1524:17 */
  assign n5171 = n5168 | n5170;
  /*# t80_mcode.vhd:1524:28 */
  assign n5173 = ir == 8'b10111001;
  /*# t80_mcode.vhd:1524:28 */
  assign n5174 = n5171 | n5173;
  /*# t80_mcode.vhd:1524:39 */
  assign n5176 = ir == 8'b10111010;
  /*# t80_mcode.vhd:1524:39 */
  assign n5177 = n5174 | n5176;
  /*# t80_mcode.vhd:1524:50 */
  assign n5179 = ir == 8'b10111011;
  /*# t80_mcode.vhd:1524:50 */
  assign n5180 = n5177 | n5179;
  /*# t80_mcode.vhd:1524:61 */
  assign n5182 = ir == 8'b10111100;
  /*# t80_mcode.vhd:1524:61 */
  assign n5183 = n5180 | n5182;
  /*# t80_mcode.vhd:1524:72 */
  assign n5185 = ir == 8'b10111101;
  /*# t80_mcode.vhd:1524:72 */
  assign n5186 = n5183 | n5185;
  /*# t80_mcode.vhd:1524:83 */
  assign n5188 = ir == 8'b10111111;
  /*# t80_mcode.vhd:1524:83 */
  assign n5189 = n5186 | n5188;
  /*# t80_mcode.vhd:1554:22 */
  assign n5190 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1555:17 */
  assign n5192 = n5190 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1555:24 */
  assign n5194 = n5190 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1555:24 */
  assign n5195 = n5192 | n5194;
  /*# t80_mcode.vhd:1557:17 */
  assign n5197 = n5190 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1563:17 */
  assign n5199 = n5190 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1554:17 */
  assign n5200 = {n5199, n5197, n5195};
  /*# t80_mcode.vhd:1554:17 */
  always @*
    case (n5200)
      3'b100: n5202 = n1987;
      3'b010: n5202 = 3'b100;
      3'b001: n5202 = n1987;
      default: n5202 = n1987;
    endcase
  /*# t80_mcode.vhd:1554:17 */
  always @*
    case (n5200)
      3'b100: n5205 = 1'b0;
      3'b010: n5205 = 1'b1;
      3'b001: n5205 = 1'b0;
      default: n5205 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1554:17 */
  always @*
    case (n5200)
      3'b100: n5207 = n1990;
      3'b010: n5207 = 4'b1011;
      3'b001: n5207 = n1990;
      default: n5207 = n1990;
    endcase
  /*# t80_mcode.vhd:1554:17 */
  always @*
    case (n5200)
      3'b100: n5210 = 1'b0;
      3'b010: n5210 = 1'b1;
      3'b001: n5210 = 1'b0;
      default: n5210 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1554:17 */
  always @*
    case (n5200)
      3'b100: n5214 = 3'b111;
      3'b010: n5214 = 3'b010;
      3'b001: n5214 = 3'b010;
      default: n5214 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1554:17 */
  always @*
    case (n5200)
      3'b100: n5217 = 1'b1;
      3'b010: n5217 = 1'b0;
      3'b001: n5217 = 1'b0;
      default: n5217 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1551:13 */
  assign n5219 = ir == 8'b10000110;
  /*# t80_mcode.vhd:1551:28 */
  assign n5221 = ir == 8'b10001110;
  /*# t80_mcode.vhd:1551:28 */
  assign n5222 = n5219 | n5221;
  /*# t80_mcode.vhd:1551:39 */
  assign n5224 = ir == 8'b10010110;
  /*# t80_mcode.vhd:1551:39 */
  assign n5225 = n5222 | n5224;
  /*# t80_mcode.vhd:1551:50 */
  assign n5227 = ir == 8'b10011110;
  /*# t80_mcode.vhd:1551:50 */
  assign n5228 = n5225 | n5227;
  /*# t80_mcode.vhd:1551:61 */
  assign n5230 = ir == 8'b10100110;
  /*# t80_mcode.vhd:1551:61 */
  assign n5231 = n5228 | n5230;
  /*# t80_mcode.vhd:1551:72 */
  assign n5233 = ir == 8'b10101110;
  /*# t80_mcode.vhd:1551:72 */
  assign n5234 = n5231 | n5233;
  /*# t80_mcode.vhd:1551:83 */
  assign n5236 = ir == 8'b10110110;
  /*# t80_mcode.vhd:1551:83 */
  assign n5237 = n5234 | n5236;
  /*# t80_mcode.vhd:1551:94 */
  assign n5239 = ir == 8'b10111110;
  /*# t80_mcode.vhd:1551:94 */
  assign n5240 = n5237 | n5239;
  /*# t80_mcode.vhd:1365:13 */
  assign n5241 = {n5240, n5189, n4968, n4917, n4696, n4657, n4455, n4404};
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5241)
      8'b10000000: n5247 = 3'b011;
      8'b01000000: n5247 = n5011;
      8'b00100000: n5247 = 3'b011;
      8'b00010000: n5247 = n4739;
      8'b00001000: n5247 = 3'b010;
      8'b00000100: n5247 = n4482;
      8'b00000010: n5247 = 3'b011;
      8'b00000001: n5247 = n4226;
      default: n5247 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5241)
      8'b10000000: n5249 = n5202;
      8'b01000000: n5249 = n5012;
      8'b00100000: n5249 = n4930;
      8'b00010000: n5249 = n4740;
      8'b00001000: n5249 = n4668;
      8'b00000100: n5249 = n4483;
      8'b00000010: n5249 = n4417;
      8'b00000001: n5249 = n4227;
      default: n5249 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5241)
      8'b10000000: n5252 = n5205;
      8'b01000000: n5252 = n5013;
      8'b00100000: n5252 = n4933;
      8'b00010000: n5252 = n4741;
      8'b00001000: n5252 = 1'b0;
      8'b00000100: n5252 = 1'b0;
      8'b00000010: n5252 = n4420;
      8'b00000001: n5252 = n4228;
      default: n5252 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5241)
      8'b10000000: n5254 = n4183;
      8'b01000000: n5254 = n4183;
      8'b00100000: n5254 = n4183;
      8'b00010000: n5254 = n4183;
      8'b00001000: n5254 = n4183;
      8'b00000100: n5254 = n4461;
      8'b00000010: n5254 = n4183;
      8'b00000001: n5254 = n4183;
      default: n5254 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5241)
      8'b10000000: n5256 = n5207;
      8'b01000000: n5256 = n5014;
      8'b00100000: n5256 = n4935;
      8'b00010000: n5256 = n4742;
      8'b00001000: n5256 = n4670;
      8'b00000100: n5256 = n4485;
      8'b00000010: n5256 = n4422;
      8'b00000001: n5256 = n4229;
      default: n5256 = 4'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5241)
      8'b10000000: n5259 = n5210;
      8'b01000000: n5259 = n5015;
      8'b00100000: n5259 = n4938;
      8'b00010000: n5259 = n4743;
      8'b00001000: n5259 = 1'b0;
      8'b00000100: n5259 = 1'b0;
      8'b00000010: n5259 = n4425;
      8'b00000001: n5259 = n4230;
      default: n5259 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5241)
      8'b10000000: n5261 = n5214;
      8'b01000000: n5261 = n5017;
      8'b00100000: n5261 = n4942;
      8'b00010000: n5261 = n4745;
      8'b00001000: n5261 = n4673;
      8'b00000100: n5261 = n4487;
      8'b00000010: n5261 = n4429;
      8'b00000001: n5261 = n4232;
      default: n5261 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5241)
      8'b10000000: n5264 = n5217;
      8'b01000000: n5264 = n5019;
      8'b00100000: n5264 = n4945;
      8'b00010000: n5264 = n4747;
      8'b00001000: n5264 = 1'b0;
      8'b00000100: n5264 = 1'b0;
      8'b00000010: n5264 = n4432;
      8'b00000001: n5264 = n4234;
      default: n5264 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  always @*
    case (n5241)
      8'b10000000: n5267 = 1'b0;
      8'b01000000: n5267 = n5022;
      8'b00100000: n5267 = 1'b0;
      8'b00010000: n5267 = n4750;
      8'b00001000: n5267 = 1'b0;
      8'b00000100: n5267 = n4490;
      8'b00000010: n5267 = 1'b0;
      8'b00000001: n5267 = n4237;
      default: n5267 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1354:17 */
  assign n5269 = iset == 2'b01;
  /*# t80_mcode.vhd:1578:25 */
  assign n5271 = ir == 8'b00000000;
  /*# t80_mcode.vhd:1578:40 */
  assign n5273 = ir == 8'b00000001;
  /*# t80_mcode.vhd:1578:40 */
  assign n5274 = n5271 | n5273;
  /*# t80_mcode.vhd:1578:51 */
  assign n5276 = ir == 8'b00000010;
  /*# t80_mcode.vhd:1578:51 */
  assign n5277 = n5274 | n5276;
  /*# t80_mcode.vhd:1578:62 */
  assign n5279 = ir == 8'b00000011;
  /*# t80_mcode.vhd:1578:62 */
  assign n5280 = n5277 | n5279;
  /*# t80_mcode.vhd:1578:73 */
  assign n5282 = ir == 8'b00000100;
  /*# t80_mcode.vhd:1578:73 */
  assign n5283 = n5280 | n5282;
  /*# t80_mcode.vhd:1578:84 */
  assign n5285 = ir == 8'b00000101;
  /*# t80_mcode.vhd:1578:84 */
  assign n5286 = n5283 | n5285;
  /*# t80_mcode.vhd:1578:95 */
  assign n5288 = ir == 8'b00000110;
  /*# t80_mcode.vhd:1578:95 */
  assign n5289 = n5286 | n5288;
  /*# t80_mcode.vhd:1578:106 */
  assign n5291 = ir == 8'b00000111;
  /*# t80_mcode.vhd:1578:106 */
  assign n5292 = n5289 | n5291;
  /*# t80_mcode.vhd:1579:33 */
  assign n5294 = ir == 8'b00001000;
  /*# t80_mcode.vhd:1579:33 */
  assign n5295 = n5292 | n5294;
  /*# t80_mcode.vhd:1579:44 */
  assign n5297 = ir == 8'b00001001;
  /*# t80_mcode.vhd:1579:44 */
  assign n5298 = n5295 | n5297;
  /*# t80_mcode.vhd:1579:55 */
  assign n5300 = ir == 8'b00001010;
  /*# t80_mcode.vhd:1579:55 */
  assign n5301 = n5298 | n5300;
  /*# t80_mcode.vhd:1579:66 */
  assign n5303 = ir == 8'b00001011;
  /*# t80_mcode.vhd:1579:66 */
  assign n5304 = n5301 | n5303;
  /*# t80_mcode.vhd:1579:77 */
  assign n5306 = ir == 8'b00001100;
  /*# t80_mcode.vhd:1579:77 */
  assign n5307 = n5304 | n5306;
  /*# t80_mcode.vhd:1579:88 */
  assign n5309 = ir == 8'b00001101;
  /*# t80_mcode.vhd:1579:88 */
  assign n5310 = n5307 | n5309;
  /*# t80_mcode.vhd:1579:99 */
  assign n5312 = ir == 8'b00001110;
  /*# t80_mcode.vhd:1579:99 */
  assign n5313 = n5310 | n5312;
  /*# t80_mcode.vhd:1579:110 */
  assign n5315 = ir == 8'b00001111;
  /*# t80_mcode.vhd:1579:110 */
  assign n5316 = n5313 | n5315;
  /*# t80_mcode.vhd:1580:33 */
  assign n5318 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1580:33 */
  assign n5319 = n5316 | n5318;
  /*# t80_mcode.vhd:1580:44 */
  assign n5321 = ir == 8'b00010001;
  /*# t80_mcode.vhd:1580:44 */
  assign n5322 = n5319 | n5321;
  /*# t80_mcode.vhd:1580:55 */
  assign n5324 = ir == 8'b00010010;
  /*# t80_mcode.vhd:1580:55 */
  assign n5325 = n5322 | n5324;
  /*# t80_mcode.vhd:1580:66 */
  assign n5327 = ir == 8'b00010011;
  /*# t80_mcode.vhd:1580:66 */
  assign n5328 = n5325 | n5327;
  /*# t80_mcode.vhd:1580:77 */
  assign n5330 = ir == 8'b00010100;
  /*# t80_mcode.vhd:1580:77 */
  assign n5331 = n5328 | n5330;
  /*# t80_mcode.vhd:1580:88 */
  assign n5333 = ir == 8'b00010101;
  /*# t80_mcode.vhd:1580:88 */
  assign n5334 = n5331 | n5333;
  /*# t80_mcode.vhd:1580:99 */
  assign n5336 = ir == 8'b00010110;
  /*# t80_mcode.vhd:1580:99 */
  assign n5337 = n5334 | n5336;
  /*# t80_mcode.vhd:1580:110 */
  assign n5339 = ir == 8'b00010111;
  /*# t80_mcode.vhd:1580:110 */
  assign n5340 = n5337 | n5339;
  /*# t80_mcode.vhd:1581:33 */
  assign n5342 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1581:33 */
  assign n5343 = n5340 | n5342;
  /*# t80_mcode.vhd:1581:44 */
  assign n5345 = ir == 8'b00011001;
  /*# t80_mcode.vhd:1581:44 */
  assign n5346 = n5343 | n5345;
  /*# t80_mcode.vhd:1581:55 */
  assign n5348 = ir == 8'b00011010;
  /*# t80_mcode.vhd:1581:55 */
  assign n5349 = n5346 | n5348;
  /*# t80_mcode.vhd:1581:66 */
  assign n5351 = ir == 8'b00011011;
  /*# t80_mcode.vhd:1581:66 */
  assign n5352 = n5349 | n5351;
  /*# t80_mcode.vhd:1581:77 */
  assign n5354 = ir == 8'b00011100;
  /*# t80_mcode.vhd:1581:77 */
  assign n5355 = n5352 | n5354;
  /*# t80_mcode.vhd:1581:88 */
  assign n5357 = ir == 8'b00011101;
  /*# t80_mcode.vhd:1581:88 */
  assign n5358 = n5355 | n5357;
  /*# t80_mcode.vhd:1581:99 */
  assign n5360 = ir == 8'b00011110;
  /*# t80_mcode.vhd:1581:99 */
  assign n5361 = n5358 | n5360;
  /*# t80_mcode.vhd:1581:110 */
  assign n5363 = ir == 8'b00011111;
  /*# t80_mcode.vhd:1581:110 */
  assign n5364 = n5361 | n5363;
  /*# t80_mcode.vhd:1582:33 */
  assign n5366 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1582:33 */
  assign n5367 = n5364 | n5366;
  /*# t80_mcode.vhd:1582:44 */
  assign n5369 = ir == 8'b00100001;
  /*# t80_mcode.vhd:1582:44 */
  assign n5370 = n5367 | n5369;
  /*# t80_mcode.vhd:1582:55 */
  assign n5372 = ir == 8'b00100010;
  /*# t80_mcode.vhd:1582:55 */
  assign n5373 = n5370 | n5372;
  /*# t80_mcode.vhd:1582:66 */
  assign n5375 = ir == 8'b00100011;
  /*# t80_mcode.vhd:1582:66 */
  assign n5376 = n5373 | n5375;
  /*# t80_mcode.vhd:1582:77 */
  assign n5378 = ir == 8'b00100100;
  /*# t80_mcode.vhd:1582:77 */
  assign n5379 = n5376 | n5378;
  /*# t80_mcode.vhd:1582:88 */
  assign n5381 = ir == 8'b00100101;
  /*# t80_mcode.vhd:1582:88 */
  assign n5382 = n5379 | n5381;
  /*# t80_mcode.vhd:1582:99 */
  assign n5384 = ir == 8'b00100110;
  /*# t80_mcode.vhd:1582:99 */
  assign n5385 = n5382 | n5384;
  /*# t80_mcode.vhd:1582:110 */
  assign n5387 = ir == 8'b00100111;
  /*# t80_mcode.vhd:1582:110 */
  assign n5388 = n5385 | n5387;
  /*# t80_mcode.vhd:1583:33 */
  assign n5390 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1583:33 */
  assign n5391 = n5388 | n5390;
  /*# t80_mcode.vhd:1583:44 */
  assign n5393 = ir == 8'b00101001;
  /*# t80_mcode.vhd:1583:44 */
  assign n5394 = n5391 | n5393;
  /*# t80_mcode.vhd:1583:55 */
  assign n5396 = ir == 8'b00101010;
  /*# t80_mcode.vhd:1583:55 */
  assign n5397 = n5394 | n5396;
  /*# t80_mcode.vhd:1583:66 */
  assign n5399 = ir == 8'b00101011;
  /*# t80_mcode.vhd:1583:66 */
  assign n5400 = n5397 | n5399;
  /*# t80_mcode.vhd:1583:77 */
  assign n5402 = ir == 8'b00101100;
  /*# t80_mcode.vhd:1583:77 */
  assign n5403 = n5400 | n5402;
  /*# t80_mcode.vhd:1583:88 */
  assign n5405 = ir == 8'b00101101;
  /*# t80_mcode.vhd:1583:88 */
  assign n5406 = n5403 | n5405;
  /*# t80_mcode.vhd:1583:99 */
  assign n5408 = ir == 8'b00101110;
  /*# t80_mcode.vhd:1583:99 */
  assign n5409 = n5406 | n5408;
  /*# t80_mcode.vhd:1583:110 */
  assign n5411 = ir == 8'b00101111;
  /*# t80_mcode.vhd:1583:110 */
  assign n5412 = n5409 | n5411;
  /*# t80_mcode.vhd:1584:33 */
  assign n5414 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1584:33 */
  assign n5415 = n5412 | n5414;
  /*# t80_mcode.vhd:1584:44 */
  assign n5417 = ir == 8'b00110001;
  /*# t80_mcode.vhd:1584:44 */
  assign n5418 = n5415 | n5417;
  /*# t80_mcode.vhd:1584:55 */
  assign n5420 = ir == 8'b00110010;
  /*# t80_mcode.vhd:1584:55 */
  assign n5421 = n5418 | n5420;
  /*# t80_mcode.vhd:1584:66 */
  assign n5423 = ir == 8'b00110011;
  /*# t80_mcode.vhd:1584:66 */
  assign n5424 = n5421 | n5423;
  /*# t80_mcode.vhd:1584:77 */
  assign n5426 = ir == 8'b00110100;
  /*# t80_mcode.vhd:1584:77 */
  assign n5427 = n5424 | n5426;
  /*# t80_mcode.vhd:1584:88 */
  assign n5429 = ir == 8'b00110101;
  /*# t80_mcode.vhd:1584:88 */
  assign n5430 = n5427 | n5429;
  /*# t80_mcode.vhd:1584:99 */
  assign n5432 = ir == 8'b00110110;
  /*# t80_mcode.vhd:1584:99 */
  assign n5433 = n5430 | n5432;
  /*# t80_mcode.vhd:1584:110 */
  assign n5435 = ir == 8'b00110111;
  /*# t80_mcode.vhd:1584:110 */
  assign n5436 = n5433 | n5435;
  /*# t80_mcode.vhd:1585:33 */
  assign n5438 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1585:33 */
  assign n5439 = n5436 | n5438;
  /*# t80_mcode.vhd:1585:44 */
  assign n5441 = ir == 8'b00111001;
  /*# t80_mcode.vhd:1585:44 */
  assign n5442 = n5439 | n5441;
  /*# t80_mcode.vhd:1585:55 */
  assign n5444 = ir == 8'b00111010;
  /*# t80_mcode.vhd:1585:55 */
  assign n5445 = n5442 | n5444;
  /*# t80_mcode.vhd:1585:66 */
  assign n5447 = ir == 8'b00111011;
  /*# t80_mcode.vhd:1585:66 */
  assign n5448 = n5445 | n5447;
  /*# t80_mcode.vhd:1585:77 */
  assign n5450 = ir == 8'b00111100;
  /*# t80_mcode.vhd:1585:77 */
  assign n5451 = n5448 | n5450;
  /*# t80_mcode.vhd:1585:88 */
  assign n5453 = ir == 8'b00111101;
  /*# t80_mcode.vhd:1585:88 */
  assign n5454 = n5451 | n5453;
  /*# t80_mcode.vhd:1585:99 */
  assign n5456 = ir == 8'b00111110;
  /*# t80_mcode.vhd:1585:99 */
  assign n5457 = n5454 | n5456;
  /*# t80_mcode.vhd:1585:110 */
  assign n5459 = ir == 8'b00111111;
  /*# t80_mcode.vhd:1585:110 */
  assign n5460 = n5457 | n5459;
  /*# t80_mcode.vhd:1588:33 */
  assign n5462 = ir == 8'b10000000;
  /*# t80_mcode.vhd:1588:33 */
  assign n5463 = n5460 | n5462;
  /*# t80_mcode.vhd:1588:44 */
  assign n5465 = ir == 8'b10000001;
  /*# t80_mcode.vhd:1588:44 */
  assign n5466 = n5463 | n5465;
  /*# t80_mcode.vhd:1588:55 */
  assign n5468 = ir == 8'b10000010;
  /*# t80_mcode.vhd:1588:55 */
  assign n5469 = n5466 | n5468;
  /*# t80_mcode.vhd:1588:66 */
  assign n5471 = ir == 8'b10000011;
  /*# t80_mcode.vhd:1588:66 */
  assign n5472 = n5469 | n5471;
  /*# t80_mcode.vhd:1588:77 */
  assign n5474 = ir == 8'b10000100;
  /*# t80_mcode.vhd:1588:77 */
  assign n5475 = n5472 | n5474;
  /*# t80_mcode.vhd:1588:88 */
  assign n5477 = ir == 8'b10000101;
  /*# t80_mcode.vhd:1588:88 */
  assign n5478 = n5475 | n5477;
  /*# t80_mcode.vhd:1588:99 */
  assign n5480 = ir == 8'b10000110;
  /*# t80_mcode.vhd:1588:99 */
  assign n5481 = n5478 | n5480;
  /*# t80_mcode.vhd:1588:110 */
  assign n5483 = ir == 8'b10000111;
  /*# t80_mcode.vhd:1588:110 */
  assign n5484 = n5481 | n5483;
  /*# t80_mcode.vhd:1589:33 */
  assign n5486 = ir == 8'b10001000;
  /*# t80_mcode.vhd:1589:33 */
  assign n5487 = n5484 | n5486;
  /*# t80_mcode.vhd:1589:44 */
  assign n5489 = ir == 8'b10001001;
  /*# t80_mcode.vhd:1589:44 */
  assign n5490 = n5487 | n5489;
  /*# t80_mcode.vhd:1589:55 */
  assign n5492 = ir == 8'b10001010;
  /*# t80_mcode.vhd:1589:55 */
  assign n5493 = n5490 | n5492;
  /*# t80_mcode.vhd:1589:66 */
  assign n5495 = ir == 8'b10001011;
  /*# t80_mcode.vhd:1589:66 */
  assign n5496 = n5493 | n5495;
  /*# t80_mcode.vhd:1589:77 */
  assign n5498 = ir == 8'b10001100;
  /*# t80_mcode.vhd:1589:77 */
  assign n5499 = n5496 | n5498;
  /*# t80_mcode.vhd:1589:88 */
  assign n5501 = ir == 8'b10001101;
  /*# t80_mcode.vhd:1589:88 */
  assign n5502 = n5499 | n5501;
  /*# t80_mcode.vhd:1589:99 */
  assign n5504 = ir == 8'b10001110;
  /*# t80_mcode.vhd:1589:99 */
  assign n5505 = n5502 | n5504;
  /*# t80_mcode.vhd:1589:110 */
  assign n5507 = ir == 8'b10001111;
  /*# t80_mcode.vhd:1589:110 */
  assign n5508 = n5505 | n5507;
  /*# t80_mcode.vhd:1590:33 */
  assign n5510 = ir == 8'b10010000;
  /*# t80_mcode.vhd:1590:33 */
  assign n5511 = n5508 | n5510;
  /*# t80_mcode.vhd:1590:44 */
  assign n5513 = ir == 8'b10010001;
  /*# t80_mcode.vhd:1590:44 */
  assign n5514 = n5511 | n5513;
  /*# t80_mcode.vhd:1590:55 */
  assign n5516 = ir == 8'b10010010;
  /*# t80_mcode.vhd:1590:55 */
  assign n5517 = n5514 | n5516;
  /*# t80_mcode.vhd:1590:66 */
  assign n5519 = ir == 8'b10010011;
  /*# t80_mcode.vhd:1590:66 */
  assign n5520 = n5517 | n5519;
  /*# t80_mcode.vhd:1590:77 */
  assign n5522 = ir == 8'b10010100;
  /*# t80_mcode.vhd:1590:77 */
  assign n5523 = n5520 | n5522;
  /*# t80_mcode.vhd:1590:88 */
  assign n5525 = ir == 8'b10010101;
  /*# t80_mcode.vhd:1590:88 */
  assign n5526 = n5523 | n5525;
  /*# t80_mcode.vhd:1590:99 */
  assign n5528 = ir == 8'b10010110;
  /*# t80_mcode.vhd:1590:99 */
  assign n5529 = n5526 | n5528;
  /*# t80_mcode.vhd:1590:110 */
  assign n5531 = ir == 8'b10010111;
  /*# t80_mcode.vhd:1590:110 */
  assign n5532 = n5529 | n5531;
  /*# t80_mcode.vhd:1591:33 */
  assign n5534 = ir == 8'b10011000;
  /*# t80_mcode.vhd:1591:33 */
  assign n5535 = n5532 | n5534;
  /*# t80_mcode.vhd:1591:44 */
  assign n5537 = ir == 8'b10011001;
  /*# t80_mcode.vhd:1591:44 */
  assign n5538 = n5535 | n5537;
  /*# t80_mcode.vhd:1591:55 */
  assign n5540 = ir == 8'b10011010;
  /*# t80_mcode.vhd:1591:55 */
  assign n5541 = n5538 | n5540;
  /*# t80_mcode.vhd:1591:66 */
  assign n5543 = ir == 8'b10011011;
  /*# t80_mcode.vhd:1591:66 */
  assign n5544 = n5541 | n5543;
  /*# t80_mcode.vhd:1591:77 */
  assign n5546 = ir == 8'b10011100;
  /*# t80_mcode.vhd:1591:77 */
  assign n5547 = n5544 | n5546;
  /*# t80_mcode.vhd:1591:88 */
  assign n5549 = ir == 8'b10011101;
  /*# t80_mcode.vhd:1591:88 */
  assign n5550 = n5547 | n5549;
  /*# t80_mcode.vhd:1591:99 */
  assign n5552 = ir == 8'b10011110;
  /*# t80_mcode.vhd:1591:99 */
  assign n5553 = n5550 | n5552;
  /*# t80_mcode.vhd:1591:110 */
  assign n5555 = ir == 8'b10011111;
  /*# t80_mcode.vhd:1591:110 */
  assign n5556 = n5553 | n5555;
  /*# t80_mcode.vhd:1592:33 */
  assign n5558 = ir == 8'b10100100;
  /*# t80_mcode.vhd:1592:33 */
  assign n5559 = n5556 | n5558;
  /*# t80_mcode.vhd:1592:88 */
  assign n5561 = ir == 8'b10100101;
  /*# t80_mcode.vhd:1592:88 */
  assign n5562 = n5559 | n5561;
  /*# t80_mcode.vhd:1592:99 */
  assign n5564 = ir == 8'b10100110;
  /*# t80_mcode.vhd:1592:99 */
  assign n5565 = n5562 | n5564;
  /*# t80_mcode.vhd:1592:110 */
  assign n5567 = ir == 8'b10100111;
  /*# t80_mcode.vhd:1592:110 */
  assign n5568 = n5565 | n5567;
  /*# t80_mcode.vhd:1593:33 */
  assign n5570 = ir == 8'b10101100;
  /*# t80_mcode.vhd:1593:33 */
  assign n5571 = n5568 | n5570;
  /*# t80_mcode.vhd:1593:88 */
  assign n5573 = ir == 8'b10101101;
  /*# t80_mcode.vhd:1593:88 */
  assign n5574 = n5571 | n5573;
  /*# t80_mcode.vhd:1593:99 */
  assign n5576 = ir == 8'b10101110;
  /*# t80_mcode.vhd:1593:99 */
  assign n5577 = n5574 | n5576;
  /*# t80_mcode.vhd:1593:110 */
  assign n5579 = ir == 8'b10101111;
  /*# t80_mcode.vhd:1593:110 */
  assign n5580 = n5577 | n5579;
  /*# t80_mcode.vhd:1594:33 */
  assign n5582 = ir == 8'b10110100;
  /*# t80_mcode.vhd:1594:33 */
  assign n5583 = n5580 | n5582;
  /*# t80_mcode.vhd:1594:88 */
  assign n5585 = ir == 8'b10110101;
  /*# t80_mcode.vhd:1594:88 */
  assign n5586 = n5583 | n5585;
  /*# t80_mcode.vhd:1594:99 */
  assign n5588 = ir == 8'b10110110;
  /*# t80_mcode.vhd:1594:99 */
  assign n5589 = n5586 | n5588;
  /*# t80_mcode.vhd:1594:110 */
  assign n5591 = ir == 8'b10110111;
  /*# t80_mcode.vhd:1594:110 */
  assign n5592 = n5589 | n5591;
  /*# t80_mcode.vhd:1595:33 */
  assign n5594 = ir == 8'b10111100;
  /*# t80_mcode.vhd:1595:33 */
  assign n5595 = n5592 | n5594;
  /*# t80_mcode.vhd:1595:88 */
  assign n5597 = ir == 8'b10111101;
  /*# t80_mcode.vhd:1595:88 */
  assign n5598 = n5595 | n5597;
  /*# t80_mcode.vhd:1595:99 */
  assign n5600 = ir == 8'b10111110;
  /*# t80_mcode.vhd:1595:99 */
  assign n5601 = n5598 | n5600;
  /*# t80_mcode.vhd:1595:110 */
  assign n5603 = ir == 8'b10111111;
  /*# t80_mcode.vhd:1595:110 */
  assign n5604 = n5601 | n5603;
  /*# t80_mcode.vhd:1596:33 */
  assign n5606 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1596:33 */
  assign n5607 = n5604 | n5606;
  /*# t80_mcode.vhd:1596:44 */
  assign n5609 = ir == 8'b11000010;
  /*# t80_mcode.vhd:1596:44 */
  assign n5610 = n5607 | n5609;
  /*# t80_mcode.vhd:1596:66 */
  assign n5612 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1596:66 */
  assign n5613 = n5610 | n5612;
  /*# t80_mcode.vhd:1596:88 */
  assign n5615 = ir == 8'b11000101;
  /*# t80_mcode.vhd:1596:88 */
  assign n5616 = n5613 | n5615;
  /*# t80_mcode.vhd:1596:99 */
  assign n5618 = ir == 8'b11000110;
  /*# t80_mcode.vhd:1596:99 */
  assign n5619 = n5616 | n5618;
  /*# t80_mcode.vhd:1596:110 */
  assign n5621 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1596:110 */
  assign n5622 = n5619 | n5621;
  /*# t80_mcode.vhd:1597:33 */
  assign n5624 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1597:33 */
  assign n5625 = n5622 | n5624;
  /*# t80_mcode.vhd:1597:44 */
  assign n5627 = ir == 8'b11001010;
  /*# t80_mcode.vhd:1597:44 */
  assign n5628 = n5625 | n5627;
  /*# t80_mcode.vhd:1597:66 */
  assign n5630 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1597:66 */
  assign n5631 = n5628 | n5630;
  /*# t80_mcode.vhd:1597:77 */
  assign n5633 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1597:77 */
  assign n5634 = n5631 | n5633;
  /*# t80_mcode.vhd:1597:88 */
  assign n5636 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1597:88 */
  assign n5637 = n5634 | n5636;
  /*# t80_mcode.vhd:1597:99 */
  assign n5639 = ir == 8'b11001110;
  /*# t80_mcode.vhd:1597:99 */
  assign n5640 = n5637 | n5639;
  /*# t80_mcode.vhd:1597:110 */
  assign n5642 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1597:110 */
  assign n5643 = n5640 | n5642;
  /*# t80_mcode.vhd:1598:33 */
  assign n5645 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1598:33 */
  assign n5646 = n5643 | n5645;
  /*# t80_mcode.vhd:1598:44 */
  assign n5648 = ir == 8'b11010010;
  /*# t80_mcode.vhd:1598:44 */
  assign n5649 = n5646 | n5648;
  /*# t80_mcode.vhd:1598:66 */
  assign n5651 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1598:66 */
  assign n5652 = n5649 | n5651;
  /*# t80_mcode.vhd:1598:77 */
  assign n5654 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1598:77 */
  assign n5655 = n5652 | n5654;
  /*# t80_mcode.vhd:1598:88 */
  assign n5657 = ir == 8'b11010101;
  /*# t80_mcode.vhd:1598:88 */
  assign n5658 = n5655 | n5657;
  /*# t80_mcode.vhd:1598:99 */
  assign n5660 = ir == 8'b11010110;
  /*# t80_mcode.vhd:1598:99 */
  assign n5661 = n5658 | n5660;
  /*# t80_mcode.vhd:1598:110 */
  assign n5663 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1598:110 */
  assign n5664 = n5661 | n5663;
  /*# t80_mcode.vhd:1599:33 */
  assign n5666 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1599:33 */
  assign n5667 = n5664 | n5666;
  /*# t80_mcode.vhd:1599:44 */
  assign n5669 = ir == 8'b11011010;
  /*# t80_mcode.vhd:1599:44 */
  assign n5670 = n5667 | n5669;
  /*# t80_mcode.vhd:1599:66 */
  assign n5672 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1599:66 */
  assign n5673 = n5670 | n5672;
  /*# t80_mcode.vhd:1599:77 */
  assign n5675 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1599:77 */
  assign n5676 = n5673 | n5675;
  /*# t80_mcode.vhd:1599:88 */
  assign n5678 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1599:88 */
  assign n5679 = n5676 | n5678;
  /*# t80_mcode.vhd:1599:99 */
  assign n5681 = ir == 8'b11011110;
  /*# t80_mcode.vhd:1599:99 */
  assign n5682 = n5679 | n5681;
  /*# t80_mcode.vhd:1599:110 */
  assign n5684 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1599:110 */
  assign n5685 = n5682 | n5684;
  /*# t80_mcode.vhd:1600:33 */
  assign n5687 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1600:33 */
  assign n5688 = n5685 | n5687;
  /*# t80_mcode.vhd:1600:44 */
  assign n5690 = ir == 8'b11100001;
  /*# t80_mcode.vhd:1600:44 */
  assign n5691 = n5688 | n5690;
  /*# t80_mcode.vhd:1600:55 */
  assign n5693 = ir == 8'b11100010;
  /*# t80_mcode.vhd:1600:55 */
  assign n5694 = n5691 | n5693;
  /*# t80_mcode.vhd:1600:66 */
  assign n5696 = ir == 8'b11100011;
  /*# t80_mcode.vhd:1600:66 */
  assign n5697 = n5694 | n5696;
  /*# t80_mcode.vhd:1600:77 */
  assign n5699 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1600:77 */
  assign n5700 = n5697 | n5699;
  /*# t80_mcode.vhd:1600:88 */
  assign n5702 = ir == 8'b11100101;
  /*# t80_mcode.vhd:1600:88 */
  assign n5703 = n5700 | n5702;
  /*# t80_mcode.vhd:1600:99 */
  assign n5705 = ir == 8'b11100110;
  /*# t80_mcode.vhd:1600:99 */
  assign n5706 = n5703 | n5705;
  /*# t80_mcode.vhd:1600:110 */
  assign n5708 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1600:110 */
  assign n5709 = n5706 | n5708;
  /*# t80_mcode.vhd:1601:33 */
  assign n5711 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1601:33 */
  assign n5712 = n5709 | n5711;
  /*# t80_mcode.vhd:1601:44 */
  assign n5714 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1601:44 */
  assign n5715 = n5712 | n5714;
  /*# t80_mcode.vhd:1601:55 */
  assign n5717 = ir == 8'b11101010;
  /*# t80_mcode.vhd:1601:55 */
  assign n5718 = n5715 | n5717;
  /*# t80_mcode.vhd:1601:66 */
  assign n5720 = ir == 8'b11101011;
  /*# t80_mcode.vhd:1601:66 */
  assign n5721 = n5718 | n5720;
  /*# t80_mcode.vhd:1601:77 */
  assign n5723 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1601:77 */
  assign n5724 = n5721 | n5723;
  /*# t80_mcode.vhd:1601:88 */
  assign n5726 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1601:88 */
  assign n5727 = n5724 | n5726;
  /*# t80_mcode.vhd:1601:99 */
  assign n5729 = ir == 8'b11101110;
  /*# t80_mcode.vhd:1601:99 */
  assign n5730 = n5727 | n5729;
  /*# t80_mcode.vhd:1601:110 */
  assign n5732 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1601:110 */
  assign n5733 = n5730 | n5732;
  /*# t80_mcode.vhd:1602:33 */
  assign n5735 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1602:33 */
  assign n5736 = n5733 | n5735;
  /*# t80_mcode.vhd:1602:44 */
  assign n5738 = ir == 8'b11110001;
  /*# t80_mcode.vhd:1602:44 */
  assign n5739 = n5736 | n5738;
  /*# t80_mcode.vhd:1602:55 */
  assign n5741 = ir == 8'b11110010;
  /*# t80_mcode.vhd:1602:55 */
  assign n5742 = n5739 | n5741;
  /*# t80_mcode.vhd:1602:66 */
  assign n5744 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1602:66 */
  assign n5745 = n5742 | n5744;
  /*# t80_mcode.vhd:1602:88 */
  assign n5747 = ir == 8'b11110101;
  /*# t80_mcode.vhd:1602:88 */
  assign n5748 = n5745 | n5747;
  /*# t80_mcode.vhd:1602:99 */
  assign n5750 = ir == 8'b11110110;
  /*# t80_mcode.vhd:1602:99 */
  assign n5751 = n5748 | n5750;
  /*# t80_mcode.vhd:1602:110 */
  assign n5753 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1602:110 */
  assign n5754 = n5751 | n5753;
  /*# t80_mcode.vhd:1603:33 */
  assign n5756 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1603:33 */
  assign n5757 = n5754 | n5756;
  /*# t80_mcode.vhd:1603:44 */
  assign n5759 = ir == 8'b11111001;
  /*# t80_mcode.vhd:1603:44 */
  assign n5760 = n5757 | n5759;
  /*# t80_mcode.vhd:1603:55 */
  assign n5762 = ir == 8'b11111010;
  /*# t80_mcode.vhd:1603:55 */
  assign n5763 = n5760 | n5762;
  /*# t80_mcode.vhd:1603:66 */
  assign n5765 = ir == 8'b11111011;
  /*# t80_mcode.vhd:1603:66 */
  assign n5766 = n5763 | n5765;
  /*# t80_mcode.vhd:1603:77 */
  assign n5768 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1603:77 */
  assign n5769 = n5766 | n5768;
  /*# t80_mcode.vhd:1603:88 */
  assign n5771 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1603:88 */
  assign n5772 = n5769 | n5771;
  /*# t80_mcode.vhd:1603:99 */
  assign n5774 = ir == 8'b11111110;
  /*# t80_mcode.vhd:1603:99 */
  assign n5775 = n5772 | n5774;
  /*# t80_mcode.vhd:1603:110 */
  assign n5777 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1603:110 */
  assign n5778 = n5775 | n5777;
  /*# t80_mcode.vhd:1605:25 */
  assign n5780 = ir == 8'b01111110;
  /*# t80_mcode.vhd:1605:40 */
  assign n5782 = ir == 8'b01111111;
  /*# t80_mcode.vhd:1605:40 */
  assign n5783 = n5780 | n5782;
  /*# t80_mcode.vhd:1609:25 */
  assign n5785 = ir == 8'b01010111;
  /*# t80_mcode.vhd:1613:25 */
  assign n5787 = ir == 8'b01011111;
  /*# t80_mcode.vhd:1617:25 */
  assign n5789 = ir == 8'b01000111;
  /*# t80_mcode.vhd:1621:25 */
  assign n5791 = ir == 8'b01001111;
  /*# t80_mcode.vhd:1629:38 */
  assign n5792 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1630:33 */
  assign n5794 = n5792 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1633:33 */
  assign n5796 = n5792 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1639:46 */
  assign n5797 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1639:59 */
  assign n5799 = n5797 == 2'b11;
  /*# t80_mcode.vhd:1642:78 */
  assign n5800 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1639:41 */
  assign n5802 = {n5800, 1'b1};
  /*# t80_mcode.vhd:1639:41 */
  assign n5804 = n5799 ? 3'b000 : n5802;
  /*# t80_mcode.vhd:1639:41 */
  assign n5807 = n5799 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1637:33 */
  assign n5809 = n5792 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1649:46 */
  assign n5810 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1649:59 */
  assign n5812 = n5810 == 2'b11;
  /*# t80_mcode.vhd:1652:78 */
  assign n5813 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1649:41 */
  assign n5815 = {n5813, 1'b0};
  /*# t80_mcode.vhd:1649:41 */
  assign n5817 = n5812 ? 3'b001 : n5815;
  /*# t80_mcode.vhd:1649:41 */
  assign n5820 = n5812 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1647:33 */
  assign n5822 = n5792 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1629:33 */
  assign n5823 = {n5822, n5809, n5796, n5794};
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5823)
      4'b1000: n5827 = 1'b0;
      4'b0100: n5827 = 1'b0;
      4'b0010: n5827 = 1'b1;
      4'b0001: n5827 = 1'b1;
      default: n5827 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5823)
      4'b1000: n5830 = 1'b0;
      4'b0100: n5830 = 1'b1;
      4'b0010: n5830 = 1'b0;
      4'b0001: n5830 = 1'b0;
      default: n5830 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5823)
      4'b1000: n5834 = 1'b1;
      4'b0100: n5834 = 1'b1;
      4'b0010: n5834 = 1'b0;
      4'b0001: n5834 = 1'b0;
      default: n5834 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5823)
      4'b1000: n5836 = n5817;
      4'b0100: n5836 = n5804;
      4'b0010: n5836 = 3'b000;
      4'b0001: n5836 = 3'b000;
      default: n5836 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5823)
      4'b1000: n5838 = n5820;
      4'b0100: n5838 = n5807;
      4'b0010: n5838 = 1'b0;
      4'b0001: n5838 = 1'b0;
      default: n5838 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5823)
      4'b1000: n5842 = 3'b111;
      4'b0100: n5842 = 3'b110;
      4'b0010: n5842 = 3'b110;
      4'b0001: n5842 = 3'b111;
      default: n5842 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5823)
      4'b1000: n5845 = 1'b0;
      4'b0100: n5845 = 1'b0;
      4'b0010: n5845 = 1'b0;
      4'b0001: n5845 = 1'b1;
      default: n5845 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1629:33 */
  always @*
    case (n5823)
      4'b1000: n5848 = 1'b0;
      4'b0100: n5848 = 1'b0;
      4'b0010: n5848 = 1'b1;
      4'b0001: n5848 = 1'b0;
      default: n5848 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1626:25 */
  assign n5850 = ir == 8'b01001011;
  /*# t80_mcode.vhd:1626:40 */
  assign n5852 = ir == 8'b01011011;
  /*# t80_mcode.vhd:1626:40 */
  assign n5853 = n5850 | n5852;
  /*# t80_mcode.vhd:1626:51 */
  assign n5855 = ir == 8'b01101011;
  /*# t80_mcode.vhd:1626:51 */
  assign n5856 = n5853 | n5855;
  /*# t80_mcode.vhd:1626:62 */
  assign n5858 = ir == 8'b01111011;
  /*# t80_mcode.vhd:1626:62 */
  assign n5859 = n5856 | n5858;
  /*# t80_mcode.vhd:1660:38 */
  assign n5860 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1661:33 */
  assign n5862 = n5860 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1668:46 */
  assign n5863 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1668:59 */
  assign n5865 = n5863 == 2'b11;
  /*# t80_mcode.vhd:1671:78 */
  assign n5866 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1668:41 */
  assign n5869 = {1'b0, n5866, 1'b1};
  /*# t80_mcode.vhd:1668:41 */
  assign n5871 = n5865 ? 4'b1000 : n5869;
  /*# t80_mcode.vhd:1664:33 */
  assign n5873 = n5860 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1679:46 */
  assign n5874 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1679:59 */
  assign n5876 = n5874 == 2'b11;
  /*# t80_mcode.vhd:1682:78 */
  assign n5877 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1679:41 */
  assign n5880 = {1'b0, n5877, 1'b0};
  /*# t80_mcode.vhd:1679:41 */
  assign n5882 = n5876 ? 4'b1001 : n5880;
  /*# t80_mcode.vhd:1675:33 */
  assign n5884 = n5860 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1686:33 */
  assign n5886 = n5860 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1660:33 */
  assign n5887 = {n5886, n5884, n5873, n5862};
  /*# t80_mcode.vhd:1660:33 */
  always @*
    case (n5887)
      4'b1000: n5891 = 1'b0;
      4'b0100: n5891 = 1'b0;
      4'b0010: n5891 = 1'b1;
      4'b0001: n5891 = 1'b1;
      default: n5891 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  always @*
    case (n5887)
      4'b1000: n5894 = 1'b0;
      4'b0100: n5894 = 1'b1;
      4'b0010: n5894 = 1'b0;
      4'b0001: n5894 = 1'b0;
      default: n5894 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  always @*
    case (n5887)
      4'b1000: n5896 = 4'b0000;
      4'b0100: n5896 = n5882;
      4'b0010: n5896 = n5871;
      4'b0001: n5896 = 4'b0000;
      default: n5896 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  always @*
    case (n5887)
      4'b1000: n5900 = 3'b111;
      4'b0100: n5900 = 3'b110;
      4'b0010: n5900 = 3'b110;
      4'b0001: n5900 = 3'b111;
      default: n5900 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  always @*
    case (n5887)
      4'b1000: n5903 = 1'b0;
      4'b0100: n5903 = 1'b0;
      4'b0010: n5903 = 1'b0;
      4'b0001: n5903 = 1'b1;
      default: n5903 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  always @*
    case (n5887)
      4'b1000: n5906 = 1'b0;
      4'b0100: n5906 = 1'b0;
      4'b0010: n5906 = 1'b1;
      4'b0001: n5906 = 1'b0;
      default: n5906 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  always @*
    case (n5887)
      4'b1000: n5910 = 1'b1;
      4'b0100: n5910 = 1'b1;
      4'b0010: n5910 = 1'b0;
      4'b0001: n5910 = 1'b0;
      default: n5910 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1657:25 */
  assign n5912 = ir == 8'b01000011;
  /*# t80_mcode.vhd:1657:40 */
  assign n5914 = ir == 8'b01010011;
  /*# t80_mcode.vhd:1657:40 */
  assign n5915 = n5912 | n5914;
  /*# t80_mcode.vhd:1657:51 */
  assign n5917 = ir == 8'b01100011;
  /*# t80_mcode.vhd:1657:51 */
  assign n5918 = n5915 | n5917;
  /*# t80_mcode.vhd:1657:62 */
  assign n5920 = ir == 8'b01110011;
  /*# t80_mcode.vhd:1657:62 */
  assign n5921 = n5918 | n5920;
  /*# t80_mcode.vhd:1693:38 */
  assign n5922 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1694:33 */
  assign n5924 = n5922 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1702:46 */
  assign n5926 = ir[3]; // extract
  /*# t80_mcode.vhd:1702:50 */
  assign n5927 = ~n5926;
  /*# t80_mcode.vhd:1702:41 */
  assign n5930 = n5927 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1697:33 */
  assign n5932 = n5922 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1711:46 */
  assign n5933 = ir[3]; // extract
  /*# t80_mcode.vhd:1711:50 */
  assign n5934 = ~n5933;
  /*# t80_mcode.vhd:1711:41 */
  assign n5937 = n5934 ? 4'b0101 : 4'b1101;
  /*# t80_mcode.vhd:1707:33 */
  assign n5939 = n5922 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1716:33 */
  assign n5941 = n5922 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1693:33 */
  assign n5942 = {n5941, n5939, n5932, n5924};
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5942)
      4'b1000: n5945 = 3'b101;
      4'b0100: n5945 = 3'b101;
      4'b0010: n5945 = n1987;
      4'b0001: n5945 = n1987;
      default: n5945 = n1987;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5942)
      4'b1000: n5948 = 4'b0000;
      4'b0100: n5948 = n5937;
      4'b0010: n5948 = n5930;
      4'b0001: n5948 = 4'b1100;
      default: n5948 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5942)
      4'b1000: n5950 = 3'b000;
      4'b0100: n5950 = 3'b000;
      4'b0010: n5950 = 3'b111;
      4'b0001: n5950 = 3'b000;
      default: n5950 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5942)
      4'b1000: n5953 = 4'b0000;
      4'b0100: n5953 = 4'b0000;
      4'b0010: n5953 = 4'b0110;
      4'b0001: n5953 = 4'b0000;
      default: n5953 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5942)
      4'b1000: n5955 = n1990;
      4'b0100: n5955 = n1990;
      4'b0010: n5955 = 4'b0000;
      4'b0001: n5955 = n1990;
      default: n5955 = n1990;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5942)
      4'b1000: n5959 = 3'b111;
      4'b0100: n5959 = 3'b111;
      4'b0010: n5959 = 3'b001;
      4'b0001: n5959 = 3'b010;
      default: n5959 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5942)
      4'b1000: n5962 = 1'b0;
      4'b0100: n5962 = 1'b1;
      4'b0010: n5962 = 1'b0;
      4'b0001: n5962 = 1'b0;
      default: n5962 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5942)
      4'b1000: n5965 = 1'b1;
      4'b0100: n5965 = 1'b0;
      4'b0010: n5965 = 1'b0;
      4'b0001: n5965 = 1'b0;
      default: n5965 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  always @*
    case (n5942)
      4'b1000: n5968 = 1'b0;
      4'b0100: n5968 = 1'b1;
      4'b0010: n5968 = 1'b0;
      4'b0001: n5968 = 1'b0;
      default: n5968 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1690:25 */
  assign n5970 = ir == 8'b10100000;
  /*# t80_mcode.vhd:1690:41 */
  assign n5972 = ir == 8'b10101000;
  /*# t80_mcode.vhd:1690:41 */
  assign n5973 = n5970 | n5972;
  /*# t80_mcode.vhd:1690:54 */
  assign n5975 = ir == 8'b10110000;
  /*# t80_mcode.vhd:1690:54 */
  assign n5976 = n5973 | n5975;
  /*# t80_mcode.vhd:1690:67 */
  assign n5978 = ir == 8'b10111000;
  /*# t80_mcode.vhd:1690:67 */
  assign n5979 = n5976 | n5978;
  /*# t80_mcode.vhd:1724:38 */
  assign n5980 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1725:33 */
  assign n5982 = n5980 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1734:46 */
  assign n5984 = ir[3]; // extract
  /*# t80_mcode.vhd:1734:50 */
  assign n5985 = ~n5984;
  /*# t80_mcode.vhd:1734:41 */
  assign n5988 = n5985 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1728:33 */
  assign n5990 = n5980 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1739:33 */
  assign n5992 = n5980 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1743:33 */
  assign n5994 = n5980 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1724:33 */
  assign n5995 = {n5994, n5992, n5990, n5982};
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n5995)
      4'b1000: n5998 = 3'b101;
      4'b0100: n5998 = 3'b101;
      4'b0010: n5998 = n1987;
      4'b0001: n5998 = n1987;
      default: n5998 = n1987;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n5995)
      4'b1000: n6001 = 4'b0000;
      4'b0100: n6001 = 4'b0000;
      4'b0010: n6001 = n5988;
      4'b0001: n6001 = 4'b1100;
      default: n6001 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n5995)
      4'b1000: n6003 = 3'b000;
      4'b0100: n6003 = 3'b000;
      4'b0010: n6003 = 3'b111;
      4'b0001: n6003 = 3'b000;
      default: n6003 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n5995)
      4'b1000: n6006 = 4'b0000;
      4'b0100: n6006 = 4'b0000;
      4'b0010: n6006 = 4'b0110;
      4'b0001: n6006 = 4'b0000;
      default: n6006 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n5995)
      4'b1000: n6008 = n1990;
      4'b0100: n6008 = n1990;
      4'b0010: n6008 = 4'b0111;
      4'b0001: n6008 = n1990;
      default: n6008 = n1990;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n5995)
      4'b1000: n6011 = 1'b0;
      4'b0100: n6011 = 1'b0;
      4'b0010: n6011 = 1'b1;
      4'b0001: n6011 = 1'b0;
      default: n6011 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n5995)
      4'b1000: n6014 = 1'b0;
      4'b0100: n6014 = 1'b0;
      4'b0010: n6014 = 1'b1;
      4'b0001: n6014 = 1'b0;
      default: n6014 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n5995)
      4'b1000: n6017 = 3'b111;
      4'b0100: n6017 = 3'b111;
      4'b0010: n6017 = 3'b111;
      4'b0001: n6017 = 3'b010;
      default: n6017 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n5995)
      4'b1000: n6020 = 1'b0;
      4'b0100: n6020 = 1'b1;
      4'b0010: n6020 = 1'b0;
      4'b0001: n6020 = 1'b0;
      default: n6020 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1724:33 */
  always @*
    case (n5995)
      4'b1000: n6024 = 1'b1;
      4'b0100: n6024 = 1'b1;
      4'b0010: n6024 = 1'b0;
      4'b0001: n6024 = 1'b0;
      default: n6024 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1721:25 */
  assign n6026 = ir == 8'b10100001;
  /*# t80_mcode.vhd:1721:41 */
  assign n6028 = ir == 8'b10101001;
  /*# t80_mcode.vhd:1721:41 */
  assign n6029 = n6026 | n6028;
  /*# t80_mcode.vhd:1721:54 */
  assign n6031 = ir == 8'b10110001;
  /*# t80_mcode.vhd:1721:54 */
  assign n6032 = n6029 | n6031;
  /*# t80_mcode.vhd:1721:67 */
  assign n6034 = ir == 8'b10111001;
  /*# t80_mcode.vhd:1721:67 */
  assign n6035 = n6032 | n6034;
  /*# t80_mcode.vhd:1748:25 */
  assign n6037 = ir == 8'b01000100;
  /*# t80_mcode.vhd:1748:40 */
  assign n6039 = ir == 8'b01001100;
  /*# t80_mcode.vhd:1748:40 */
  assign n6040 = n6037 | n6039;
  /*# t80_mcode.vhd:1748:51 */
  assign n6042 = ir == 8'b01010100;
  /*# t80_mcode.vhd:1748:51 */
  assign n6043 = n6040 | n6042;
  /*# t80_mcode.vhd:1748:62 */
  assign n6045 = ir == 8'b01011100;
  /*# t80_mcode.vhd:1748:62 */
  assign n6046 = n6043 | n6045;
  /*# t80_mcode.vhd:1748:73 */
  assign n6048 = ir == 8'b01100100;
  /*# t80_mcode.vhd:1748:73 */
  assign n6049 = n6046 | n6048;
  /*# t80_mcode.vhd:1748:84 */
  assign n6051 = ir == 8'b01101100;
  /*# t80_mcode.vhd:1748:84 */
  assign n6052 = n6049 | n6051;
  /*# t80_mcode.vhd:1748:95 */
  assign n6054 = ir == 8'b01110100;
  /*# t80_mcode.vhd:1748:95 */
  assign n6055 = n6052 | n6054;
  /*# t80_mcode.vhd:1748:106 */
  assign n6057 = ir == 8'b01111100;
  /*# t80_mcode.vhd:1748:106 */
  assign n6058 = n6055 | n6057;
  /*# t80_mcode.vhd:1755:25 */
  assign n6060 = ir == 8'b01000110;
  /*# t80_mcode.vhd:1755:40 */
  assign n6062 = ir == 8'b01001110;
  /*# t80_mcode.vhd:1755:40 */
  assign n6063 = n6060 | n6062;
  /*# t80_mcode.vhd:1755:51 */
  assign n6065 = ir == 8'b01100110;
  /*# t80_mcode.vhd:1755:51 */
  assign n6066 = n6063 | n6065;
  /*# t80_mcode.vhd:1755:62 */
  assign n6068 = ir == 8'b01101110;
  /*# t80_mcode.vhd:1755:62 */
  assign n6069 = n6066 | n6068;
  /*# t80_mcode.vhd:1758:25 */
  assign n6071 = ir == 8'b01010110;
  /*# t80_mcode.vhd:1758:40 */
  assign n6073 = ir == 8'b01110110;
  /*# t80_mcode.vhd:1758:40 */
  assign n6074 = n6071 | n6073;
  /*# t80_mcode.vhd:1761:25 */
  assign n6076 = ir == 8'b01011110;
  /*# t80_mcode.vhd:1761:40 */
  assign n6078 = ir == 8'b01110111;
  /*# t80_mcode.vhd:1761:40 */
  assign n6079 = n6076 | n6078;
  /*# t80_mcode.vhd:1768:38 */
  assign n6080 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1775:68 */
  assign n6082 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1775:46 */
  assign n6083 = {29'b0, n6082};  // uext
  /*# t80_mcode.vhd:1777:78 */
  assign n6084 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1776:41 */
  assign n6087 = n6083 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1776:47 */
  assign n6089 = n6083 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1776:47 */
  assign n6090 = n6087 | n6089;
  /*# t80_mcode.vhd:1776:49 */
  assign n6092 = n6083 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1776:49 */
  assign n6093 = n6090 | n6092;
  /*# t80_mcode.vhd:1775:41 */
  always @*
    case (n6093)
      1'b1: n6095 = 1'b1;
      default: n6095 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1775:41 */
  always @*
    case (n6093)
      1'b1: n6097 = n6084;
      default: n6097 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1775:41 */
  always @*
    case (n6093)
      1'b1: n6100 = 1'b0;
      default: n6100 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1769:33 */
  assign n6102 = n6080 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1790:68 */
  assign n6104 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1790:46 */
  assign n6105 = {29'b0, n6104};  // uext
  /*# t80_mcode.vhd:1792:78 */
  assign n6106 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1791:41 */
  assign n6109 = n6105 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1791:47 */
  assign n6111 = n6105 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1791:47 */
  assign n6112 = n6109 | n6111;
  /*# t80_mcode.vhd:1791:49 */
  assign n6114 = n6105 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1791:49 */
  assign n6115 = n6112 | n6114;
  /*# t80_mcode.vhd:1790:41 */
  always @*
    case (n6115)
      1'b1: n6117 = 1'b0;
      default: n6117 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1790:41 */
  always @*
    case (n6115)
      1'b1: n6119 = n6106;
      default: n6119 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1790:41 */
  always @*
    case (n6115)
      1'b1: n6122 = 1'b0;
      default: n6122 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1784:33 */
  assign n6124 = n6080 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1768:33 */
  assign n6125 = {n6124, n6102};
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6125)
      2'b10: n6127 = n1987;
      2'b01: n6127 = 3'b100;
      default: n6127 = n1987;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6125)
      2'b10: n6131 = 1'b1;
      2'b01: n6131 = 1'b1;
      default: n6131 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6125)
      2'b10: n6133 = 3'b100;
      2'b01: n6133 = 3'b101;
      default: n6133 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6125)
      2'b10: n6135 = n6117;
      2'b01: n6135 = n6095;
      default: n6135 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6125)
      2'b10: n6137 = n6119;
      2'b01: n6137 = n6097;
      default: n6137 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6125)
      2'b10: n6139 = n6122;
      2'b01: n6139 = n6100;
      default: n6139 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6125)
      2'b10: n6142 = 4'b0001;
      2'b01: n6142 = 4'b0001;
      default: n6142 = n1990;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6125)
      2'b10: n6146 = 1'b1;
      2'b01: n6146 = 1'b1;
      default: n6146 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6125)
      2'b10: n6149 = 2'b00;
      2'b01: n6149 = 2'b11;
      default: n6149 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1768:33 */
  always @*
    case (n6125)
      2'b10: n6153 = 1'b1;
      2'b01: n6153 = 1'b1;
      default: n6153 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1765:25 */
  assign n6155 = ir == 8'b01001010;
  /*# t80_mcode.vhd:1765:40 */
  assign n6157 = ir == 8'b01011010;
  /*# t80_mcode.vhd:1765:40 */
  assign n6158 = n6155 | n6157;
  /*# t80_mcode.vhd:1765:51 */
  assign n6160 = ir == 8'b01101010;
  /*# t80_mcode.vhd:1765:51 */
  assign n6161 = n6158 | n6160;
  /*# t80_mcode.vhd:1765:62 */
  assign n6163 = ir == 8'b01111010;
  /*# t80_mcode.vhd:1765:62 */
  assign n6164 = n6161 | n6163;
  /*# t80_mcode.vhd:1802:38 */
  assign n6165 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1809:68 */
  assign n6167 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1809:46 */
  assign n6168 = {29'b0, n6167};  // uext
  /*# t80_mcode.vhd:1811:78 */
  assign n6169 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1810:41 */
  assign n6172 = n6168 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1810:47 */
  assign n6174 = n6168 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1810:47 */
  assign n6175 = n6172 | n6174;
  /*# t80_mcode.vhd:1810:49 */
  assign n6177 = n6168 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1810:49 */
  assign n6178 = n6175 | n6177;
  /*# t80_mcode.vhd:1809:41 */
  always @*
    case (n6178)
      1'b1: n6180 = 1'b1;
      default: n6180 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1809:41 */
  always @*
    case (n6178)
      1'b1: n6182 = n6169;
      default: n6182 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1809:41 */
  always @*
    case (n6178)
      1'b1: n6185 = 1'b0;
      default: n6185 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1803:33 */
  assign n6187 = n6165 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1824:68 */
  assign n6189 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1824:46 */
  assign n6190 = {29'b0, n6189};  // uext
  /*# t80_mcode.vhd:1826:78 */
  assign n6191 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1825:41 */
  assign n6193 = n6190 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1825:47 */
  assign n6195 = n6190 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1825:47 */
  assign n6196 = n6193 | n6195;
  /*# t80_mcode.vhd:1825:49 */
  assign n6198 = n6190 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1825:49 */
  assign n6199 = n6196 | n6198;
  /*# t80_mcode.vhd:1824:41 */
  always @*
    case (n6199)
      1'b1: n6202 = 1'b0;
      default: n6202 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1824:41 */
  always @*
    case (n6199)
      1'b1: n6204 = n6191;
      default: n6204 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1824:41 */
  always @*
    case (n6199)
      1'b1: n6207 = 1'b0;
      default: n6207 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1818:33 */
  assign n6209 = n6165 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1802:33 */
  assign n6210 = {n6209, n6187};
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6210)
      2'b10: n6212 = n1987;
      2'b01: n6212 = 3'b100;
      default: n6212 = n1987;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6210)
      2'b10: n6216 = 1'b1;
      2'b01: n6216 = 1'b1;
      default: n6216 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6210)
      2'b10: n6218 = 3'b100;
      2'b01: n6218 = 3'b101;
      default: n6218 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6210)
      2'b10: n6220 = n6202;
      2'b01: n6220 = n6180;
      default: n6220 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6210)
      2'b10: n6222 = n6204;
      2'b01: n6222 = n6182;
      default: n6222 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6210)
      2'b10: n6224 = n6207;
      2'b01: n6224 = n6185;
      default: n6224 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6210)
      2'b10: n6227 = 4'b0011;
      2'b01: n6227 = 4'b0011;
      default: n6227 = n1990;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6210)
      2'b10: n6231 = 1'b1;
      2'b01: n6231 = 1'b1;
      default: n6231 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6210)
      2'b10: n6234 = 2'b00;
      2'b01: n6234 = 2'b11;
      default: n6234 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1802:33 */
  always @*
    case (n6210)
      2'b10: n6238 = 1'b1;
      2'b01: n6238 = 1'b1;
      default: n6238 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1799:25 */
  assign n6240 = ir == 8'b01000010;
  /*# t80_mcode.vhd:1799:40 */
  assign n6242 = ir == 8'b01010010;
  /*# t80_mcode.vhd:1799:40 */
  assign n6243 = n6240 | n6242;
  /*# t80_mcode.vhd:1799:51 */
  assign n6245 = ir == 8'b01100010;
  /*# t80_mcode.vhd:1799:51 */
  assign n6246 = n6243 | n6245;
  /*# t80_mcode.vhd:1799:62 */
  assign n6248 = ir == 8'b01110010;
  /*# t80_mcode.vhd:1799:62 */
  assign n6249 = n6246 | n6248;
  /*# t80_mcode.vhd:1835:38 */
  assign n6250 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1836:33 */
  assign n6252 = n6250 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1838:33 */
  assign n6256 = n6250 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1844:33 */
  assign n6258 = n6250 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1849:33 */
  assign n6260 = n6250 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1835:33 */
  assign n6261 = {n6260, n6258, n6256, n6252};
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6261)
      4'b1000: n6263 = n1987;
      4'b0100: n6263 = 3'b100;
      4'b0010: n6263 = n1987;
      4'b0001: n6263 = n1987;
      default: n6263 = n1987;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6261)
      4'b1000: n6266 = 1'b0;
      4'b0100: n6266 = 1'b0;
      4'b0010: n6266 = 1'b1;
      4'b0001: n6266 = 1'b0;
      default: n6266 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6261)
      4'b1000: n6268 = 3'b000;
      4'b0100: n6268 = 3'b000;
      4'b0010: n6268 = 3'b111;
      4'b0001: n6268 = 3'b000;
      default: n6268 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6261)
      4'b1000: n6270 = 3'b000;
      4'b0100: n6270 = 3'b000;
      4'b0010: n6270 = 3'b110;
      4'b0001: n6270 = 3'b000;
      default: n6270 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6261)
      4'b1000: n6272 = n1990;
      4'b0100: n6272 = n1990;
      4'b0010: n6272 = 4'b1101;
      4'b0001: n6272 = n1990;
      default: n6272 = n1990;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6261)
      4'b1000: n6275 = 1'b0;
      4'b0100: n6275 = 1'b0;
      4'b0010: n6275 = 1'b1;
      4'b0001: n6275 = 1'b0;
      default: n6275 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6261)
      4'b1000: n6279 = 3'b111;
      4'b0100: n6279 = 3'b010;
      4'b0010: n6279 = 3'b111;
      4'b0001: n6279 = 3'b010;
      default: n6279 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6261)
      4'b1000: n6282 = 1'b0;
      4'b0100: n6282 = 1'b1;
      4'b0010: n6282 = 1'b0;
      4'b0001: n6282 = 1'b0;
      default: n6282 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6261)
      4'b1000: n6285 = 1'b0;
      4'b0100: n6285 = 1'b1;
      4'b0010: n6285 = 1'b0;
      4'b0001: n6285 = 1'b0;
      default: n6285 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1835:33 */
  always @*
    case (n6261)
      4'b1000: n6288 = 1'b1;
      4'b0100: n6288 = 1'b0;
      4'b0010: n6288 = 1'b0;
      4'b0001: n6288 = 1'b0;
      default: n6288 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1832:25 */
  assign n6290 = ir == 8'b01101111;
  /*# t80_mcode.vhd:1856:38 */
  assign n6291 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1857:33 */
  assign n6293 = n6291 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1859:33 */
  assign n6297 = n6291 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1865:33 */
  assign n6299 = n6291 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1870:33 */
  assign n6301 = n6291 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1856:33 */
  assign n6302 = {n6301, n6299, n6297, n6293};
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6302)
      4'b1000: n6304 = n1987;
      4'b0100: n6304 = 3'b100;
      4'b0010: n6304 = n1987;
      4'b0001: n6304 = n1987;
      default: n6304 = n1987;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6302)
      4'b1000: n6307 = 1'b0;
      4'b0100: n6307 = 1'b0;
      4'b0010: n6307 = 1'b1;
      4'b0001: n6307 = 1'b0;
      default: n6307 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6302)
      4'b1000: n6309 = 3'b000;
      4'b0100: n6309 = 3'b000;
      4'b0010: n6309 = 3'b111;
      4'b0001: n6309 = 3'b000;
      default: n6309 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6302)
      4'b1000: n6311 = 3'b000;
      4'b0100: n6311 = 3'b000;
      4'b0010: n6311 = 3'b110;
      4'b0001: n6311 = 3'b000;
      default: n6311 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6302)
      4'b1000: n6313 = n1990;
      4'b0100: n6313 = n1990;
      4'b0010: n6313 = 4'b1110;
      4'b0001: n6313 = n1990;
      default: n6313 = n1990;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6302)
      4'b1000: n6316 = 1'b0;
      4'b0100: n6316 = 1'b0;
      4'b0010: n6316 = 1'b1;
      4'b0001: n6316 = 1'b0;
      default: n6316 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6302)
      4'b1000: n6320 = 3'b111;
      4'b0100: n6320 = 3'b010;
      4'b0010: n6320 = 3'b111;
      4'b0001: n6320 = 3'b010;
      default: n6320 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6302)
      4'b1000: n6323 = 1'b0;
      4'b0100: n6323 = 1'b1;
      4'b0010: n6323 = 1'b0;
      4'b0001: n6323 = 1'b0;
      default: n6323 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6302)
      4'b1000: n6326 = 1'b0;
      4'b0100: n6326 = 1'b1;
      4'b0010: n6326 = 1'b0;
      4'b0001: n6326 = 1'b0;
      default: n6326 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1856:33 */
  always @*
    case (n6302)
      4'b1000: n6329 = 1'b1;
      4'b0100: n6329 = 1'b0;
      4'b0010: n6329 = 1'b0;
      4'b0001: n6329 = 1'b0;
      default: n6329 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1853:25 */
  assign n6331 = ir == 8'b01100111;
  /*# t80_mcode.vhd:1877:38 */
  assign n6332 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1878:33 */
  assign n6334 = n6332 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1880:33 */
  assign n6336 = n6332 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1884:33 */
  assign n6338 = n6332 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1877:33 */
  assign n6339 = {n6338, n6336, n6334};
  /*# t80_mcode.vhd:1877:33 */
  always @*
    case (n6339)
      3'b100: n6343 = 4'b0111;
      3'b010: n6343 = 4'b0111;
      3'b001: n6343 = 4'b0000;
      default: n6343 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1877:33 */
  always @*
    case (n6339)
      3'b100: n6347 = 3'b111;
      3'b010: n6347 = 3'b101;
      3'b001: n6347 = 3'b101;
      default: n6347 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1877:33 */
  always @*
    case (n6339)
      3'b100: n6350 = 1'b1;
      3'b010: n6350 = 1'b0;
      3'b001: n6350 = 1'b0;
      default: n6350 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1877:33 */
  always @*
    case (n6339)
      3'b100: n6353 = 1'b0;
      3'b010: n6353 = 1'b1;
      3'b001: n6353 = 1'b0;
      default: n6353 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1877:33 */
  always @*
    case (n6339)
      3'b100: n6356 = 1'b1;
      3'b010: n6356 = 1'b0;
      3'b001: n6356 = 1'b0;
      default: n6356 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1877:33 */
  always @*
    case (n6339)
      3'b100: n6359 = 1'b1;
      3'b010: n6359 = 1'b0;
      3'b001: n6359 = 1'b0;
      default: n6359 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1874:25 */
  assign n6361 = ir == 8'b01000101;
  /*# t80_mcode.vhd:1874:40 */
  assign n6363 = ir == 8'b01001101;
  /*# t80_mcode.vhd:1874:40 */
  assign n6364 = n6361 | n6363;
  /*# t80_mcode.vhd:1874:51 */
  assign n6366 = ir == 8'b01010101;
  /*# t80_mcode.vhd:1874:51 */
  assign n6367 = n6364 | n6366;
  /*# t80_mcode.vhd:1874:62 */
  assign n6369 = ir == 8'b01011101;
  /*# t80_mcode.vhd:1874:62 */
  assign n6370 = n6367 | n6369;
  /*# t80_mcode.vhd:1874:73 */
  assign n6372 = ir == 8'b01100101;
  /*# t80_mcode.vhd:1874:73 */
  assign n6373 = n6370 | n6372;
  /*# t80_mcode.vhd:1874:84 */
  assign n6375 = ir == 8'b01101101;
  /*# t80_mcode.vhd:1874:84 */
  assign n6376 = n6373 | n6375;
  /*# t80_mcode.vhd:1874:95 */
  assign n6378 = ir == 8'b01110101;
  /*# t80_mcode.vhd:1874:95 */
  assign n6379 = n6376 | n6378;
  /*# t80_mcode.vhd:1874:106 */
  assign n6381 = ir == 8'b01111101;
  /*# t80_mcode.vhd:1874:106 */
  assign n6382 = n6379 | n6381;
  /*# t80_mcode.vhd:1894:38 */
  assign n6383 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1895:33 */
  assign n6385 = n6383 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1900:46 */
  assign n6386 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1900:59 */
  assign n6388 = n6386 != 3'b110;
  /*# t80_mcode.vhd:1902:78 */
  assign n6389 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1900:41 */
  assign n6392 = n6388 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1900:41 */
  assign n6394 = n6388 ? n6389 : 3'b000;
  /*# t80_mcode.vhd:1898:33 */
  assign n6396 = n6383 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1894:33 */
  assign n6397 = {n6396, n6385};
  /*# t80_mcode.vhd:1894:33 */
  always @*
    case (n6397)
      2'b10: n6399 = n6392;
      2'b01: n6399 = 1'b0;
      default: n6399 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1894:33 */
  always @*
    case (n6397)
      2'b10: n6401 = n6394;
      2'b01: n6401 = 3'b000;
      default: n6401 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1894:33 */
  always @*
    case (n6397)
      2'b10: n6404 = 3'b111;
      2'b01: n6404 = 3'b000;
      default: n6404 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1894:33 */
  always @*
    case (n6397)
      2'b10: n6407 = 1'b1;
      2'b01: n6407 = 1'b0;
      default: n6407 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1894:33 */
  always @*
    case (n6397)
      2'b10: n6410 = 1'b1;
      2'b01: n6410 = 1'b0;
      default: n6410 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1894:33 */
  always @*
    case (n6397)
      2'b10: n6413 = 2'b00;
      2'b01: n6413 = 2'b01;
      default: n6413 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1891:25 */
  assign n6415 = ir == 8'b01000000;
  /*# t80_mcode.vhd:1891:40 */
  assign n6417 = ir == 8'b01001000;
  /*# t80_mcode.vhd:1891:40 */
  assign n6418 = n6415 | n6417;
  /*# t80_mcode.vhd:1891:51 */
  assign n6420 = ir == 8'b01010000;
  /*# t80_mcode.vhd:1891:51 */
  assign n6421 = n6418 | n6420;
  /*# t80_mcode.vhd:1891:62 */
  assign n6423 = ir == 8'b01011000;
  /*# t80_mcode.vhd:1891:62 */
  assign n6424 = n6421 | n6423;
  /*# t80_mcode.vhd:1891:73 */
  assign n6426 = ir == 8'b01100000;
  /*# t80_mcode.vhd:1891:73 */
  assign n6427 = n6424 | n6426;
  /*# t80_mcode.vhd:1891:84 */
  assign n6429 = ir == 8'b01101000;
  /*# t80_mcode.vhd:1891:84 */
  assign n6430 = n6427 | n6429;
  /*# t80_mcode.vhd:1891:95 */
  assign n6432 = ir == 8'b01110000;
  /*# t80_mcode.vhd:1891:95 */
  assign n6433 = n6430 | n6432;
  /*# t80_mcode.vhd:1891:106 */
  assign n6435 = ir == 8'b01111000;
  /*# t80_mcode.vhd:1891:106 */
  assign n6436 = n6433 | n6435;
  /*# t80_mcode.vhd:1911:38 */
  assign n6437 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1915:70 */
  assign n6438 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1916:46 */
  assign n6439 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1916:59 */
  assign n6441 = n6439 == 3'b110;
  /*# t80_mcode.vhd:1916:41 */
  assign n6444 = n6441 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1912:33 */
  assign n6446 = n6437 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1919:33 */
  assign n6448 = n6437 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1911:33 */
  assign n6449 = {n6448, n6446};
  /*# t80_mcode.vhd:1911:33 */
  always @*
    case (n6449)
      2'b10: n6451 = 3'b000;
      2'b01: n6451 = n6438;
      default: n6451 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1911:33 */
  always @*
    case (n6449)
      2'b10: n6453 = 1'b0;
      2'b01: n6453 = n6444;
      default: n6453 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1911:33 */
  always @*
    case (n6449)
      2'b10: n6456 = 3'b111;
      2'b01: n6456 = 3'b000;
      default: n6456 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1911:33 */
  always @*
    case (n6449)
      2'b10: n6459 = 1'b1;
      2'b01: n6459 = 1'b0;
      default: n6459 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1911:33 */
  always @*
    case (n6449)
      2'b10: n6462 = 2'b00;
      2'b01: n6462 = 2'b01;
      default: n6462 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1911:33 */
  always @*
    case (n6449)
      2'b10: n6465 = 1'b1;
      2'b01: n6465 = 1'b0;
      default: n6465 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1907:25 */
  assign n6467 = ir == 8'b01000001;
  /*# t80_mcode.vhd:1907:40 */
  assign n6469 = ir == 8'b01001001;
  /*# t80_mcode.vhd:1907:40 */
  assign n6470 = n6467 | n6469;
  /*# t80_mcode.vhd:1907:51 */
  assign n6472 = ir == 8'b01010001;
  /*# t80_mcode.vhd:1907:51 */
  assign n6473 = n6470 | n6472;
  /*# t80_mcode.vhd:1907:62 */
  assign n6475 = ir == 8'b01011001;
  /*# t80_mcode.vhd:1907:62 */
  assign n6476 = n6473 | n6475;
  /*# t80_mcode.vhd:1907:73 */
  assign n6478 = ir == 8'b01100001;
  /*# t80_mcode.vhd:1907:73 */
  assign n6479 = n6476 | n6478;
  /*# t80_mcode.vhd:1907:84 */
  assign n6481 = ir == 8'b01101001;
  /*# t80_mcode.vhd:1907:84 */
  assign n6482 = n6479 | n6481;
  /*# t80_mcode.vhd:1907:95 */
  assign n6484 = ir == 8'b01110001;
  /*# t80_mcode.vhd:1907:95 */
  assign n6485 = n6482 | n6484;
  /*# t80_mcode.vhd:1907:106 */
  assign n6487 = ir == 8'b01111001;
  /*# t80_mcode.vhd:1907:106 */
  assign n6488 = n6485 | n6487;
  /*# t80_mcode.vhd:1927:38 */
  assign n6489 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1937:59 */
  assign n6490 = ir[3]; // extract
  /*# t80_mcode.vhd:1928:33 */
  assign n6492 = n6489 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1938:33 */
  assign n6494 = n6489 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1943:46 */
  assign n6495 = ir[3]; // extract
  /*# t80_mcode.vhd:1943:50 */
  assign n6496 = ~n6495;
  /*# t80_mcode.vhd:1943:41 */
  assign n6499 = n6496 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1942:33 */
  assign n6501 = n6489 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1950:33 */
  assign n6503 = n6489 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1927:33 */
  assign n6504 = {n6503, n6501, n6494, n6492};
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6504)
      4'b1000: n6507 = 3'b101;
      4'b0100: n6507 = n1987;
      4'b0010: n6507 = n1987;
      4'b0001: n6507 = 3'b101;
      default: n6507 = n1987;
    endcase
  /*# t80_mcode.vhd:1943:41 */
  assign n6508 = n6499[2:0]; // extract
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6504)
      4'b1000: n6510 = 3'b000;
      4'b0100: n6510 = n6508;
      4'b0010: n6510 = 3'b000;
      4'b0001: n6510 = 3'b000;
      default: n6510 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1943:41 */
  assign n6511 = n6499[3]; // extract
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6504)
      4'b1000: n6513 = 1'b0;
      4'b0100: n6513 = n6511;
      4'b0010: n6513 = 1'b0;
      4'b0001: n6513 = n6490;
      default: n6513 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6504)
      4'b1000: n6516 = 1'b0;
      4'b0100: n6516 = 1'b0;
      4'b0010: n6516 = 1'b0;
      4'b0001: n6516 = 1'b1;
      default: n6516 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6504)
      4'b1000: n6519 = 4'b0000;
      4'b0100: n6519 = 4'b0000;
      4'b0010: n6519 = 4'b0000;
      4'b0001: n6519 = 4'b0000;
      default: n6519 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6504)
      4'b1000: n6523 = 4'b0000;
      4'b0100: n6523 = 4'b0000;
      4'b0010: n6523 = 4'b0110;
      4'b0001: n6523 = 4'b1010;
      default: n6523 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6504)
      4'b1000: n6525 = n1990;
      4'b0100: n6525 = n1990;
      4'b0010: n6525 = n1990;
      4'b0001: n6525 = 4'b0010;
      default: n6525 = n1990;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6504)
      4'b1000: n6528 = 1'b0;
      4'b0100: n6528 = 1'b0;
      4'b0010: n6528 = 1'b0;
      4'b0001: n6528 = 1'b1;
      default: n6528 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6504)
      4'b1000: n6532 = 3'b111;
      4'b0100: n6532 = 3'b111;
      4'b0010: n6532 = 3'b010;
      4'b0001: n6532 = 3'b000;
      default: n6532 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6504)
      4'b1000: n6535 = 1'b0;
      4'b0100: n6535 = 1'b0;
      4'b0010: n6535 = 1'b1;
      4'b0001: n6535 = 1'b0;
      default: n6535 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6504)
      4'b1000: n6538 = 1'b0;
      4'b0100: n6538 = 1'b1;
      4'b0010: n6538 = 1'b0;
      4'b0001: n6538 = 1'b0;
      default: n6538 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6504)
      4'b1000: n6541 = 2'b00;
      4'b0100: n6541 = 2'b00;
      4'b0010: n6541 = 2'b00;
      4'b0001: n6541 = 2'b11;
      default: n6541 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6504)
      4'b1000: n6544 = 1'b1;
      4'b0100: n6544 = 1'b0;
      4'b0010: n6544 = 1'b0;
      4'b0001: n6544 = 1'b0;
      default: n6544 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  always @*
    case (n6504)
      4'b1000: n6547 = 1'b0;
      4'b0100: n6547 = 1'b1;
      4'b0010: n6547 = 1'b0;
      4'b0001: n6547 = 1'b0;
      default: n6547 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1924:25 */
  assign n6549 = ir == 8'b10100010;
  /*# t80_mcode.vhd:1924:41 */
  assign n6551 = ir == 8'b10101010;
  /*# t80_mcode.vhd:1924:41 */
  assign n6552 = n6549 | n6551;
  /*# t80_mcode.vhd:1924:54 */
  assign n6554 = ir == 8'b10110010;
  /*# t80_mcode.vhd:1924:54 */
  assign n6555 = n6552 | n6554;
  /*# t80_mcode.vhd:1924:67 */
  assign n6557 = ir == 8'b10111010;
  /*# t80_mcode.vhd:1924:67 */
  assign n6558 = n6555 | n6557;
  /*# t80_mcode.vhd:1958:38 */
  assign n6559 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1959:33 */
  assign n6561 = n6559 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1971:59 */
  assign n6562 = ir[3]; // extract
  /*# t80_mcode.vhd:1967:33 */
  assign n6564 = n6559 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1973:46 */
  assign n6565 = ir[3]; // extract
  /*# t80_mcode.vhd:1973:50 */
  assign n6566 = ~n6565;
  /*# t80_mcode.vhd:1973:41 */
  assign n6569 = n6566 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1972:33 */
  assign n6571 = n6559 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1981:33 */
  assign n6573 = n6559 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1958:33 */
  assign n6574 = {n6573, n6571, n6564, n6561};
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6574)
      4'b1000: n6577 = 3'b101;
      4'b0100: n6577 = n1987;
      4'b0010: n6577 = n1987;
      4'b0001: n6577 = 3'b101;
      default: n6577 = n1987;
    endcase
  /*# t80_mcode.vhd:1973:41 */
  assign n6578 = n6569[2:0]; // extract
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6574)
      4'b1000: n6580 = 3'b000;
      4'b0100: n6580 = n6578;
      4'b0010: n6580 = 3'b000;
      4'b0001: n6580 = 3'b000;
      default: n6580 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1973:41 */
  assign n6581 = n6569[3]; // extract
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6574)
      4'b1000: n6583 = 1'b0;
      4'b0100: n6583 = n6581;
      4'b0010: n6583 = n6562;
      4'b0001: n6583 = 1'b0;
      default: n6583 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6574)
      4'b1000: n6586 = 1'b0;
      4'b0100: n6586 = 1'b0;
      4'b0010: n6586 = 1'b0;
      4'b0001: n6586 = 1'b1;
      default: n6586 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6574)
      4'b1000: n6589 = 4'b0000;
      4'b0100: n6589 = 4'b0000;
      4'b0010: n6589 = 4'b0000;
      4'b0001: n6589 = 4'b0000;
      default: n6589 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6574)
      4'b1000: n6593 = 4'b0000;
      4'b0100: n6593 = 4'b0000;
      4'b0010: n6593 = 4'b0110;
      4'b0001: n6593 = 4'b1010;
      default: n6593 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6574)
      4'b1000: n6595 = n1990;
      4'b0100: n6595 = n1990;
      4'b0010: n6595 = n1990;
      4'b0001: n6595 = 4'b0010;
      default: n6595 = n1990;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6574)
      4'b1000: n6598 = 1'b0;
      4'b0100: n6598 = 1'b0;
      4'b0010: n6598 = 1'b0;
      4'b0001: n6598 = 1'b1;
      default: n6598 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6574)
      4'b1000: n6602 = 3'b111;
      4'b0100: n6602 = 3'b111;
      4'b0010: n6602 = 3'b000;
      4'b0001: n6602 = 3'b010;
      default: n6602 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6574)
      4'b1000: n6605 = 1'b0;
      4'b0100: n6605 = 1'b1;
      4'b0010: n6605 = 1'b0;
      4'b0001: n6605 = 1'b0;
      default: n6605 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6574)
      4'b1000: n6608 = 1'b0;
      4'b0100: n6608 = 1'b1;
      4'b0010: n6608 = 1'b0;
      4'b0001: n6608 = 1'b0;
      default: n6608 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6574)
      4'b1000: n6611 = 2'b00;
      4'b0100: n6611 = 2'b00;
      4'b0010: n6611 = 2'b11;
      4'b0001: n6611 = 2'b00;
      default: n6611 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6574)
      4'b1000: n6614 = 1'b1;
      4'b0100: n6614 = 1'b0;
      4'b0010: n6614 = 1'b0;
      4'b0001: n6614 = 1'b0;
      default: n6614 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1958:33 */
  always @*
    case (n6574)
      4'b1000: n6617 = 1'b0;
      4'b0100: n6617 = 1'b1;
      4'b0010: n6617 = 1'b0;
      4'b0001: n6617 = 1'b0;
      default: n6617 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1955:25 */
  assign n6619 = ir == 8'b10100011;
  /*# t80_mcode.vhd:1955:41 */
  assign n6621 = ir == 8'b10101011;
  /*# t80_mcode.vhd:1955:41 */
  assign n6622 = n6619 | n6621;
  /*# t80_mcode.vhd:1955:54 */
  assign n6624 = ir == 8'b10110011;
  /*# t80_mcode.vhd:1955:54 */
  assign n6625 = n6622 | n6624;
  /*# t80_mcode.vhd:1955:67 */
  assign n6627 = ir == 8'b10111011;
  /*# t80_mcode.vhd:1955:67 */
  assign n6628 = n6625 | n6627;
  /*# t80_mcode.vhd:1986:25 */
  assign n6630 = ir == 8'b11000001;
  /*# t80_mcode.vhd:1986:40 */
  assign n6632 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1986:40 */
  assign n6633 = n6630 | n6632;
  /*# t80_mcode.vhd:1986:51 */
  assign n6635 = ir == 8'b11010001;
  /*# t80_mcode.vhd:1986:51 */
  assign n6636 = n6633 | n6635;
  /*# t80_mcode.vhd:1986:62 */
  assign n6638 = ir == 8'b11011001;
  /*# t80_mcode.vhd:1986:62 */
  assign n6639 = n6636 | n6638;
  /*# t80_mcode.vhd:2003:25 */
  assign n6641 = ir == 8'b11000011;
  /*# t80_mcode.vhd:2003:40 */
  assign n6643 = ir == 8'b11110011;
  /*# t80_mcode.vhd:2003:40 */
  assign n6644 = n6641 | n6643;
  /*# t80_mcode.vhd:1577:25 */
  assign n6645 = {n6644, n6639, n6628, n6558, n6488, n6436, n6382, n6331, n6290, n6249, n6164, n6079, n6074, n6069, n6058, n6035, n5979, n5921, n5859, n5791, n5789, n5787, n5785, n5783, n5778};
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6661 = 3'b001;
      25'b0100000000000000000000000: n6661 = 3'b001;
      25'b0010000000000000000000000: n6661 = 3'b100;
      25'b0001000000000000000000000: n6661 = 3'b100;
      25'b0000100000000000000000000: n6661 = 3'b010;
      25'b0000010000000000000000000: n6661 = 3'b010;
      25'b0000001000000000000000000: n6661 = 3'b011;
      25'b0000000100000000000000000: n6661 = 3'b100;
      25'b0000000010000000000000000: n6661 = 3'b100;
      25'b0000000001000000000000000: n6661 = 3'b011;
      25'b0000000000100000000000000: n6661 = 3'b011;
      25'b0000000000010000000000000: n6661 = 3'b001;
      25'b0000000000001000000000000: n6661 = 3'b001;
      25'b0000000000000100000000000: n6661 = 3'b001;
      25'b0000000000000010000000000: n6661 = 3'b001;
      25'b0000000000000001000000000: n6661 = 3'b100;
      25'b0000000000000000100000000: n6661 = 3'b100;
      25'b0000000000000000010000000: n6661 = 3'b101;
      25'b0000000000000000001000000: n6661 = 3'b101;
      25'b0000000000000000000100000: n6661 = 3'b001;
      25'b0000000000000000000010000: n6661 = 3'b001;
      25'b0000000000000000000001000: n6661 = 3'b001;
      25'b0000000000000000000000100: n6661 = 3'b001;
      25'b0000000000000000000000010: n6661 = 3'b001;
      25'b0000000000000000000000001: n6661 = 3'b001;
      default: n6661 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6667 = n1987;
      25'b0100000000000000000000000: n6667 = n1987;
      25'b0010000000000000000000000: n6667 = n6577;
      25'b0001000000000000000000000: n6667 = n6507;
      25'b0000100000000000000000000: n6667 = n1987;
      25'b0000010000000000000000000: n6667 = n1987;
      25'b0000001000000000000000000: n6667 = n1987;
      25'b0000000100000000000000000: n6667 = n6304;
      25'b0000000010000000000000000: n6667 = n6263;
      25'b0000000001000000000000000: n6667 = n6212;
      25'b0000000000100000000000000: n6667 = n6127;
      25'b0000000000010000000000000: n6667 = n1987;
      25'b0000000000001000000000000: n6667 = n1987;
      25'b0000000000000100000000000: n6667 = n1987;
      25'b0000000000000010000000000: n6667 = n1987;
      25'b0000000000000001000000000: n6667 = n5998;
      25'b0000000000000000100000000: n6667 = n5945;
      25'b0000000000000000010000000: n6667 = n1987;
      25'b0000000000000000001000000: n6667 = n1987;
      25'b0000000000000000000100000: n6667 = 3'b101;
      25'b0000000000000000000010000: n6667 = 3'b101;
      25'b0000000000000000000001000: n6667 = 3'b101;
      25'b0000000000000000000000100: n6667 = 3'b101;
      25'b0000000000000000000000010: n6667 = n1987;
      25'b0000000000000000000000001: n6667 = n1987;
      default: n6667 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6670 = 1'b0;
      25'b0100000000000000000000000: n6670 = 1'b0;
      25'b0010000000000000000000000: n6670 = 1'b0;
      25'b0001000000000000000000000: n6670 = 1'b0;
      25'b0000100000000000000000000: n6670 = 1'b0;
      25'b0000010000000000000000000: n6670 = 1'b0;
      25'b0000001000000000000000000: n6670 = 1'b0;
      25'b0000000100000000000000000: n6670 = 1'b0;
      25'b0000000010000000000000000: n6670 = 1'b0;
      25'b0000000001000000000000000: n6670 = 1'b0;
      25'b0000000000100000000000000: n6670 = 1'b0;
      25'b0000000000010000000000000: n6670 = 1'b0;
      25'b0000000000001000000000000: n6670 = 1'b0;
      25'b0000000000000100000000000: n6670 = 1'b0;
      25'b0000000000000010000000000: n6670 = 1'b0;
      25'b0000000000000001000000000: n6670 = 1'b0;
      25'b0000000000000000100000000: n6670 = 1'b0;
      25'b0000000000000000010000000: n6670 = n5891;
      25'b0000000000000000001000000: n6670 = n5827;
      25'b0000000000000000000100000: n6670 = 1'b0;
      25'b0000000000000000000010000: n6670 = 1'b0;
      25'b0000000000000000000001000: n6670 = 1'b0;
      25'b0000000000000000000000100: n6670 = 1'b0;
      25'b0000000000000000000000010: n6670 = 1'b0;
      25'b0000000000000000000000001: n6670 = 1'b0;
      default: n6670 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6673 = 1'b0;
      25'b0100000000000000000000000: n6673 = 1'b0;
      25'b0010000000000000000000000: n6673 = 1'b0;
      25'b0001000000000000000000000: n6673 = 1'b0;
      25'b0000100000000000000000000: n6673 = 1'b0;
      25'b0000010000000000000000000: n6673 = 1'b0;
      25'b0000001000000000000000000: n6673 = 1'b0;
      25'b0000000100000000000000000: n6673 = 1'b0;
      25'b0000000010000000000000000: n6673 = 1'b0;
      25'b0000000001000000000000000: n6673 = 1'b0;
      25'b0000000000100000000000000: n6673 = 1'b0;
      25'b0000000000010000000000000: n6673 = 1'b0;
      25'b0000000000001000000000000: n6673 = 1'b0;
      25'b0000000000000100000000000: n6673 = 1'b0;
      25'b0000000000000010000000000: n6673 = 1'b0;
      25'b0000000000000001000000000: n6673 = 1'b0;
      25'b0000000000000000100000000: n6673 = 1'b0;
      25'b0000000000000000010000000: n6673 = n5894;
      25'b0000000000000000001000000: n6673 = n5830;
      25'b0000000000000000000100000: n6673 = 1'b0;
      25'b0000000000000000000010000: n6673 = 1'b0;
      25'b0000000000000000000001000: n6673 = 1'b0;
      25'b0000000000000000000000100: n6673 = 1'b0;
      25'b0000000000000000000000010: n6673 = 1'b0;
      25'b0000000000000000000000001: n6673 = 1'b0;
      default: n6673 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  assign n6674 = n5948[2:0]; // extract
  /*# t80_mcode.vhd:1724:33 */
  assign n6675 = n6001[2:0]; // extract
  /*# t80_mcode.vhd:1877:33 */
  assign n6676 = n6343[2:0]; // extract
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6679 = 3'b000;
      25'b0100000000000000000000000: n6679 = 3'b000;
      25'b0010000000000000000000000: n6679 = n6580;
      25'b0001000000000000000000000: n6679 = n6510;
      25'b0000100000000000000000000: n6679 = 3'b000;
      25'b0000010000000000000000000: n6679 = 3'b000;
      25'b0000001000000000000000000: n6679 = n6676;
      25'b0000000100000000000000000: n6679 = 3'b000;
      25'b0000000010000000000000000: n6679 = 3'b000;
      25'b0000000001000000000000000: n6679 = 3'b000;
      25'b0000000000100000000000000: n6679 = 3'b000;
      25'b0000000000010000000000000: n6679 = 3'b000;
      25'b0000000000001000000000000: n6679 = 3'b000;
      25'b0000000000000100000000000: n6679 = 3'b000;
      25'b0000000000000010000000000: n6679 = 3'b000;
      25'b0000000000000001000000000: n6679 = n6675;
      25'b0000000000000000100000000: n6679 = n6674;
      25'b0000000000000000010000000: n6679 = 3'b000;
      25'b0000000000000000001000000: n6679 = 3'b000;
      25'b0000000000000000000100000: n6679 = 3'b000;
      25'b0000000000000000000010000: n6679 = 3'b000;
      25'b0000000000000000000001000: n6679 = 3'b000;
      25'b0000000000000000000000100: n6679 = 3'b000;
      25'b0000000000000000000000010: n6679 = 3'b000;
      25'b0000000000000000000000001: n6679 = 3'b000;
      default: n6679 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1693:33 */
  assign n6680 = n5948[3]; // extract
  /*# t80_mcode.vhd:1724:33 */
  assign n6681 = n6001[3]; // extract
  /*# t80_mcode.vhd:1877:33 */
  assign n6682 = n6343[3]; // extract
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6685 = 1'b0;
      25'b0100000000000000000000000: n6685 = 1'b0;
      25'b0010000000000000000000000: n6685 = n6583;
      25'b0001000000000000000000000: n6685 = n6513;
      25'b0000100000000000000000000: n6685 = 1'b0;
      25'b0000010000000000000000000: n6685 = 1'b0;
      25'b0000001000000000000000000: n6685 = n6682;
      25'b0000000100000000000000000: n6685 = 1'b0;
      25'b0000000010000000000000000: n6685 = 1'b0;
      25'b0000000001000000000000000: n6685 = 1'b0;
      25'b0000000000100000000000000: n6685 = 1'b0;
      25'b0000000000010000000000000: n6685 = 1'b0;
      25'b0000000000001000000000000: n6685 = 1'b0;
      25'b0000000000000100000000000: n6685 = 1'b0;
      25'b0000000000000010000000000: n6685 = 1'b0;
      25'b0000000000000001000000000: n6685 = n6681;
      25'b0000000000000000100000000: n6685 = n6680;
      25'b0000000000000000010000000: n6685 = 1'b0;
      25'b0000000000000000001000000: n6685 = 1'b0;
      25'b0000000000000000000100000: n6685 = 1'b0;
      25'b0000000000000000000010000: n6685 = 1'b0;
      25'b0000000000000000000001000: n6685 = 1'b0;
      25'b0000000000000000000000100: n6685 = 1'b0;
      25'b0000000000000000000000010: n6685 = 1'b0;
      25'b0000000000000000000000001: n6685 = 1'b0;
      default: n6685 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6688 = 1'b0;
      25'b0100000000000000000000000: n6688 = 1'b0;
      25'b0010000000000000000000000: n6688 = n6586;
      25'b0001000000000000000000000: n6688 = n6516;
      25'b0000100000000000000000000: n6688 = 1'b0;
      25'b0000010000000000000000000: n6688 = n6399;
      25'b0000001000000000000000000: n6688 = 1'b0;
      25'b0000000100000000000000000: n6688 = n6307;
      25'b0000000010000000000000000: n6688 = n6266;
      25'b0000000001000000000000000: n6688 = n6216;
      25'b0000000000100000000000000: n6688 = n6131;
      25'b0000000000010000000000000: n6688 = 1'b0;
      25'b0000000000001000000000000: n6688 = 1'b0;
      25'b0000000000000100000000000: n6688 = 1'b0;
      25'b0000000000000010000000000: n6688 = 1'b0;
      25'b0000000000000001000000000: n6688 = 1'b0;
      25'b0000000000000000100000000: n6688 = 1'b0;
      25'b0000000000000000010000000: n6688 = 1'b0;
      25'b0000000000000000001000000: n6688 = n5834;
      25'b0000000000000000000100000: n6688 = 1'b0;
      25'b0000000000000000000010000: n6688 = 1'b0;
      25'b0000000000000000000001000: n6688 = 1'b0;
      25'b0000000000000000000000100: n6688 = 1'b0;
      25'b0000000000000000000000010: n6688 = 1'b0;
      25'b0000000000000000000000001: n6688 = 1'b0;
      default: n6688 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6692 = 1'b0;
      25'b0100000000000000000000000: n6692 = 1'b0;
      25'b0010000000000000000000000: n6692 = 1'b0;
      25'b0001000000000000000000000: n6692 = 1'b0;
      25'b0000100000000000000000000: n6692 = 1'b0;
      25'b0000010000000000000000000: n6692 = 1'b0;
      25'b0000001000000000000000000: n6692 = 1'b0;
      25'b0000000100000000000000000: n6692 = 1'b0;
      25'b0000000010000000000000000: n6692 = 1'b0;
      25'b0000000001000000000000000: n6692 = 1'b0;
      25'b0000000000100000000000000: n6692 = 1'b0;
      25'b0000000000010000000000000: n6692 = 1'b0;
      25'b0000000000001000000000000: n6692 = 1'b0;
      25'b0000000000000100000000000: n6692 = 1'b0;
      25'b0000000000000010000000000: n6692 = 1'b1;
      25'b0000000000000001000000000: n6692 = 1'b0;
      25'b0000000000000000100000000: n6692 = 1'b0;
      25'b0000000000000000010000000: n6692 = 1'b0;
      25'b0000000000000000001000000: n6692 = 1'b0;
      25'b0000000000000000000100000: n6692 = 1'b0;
      25'b0000000000000000000010000: n6692 = 1'b0;
      25'b0000000000000000000001000: n6692 = 1'b0;
      25'b0000000000000000000000100: n6692 = 1'b0;
      25'b0000000000000000000000010: n6692 = 1'b0;
      25'b0000000000000000000000001: n6692 = 1'b0;
      default: n6692 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  assign n6694 = n6519[2:0]; // extract
  /*# t80_mcode.vhd:1958:33 */
  assign n6695 = n6589[2:0]; // extract
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6698 = 3'b000;
      25'b0100000000000000000000000: n6698 = 3'b000;
      25'b0010000000000000000000000: n6698 = n6695;
      25'b0001000000000000000000000: n6698 = n6694;
      25'b0000100000000000000000000: n6698 = 3'b000;
      25'b0000010000000000000000000: n6698 = n6401;
      25'b0000001000000000000000000: n6698 = 3'b000;
      25'b0000000100000000000000000: n6698 = n6309;
      25'b0000000010000000000000000: n6698 = n6268;
      25'b0000000001000000000000000: n6698 = n6218;
      25'b0000000000100000000000000: n6698 = n6133;
      25'b0000000000010000000000000: n6698 = 3'b000;
      25'b0000000000001000000000000: n6698 = 3'b000;
      25'b0000000000000100000000000: n6698 = 3'b000;
      25'b0000000000000010000000000: n6698 = 3'b010;
      25'b0000000000000001000000000: n6698 = n6003;
      25'b0000000000000000100000000: n6698 = n5950;
      25'b0000000000000000010000000: n6698 = 3'b000;
      25'b0000000000000000001000000: n6698 = n5836;
      25'b0000000000000000000100000: n6698 = 3'b000;
      25'b0000000000000000000010000: n6698 = 3'b000;
      25'b0000000000000000000001000: n6698 = 3'b000;
      25'b0000000000000000000000100: n6698 = 3'b000;
      25'b0000000000000000000000010: n6698 = 3'b000;
      25'b0000000000000000000000001: n6698 = 3'b000;
      default: n6698 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1927:33 */
  assign n6700 = n6519[3]; // extract
  /*# t80_mcode.vhd:1958:33 */
  assign n6701 = n6589[3]; // extract
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6704 = 1'b0;
      25'b0100000000000000000000000: n6704 = 1'b0;
      25'b0010000000000000000000000: n6704 = n6701;
      25'b0001000000000000000000000: n6704 = n6700;
      25'b0000100000000000000000000: n6704 = 1'b0;
      25'b0000010000000000000000000: n6704 = 1'b0;
      25'b0000001000000000000000000: n6704 = 1'b0;
      25'b0000000100000000000000000: n6704 = 1'b0;
      25'b0000000010000000000000000: n6704 = 1'b0;
      25'b0000000001000000000000000: n6704 = 1'b0;
      25'b0000000000100000000000000: n6704 = 1'b0;
      25'b0000000000010000000000000: n6704 = 1'b0;
      25'b0000000000001000000000000: n6704 = 1'b0;
      25'b0000000000000100000000000: n6704 = 1'b0;
      25'b0000000000000010000000000: n6704 = 1'b1;
      25'b0000000000000001000000000: n6704 = 1'b0;
      25'b0000000000000000100000000: n6704 = 1'b0;
      25'b0000000000000000010000000: n6704 = 1'b0;
      25'b0000000000000000001000000: n6704 = n5838;
      25'b0000000000000000000100000: n6704 = 1'b0;
      25'b0000000000000000000010000: n6704 = 1'b0;
      25'b0000000000000000000001000: n6704 = 1'b0;
      25'b0000000000000000000000100: n6704 = 1'b0;
      25'b0000000000000000000000010: n6704 = 1'b0;
      25'b0000000000000000000000001: n6704 = 1'b0;
      default: n6704 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  assign n6705 = n5896[0]; // extract
  /*# t80_mcode.vhd:1693:33 */
  assign n6706 = n5953[0]; // extract
  /*# t80_mcode.vhd:1724:33 */
  assign n6707 = n6006[0]; // extract
  /*# t80_mcode.vhd:1835:33 */
  assign n6709 = n6270[0]; // extract
  /*# t80_mcode.vhd:1856:33 */
  assign n6710 = n6311[0]; // extract
  /*# t80_mcode.vhd:1911:33 */
  assign n6711 = n6451[0]; // extract
  /*# t80_mcode.vhd:1927:33 */
  assign n6712 = n6523[0]; // extract
  /*# t80_mcode.vhd:1958:33 */
  assign n6713 = n6593[0]; // extract
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6716 = 1'b0;
      25'b0100000000000000000000000: n6716 = 1'b0;
      25'b0010000000000000000000000: n6716 = n6713;
      25'b0001000000000000000000000: n6716 = n6712;
      25'b0000100000000000000000000: n6716 = n6711;
      25'b0000010000000000000000000: n6716 = 1'b0;
      25'b0000001000000000000000000: n6716 = 1'b0;
      25'b0000000100000000000000000: n6716 = n6710;
      25'b0000000010000000000000000: n6716 = n6709;
      25'b0000000001000000000000000: n6716 = n6220;
      25'b0000000000100000000000000: n6716 = n6135;
      25'b0000000000010000000000000: n6716 = 1'b0;
      25'b0000000000001000000000000: n6716 = 1'b0;
      25'b0000000000000100000000000: n6716 = 1'b0;
      25'b0000000000000010000000000: n6716 = 1'b1;
      25'b0000000000000001000000000: n6716 = n6707;
      25'b0000000000000000100000000: n6716 = n6706;
      25'b0000000000000000010000000: n6716 = n6705;
      25'b0000000000000000001000000: n6716 = 1'b0;
      25'b0000000000000000000100000: n6716 = 1'b0;
      25'b0000000000000000000010000: n6716 = 1'b0;
      25'b0000000000000000000001000: n6716 = 1'b0;
      25'b0000000000000000000000100: n6716 = 1'b0;
      25'b0000000000000000000000010: n6716 = 1'b0;
      25'b0000000000000000000000001: n6716 = 1'b0;
      default: n6716 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  assign n6717 = n5896[2:1]; // extract
  /*# t80_mcode.vhd:1693:33 */
  assign n6718 = n5953[2:1]; // extract
  /*# t80_mcode.vhd:1724:33 */
  assign n6719 = n6006[2:1]; // extract
  /*# t80_mcode.vhd:1835:33 */
  assign n6721 = n6270[2:1]; // extract
  /*# t80_mcode.vhd:1856:33 */
  assign n6722 = n6311[2:1]; // extract
  /*# t80_mcode.vhd:1911:33 */
  assign n6723 = n6451[2:1]; // extract
  /*# t80_mcode.vhd:1927:33 */
  assign n6724 = n6523[2:1]; // extract
  /*# t80_mcode.vhd:1958:33 */
  assign n6725 = n6593[2:1]; // extract
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6728 = 2'b00;
      25'b0100000000000000000000000: n6728 = 2'b00;
      25'b0010000000000000000000000: n6728 = n6725;
      25'b0001000000000000000000000: n6728 = n6724;
      25'b0000100000000000000000000: n6728 = n6723;
      25'b0000010000000000000000000: n6728 = 2'b00;
      25'b0000001000000000000000000: n6728 = 2'b00;
      25'b0000000100000000000000000: n6728 = n6722;
      25'b0000000010000000000000000: n6728 = n6721;
      25'b0000000001000000000000000: n6728 = n6222;
      25'b0000000000100000000000000: n6728 = n6137;
      25'b0000000000010000000000000: n6728 = 2'b00;
      25'b0000000000001000000000000: n6728 = 2'b00;
      25'b0000000000000100000000000: n6728 = 2'b00;
      25'b0000000000000010000000000: n6728 = 2'b11;
      25'b0000000000000001000000000: n6728 = n6719;
      25'b0000000000000000100000000: n6728 = n6718;
      25'b0000000000000000010000000: n6728 = n6717;
      25'b0000000000000000001000000: n6728 = 2'b00;
      25'b0000000000000000000100000: n6728 = 2'b00;
      25'b0000000000000000000010000: n6728 = 2'b00;
      25'b0000000000000000000001000: n6728 = 2'b00;
      25'b0000000000000000000000100: n6728 = 2'b00;
      25'b0000000000000000000000010: n6728 = 2'b00;
      25'b0000000000000000000000001: n6728 = 2'b00;
      default: n6728 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1660:33 */
  assign n6729 = n5896[3]; // extract
  /*# t80_mcode.vhd:1693:33 */
  assign n6730 = n5953[3]; // extract
  /*# t80_mcode.vhd:1724:33 */
  assign n6731 = n6006[3]; // extract
  /*# t80_mcode.vhd:1927:33 */
  assign n6733 = n6523[3]; // extract
  /*# t80_mcode.vhd:1958:33 */
  assign n6734 = n6593[3]; // extract
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6737 = 1'b0;
      25'b0100000000000000000000000: n6737 = 1'b0;
      25'b0010000000000000000000000: n6737 = n6734;
      25'b0001000000000000000000000: n6737 = n6733;
      25'b0000100000000000000000000: n6737 = n6453;
      25'b0000010000000000000000000: n6737 = 1'b0;
      25'b0000001000000000000000000: n6737 = 1'b0;
      25'b0000000100000000000000000: n6737 = 1'b0;
      25'b0000000010000000000000000: n6737 = 1'b0;
      25'b0000000001000000000000000: n6737 = n6224;
      25'b0000000000100000000000000: n6737 = n6139;
      25'b0000000000010000000000000: n6737 = 1'b0;
      25'b0000000000001000000000000: n6737 = 1'b0;
      25'b0000000000000100000000000: n6737 = 1'b0;
      25'b0000000000000010000000000: n6737 = 1'b0;
      25'b0000000000000001000000000: n6737 = n6731;
      25'b0000000000000000100000000: n6737 = n6730;
      25'b0000000000000000010000000: n6737 = n6729;
      25'b0000000000000000001000000: n6737 = 1'b0;
      25'b0000000000000000000100000: n6737 = 1'b0;
      25'b0000000000000000000010000: n6737 = 1'b0;
      25'b0000000000000000000001000: n6737 = 1'b0;
      25'b0000000000000000000000100: n6737 = 1'b0;
      25'b0000000000000000000000010: n6737 = 1'b0;
      25'b0000000000000000000000001: n6737 = 1'b0;
      default: n6737 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6740 = n1990;
      25'b0100000000000000000000000: n6740 = n1990;
      25'b0010000000000000000000000: n6740 = n6595;
      25'b0001000000000000000000000: n6740 = n6525;
      25'b0000100000000000000000000: n6740 = n1990;
      25'b0000010000000000000000000: n6740 = n1990;
      25'b0000001000000000000000000: n6740 = n1990;
      25'b0000000100000000000000000: n6740 = n6313;
      25'b0000000010000000000000000: n6740 = n6272;
      25'b0000000001000000000000000: n6740 = n6227;
      25'b0000000000100000000000000: n6740 = n6142;
      25'b0000000000010000000000000: n6740 = n1990;
      25'b0000000000001000000000000: n6740 = n1990;
      25'b0000000000000100000000000: n6740 = n1990;
      25'b0000000000000010000000000: n6740 = 4'b0010;
      25'b0000000000000001000000000: n6740 = n6008;
      25'b0000000000000000100000000: n6740 = n5955;
      25'b0000000000000000010000000: n6740 = n1990;
      25'b0000000000000000001000000: n6740 = n1990;
      25'b0000000000000000000100000: n6740 = n1990;
      25'b0000000000000000000010000: n6740 = n1990;
      25'b0000000000000000000001000: n6740 = n1990;
      25'b0000000000000000000000100: n6740 = n1990;
      25'b0000000000000000000000010: n6740 = n1990;
      25'b0000000000000000000000001: n6740 = n1990;
      default: n6740 = 4'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6744 = 1'b0;
      25'b0100000000000000000000000: n6744 = 1'b0;
      25'b0010000000000000000000000: n6744 = n6598;
      25'b0001000000000000000000000: n6744 = n6528;
      25'b0000100000000000000000000: n6744 = 1'b0;
      25'b0000010000000000000000000: n6744 = 1'b0;
      25'b0000001000000000000000000: n6744 = 1'b0;
      25'b0000000100000000000000000: n6744 = n6316;
      25'b0000000010000000000000000: n6744 = n6275;
      25'b0000000001000000000000000: n6744 = n6231;
      25'b0000000000100000000000000: n6744 = n6146;
      25'b0000000000010000000000000: n6744 = 1'b0;
      25'b0000000000001000000000000: n6744 = 1'b0;
      25'b0000000000000100000000000: n6744 = 1'b0;
      25'b0000000000000010000000000: n6744 = 1'b1;
      25'b0000000000000001000000000: n6744 = n6011;
      25'b0000000000000000100000000: n6744 = 1'b0;
      25'b0000000000000000010000000: n6744 = 1'b0;
      25'b0000000000000000001000000: n6744 = 1'b0;
      25'b0000000000000000000100000: n6744 = 1'b0;
      25'b0000000000000000000010000: n6744 = 1'b0;
      25'b0000000000000000000001000: n6744 = 1'b0;
      25'b0000000000000000000000100: n6744 = 1'b0;
      25'b0000000000000000000000010: n6744 = 1'b0;
      25'b0000000000000000000000001: n6744 = 1'b0;
      default: n6744 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6747 = 1'b0;
      25'b0100000000000000000000000: n6747 = 1'b0;
      25'b0010000000000000000000000: n6747 = 1'b0;
      25'b0001000000000000000000000: n6747 = 1'b0;
      25'b0000100000000000000000000: n6747 = 1'b0;
      25'b0000010000000000000000000: n6747 = 1'b0;
      25'b0000001000000000000000000: n6747 = 1'b0;
      25'b0000000100000000000000000: n6747 = 1'b0;
      25'b0000000010000000000000000: n6747 = 1'b0;
      25'b0000000001000000000000000: n6747 = 1'b0;
      25'b0000000000100000000000000: n6747 = 1'b0;
      25'b0000000000010000000000000: n6747 = 1'b0;
      25'b0000000000001000000000000: n6747 = 1'b0;
      25'b0000000000000100000000000: n6747 = 1'b0;
      25'b0000000000000010000000000: n6747 = 1'b0;
      25'b0000000000000001000000000: n6747 = n6014;
      25'b0000000000000000100000000: n6747 = 1'b0;
      25'b0000000000000000010000000: n6747 = 1'b0;
      25'b0000000000000000001000000: n6747 = 1'b0;
      25'b0000000000000000000100000: n6747 = 1'b0;
      25'b0000000000000000000010000: n6747 = 1'b0;
      25'b0000000000000000000001000: n6747 = 1'b0;
      25'b0000000000000000000000100: n6747 = 1'b0;
      25'b0000000000000000000000010: n6747 = 1'b0;
      25'b0000000000000000000000001: n6747 = 1'b0;
      default: n6747 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6750 = 3'b111;
      25'b0100000000000000000000000: n6750 = 3'b111;
      25'b0010000000000000000000000: n6750 = n6602;
      25'b0001000000000000000000000: n6750 = n6532;
      25'b0000100000000000000000000: n6750 = n6456;
      25'b0000010000000000000000000: n6750 = n6404;
      25'b0000001000000000000000000: n6750 = n6347;
      25'b0000000100000000000000000: n6750 = n6320;
      25'b0000000010000000000000000: n6750 = n6279;
      25'b0000000001000000000000000: n6750 = 3'b111;
      25'b0000000000100000000000000: n6750 = 3'b111;
      25'b0000000000010000000000000: n6750 = 3'b111;
      25'b0000000000001000000000000: n6750 = 3'b111;
      25'b0000000000000100000000000: n6750 = 3'b111;
      25'b0000000000000010000000000: n6750 = 3'b111;
      25'b0000000000000001000000000: n6750 = n6017;
      25'b0000000000000000100000000: n6750 = n5959;
      25'b0000000000000000010000000: n6750 = n5900;
      25'b0000000000000000001000000: n6750 = n5842;
      25'b0000000000000000000100000: n6750 = 3'b111;
      25'b0000000000000000000010000: n6750 = 3'b111;
      25'b0000000000000000000001000: n6750 = 3'b111;
      25'b0000000000000000000000100: n6750 = 3'b111;
      25'b0000000000000000000000010: n6750 = 3'b111;
      25'b0000000000000000000000001: n6750 = 3'b111;
      default: n6750 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6753 = 1'b0;
      25'b0100000000000000000000000: n6753 = 1'b0;
      25'b0010000000000000000000000: n6753 = n6605;
      25'b0001000000000000000000000: n6753 = n6535;
      25'b0000100000000000000000000: n6753 = n6459;
      25'b0000010000000000000000000: n6753 = n6407;
      25'b0000001000000000000000000: n6753 = 1'b0;
      25'b0000000100000000000000000: n6753 = 1'b0;
      25'b0000000010000000000000000: n6753 = 1'b0;
      25'b0000000001000000000000000: n6753 = 1'b0;
      25'b0000000000100000000000000: n6753 = 1'b0;
      25'b0000000000010000000000000: n6753 = 1'b0;
      25'b0000000000001000000000000: n6753 = 1'b0;
      25'b0000000000000100000000000: n6753 = 1'b0;
      25'b0000000000000010000000000: n6753 = 1'b0;
      25'b0000000000000001000000000: n6753 = 1'b0;
      25'b0000000000000000100000000: n6753 = 1'b0;
      25'b0000000000000000010000000: n6753 = 1'b0;
      25'b0000000000000000001000000: n6753 = 1'b0;
      25'b0000000000000000000100000: n6753 = 1'b0;
      25'b0000000000000000000010000: n6753 = 1'b0;
      25'b0000000000000000000001000: n6753 = 1'b0;
      25'b0000000000000000000000100: n6753 = 1'b0;
      25'b0000000000000000000000010: n6753 = 1'b0;
      25'b0000000000000000000000001: n6753 = 1'b0;
      default: n6753 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6756 = 1'b0;
      25'b0100000000000000000000000: n6756 = 1'b0;
      25'b0010000000000000000000000: n6756 = 1'b0;
      25'b0001000000000000000000000: n6756 = 1'b0;
      25'b0000100000000000000000000: n6756 = 1'b0;
      25'b0000010000000000000000000: n6756 = 1'b0;
      25'b0000001000000000000000000: n6756 = n6350;
      25'b0000000100000000000000000: n6756 = 1'b0;
      25'b0000000010000000000000000: n6756 = 1'b0;
      25'b0000000001000000000000000: n6756 = 1'b0;
      25'b0000000000100000000000000: n6756 = 1'b0;
      25'b0000000000010000000000000: n6756 = 1'b0;
      25'b0000000000001000000000000: n6756 = 1'b0;
      25'b0000000000000100000000000: n6756 = 1'b0;
      25'b0000000000000010000000000: n6756 = 1'b0;
      25'b0000000000000001000000000: n6756 = 1'b0;
      25'b0000000000000000100000000: n6756 = 1'b0;
      25'b0000000000000000010000000: n6756 = 1'b0;
      25'b0000000000000000001000000: n6756 = 1'b0;
      25'b0000000000000000000100000: n6756 = 1'b0;
      25'b0000000000000000000010000: n6756 = 1'b0;
      25'b0000000000000000000001000: n6756 = 1'b0;
      25'b0000000000000000000000100: n6756 = 1'b0;
      25'b0000000000000000000000010: n6756 = 1'b0;
      25'b0000000000000000000000001: n6756 = 1'b0;
      default: n6756 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6759 = 1'b0;
      25'b0100000000000000000000000: n6759 = 1'b0;
      25'b0010000000000000000000000: n6759 = 1'b0;
      25'b0001000000000000000000000: n6759 = 1'b0;
      25'b0000100000000000000000000: n6759 = 1'b0;
      25'b0000010000000000000000000: n6759 = 1'b0;
      25'b0000001000000000000000000: n6759 = n6353;
      25'b0000000100000000000000000: n6759 = 1'b0;
      25'b0000000010000000000000000: n6759 = 1'b0;
      25'b0000000001000000000000000: n6759 = 1'b0;
      25'b0000000000100000000000000: n6759 = 1'b0;
      25'b0000000000010000000000000: n6759 = 1'b0;
      25'b0000000000001000000000000: n6759 = 1'b0;
      25'b0000000000000100000000000: n6759 = 1'b0;
      25'b0000000000000010000000000: n6759 = 1'b0;
      25'b0000000000000001000000000: n6759 = 1'b0;
      25'b0000000000000000100000000: n6759 = 1'b0;
      25'b0000000000000000010000000: n6759 = n5903;
      25'b0000000000000000001000000: n6759 = n5845;
      25'b0000000000000000000100000: n6759 = 1'b0;
      25'b0000000000000000000010000: n6759 = 1'b0;
      25'b0000000000000000000001000: n6759 = 1'b0;
      25'b0000000000000000000000100: n6759 = 1'b0;
      25'b0000000000000000000000010: n6759 = 1'b0;
      25'b0000000000000000000000001: n6759 = 1'b0;
      default: n6759 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6762 = 1'b0;
      25'b0100000000000000000000000: n6762 = 1'b0;
      25'b0010000000000000000000000: n6762 = 1'b0;
      25'b0001000000000000000000000: n6762 = 1'b0;
      25'b0000100000000000000000000: n6762 = 1'b0;
      25'b0000010000000000000000000: n6762 = 1'b0;
      25'b0000001000000000000000000: n6762 = n6356;
      25'b0000000100000000000000000: n6762 = 1'b0;
      25'b0000000010000000000000000: n6762 = 1'b0;
      25'b0000000001000000000000000: n6762 = 1'b0;
      25'b0000000000100000000000000: n6762 = 1'b0;
      25'b0000000000010000000000000: n6762 = 1'b0;
      25'b0000000000001000000000000: n6762 = 1'b0;
      25'b0000000000000100000000000: n6762 = 1'b0;
      25'b0000000000000010000000000: n6762 = 1'b0;
      25'b0000000000000001000000000: n6762 = 1'b0;
      25'b0000000000000000100000000: n6762 = 1'b0;
      25'b0000000000000000010000000: n6762 = n5906;
      25'b0000000000000000001000000: n6762 = n5848;
      25'b0000000000000000000100000: n6762 = 1'b0;
      25'b0000000000000000000010000: n6762 = 1'b0;
      25'b0000000000000000000001000: n6762 = 1'b0;
      25'b0000000000000000000000100: n6762 = 1'b0;
      25'b0000000000000000000000010: n6762 = 1'b0;
      25'b0000000000000000000000001: n6762 = 1'b0;
      default: n6762 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6769 = 3'b000;
      25'b0100000000000000000000000: n6769 = 3'b000;
      25'b0010000000000000000000000: n6769 = 3'b000;
      25'b0001000000000000000000000: n6769 = 3'b000;
      25'b0000100000000000000000000: n6769 = 3'b000;
      25'b0000010000000000000000000: n6769 = 3'b000;
      25'b0000001000000000000000000: n6769 = 3'b000;
      25'b0000000100000000000000000: n6769 = 3'b000;
      25'b0000000010000000000000000: n6769 = 3'b000;
      25'b0000000001000000000000000: n6769 = 3'b000;
      25'b0000000000100000000000000: n6769 = 3'b000;
      25'b0000000000010000000000000: n6769 = 3'b000;
      25'b0000000000001000000000000: n6769 = 3'b000;
      25'b0000000000000100000000000: n6769 = 3'b000;
      25'b0000000000000010000000000: n6769 = 3'b000;
      25'b0000000000000001000000000: n6769 = 3'b000;
      25'b0000000000000000100000000: n6769 = 3'b000;
      25'b0000000000000000010000000: n6769 = 3'b000;
      25'b0000000000000000001000000: n6769 = 3'b000;
      25'b0000000000000000000100000: n6769 = 3'b111;
      25'b0000000000000000000010000: n6769 = 3'b110;
      25'b0000000000000000000001000: n6769 = 3'b101;
      25'b0000000000000000000000100: n6769 = 3'b100;
      25'b0000000000000000000000010: n6769 = 3'b000;
      25'b0000000000000000000000001: n6769 = 3'b000;
      default: n6769 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6772 = 1'b0;
      25'b0100000000000000000000000: n6772 = 1'b0;
      25'b0010000000000000000000000: n6772 = 1'b0;
      25'b0001000000000000000000000: n6772 = 1'b0;
      25'b0000100000000000000000000: n6772 = 1'b0;
      25'b0000010000000000000000000: n6772 = 1'b0;
      25'b0000001000000000000000000: n6772 = n6359;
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
      25'b0000000000000000010000000: n6772 = 1'b0;
      25'b0000000000000000001000000: n6772 = 1'b0;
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
    case (n6645)
      25'b1000000000000000000000000: n6775 = 1'b0;
      25'b0100000000000000000000000: n6775 = 1'b0;
      25'b0010000000000000000000000: n6775 = 1'b0;
      25'b0001000000000000000000000: n6775 = 1'b0;
      25'b0000100000000000000000000: n6775 = 1'b0;
      25'b0000010000000000000000000: n6775 = 1'b0;
      25'b0000001000000000000000000: n6775 = 1'b0;
      25'b0000000100000000000000000: n6775 = 1'b0;
      25'b0000000010000000000000000: n6775 = 1'b0;
      25'b0000000001000000000000000: n6775 = 1'b0;
      25'b0000000000100000000000000: n6775 = 1'b0;
      25'b0000000000010000000000000: n6775 = 1'b0;
      25'b0000000000001000000000000: n6775 = 1'b0;
      25'b0000000000000100000000000: n6775 = 1'b0;
      25'b0000000000000010000000000: n6775 = 1'b0;
      25'b0000000000000001000000000: n6775 = 1'b0;
      25'b0000000000000000100000000: n6775 = n5962;
      25'b0000000000000000010000000: n6775 = 1'b0;
      25'b0000000000000000001000000: n6775 = 1'b0;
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
    case (n6645)
      25'b1000000000000000000000000: n6778 = 1'b0;
      25'b0100000000000000000000000: n6778 = 1'b0;
      25'b0010000000000000000000000: n6778 = 1'b0;
      25'b0001000000000000000000000: n6778 = 1'b0;
      25'b0000100000000000000000000: n6778 = 1'b0;
      25'b0000010000000000000000000: n6778 = 1'b0;
      25'b0000001000000000000000000: n6778 = 1'b0;
      25'b0000000100000000000000000: n6778 = 1'b0;
      25'b0000000010000000000000000: n6778 = 1'b0;
      25'b0000000001000000000000000: n6778 = 1'b0;
      25'b0000000000100000000000000: n6778 = 1'b0;
      25'b0000000000010000000000000: n6778 = 1'b0;
      25'b0000000000001000000000000: n6778 = 1'b0;
      25'b0000000000000100000000000: n6778 = 1'b0;
      25'b0000000000000010000000000: n6778 = 1'b0;
      25'b0000000000000001000000000: n6778 = n6020;
      25'b0000000000000000100000000: n6778 = 1'b0;
      25'b0000000000000000010000000: n6778 = 1'b0;
      25'b0000000000000000001000000: n6778 = 1'b0;
      25'b0000000000000000000100000: n6778 = 1'b0;
      25'b0000000000000000000010000: n6778 = 1'b0;
      25'b0000000000000000000001000: n6778 = 1'b0;
      25'b0000000000000000000000100: n6778 = 1'b0;
      25'b0000000000000000000000010: n6778 = 1'b0;
      25'b0000000000000000000000001: n6778 = 1'b0;
      default: n6778 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6781 = 1'b0;
      25'b0100000000000000000000000: n6781 = 1'b0;
      25'b0010000000000000000000000: n6781 = n6608;
      25'b0001000000000000000000000: n6781 = n6538;
      25'b0000100000000000000000000: n6781 = 1'b0;
      25'b0000010000000000000000000: n6781 = 1'b0;
      25'b0000001000000000000000000: n6781 = 1'b0;
      25'b0000000100000000000000000: n6781 = 1'b0;
      25'b0000000010000000000000000: n6781 = 1'b0;
      25'b0000000001000000000000000: n6781 = 1'b0;
      25'b0000000000100000000000000: n6781 = 1'b0;
      25'b0000000000010000000000000: n6781 = 1'b0;
      25'b0000000000001000000000000: n6781 = 1'b0;
      25'b0000000000000100000000000: n6781 = 1'b0;
      25'b0000000000000010000000000: n6781 = 1'b0;
      25'b0000000000000001000000000: n6781 = 1'b0;
      25'b0000000000000000100000000: n6781 = 1'b0;
      25'b0000000000000000010000000: n6781 = 1'b0;
      25'b0000000000000000001000000: n6781 = 1'b0;
      25'b0000000000000000000100000: n6781 = 1'b0;
      25'b0000000000000000000010000: n6781 = 1'b0;
      25'b0000000000000000000001000: n6781 = 1'b0;
      25'b0000000000000000000000100: n6781 = 1'b0;
      25'b0000000000000000000000010: n6781 = 1'b0;
      25'b0000000000000000000000001: n6781 = 1'b0;
      default: n6781 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6784 = 1'b0;
      25'b0100000000000000000000000: n6784 = 1'b0;
      25'b0010000000000000000000000: n6784 = 1'b0;
      25'b0001000000000000000000000: n6784 = 1'b0;
      25'b0000100000000000000000000: n6784 = 1'b0;
      25'b0000010000000000000000000: n6784 = 1'b0;
      25'b0000001000000000000000000: n6784 = 1'b0;
      25'b0000000100000000000000000: n6784 = 1'b0;
      25'b0000000010000000000000000: n6784 = n6282;
      25'b0000000001000000000000000: n6784 = 1'b0;
      25'b0000000000100000000000000: n6784 = 1'b0;
      25'b0000000000010000000000000: n6784 = 1'b0;
      25'b0000000000001000000000000: n6784 = 1'b0;
      25'b0000000000000100000000000: n6784 = 1'b0;
      25'b0000000000000010000000000: n6784 = 1'b0;
      25'b0000000000000001000000000: n6784 = 1'b0;
      25'b0000000000000000100000000: n6784 = 1'b0;
      25'b0000000000000000010000000: n6784 = 1'b0;
      25'b0000000000000000001000000: n6784 = 1'b0;
      25'b0000000000000000000100000: n6784 = 1'b0;
      25'b0000000000000000000010000: n6784 = 1'b0;
      25'b0000000000000000000001000: n6784 = 1'b0;
      25'b0000000000000000000000100: n6784 = 1'b0;
      25'b0000000000000000000000010: n6784 = 1'b0;
      25'b0000000000000000000000001: n6784 = 1'b0;
      default: n6784 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6787 = 1'b0;
      25'b0100000000000000000000000: n6787 = 1'b0;
      25'b0010000000000000000000000: n6787 = 1'b0;
      25'b0001000000000000000000000: n6787 = 1'b0;
      25'b0000100000000000000000000: n6787 = 1'b0;
      25'b0000010000000000000000000: n6787 = 1'b0;
      25'b0000001000000000000000000: n6787 = 1'b0;
      25'b0000000100000000000000000: n6787 = n6323;
      25'b0000000010000000000000000: n6787 = 1'b0;
      25'b0000000001000000000000000: n6787 = 1'b0;
      25'b0000000000100000000000000: n6787 = 1'b0;
      25'b0000000000010000000000000: n6787 = 1'b0;
      25'b0000000000001000000000000: n6787 = 1'b0;
      25'b0000000000000100000000000: n6787 = 1'b0;
      25'b0000000000000010000000000: n6787 = 1'b0;
      25'b0000000000000001000000000: n6787 = 1'b0;
      25'b0000000000000000100000000: n6787 = 1'b0;
      25'b0000000000000000010000000: n6787 = 1'b0;
      25'b0000000000000000001000000: n6787 = 1'b0;
      25'b0000000000000000000100000: n6787 = 1'b0;
      25'b0000000000000000000010000: n6787 = 1'b0;
      25'b0000000000000000000001000: n6787 = 1'b0;
      25'b0000000000000000000000100: n6787 = 1'b0;
      25'b0000000000000000000000010: n6787 = 1'b0;
      25'b0000000000000000000000001: n6787 = 1'b0;
      default: n6787 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6790 = 1'b0;
      25'b0100000000000000000000000: n6790 = 1'b0;
      25'b0010000000000000000000000: n6790 = 1'b0;
      25'b0001000000000000000000000: n6790 = 1'b0;
      25'b0000100000000000000000000: n6790 = 1'b0;
      25'b0000010000000000000000000: n6790 = n6410;
      25'b0000001000000000000000000: n6790 = 1'b0;
      25'b0000000100000000000000000: n6790 = 1'b0;
      25'b0000000010000000000000000: n6790 = 1'b0;
      25'b0000000001000000000000000: n6790 = 1'b0;
      25'b0000000000100000000000000: n6790 = 1'b0;
      25'b0000000000010000000000000: n6790 = 1'b0;
      25'b0000000000001000000000000: n6790 = 1'b0;
      25'b0000000000000100000000000: n6790 = 1'b0;
      25'b0000000000000010000000000: n6790 = 1'b0;
      25'b0000000000000001000000000: n6790 = 1'b0;
      25'b0000000000000000100000000: n6790 = 1'b0;
      25'b0000000000000000010000000: n6790 = 1'b0;
      25'b0000000000000000001000000: n6790 = 1'b0;
      25'b0000000000000000000100000: n6790 = 1'b0;
      25'b0000000000000000000010000: n6790 = 1'b0;
      25'b0000000000000000000001000: n6790 = 1'b0;
      25'b0000000000000000000000100: n6790 = 1'b0;
      25'b0000000000000000000000010: n6790 = 1'b0;
      25'b0000000000000000000000001: n6790 = 1'b0;
      default: n6790 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6793 = 2'b00;
      25'b0100000000000000000000000: n6793 = 2'b00;
      25'b0010000000000000000000000: n6793 = n6611;
      25'b0001000000000000000000000: n6793 = n6541;
      25'b0000100000000000000000000: n6793 = n6462;
      25'b0000010000000000000000000: n6793 = n6413;
      25'b0000001000000000000000000: n6793 = 2'b00;
      25'b0000000100000000000000000: n6793 = 2'b00;
      25'b0000000010000000000000000: n6793 = 2'b00;
      25'b0000000001000000000000000: n6793 = n6234;
      25'b0000000000100000000000000: n6793 = n6149;
      25'b0000000000010000000000000: n6793 = 2'b00;
      25'b0000000000001000000000000: n6793 = 2'b00;
      25'b0000000000000100000000000: n6793 = 2'b00;
      25'b0000000000000010000000000: n6793 = 2'b00;
      25'b0000000000000001000000000: n6793 = 2'b00;
      25'b0000000000000000100000000: n6793 = 2'b00;
      25'b0000000000000000010000000: n6793 = 2'b00;
      25'b0000000000000000001000000: n6793 = 2'b00;
      25'b0000000000000000000100000: n6793 = 2'b00;
      25'b0000000000000000000010000: n6793 = 2'b00;
      25'b0000000000000000000001000: n6793 = 2'b00;
      25'b0000000000000000000000100: n6793 = 2'b00;
      25'b0000000000000000000000010: n6793 = 2'b00;
      25'b0000000000000000000000001: n6793 = 2'b00;
      default: n6793 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6799 = 2'b11;
      25'b0100000000000000000000000: n6799 = 2'b11;
      25'b0010000000000000000000000: n6799 = 2'b11;
      25'b0001000000000000000000000: n6799 = 2'b11;
      25'b0000100000000000000000000: n6799 = 2'b11;
      25'b0000010000000000000000000: n6799 = 2'b11;
      25'b0000001000000000000000000: n6799 = 2'b11;
      25'b0000000100000000000000000: n6799 = 2'b11;
      25'b0000000010000000000000000: n6799 = 2'b11;
      25'b0000000001000000000000000: n6799 = 2'b11;
      25'b0000000000100000000000000: n6799 = 2'b11;
      25'b0000000000010000000000000: n6799 = 2'b10;
      25'b0000000000001000000000000: n6799 = 2'b01;
      25'b0000000000000100000000000: n6799 = 2'b00;
      25'b0000000000000010000000000: n6799 = 2'b11;
      25'b0000000000000001000000000: n6799 = 2'b11;
      25'b0000000000000000100000000: n6799 = 2'b11;
      25'b0000000000000000010000000: n6799 = 2'b11;
      25'b0000000000000000001000000: n6799 = 2'b11;
      25'b0000000000000000000100000: n6799 = 2'b11;
      25'b0000000000000000000010000: n6799 = 2'b11;
      25'b0000000000000000000001000: n6799 = 2'b11;
      25'b0000000000000000000000100: n6799 = 2'b11;
      25'b0000000000000000000000010: n6799 = 2'b11;
      25'b0000000000000000000000001: n6799 = 2'b11;
      default: n6799 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6802 = 1'b0;
      25'b0100000000000000000000000: n6802 = 1'b0;
      25'b0010000000000000000000000: n6802 = n6614;
      25'b0001000000000000000000000: n6802 = n6544;
      25'b0000100000000000000000000: n6802 = 1'b0;
      25'b0000010000000000000000000: n6802 = 1'b0;
      25'b0000001000000000000000000: n6802 = 1'b0;
      25'b0000000100000000000000000: n6802 = n6326;
      25'b0000000010000000000000000: n6802 = n6285;
      25'b0000000001000000000000000: n6802 = n6238;
      25'b0000000000100000000000000: n6802 = n6153;
      25'b0000000000010000000000000: n6802 = 1'b0;
      25'b0000000000001000000000000: n6802 = 1'b0;
      25'b0000000000000100000000000: n6802 = 1'b0;
      25'b0000000000000010000000000: n6802 = 1'b0;
      25'b0000000000000001000000000: n6802 = n6024;
      25'b0000000000000000100000000: n6802 = n5965;
      25'b0000000000000000010000000: n6802 = 1'b0;
      25'b0000000000000000001000000: n6802 = 1'b0;
      25'b0000000000000000000100000: n6802 = 1'b0;
      25'b0000000000000000000010000: n6802 = 1'b0;
      25'b0000000000000000000001000: n6802 = 1'b0;
      25'b0000000000000000000000100: n6802 = 1'b0;
      25'b0000000000000000000000010: n6802 = 1'b0;
      25'b0000000000000000000000001: n6802 = 1'b0;
      default: n6802 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  always @*
    case (n6645)
      25'b1000000000000000000000000: n6805 = 1'b0;
      25'b0100000000000000000000000: n6805 = 1'b0;
      25'b0010000000000000000000000: n6805 = n6617;
      25'b0001000000000000000000000: n6805 = n6547;
      25'b0000100000000000000000000: n6805 = n6465;
      25'b0000010000000000000000000: n6805 = 1'b0;
      25'b0000001000000000000000000: n6805 = 1'b0;
      25'b0000000100000000000000000: n6805 = n6329;
      25'b0000000010000000000000000: n6805 = n6288;
      25'b0000000001000000000000000: n6805 = 1'b0;
      25'b0000000000100000000000000: n6805 = 1'b0;
      25'b0000000000010000000000000: n6805 = 1'b0;
      25'b0000000000001000000000000: n6805 = 1'b0;
      25'b0000000000000100000000000: n6805 = 1'b0;
      25'b0000000000000010000000000: n6805 = 1'b0;
      25'b0000000000000001000000000: n6805 = 1'b0;
      25'b0000000000000000100000000: n6805 = n5968;
      25'b0000000000000000010000000: n6805 = n5910;
      25'b0000000000000000001000000: n6805 = 1'b0;
      25'b0000000000000000000100000: n6805 = 1'b0;
      25'b0000000000000000000010000: n6805 = 1'b0;
      25'b0000000000000000000001000: n6805 = 1'b0;
      25'b0000000000000000000000100: n6805 = 1'b0;
      25'b0000000000000000000000010: n6805 = 1'b0;
      25'b0000000000000000000000001: n6805 = 1'b0;
      default: n6805 = 1'bX;
    endcase
  /*# t80_mcode.vhd:262:17 */
  assign n6806 = {n5269, n4181};
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6807 = n5247;
      2'b01: n6807 = n3943;
      default: n6807 = n6661;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6809 = n5249;
      2'b01: n6809 = n3948;
      default: n6809 = n6667;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6811 = 2'b00;
      2'b01: n6811 = n3954;
      default: n6811 = 2'b00;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6814 = 1'b0;
      2'b01: n6814 = n3957;
      default: n6814 = n6670;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6817 = 1'b0;
      2'b01: n6817 = n3960;
      default: n6817 = n6673;
    endcase
  /*# t80_mcode.vhd:1577:25 */
  assign n6819 = n6679[1:0]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6821 = 2'b00;
      2'b01: n6821 = n3972;
      default: n6821 = n6819;
    endcase
  /*# t80_mcode.vhd:271:17 */
  assign n6822 = n3984[0]; // extract
  /*# t80_mcode.vhd:1577:25 */
  assign n6823 = n6679[2]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6825 = 1'b0;
      2'b01: n6825 = n6822;
      default: n6825 = n6823;
    endcase
  /*# t80_mcode.vhd:271:17 */
  assign n6826 = n3984[1]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6828 = 1'b0;
      2'b01: n6828 = n6826;
      default: n6828 = n6685;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6832 = n5252;
      2'b01: n6832 = n3993;
      default: n6832 = n6688;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6835 = 1'b0;
      2'b01: n6835 = n3996;
      default: n6835 = n6692;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6837 = n4182;
      2'b01: n6837 = n4000;
      default: n6837 = n6698;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6839 = 1'b0;
      2'b01: n6839 = n4004;
      default: n6839 = n6704;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  assign n6842 = n5254[0]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6843 = n6842;
      2'b01: n6843 = n4029;
      default: n6843 = n6716;
    endcase
  /*# t80_mcode.vhd:1365:13 */
  assign n6844 = n5254[2:1]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6845 = n6844;
      2'b01: n6845 = n4054;
      default: n6845 = n6728;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6847 = 1'b0;
      2'b01: n6847 = n4073;
      default: n6847 = n6737;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6851 = n5256;
      2'b01: n6851 = n4079;
      default: n6851 = n6740;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6852 = n5259;
      2'b01: n6852 = n4087;
      default: n6852 = n6744;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6855 = 1'b0;
      2'b01: n6855 = n4092;
      default: n6855 = n6747;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6858 = 1'b0;
      2'b01: n6858 = n4095;
      default: n6858 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6860 = n5261;
      2'b01: n6860 = n4098;
      default: n6860 = n6750;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6863 = 1'b0;
      2'b01: n6863 = n4101;
      default: n6863 = n6753;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6866 = 1'b0;
      2'b01: n6866 = n4104;
      default: n6866 = n6756;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6869 = 1'b0;
      2'b01: n6869 = n4107;
      default: n6869 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6872 = 1'b0;
      2'b01: n6872 = n4111;
      default: n6872 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6875 = 1'b0;
      2'b01: n6875 = n4114;
      default: n6875 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6878 = 1'b0;
      2'b01: n6878 = n4117;
      default: n6878 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6881 = 1'b0;
      2'b01: n6881 = n4120;
      default: n6881 = n6759;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6884 = 1'b0;
      2'b01: n6884 = n4123;
      default: n6884 = n6762;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6887 = 1'b0;
      2'b01: n6887 = n4127;
      default: n6887 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6890 = 3'b000;
      2'b01: n6890 = 3'b000;
      default: n6890 = n6769;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6893 = 1'b0;
      2'b01: n6893 = n4131;
      default: n6893 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6896 = 1'b0;
      2'b01: n6896 = n4135;
      default: n6896 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6899 = 1'b0;
      2'b01: n6899 = n4139;
      default: n6899 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6902 = 1'b0;
      2'b01: n6902 = n4143;
      default: n6902 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6905 = 1'b0;
      2'b01: n6905 = n4146;
      default: n6905 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6908 = 1'b0;
      2'b01: n6908 = n4150;
      default: n6908 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6911 = 1'b0;
      2'b01: n6911 = n4154;
      default: n6911 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6914 = 1'b0;
      2'b01: n6914 = n4158;
      default: n6914 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6917 = 1'b0;
      2'b01: n6917 = 1'b0;
      default: n6917 = n6772;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6920 = 1'b0;
      2'b01: n6920 = 1'b0;
      default: n6920 = n6775;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6923 = 1'b0;
      2'b01: n6923 = 1'b0;
      default: n6923 = n6778;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6926 = 1'b0;
      2'b01: n6926 = 1'b0;
      default: n6926 = n6781;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6929 = 1'b0;
      2'b01: n6929 = 1'b0;
      default: n6929 = n6784;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6932 = 1'b0;
      2'b01: n6932 = 1'b0;
      default: n6932 = n6787;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6935 = 1'b0;
      2'b01: n6935 = 1'b0;
      default: n6935 = n6790;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6938 = 2'b00;
      2'b01: n6938 = n4161;
      default: n6938 = n6793;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6941 = 1'b0;
      2'b01: n6941 = n4165;
      default: n6941 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6944 = 1'b0;
      2'b01: n6944 = n4169;
      default: n6944 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6947 = 2'b11;
      2'b01: n6947 = 2'b11;
      default: n6947 = n6799;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6950 = 1'b0;
      2'b01: n6950 = n4173;
      default: n6950 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6953 = 1'b0;
      2'b01: n6953 = n4176;
      default: n6953 = n6802;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6955 = n5264;
      2'b01: n6955 = n4179;
      default: n6955 = n6805;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6806)
      2'b10: n6958 = n5267;
      2'b01: n6958 = 1'b0;
      default: n6958 = 1'b0;
    endcase
  /*# t80_mcode.vhd:2047:35 */
  assign n6961 = mcycle == 3'b110;
  /*# t80_mcode.vhd:2055:40 */
  assign n6963 = ir == 8'b00110110;
  /*# t80_mcode.vhd:2055:60 */
  assign n6965 = ir == 8'b11001011;
  /*# t80_mcode.vhd:2055:53 */
  assign n6966 = n6963 | n6965;
  /*# t80_mcode.vhd:2047:25 */
  assign n6968 = n6971 ? 3'b111 : n6860;
  /*# t80_mcode.vhd:2047:25 */
  assign n6970 = n6961 ? 1'b1 : n6814;
  /*# t80_mcode.vhd:2047:25 */
  assign n6971 = n6966 & n6961;
  /*# t80_mcode.vhd:2059:35 */
  assign n6973 = mcycle == 3'b111;
  /*# t80_mcode.vhd:2063:41 */
  assign n6975 = iset != 2'b01;
  /*# t80_mcode.vhd:2059:25 */
  assign n6977 = n6994 ? 3'b010 : n6968;
  /*# t80_mcode.vhd:2068:40 */
  assign n6980 = ir == 8'b00110110;
  /*# t80_mcode.vhd:2068:61 */
  assign n6982 = iset == 2'b01;
  /*# t80_mcode.vhd:2068:53 */
  assign n6983 = n6980 | n6982;
  /*# t80_mcode.vhd:2059:25 */
  assign n6985 = n6990 ? 1'b1 : n6970;
  /*# t80_mcode.vhd:2068:33 */
  assign n6987 = n6983 ? n6953 : 1'b1;
  /*# t80_mcode.vhd:2059:25 */
  assign n6989 = n6973 ? 3'b101 : n6809;
  /*# t80_mcode.vhd:2059:25 */
  assign n6990 = n6983 & n6973;
  /*# t80_mcode.vhd:2059:25 */
  assign n6991 = {1'b0, n1981};
  /*# t80_mcode.vhd:108:17 */
  assign n6992 = {n6847, n6845, n6843};
  /*# t80_mcode.vhd:2059:25 */
  assign n6993 = n6973 ? n6991 : n6992;
  /*# t80_mcode.vhd:2059:25 */
  assign n6994 = n6975 & n6973;
  /*# t80_mcode.vhd:2059:25 */
  assign n6995 = n6973 ? n6987 : n6953;
  /*# t80_mcode.vhd:104:17 */
  assign n6999 = {n6828, n6825, n6821};
  /*# t80_mcode.vhd:107:17 */
  assign n7000 = {n6839, n6837};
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
  wire [15:0] n526;
  wire n528;
  wire [15:0] n529;
  wire [7:0] n530;
  wire n531;
  wire n532;
  wire n534;
  wire n535;
  wire [7:0] n537;
  wire [2:0] n538;
  wire n539;
  wire n540;
  wire [2:0] n541;
  wire [2:0] n542;
  wire n543;
  wire n544;
  wire n545;
  wire n546;
  wire n547;
  wire [1:0] n549;
  wire [2:0] n550;
  wire n551;
  wire [1:0] n552;
  wire [1:0] n553;
  wire [2:0] n554;
  wire n556;
  wire n558;
  wire [1:0] n560;
  wire [2:0] n561;
  wire [1:0] n562;
  wire [2:0] n563;
  wire [15:0] n564;
  wire n565;
  wire [1:0] n566;
  wire [1:0] n567;
  wire [2:0] n568;
  wire [2:0] n569;
  wire [15:0] n570;
  wire [15:0] n571;
  wire n572;
  wire [3:0] n574;
  wire n576;
  wire [30:0] n577;
  wire n579;
  wire n580;
  wire n581;
  wire n582;
  wire [30:0] n583;
  wire n585;
  wire n586;
  wire n587;
  wire n588;
  wire n589;
  wire n590;
  wire [8:0] n592;
  wire [7:0] n593;
  wire [8:0] n595;
  wire [8:0] n596;
  wire n597;
  wire n598;
  wire n599;
  wire [8:0] n601;
  wire [8:0] n603;
  wire [8:0] n604;
  wire n605;
  wire n606;
  wire n607;
  wire n608;
  wire n609;
  wire n610;
  wire n611;
  wire n612;
  wire n613;
  wire n614;
  wire n615;
  wire n616;
  wire n617;
  wire n618;
  wire n619;
  wire n620;
  wire [2:0] n621;
  wire n622;
  wire [2:0] n623;
  wire [2:0] n624;
  wire n625;
  wire n626;
  wire n627;
  wire n628;
  wire [30:0] n630;
  wire n632;
  wire n633;
  wire n635;
  wire n637;
  wire n638;
  wire [7:0] n639;
  wire [15:0] n640;
  wire [15:0] n641;
  wire [15:0] n642;
  wire [15:0] n643;
  wire [15:0] n645;
  wire [15:0] n646;
  wire [15:0] n647;
  wire [15:0] n648;
  wire [15:0] n650;
  wire [15:0] n651;
  wire [2:0] n652;
  localparam [15:0] n653 = 16'b0000000000000000;
  wire [9:0] n654;
  wire [2:0] n655;
  wire [15:0] n656;
  wire [15:0] n657;
  wire [15:0] n658;
  wire [15:0] n659;
  wire n660;
  wire [30:0] n661;
  wire n663;
  wire n665;
  wire n666;
  wire [15:0] n667;
  wire [15:0] n668;
  wire [15:0] n669;
  wire n671;
  wire [30:0] n672;
  wire n674;
  wire n675;
  wire n676;
  wire n677;
  wire n678;
  wire [15:0] n681;
  wire [15:0] n682;
  wire n683;
  wire [30:0] n684;
  wire n686;
  wire n687;
  wire [30:0] n688;
  wire n690;
  wire n692;
  wire n693;
  wire n694;
  wire [2:0] n695;
  wire n697;
  wire n698;
  wire [15:0] n700;
  wire [15:0] n702;
  wire [15:0] n703;
  wire [15:0] n704;
  wire n705;
  wire [15:0] n706;
  wire [7:0] n707;
  wire [1:0] n708;
  wire [7:0] n709;
  wire [7:0] n710;
  wire [7:0] n711;
  wire [7:0] n712;
  wire n713;
  wire n714;
  wire [15:0] n715;
  wire [7:0] n716;
  wire [7:0] n717;
  wire [7:0] n718;
  wire [7:0] n719;
  wire n721;
  wire [15:0] n722;
  wire [15:0] n723;
  wire n724;
  wire [15:0] n725;
  wire [7:0] n726;
  wire [1:0] n727;
  wire n728;
  wire n729;
  wire n730;
  wire [3:0] n732;
  wire n735;
  wire [30:0] n738;
  wire n740;
  wire [7:0] n741;
  wire [7:0] n742;
  wire [7:0] n743;
  wire [7:0] n744;
  wire n745;
  wire [1:0] n746;
  wire n747;
  wire n749;
  wire n752;
  wire n753;
  wire n755;
  wire n758;
  wire n759;
  wire n761;
  wire n764;
  wire n765;
  wire n767;
  wire n770;
  wire n772;
  wire [2:0] n773;
  reg [7:0] n774;
  wire n775;
  reg n776;
  wire n777;
  reg n778;
  wire n779;
  reg n780;
  wire n781;
  reg n782;
  wire n783;
  reg n784;
  wire n785;
  reg n786;
  wire n787;
  reg n788;
  reg [7:0] n789;
  wire n790;
  wire [7:0] n791;
  reg [7:0] n792;
  wire [7:0] n793;
  wire [6:0] n794;
  wire [6:0] n795;
  wire [6:0] n796;
  wire [7:0] n797;
  wire n798;
  wire [7:0] n799;
  wire [7:0] n800;
  wire n801;
  wire n803;
  wire n804;
  wire n805;
  wire n806;
  wire [7:0] n807;
  wire [7:0] n808;
  wire [15:0] n809;
  wire [15:0] n810;
  wire n811;
  wire n812;
  wire n814;
  wire n815;
  wire [6:0] n816;
  wire n817;
  wire n818;
  wire n819;
  wire [7:0] n820;
  wire [7:0] n821;
  wire [7:0] n822;
  wire n823;
  wire n826;
  wire n827;
  wire n829;
  wire n832;
  wire n833;
  wire n834;
  wire n835;
  wire n836;
  wire n837;
  wire n838;
  wire n839;
  wire n840;
  wire n841;
  wire n842;
  wire n843;
  wire n844;
  wire n845;
  wire n846;
  wire n847;
  wire n848;
  wire n849;
  wire [6:0] n850;
  wire [6:0] n851;
  wire [6:0] n852;
  wire n853;
  wire [30:0] n854;
  wire n856;
  wire n857;
  wire n858;
  wire n859;
  wire n860;
  wire [7:0] n861;
  wire [3:0] n862;
  wire [3:0] n863;
  wire [7:0] n864;
  wire [7:0] n865;
  wire [3:0] n866;
  wire [3:0] n867;
  wire [7:0] n868;
  wire [7:0] n869;
  wire [7:0] n870;
  wire n871;
  wire [4:0] n874;
  wire [4:0] n875;
  wire [4:0] n876;
  wire [4:0] n878;
  wire [30:0] n880;
  wire n882;
  wire n883;
  wire n884;
  wire n885;
  wire [2:0] n888;
  wire n889;
  wire n890;
  wire [2:0] n891;
  wire [2:0] n892;
  wire [1:0] n894;
  wire n895;
  wire [30:0] n896;
  wire n898;
  wire n899;
  wire n900;
  wire [7:0] n902;
  wire [7:0] n903;
  wire n904;
  wire n905;
  wire n906;
  wire n907;
  wire n908;
  wire n909;
  wire n911;
  wire n913;
  wire n914;
  wire [30:0] n915;
  wire n917;
  wire n918;
  wire n919;
  wire n920;
  wire n921;
  wire n923;
  wire n924;
  wire n925;
  wire n927;
  wire n929;
  wire n931;
  wire n933;
  wire n935;
  wire [4:0] n936;
  reg [7:0] n937;
  reg [7:0] n938;
  wire [7:0] n939;
  reg [7:0] n940;
  wire [7:0] n941;
  reg [7:0] n942;
  wire [7:0] n943;
  reg [7:0] n944;
  wire [7:0] n945;
  wire [7:0] n946;
  wire [7:0] n947;
  wire [7:0] n948;
  wire [7:0] n949;
  wire [15:0] n950;
  wire [15:0] n951;
  wire [15:0] n952;
  wire [7:0] n953;
  wire [7:0] n954;
  wire [7:0] n955;
  wire [7:0] n956;
  wire [7:0] n957;
  wire n958;
  wire [7:0] n959;
  wire [15:0] n960;
  wire [15:0] n961;
  wire n962;
  wire [15:0] n963;
  wire [7:0] n964;
  wire [1:0] n965;
  wire n966;
  wire n967;
  wire n968;
  wire n969;
  wire [4:0] n970;
  wire n971;
  wire n972;
  wire [3:0] n973;
  wire n974;
  wire n975;
  wire [2:0] n976;
  wire n977;
  wire [15:0] n980;
  wire [7:0] n981;
  wire [7:0] n982;
  wire [7:0] n983;
  wire [7:0] n984;
  wire [7:0] n985;
  wire [7:0] n986;
  wire [7:0] n987;
  wire [15:0] n988;
  wire [15:0] n989;
  wire n990;
  wire [15:0] n991;
  wire [7:0] n992;
  wire [1:0] n993;
  wire [1:0] n994;
  wire [1:0] n995;
  wire n996;
  wire n997;
  wire [4:0] n998;
  wire n999;
  wire n1000;
  wire [3:0] n1001;
  wire n1002;
  wire n1003;
  wire [2:0] n1004;
  wire n1005;
  wire [3:0] n1093;
  wire [19:0] n1094;
  wire [19:0] n1095;
  wire [19:0] n1096;
  wire [15:0] n1097;
  wire [19:0] n1099;
  wire [19:0] n1100;
  wire [11:0] n1101;
  wire n1106;
  wire [7:0] n1107;
  wire [7:0] n1108;
  wire [7:0] n1109;
  wire [31:0] n1111;
  wire [31:0] n1112;
  wire [31:0] n1113;
  wire [15:0] n1114;
  wire [15:0] n1115;
  wire [31:0] n1116;
  wire n1119;
  wire [1:0] n1126;
  wire [2:0] n1127;
  wire n1128;
  wire n1130;
  wire n1131;
  wire [1:0] n1132;
  wire n1134;
  wire n1135;
  wire n1136;
  wire [2:0] n1138;
  wire [2:0] n1139;
  wire [1:0] n1140;
  wire [2:0] n1141;
  wire n1142;
  wire n1144;
  wire n1145;
  wire [1:0] n1146;
  wire n1148;
  wire n1149;
  wire n1150;
  wire [2:0] n1152;
  wire [2:0] n1153;
  wire [1:0] n1154;
  wire [2:0] n1155;
  wire n1156;
  wire [2:0] n1158;
  wire [2:0] n1159;
  wire n1160;
  wire n1162;
  wire n1163;
  wire n1165;
  wire n1166;
  wire n1167;
  wire [2:0] n1169;
  wire [2:0] n1170;
  wire n1171;
  wire n1173;
  wire n1174;
  wire n1175;
  wire [30:0] n1176;
  wire n1178;
  wire [30:0] n1179;
  wire n1181;
  wire n1183;
  wire n1184;
  wire n1185;
  wire [2:0] n1186;
  wire n1188;
  wire n1189;
  wire [31:0] n1190;
  wire n1192;
  wire n1195;
  wire n1196;
  wire [1:0] n1208;
  wire [2:0] n1209;
  wire [30:0] n1210;
  wire n1212;
  wire [30:0] n1213;
  wire n1215;
  wire n1217;
  wire n1218;
  wire n1219;
  wire n1220;
  wire n1221;
  wire n1223;
  wire n1224;
  wire [2:0] n1225;
  wire n1226;
  wire [2:0] n1228;
  wire [30:0] n1229;
  wire n1231;
  wire [30:0] n1232;
  wire n1234;
  wire n1236;
  wire n1237;
  wire n1238;
  wire n1239;
  wire n1240;
  wire [1:0] n1241;
  wire n1243;
  wire n1244;
  wire [2:0] n1245;
  wire [2:0] n1247;
  wire [30:0] n1248;
  wire n1250;
  wire n1251;
  wire [2:0] n1252;
  wire [2:0] n1254;
  wire n1255;
  wire [30:0] n1256;
  wire n1258;
  wire n1259;
  wire [2:0] n1260;
  wire [2:0] n1262;
  wire [30:0] n1263;
  wire n1265;
  wire n1266;
  wire [2:0] n1267;
  wire [15:0] n1269;
  wire n1270;
  wire [15:0] n1271;
  wire [15:0] n1273;
  wire [30:0] n1276;
  wire n1278;
  wire n1279;
  wire n1280;
  wire n1281;
  wire n1282;
  wire n1284;
  wire n1285;
  wire n1286;
  wire n1287;
  wire n1288;
  wire n1289;
  wire n1291;
  wire n1293;
  wire n1294;
  wire n1296;
  wire n1297;
  wire n1299;
  wire n1300;
  wire n1302;
  wire n1303;
  wire n1305;
  wire n1306;
  reg n1308;
  reg n1310;
  wire n1312;
  wire n1315;
  wire [30:0] n1317;
  wire n1319;
  wire n1320;
  wire n1321;
  wire n1323;
  wire n1325;
  wire [30:0] n1326;
  wire n1328;
  wire [30:0] n1329;
  wire n1331;
  wire n1332;
  wire n1333;
  wire n1335;
  wire n1337;
  wire n1338;
  wire [30:0] n1339;
  wire n1341;
  wire n1342;
  wire n1344;
  wire n1345;
  wire [30:0] n1346;
  wire n1348;
  wire n1350;
  wire n1351;
  wire n1352;
  wire n1353;
  wire [1:0] n1354;
  wire n1356;
  wire n1358;
  wire n1359;
  wire n1361;
  wire n1362;
  reg n1364;
  reg n1366;
  wire n1367;
  wire n1368;
  wire [7:0] n1372;
  wire [7:0] n1373;
  wire [7:0] n1374;
  wire [7:0] n1375;
  wire [7:0] n1376;
  wire [7:0] n1377;
  wire [7:0] n1378;
  wire [7:0] n1379;
  wire [30:0] n1380;
  wire n1382;
  wire n1383;
  wire [7:0] n1384;
  wire [7:0] n1385;
  wire [7:0] n1386;
  wire [7:0] n1387;
  wire [30:0] n1388;
  wire n1390;
  wire n1391;
  wire [7:0] n1392;
  wire [7:0] n1393;
  wire [7:0] n1394;
  wire [7:0] n1395;
  wire n1396;
  wire [30:0] n1397;
  wire n1399;
  wire n1401;
  wire n1402;
  wire [30:0] n1403;
  wire n1405;
  wire n1407;
  wire n1408;
  wire n1409;
  wire n1410;
  wire [7:0] n1411;
  wire [7:0] n1412;
  wire [7:0] n1413;
  wire [7:0] n1414;
  wire [7:0] \regs.doah ;
  wire [7:0] \regs.doal ;
  wire [7:0] \regs.dobh ;
  wire [7:0] \regs.dobl ;
  wire [7:0] \regs.doch ;
  wire [7:0] \regs.docl ;
  wire [127:0] n1423;
  wire n1428;
  wire n1429;
  wire [7:0] n1430;
  wire [7:0] n1431;
  wire [7:0] n1432;
  wire n1434;
  wire n1436;
  wire n1437;
  wire n1439;
  wire n1440;
  wire n1442;
  wire n1443;
  wire n1445;
  wire n1446;
  wire n1448;
  wire n1449;
  wire n1451;
  wire [7:0] n1452;
  wire n1454;
  wire [7:0] n1455;
  wire n1457;
  wire n1459;
  wire n1461;
  wire [7:0] n1462;
  wire n1464;
  wire [7:0] n1465;
  wire n1467;
  wire n1469;
  wire n1470;
  wire [7:0] n1473;
  wire n1475;
  wire [9:0] n1476;
  reg [7:0] n1479;
  wire n1481;
  wire n1482;
  wire [7:0] n1483;
  wire [7:0] n1484;
  wire [7:0] n1485;
  wire n1487;
  wire n1489;
  wire n1490;
  wire n1492;
  wire n1493;
  wire n1495;
  wire n1496;
  wire n1498;
  wire n1499;
  wire n1501;
  wire n1502;
  wire n1504;
  wire [7:0] n1505;
  wire n1507;
  wire [7:0] n1508;
  wire n1510;
  wire n1512;
  wire [5:0] n1513;
  reg [7:0] n1516;
  wire [7:0] n1517;
  wire [7:0] n1518;
  wire n1526;
  wire n1528;
  wire n1529;
  wire n1531;
  wire [30:0] n1532;
  wire n1534;
  wire n1535;
  wire [30:0] n1536;
  wire n1538;
  wire n1539;
  wire n1540;
  wire n1543;
  wire n1549;
  wire n1550;
  wire n1551;
  reg n1552_oldnmi_n;
  wire n1555;
  wire n1557;
  wire n1558;
  wire n1559;
  wire n1560;
  wire n1562;
  wire n1563;
  wire n1564;
  wire n1566;
  wire n1568;
  wire n1569;
  wire n1570;
  wire n1571;
  wire n1572;
  wire n1573;
  wire n1574;
  wire n1575;
  wire n1576;
  wire n1577;
  wire n1578;
  wire n1579;
  wire n1580;
  wire n1581;
  wire n1582;
  wire n1583;
  wire n1584;
  wire n1585;
  wire n1586;
  wire n1587;
  wire n1588;
  wire n1589;
  wire [30:0] n1590;
  wire n1592;
  wire n1594;
  wire n1596;
  wire n1597;
  wire n1598;
  wire n1599;
  wire [30:0] n1600;
  wire n1602;
  wire n1604;
  wire n1606;
  wire n1607;
  wire n1608;
  wire n1609;
  wire n1611;
  wire n1613;
  wire [30:0] n1614;
  wire n1616;
  wire n1617;
  wire n1618;
  wire n1620;
  wire n1621;
  wire [30:0] n1622;
  wire n1624;
  wire n1625;
  wire n1626;
  wire n1628;
  wire n1630;
  wire n1632;
  wire [2:0] n1634;
  wire n1636;
  wire n1640;
  wire [2:0] n1642;
  wire n1643;
  wire n1644;
  wire n1646;
  wire n1647;
  wire n1648;
  wire n1649;
  wire n1651;
  wire n1652;
  wire n1653;
  wire n1654;
  wire n1656;
  wire n1657;
  wire n1658;
  wire n1659;
  wire n1661;
  wire n1663;
  wire n1666;
  wire n1668;
  wire n1669;
  wire n1671;
  wire n1673;
  wire n1677;
  wire [2:0] n1680;
  wire n1682;
  wire [2:0] n1684;
  wire n1685;
  wire n1686;
  wire n1687;
  wire n1688;
  wire n1689;
  wire n1690;
  wire [2:0] n1691;
  wire n1692;
  wire n1693;
  wire n1694;
  wire n1695;
  wire n1696;
  wire n1697;
  wire [2:0] n1699;
  wire n1700;
  wire n1701;
  wire n1702;
  wire [2:0] n1703;
  wire n1704;
  wire n1705;
  wire n1706;
  wire [2:0] n1708;
  wire [2:0] n1709;
  wire n1710;
  wire n1711;
  wire n1714;
  wire n1715;
  wire [2:0] n1716;
  wire n1717;
  wire n1718;
  wire n1719;
  wire n1720;
  wire n1722;
  wire n1723;
  wire n1724;
  wire n1725;
  wire n1726;
  wire [2:0] n1728;
  wire [2:0] n1729;
  wire n1730;
  wire [2:0] n1731;
  wire [2:0] n1732;
  wire n1733;
  wire n1734;
  wire n1735;
  wire n1737;
  wire n1738;
  wire [2:0] n1739;
  wire n1740;
  wire n1741;
  wire n1742;
  wire [2:0] n1743;
  wire [2:0] n1744;
  wire n1745;
  wire n1746;
  wire n1747;
  wire n1749;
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
  wire n1761;
  wire n1762;
  wire [2:0] n1763;
  wire n1764;
  wire n1765;
  wire [30:0] n1766;
  wire n1768;
  wire n1770;
  wire n1771;
  wire [2:0] n1772;
  wire [2:0] n1773;
  wire n1774;
  wire n1775;
  wire n1776;
  wire n1777;
  wire n1778;
  wire n1779;
  wire [2:0] n1780;
  wire n1781;
  wire n1782;
  wire n1783;
  wire n1784;
  wire n1785;
  wire n1786;
  wire [2:0] n1787;
  wire [2:0] n1788;
  wire n1789;
  wire n1790;
  wire n1791;
  wire n1792;
  wire n1793;
  wire n1794;
  wire [2:0] n1795;
  wire n1796;
  wire n1797;
  wire n1798;
  wire n1799;
  wire n1800;
  wire n1801;
  wire n1852;
  wire n1853;
  wire n1854;
  wire [15:0] n1856;
  wire [15:0] n1857;
  wire [15:0] n1858;
  wire [31:0] n1859;
  reg n1860;
  wire n1861;
  reg n1862;
  reg [15:0] n1863;
  reg [7:0] n1864;
  reg [7:0] n1865;
  reg [7:0] n1866;
  reg [7:0] n1867;
  reg [7:0] n1868;
  reg [7:0] n1869;
  reg [7:0] n1870;
  reg [15:0] n1871;
  reg [15:0] n1872;
  wire [2:0] n1873;
  reg [2:0] n1874;
  wire [2:0] n1875;
  reg [2:0] n1876;
  wire [2:0] n1877;
  reg [2:0] n1878;
  reg n1879;
  reg [15:0] n1880;
  reg [7:0] n1881;
  reg [1:0] n1882;
  wire [15:0] n1883;
  reg [15:0] n1884;
  wire [31:0] n1885;
  reg [31:0] n1886;
  wire [15:0] n1887;
  reg [15:0] n1888;
  reg [2:0] n1889;
  reg [2:0] n1890;
  reg n1891;
  reg n1892;
  reg n1893;
  reg n1894;
  reg n1895;
  reg n1896;
  reg [1:0] n1897;
  reg [1:0] n1898;
  reg [2:0] n1899;
  reg n1900;
  reg n1901;
  reg n1902;
  reg n1903;
  reg n1904;
  wire n1905;
  reg n1906;
  wire [7:0] n1907;
  reg [7:0] n1908;
  wire [7:0] n1909;
  reg [7:0] n1910;
  reg [4:0] n1911;
  reg n1912;
  reg n1913;
  reg [3:0] n1914;
  reg n1915;
  reg n1916;
  reg [2:0] n1917;
  reg n1918;
  reg n1919;
  reg n1920;
  wire n1921;
  wire n1922;
  reg n1923;
  assign m1_n = n1860; //(module output)
  assign iorq = iorq_i; //(module output)
  assign rfsh_n = n1862; //(module output)
  assign halt_n = n1549; //(module output)
  assign busak_n = n1550; //(module output)
  assign a = n1863; //(module output)
  assign \do  = n1864; //(module output)
  assign mc = mcycle; //(module output)
  assign ts = tstate; //(module output)
  assign intcycle_n = n1551; //(module output)
  assign inte = inte_ff1; //(module output)
  assign stop = i_djnz; //(module output)
  assign \reg  = n201; //(module output)
  /*# t80.vhd:141:12 */
  assign acc = n1865; // (signal)
  /*# t80.vhd:141:17 */
  assign f = n1866; // (signal)
  /*# t80.vhd:142:12 */
  assign ap = n1867; // (signal)
  /*# t80.vhd:142:16 */
  assign fp = n1868; // (signal)
  /*# t80.vhd:143:12 */
  assign i = n1869; // (signal)
  /*# t80.vhd:144:12 */
  assign r = n1870; // (signal)
  /*# t80.vhd:145:12 */
  assign sp = n1871; // (signal)
  /*# t80.vhd:145:16 */
  assign pc = n1872; // (signal)
  /*# t80.vhd:146:12 */
  assign regdih = n1413; // (signal)
  /*# t80.vhd:147:12 */
  assign regdil = n1414; // (signal)
  /*# t80.vhd:148:12 */
  assign regbusa = n1856; // (signal)
  /*# t80.vhd:149:12 */
  assign regbusb = n1857; // (signal)
  /*# t80.vhd:150:12 */
  assign regbusc = n1858; // (signal)
  /*# t80.vhd:151:12 */
  assign regaddra_r = n1874; // (signal)
  /*# t80.vhd:152:12 */
  assign regaddra = n1225; // (signal)
  /*# t80.vhd:153:12 */
  assign regaddrb_r = n1876; // (signal)
  /*# t80.vhd:154:12 */
  assign regaddrb = n1267; // (signal)
  /*# t80.vhd:155:12 */
  assign regaddrc = n1878; // (signal)
  /*# t80.vhd:156:12 */
  assign regweh = n1367; // (signal)
  /*# t80.vhd:157:12 */
  assign regwel = n1368; // (signal)
  /*# t80.vhd:158:12 */
  assign alternate = n1879; // (signal)
  /*# t80.vhd:161:12 */
  assign wz = n1880; // (signal)
  /*# t80.vhd:162:12 */
  assign ir = n1881; // (signal)
  /*# t80.vhd:163:12 */
  assign iset = n1882; // (signal)
  /*# t80.vhd:164:12 */
  assign regbusa_r = n1884; // (signal)
  /*# t80.vhd:165:12 */
  assign mulu_prod32 = n1886; // (signal)
  /*# t80.vhd:166:12 */
  assign mulu_tmp = n1859; // (signal)
  /*# t80.vhd:167:12 */
  assign mulu_fakt1 = n1888; // (signal)
  /*# t80.vhd:169:12 */
  assign id16 = n1271; // (signal)
  /*# t80.vhd:170:12 */
  assign save_mux = n301; // (signal)
  /*# t80.vhd:172:12 */
  assign tstate = n1889; // (signal)
  /*# t80.vhd:173:12 */
  assign mcycle = n1890; // (signal)
  /*# t80.vhd:174:12 */
  assign inte_ff1 = n1891; // (signal)
  /*# t80.vhd:175:12 */
  assign inte_ff2 = n1892; // (signal)
  /*# t80.vhd:176:12 */
  assign halt_ff = n1893; // (signal)
  /*# t80.vhd:177:12 */
  assign busreq_s = n1894; // (signal)
  /*# t80.vhd:178:12 */
  assign busack = n1895; // (signal)
  /*# t80.vhd:179:12 */
  assign clken = n274; // (signal)
  /*# t80.vhd:180:12 */
  assign nmi_s = n1896; // (signal)
  /*# t80.vhd:181:12 */
  assign istatus = n1897; // (signal)
  /*# t80.vhd:183:12 */
  assign di_reg = di; // (signal)
  /*# t80.vhd:184:12 */
  assign t_res = n277; // (signal)
  /*# t80.vhd:185:12 */
  assign xy_state = n1898; // (signal)
  /*# t80.vhd:186:12 */
  assign pre_xy_f_m = n1899; // (signal)
  /*# t80.vhd:187:12 */
  assign nextis_xy_fetch = n299; // (signal)
  /*# t80.vhd:188:12 */
  assign xy_ind = n1900; // (signal)
  /*# t80.vhd:189:12 */
  assign no_btr = n1901; // (signal)
  /*# t80.vhd:190:12 */
  assign btr_r = n1902; // (signal)
  /*# t80.vhd:191:12 */
  assign auto_wait = n1854; // (signal)
  /*# t80.vhd:192:12 */
  assign auto_wait_t1 = n1903; // (signal)
  /*# t80.vhd:193:12 */
  assign auto_wait_t2 = n1904; // (signal)
  /*# t80.vhd:194:12 */
  assign incdecz = n1906; // (signal)
  /*# t80.vhd:197:12 */
  assign busb = n1908; // (signal)
  /*# t80.vhd:198:12 */
  assign busa = n1910; // (signal)
  /*# t80.vhd:203:12 */
  assign read_to_reg_r = n1911; // (signal)
  /*# t80.vhd:204:12 */
  assign arith16_r = n1912; // (signal)
  /*# t80.vhd:205:12 */
  assign z16_r = n1913; // (signal)
  /*# t80.vhd:206:12 */
  assign alu_op_r = n1914; // (signal)
  /*# t80.vhd:207:12 */
  assign save_alu_r = n1915; // (signal)
  /*# t80.vhd:208:12 */
  assign preservec_r = n1916; // (signal)
  /*# t80.vhd:209:12 */
  assign mcycles = n1917; // (signal)
  /*# t80.vhd:214:12 */
  assign intcycle = n1918; // (signal)
  /*# t80.vhd:215:12 */
  assign nmicycle = n1919; // (signal)
  /*# t80.vhd:253:12 */
  assign i_rxdd = n1920; // (signal)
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
  assign n322 = n966 ? imode : istatus;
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
  assign n399 = n344 ? n398 : n1863;
  /*# t80.vhd:144:12 */
  assign n400 = r[6:0]; // extract
  /*# t80.vhd:448:13 */
  assign n401 = n721 ? n347 : n400;
  /*# t80.vhd:451:17 */
  assign n402 = n357 & n344;
  /*# t80.vhd:451:17 */
  assign n403 = n344 ? n372 : ir;
  /*# t80.vhd:451:17 */
  assign n404 = n344 ? n392 : iset;
  /*# t80.vhd:429:12 */
  assign n405 = n967 ? n395 : xy_state;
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
  /*# t80.vhd:511:38 */
  assign n422 = call | rstp;
  /*# t80.vhd:514:34 */
  assign n423 = mcycle == mcycles;
  /*# t80.vhd:514:44 */
  assign n424 = nmicycle & n423;
  /*# t80.vhd:517:34 */
  assign n426 = mcycle == 3'b011;
  /*# t80.vhd:517:42 */
  assign n427 = intcycle & n426;
  /*# t80.vhd:517:73 */
  assign n429 = istatus == 2'b10;
  /*# t80.vhd:517:61 */
  assign n430 = n429 & n427;
  /*# t80.vhd:519:76 */
  assign n431 = wz[7:0]; // extract
  /*# t80.vhd:521:86 */
  assign n432 = wz[7:0]; // extract
  /*# t80.vhd:525:41 */
  assign n434 = xy_state == 2'b00;
  /*# t80.vhd:528:33 */
  assign n435 = nextis_xy_fetch ? pc : wz;
  /*# t80.vhd:525:29 */
  assign n436 = n434 ? regbusc : n435;
  /*# t80.vhd:524:25 */
  assign n438 = set_addr_to == 3'b010;
  /*# t80.vhd:545:76 */
  assign n439 = {acc, di_reg};
  /*# t80.vhd:545:86 */
  assign n442 = n439 + 16'b0000000000000001;
  /*# t80.vhd:534:25 */
  assign n444 = set_addr_to == 3'b100;
  /*# t80.vhd:546:25 */
  assign n446 = set_addr_to == 3'b101;
  /*# t80.vhd:555:82 */
  assign n448 = setwz == 2'b01;
  /*# t80.vhd:556:95 */
  assign n451 = regbusc + 16'b0000000000000001;
  /*# t80.vhd:555:73 */
  assign n452 = n448 ? n451 : wz;
  /*# t80.vhd:558:82 */
  assign n454 = setwz == 2'b10;
  /*# t80.vhd:559:106 */
  assign n455 = regbusc[7:0]; // extract
  /*# t80.vhd:559:119 */
  assign n458 = n455 + 8'b00000001;
  /*# t80.vhd:558:73 */
  assign n459 = {acc, n458};
  /*# t80.vhd:558:73 */
  assign n460 = n454 ? n459 : n452;
  /*# t80.vhd:548:25 */
  assign n462 = set_addr_to == 3'b000;
  /*# t80.vhd:565:74 */
  assign n464 = setwz == 2'b10;
  /*# t80.vhd:566:98 */
  assign n465 = regbusc[7:0]; // extract
  /*# t80.vhd:566:111 */
  assign n468 = n465 + 8'b00000001;
  /*# t80.vhd:565:65 */
  assign n469 = {acc, n468};
  /*# t80.vhd:565:65 */
  assign n470 = n464 ? n469 : wz;
  /*# t80.vhd:563:25 */
  assign n472 = set_addr_to == 3'b001;
  /*# t80.vhd:571:108 */
  assign n474 = wz + 16'b0000000000000001;
  /*# t80.vhd:574:92 */
  assign n475 = wz[7:0]; // extract
  /*# t80.vhd:575:82 */
  assign n477 = setwz == 2'b10;
  /*# t80.vhd:576:101 */
  assign n478 = wz[7:0]; // extract
  /*# t80.vhd:576:114 */
  assign n481 = n478 + 8'b00000001;
  /*# t80.vhd:575:73 */
  assign n482 = {acc, n481};
  /*# t80.vhd:575:73 */
  assign n483 = n477 ? n482 : wz;
  /*# t80.vhd:570:29 */
  assign n484 = {di_reg, n475};
  /*# t80.vhd:570:29 */
  assign n485 = inc_wz ? n474 : n484;
  /*# t80.vhd:570:29 */
  assign n486 = inc_wz ? wz : n483;
  /*# t80.vhd:569:25 */
  assign n488 = set_addr_to == 3'b110;
  /*# t80.vhd:523:25 */
  assign n489 = {n488, n472, n462, n446, n444, n438};
  /*# t80.vhd:525:29 */
  assign n490 = n436[7:0]; // extract
  /*# t80.vhd:145:12 */
  assign n491 = sp[7:0]; // extract
  /*# t80.vhd:150:12 */
  assign n492 = regbusc[7:0]; // extract
  /*# t80.vhd:150:12 */
  assign n493 = regbusc[7:0]; // extract
  /*# t80.vhd:570:29 */
  assign n494 = n485[7:0]; // extract
  /*# t80.vhd:145:16 */
  assign n495 = pc[7:0]; // extract
  /*# t80.vhd:523:25 */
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
  /*# t80.vhd:525:29 */
  assign n497 = n436[15:8]; // extract
  /*# t80.vhd:145:12 */
  assign n498 = sp[15:8]; // extract
  /*# t80.vhd:150:12 */
  assign n499 = regbusc[15:8]; // extract
  /*# t80.vhd:150:12 */
  assign n500 = regbusc[15:8]; // extract
  /*# t80.vhd:570:29 */
  assign n501 = n485[15:8]; // extract
  /*# t80.vhd:145:16 */
  assign n502 = pc[15:8]; // extract
  /*# t80.vhd:523:25 */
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
  /*# t80.vhd:523:25 */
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
  /*# t80.vhd:517:21 */
  assign n505 = {n503, n496};
  /*# t80.vhd:517:21 */
  assign n506 = {i, n431};
  /*# t80.vhd:517:21 */
  assign n507 = n430 ? n506 : n505;
  /*# t80.vhd:517:21 */
  assign n508 = {i, n432};
  /*# t80.vhd:517:21 */
  assign n509 = n430 ? n508 : pc;
  /*# t80.vhd:517:21 */
  assign n510 = n430 ? wz : n504;
  /*# t80.vhd:514:21 */
  assign n512 = n424 ? 16'b0000000001100110 : n507;
  /*# t80.vhd:514:21 */
  assign n514 = n424 ? 16'b0000000001100110 : n509;
  /*# t80.vhd:514:21 */
  assign n515 = n424 ? wz : n510;
  /*# t80.vhd:511:21 */
  assign n516 = n422 ? wz : n512;
  /*# t80.vhd:511:21 */
  assign n517 = n422 ? wz : n514;
  /*# t80.vhd:511:21 */
  assign n518 = n422 ? wz : n515;
  /*# t80.vhd:508:21 */
  assign n519 = jumpxy ? regbusc : n516;
  /*# t80.vhd:508:21 */
  assign n520 = jumpxy ? regbusc : n517;
  /*# t80.vhd:508:21 */
  assign n521 = jumpxy ? wz : n518;
  /*# t80.vhd:503:21 */
  assign n522 = {di_reg, n420};
  /*# t80.vhd:503:21 */
  assign n523 = jump ? n522 : n519;
  /*# t80.vhd:503:21 */
  assign n524 = {di_reg, n421};
  /*# t80.vhd:503:21 */
  assign n525 = jump ? n524 : n520;
  /*# t80.vhd:503:21 */
  assign n526 = jump ? wz : n521;
  /*# t80.vhd:585:58 */
  assign n528 = setwz == 2'b11;
  /*# t80.vhd:585:49 */
  assign n529 = n528 ? id16 : n526;
  /*# t80.vhd:594:32 */
  assign n530 = ~acc;
  /*# t80.vhd:595:45 */
  assign n531 = acc[5]; // extract
  /*# t80.vhd:595:38 */
  assign n532 = ~n531;
  /*# t80.vhd:597:45 */
  assign n534 = acc[3]; // extract
  /*# t80.vhd:597:38 */
  assign n535 = ~n534;
  /*# t80.vhd:501:17 */
  assign n537 = n565 ? n530 : acc;
  /*# t80.vhd:592:21 */
  assign n538 = {n532, 1'b1, n535};
  /*# t80.vhd:141:17 */
  assign n539 = f[1]; // extract
  /*# t80.vhd:592:21 */
  assign n540 = i_cpl ? 1'b1 : n539;
  /*# t80.vhd:141:17 */
  assign n541 = f[5:3]; // extract
  /*# t80.vhd:592:21 */
  assign n542 = i_cpl ? n538 : n541;
  /*# t80.vhd:602:43 */
  assign n543 = f[0]; // extract
  /*# t80.vhd:602:38 */
  assign n544 = ~n543;
  /*# t80.vhd:603:41 */
  assign n545 = acc[5]; // extract
  /*# t80.vhd:604:39 */
  assign n546 = f[0]; // extract
  /*# t80.vhd:605:41 */
  assign n547 = acc[3]; // extract
  /*# t80.vhd:600:21 */
  assign n549 = {1'b0, n544};
  /*# t80.vhd:600:21 */
  assign n550 = {n545, n546, n547};
  /*# t80.vhd:141:17 */
  assign n551 = f[0]; // extract
  /*# t80.vhd:141:17 */
  assign n552 = {n540, n551};
  /*# t80.vhd:600:21 */
  assign n553 = i_ccf ? n549 : n552;
  /*# t80.vhd:600:21 */
  assign n554 = i_ccf ? n550 : n542;
  /*# t80.vhd:611:41 */
  assign n556 = acc[5]; // extract
  /*# t80.vhd:613:41 */
  assign n558 = acc[3]; // extract
  /*# t80.vhd:608:21 */
  assign n560 = {1'b0, 1'b1};
  /*# t80.vhd:608:21 */
  assign n561 = {n556, 1'b0, n558};
  /*# t80.vhd:608:21 */
  assign n562 = i_scf ? n560 : n553;
  /*# t80.vhd:608:21 */
  assign n563 = i_scf ? n561 : n554;
  /*# t80.vhd:501:17 */
  assign n564 = t_res ? n523 : n1863;
  /*# t80.vhd:501:17 */
  assign n565 = i_cpl & t_res;
  /*# t80.vhd:141:17 */
  assign n566 = f[1:0]; // extract
  /*# t80.vhd:501:17 */
  assign n567 = t_res ? n562 : n566;
  /*# t80.vhd:141:17 */
  assign n568 = f[5:3]; // extract
  /*# t80.vhd:501:17 */
  assign n569 = t_res ? n563 : n568;
  /*# t80.vhd:501:17 */
  assign n570 = t_res ? n525 : pc;
  /*# t80.vhd:501:17 */
  assign n571 = t_res ? n529 : wz;
  /*# t80.vhd:501:17 */
  assign n572 = t_res ? n419 : btr_r;
  /*# t80.vhd:501:17 */
  assign n574 = t_res ? alu_op : 4'b0000;
  /*# t80.vhd:501:17 */
  assign n576 = t_res ? save_alu : 1'b0;
  /*# t80.vhd:618:52 */
  assign n577 = {28'b0, tstate};  // uext
  /*# t80.vhd:618:52 */
  assign n579 = n577 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:618:56 */
  assign n580 = i_btr & n579;
  /*# t80.vhd:618:78 */
  assign n581 = ir[0]; // extract
  /*# t80.vhd:618:72 */
  assign n582 = n581 & n580;
  /*# t80.vhd:618:100 */
  assign n583 = {28'b0, tstate};  // uext
  /*# t80.vhd:618:100 */
  assign n585 = n583 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:618:104 */
  assign n586 = i_btr & n585;
  /*# t80.vhd:618:126 */
  assign n587 = ir[0]; // extract
  /*# t80.vhd:618:130 */
  assign n588 = ~n587;
  /*# t80.vhd:618:120 */
  assign n589 = n588 & n586;
  /*# t80.vhd:618:89 */
  assign n590 = n582 | n589;
  /*# t80.vhd:619:61 */
  assign n592 = {1'b0, di_reg};
  /*# t80.vhd:619:101 */
  assign n593 = id16[7:0]; // extract
  /*# t80.vhd:619:78 */
  assign n595 = {1'b0, n593};
  /*# t80.vhd:619:71 */
  assign n596 = n592 + n595;
  /*# t80.vhd:620:68 */
  assign n597 = di_reg[7]; // extract
  /*# t80.vhd:621:65 */
  assign n598 = n596[8]; // extract
  /*# t80.vhd:622:65 */
  assign n599 = n596[8]; // extract
  /*# t80.vhd:623:61 */
  assign n601 = n596 & 9'b000000111;
  /*# t80.vhd:623:86 */
  assign n603 = {1'b0, busa};
  /*# t80.vhd:623:78 */
  assign n604 = n601 ^ n603;
  /*# t80.vhd:624:70 */
  assign n605 = n604[0]; // extract
  /*# t80.vhd:624:81 */
  assign n606 = n604[1]; // extract
  /*# t80.vhd:624:74 */
  assign n607 = n605 ^ n606;
  /*# t80.vhd:624:92 */
  assign n608 = n604[2]; // extract
  /*# t80.vhd:624:85 */
  assign n609 = n607 ^ n608;
  /*# t80.vhd:624:103 */
  assign n610 = n604[3]; // extract
  /*# t80.vhd:624:96 */
  assign n611 = n609 ^ n610;
  /*# t80.vhd:624:114 */
  assign n612 = n604[4]; // extract
  /*# t80.vhd:624:107 */
  assign n613 = n611 ^ n612;
  /*# t80.vhd:624:125 */
  assign n614 = n604[5]; // extract
  /*# t80.vhd:624:118 */
  assign n615 = n613 ^ n614;
  /*# t80.vhd:624:136 */
  assign n616 = n604[6]; // extract
  /*# t80.vhd:624:129 */
  assign n617 = n615 ^ n616;
  /*# t80.vhd:624:147 */
  assign n618 = n604[7]; // extract
  /*# t80.vhd:624:140 */
  assign n619 = n617 ^ n618;
  /*# t80.vhd:624:62 */
  assign n620 = ~n619;
  /*# t80.vhd:618:41 */
  assign n621 = {n620, n597, n598};
  /*# t80.vhd:141:17 */
  assign n622 = f[2]; // extract
  /*# t80.vhd:141:17 */
  assign n623 = {n622, n567};
  /*# t80.vhd:618:41 */
  assign n624 = n590 ? n621 : n623;
  /*# t80.vhd:141:17 */
  assign n625 = n569[1]; // extract
  /*# t80.vhd:618:41 */
  assign n626 = n590 ? n599 : n625;
  /*# t80.vhd:141:17 */
  assign n627 = n569[2]; // extract
  /*# t80.vhd:141:17 */
  assign n628 = n569[0]; // extract
  /*# t80.vhd:627:27 */
  assign n630 = {28'b0, tstate};  // uext
  /*# t80.vhd:627:27 */
  assign n632 = n630 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:627:31 */
  assign n633 = wait_n & n632;
  /*# t80.vhd:628:29 */
  assign n635 = iset == 2'b01;
  /*# t80.vhd:628:47 */
  assign n637 = mcycle == 3'b111;
  /*# t80.vhd:628:36 */
  assign n638 = n637 & n635;
  /*# t80.vhd:627:17 */
  assign n639 = n660 ? dinst : ir;
  /*# t80.vhd:632:51 */
  assign n640 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:632:51 */
  assign n641 = pc + n640;
  /*# t80.vhd:633:91 */
  assign n642 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:633:91 */
  assign n643 = pc + n642;
  /*# t80.vhd:635:34 */
  assign n645 = pc + 16'b0000000000000001;
  /*# t80.vhd:634:21 */
  assign n646 = inc_pc ? n645 : n570;
  /*# t80.vhd:631:21 */
  assign n647 = jumpe ? n641 : n646;
  /*# t80.vhd:631:21 */
  assign n648 = jumpe ? n643 : n571;
  /*# t80.vhd:638:34 */
  assign n650 = pc - 16'b0000000000000010;
  /*# t80.vhd:637:21 */
  assign n651 = btr_r ? n650 : n647;
  /*# t80.vhd:642:77 */
  assign n652 = ir[5:3]; // extract
  /*# t80.vhd:161:12 */
  assign n654 = n653[15:6]; // extract
  /*# t80.vhd:161:12 */
  assign n655 = n653[2:0]; // extract
  /*# t80.vhd:640:21 */
  assign n656 = {n654, n652, n655};
  /*# t80.vhd:640:21 */
  assign n657 = rstp ? n656 : n648;
  /*# t80.vhd:627:17 */
  assign n658 = n633 ? n651 : n570;
  /*# t80.vhd:627:17 */
  assign n659 = n633 ? n657 : n571;
  /*# t80.vhd:627:17 */
  assign n660 = n638 & n633;
  /*# t80.vhd:645:27 */
  assign n661 = {28'b0, tstate};  // uext
  /*# t80.vhd:645:27 */
  assign n663 = n661 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:645:42 */
  assign n665 = mcycle == 3'b110;
  /*# t80.vhd:645:31 */
  assign n666 = n665 & n663;
  /*# t80.vhd:646:88 */
  assign n667 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:646:88 */
  assign n668 = regbusc + n667;
  /*# t80.vhd:645:17 */
  assign n669 = n666 ? n668 : n659;
  /*# t80.vhd:649:51 */
  assign n671 = mcycle == 3'b011;
  /*# t80.vhd:649:70 */
  assign n672 = {28'b0, tstate};  // uext
  /*# t80.vhd:649:70 */
  assign n674 = n672 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:649:59 */
  assign n675 = n674 & n671;
  /*# t80.vhd:649:85 */
  assign n676 = ~no_btr;
  /*# t80.vhd:649:74 */
  assign n677 = n676 & n675;
  /*# t80.vhd:650:63 */
  assign n678 = i_bt | i_bc;
  /*# t80.vhd:651:83 */
  assign n681 = pc - 16'b0000000000000001;
  /*# t80.vhd:649:41 */
  assign n682 = n683 ? n681 : n669;
  /*# t80.vhd:649:41 */
  assign n683 = n678 & n677;
  /*# t80.vhd:655:28 */
  assign n684 = {28'b0, tstate};  // uext
  /*# t80.vhd:655:28 */
  assign n686 = n684 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:655:32 */
  assign n687 = wait_n & n686;
  /*# t80.vhd:655:61 */
  assign n688 = {28'b0, tstate};  // uext
  /*# t80.vhd:655:61 */
  assign n690 = n688 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:655:76 */
  assign n692 = mcycle == 3'b001;
  /*# t80.vhd:655:65 */
  assign n693 = n692 & n690;
  /*# t80.vhd:655:50 */
  assign n694 = n687 | n693;
  /*# t80.vhd:656:33 */
  assign n695 = incdec_16[2:0]; // extract
  /*# t80.vhd:656:46 */
  assign n697 = n695 == 3'b111;
  /*# t80.vhd:657:37 */
  assign n698 = incdec_16[3]; // extract
  /*# t80.vhd:658:38 */
  assign n700 = sp - 16'b0000000000000001;
  /*# t80.vhd:660:38 */
  assign n702 = sp + 16'b0000000000000001;
  /*# t80.vhd:657:25 */
  assign n703 = n698 ? n700 : n702;
  /*# t80.vhd:655:17 */
  assign n704 = n705 ? n703 : sp;
  /*# t80.vhd:655:17 */
  assign n705 = n697 & n694;
  /*# t80.vhd:665:17 */
  assign n706 = ldsphl ? regbusc : n704;
  /*# t80.vhd:668:17 */
  assign n707 = exchangeaf ? ap : n537;
  /*# t80.vhd:141:17 */
  assign n708 = f[7:6]; // extract
  /*# t80.vhd:141:17 */
  assign n709 = {n708, n627, n626, n628, n624};
  /*# t80.vhd:668:17 */
  assign n710 = exchangeaf ? fp : n709;
  /*# t80.vhd:668:17 */
  assign n711 = exchangeaf ? acc : ap;
  /*# t80.vhd:668:17 */
  assign n712 = exchangeaf ? f : fp;
  /*# t80.vhd:675:34 */
  assign n713 = ~alternate;
  /*# t80.vhd:674:17 */
  assign n714 = exchangers ? n713 : alternate;
  /*# t80.vhd:448:13 */
  assign n715 = n340 ? n399 : n564;
  /*# t80.vhd:448:13 */
  assign n716 = n340 ? acc : n707;
  /*# t80.vhd:448:13 */
  assign n717 = n340 ? f : n710;
  /*# t80.vhd:448:13 */
  assign n718 = n340 ? ap : n711;
  /*# t80.vhd:448:13 */
  assign n719 = n340 ? fp : n712;
  /*# t80.vhd:448:13 */
  assign n721 = n344 & n340;
  /*# t80.vhd:448:13 */
  assign n722 = n340 ? sp : n706;
  /*# t80.vhd:448:13 */
  assign n723 = n340 ? n360 : n658;
  /*# t80.vhd:448:13 */
  assign n724 = n340 ? alternate : n714;
  /*# t80.vhd:448:13 */
  assign n725 = n340 ? wz : n682;
  /*# t80.vhd:448:13 */
  assign n726 = n340 ? n403 : n639;
  /*# t80.vhd:448:13 */
  assign n727 = n340 ? n404 : n412;
  /*# t80.vhd:448:13 */
  assign n728 = n344 & n340;
  /*# t80.vhd:448:13 */
  assign n729 = n340 ? n406 : n415;
  /*# t80.vhd:448:13 */
  assign n730 = n340 ? btr_r : n572;
  /*# t80.vhd:448:13 */
  assign n732 = n340 ? 4'b0000 : n574;
  /*# t80.vhd:448:13 */
  assign n735 = n340 ? 1'b0 : n576;
  /*# t80.vhd:679:23 */
  assign n738 = {28'b0, tstate};  // uext
  /*# t80.vhd:679:23 */
  assign n740 = n738 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:161:12 */
  assign n741 = n725[7:0]; // extract
  /*# t80.vhd:680:17 */
  assign n742 = ldz ? di_reg : n741;
  /*# t80.vhd:161:12 */
  assign n743 = n725[15:8]; // extract
  /*# t80.vhd:683:17 */
  assign n744 = ldw ? di_reg : n743;
  /*# t80.vhd:687:30 */
  assign n745 = special_ld[2]; // extract
  /*# t80.vhd:688:36 */
  assign n746 = special_ld[1:0]; // extract
  /*# t80.vhd:692:71 */
  assign n747 = i[7]; // extract
  /*# t80.vhd:694:62 */
  assign n749 = i == 8'b00000000;
  /*# t80.vhd:694:57 */
  assign n752 = n749 ? 1'b1 : 1'b0;
  /*# t80.vhd:700:71 */
  assign n753 = i[5]; // extract
  /*# t80.vhd:702:71 */
  assign n755 = i[3]; // extract
  /*# t80.vhd:689:21 */
  assign n758 = n746 == 2'b00;
  /*# t80.vhd:709:71 */
  assign n759 = r[7]; // extract
  /*# t80.vhd:711:62 */
  assign n761 = r == 8'b00000000;
  /*# t80.vhd:711:57 */
  assign n764 = n761 ? 1'b1 : 1'b0;
  /*# t80.vhd:717:71 */
  assign n765 = r[5]; // extract
  /*# t80.vhd:719:71 */
  assign n767 = r[3]; // extract
  /*# t80.vhd:706:21 */
  assign n770 = n746 == 2'b01;
  /*# t80.vhd:722:21 */
  assign n772 = n746 == 2'b10;
  /*# t80.vhd:688:21 */
  assign n773 = {n772, n770, n758};
  /*# t80.vhd:688:21 */
  always @*
    case (n773)
      3'b100: n774 = n716;
      3'b010: n774 = r;
      3'b001: n774 = i;
      default: n774 = n716;
    endcase
  /*# t80.vhd:141:17 */
  assign n775 = n717[1]; // extract
  /*# t80.vhd:688:21 */
  always @*
    case (n773)
      3'b100: n776 = n775;
      3'b010: n776 = 1'b0;
      3'b001: n776 = 1'b0;
      default: n776 = n775;
    endcase
  /*# t80.vhd:141:17 */
  assign n777 = n717[2]; // extract
  /*# t80.vhd:688:21 */
  always @*
    case (n773)
      3'b100: n778 = n777;
      3'b010: n778 = inte_ff2;
      3'b001: n778 = inte_ff2;
      default: n778 = n777;
    endcase
  /*# t80.vhd:141:17 */
  assign n779 = n717[3]; // extract
  /*# t80.vhd:688:21 */
  always @*
    case (n773)
      3'b100: n780 = n779;
      3'b010: n780 = n767;
      3'b001: n780 = n755;
      default: n780 = n779;
    endcase
  /*# t80.vhd:141:17 */
  assign n781 = n717[4]; // extract
  /*# t80.vhd:688:21 */
  always @*
    case (n773)
      3'b100: n782 = n781;
      3'b010: n782 = 1'b0;
      3'b001: n782 = 1'b0;
      default: n782 = n781;
    endcase
  /*# t80.vhd:141:17 */
  assign n783 = n717[5]; // extract
  /*# t80.vhd:688:21 */
  always @*
    case (n773)
      3'b100: n784 = n783;
      3'b010: n784 = n765;
      3'b001: n784 = n753;
      default: n784 = n783;
    endcase
  /*# t80.vhd:141:17 */
  assign n785 = n717[6]; // extract
  /*# t80.vhd:688:21 */
  always @*
    case (n773)
      3'b100: n786 = n785;
      3'b010: n786 = n764;
      3'b001: n786 = n752;
      default: n786 = n785;
    endcase
  /*# t80.vhd:141:17 */
  assign n787 = n717[7]; // extract
  /*# t80.vhd:688:21 */
  always @*
    case (n773)
      3'b100: n788 = n787;
      3'b010: n788 = n759;
      3'b001: n788 = n747;
      default: n788 = n787;
    endcase
  /*# t80.vhd:688:21 */
  always @*
    case (n773)
      3'b100: n789 = acc;
      3'b010: n789 = i;
      3'b001: n789 = i;
      default: n789 = i;
    endcase
  /*# t80.vhd:144:12 */
  assign n790 = r[7]; // extract
  /*# t80.vhd:144:12 */
  assign n791 = {n790, n401};
  /*# t80.vhd:688:21 */
  always @*
    case (n773)
      3'b100: n792 = n791;
      3'b010: n792 = n791;
      3'b001: n792 = n791;
      default: n792 = acc;
    endcase
  /*# t80.vhd:679:13 */
  assign n793 = n801 ? n774 : n716;
  /*# t80.vhd:687:17 */
  assign n794 = {n788, n786, n784, n782, n780, n778, n776};
  /*# t80.vhd:141:17 */
  assign n795 = n717[7:1]; // extract
  /*# t80.vhd:679:13 */
  assign n796 = n803 ? n794 : n795;
  /*# t80.vhd:429:12 */
  assign n797 = n958 ? n789 : i;
  /*# t80.vhd:144:12 */
  assign n798 = r[7]; // extract
  /*# t80.vhd:144:12 */
  assign n799 = {n798, n401};
  /*# t80.vhd:687:17 */
  assign n800 = n745 ? n792 : n799;
  /*# t80.vhd:679:13 */
  assign n801 = n745 & n740;
  /*# t80.vhd:679:13 */
  assign n803 = n745 & n740;
  /*# t80.vhd:141:17 */
  assign n804 = n717[0]; // extract
  /*# t80.vhd:679:13 */
  assign n805 = n745 & n740;
  /*# t80.vhd:144:12 */
  assign n806 = r[7]; // extract
  /*# t80.vhd:144:12 */
  assign n807 = {n806, n401};
  /*# t80.vhd:679:13 */
  assign n808 = n740 ? n800 : n807;
  /*# t80.vhd:679:13 */
  assign n809 = {n744, n742};
  /*# t80.vhd:679:13 */
  assign n810 = n740 ? n809 : n725;
  /*# t80.vhd:730:24 */
  assign n811 = ~i_djnz;
  /*# t80.vhd:730:30 */
  assign n812 = save_alu_r & n811;
  /*# t80.vhd:730:64 */
  assign n814 = alu_op_r == 4'b1001;
  /*# t80.vhd:730:52 */
  assign n815 = n812 | n814;
  /*# t80.vhd:739:43 */
  assign n816 = f_out[7:1]; // extract
  /*# t80.vhd:740:36 */
  assign n817 = ~preservec_r;
  /*# t80.vhd:741:43 */
  assign n818 = f_out[0]; // extract
  /*# t80.vhd:740:21 */
  assign n819 = n817 ? n818 : n804;
  /*# t80.vhd:730:13 */
  assign n820 = {n816, n819};
  /*# t80.vhd:141:17 */
  assign n821 = {n796, n804};
  /*# t80.vhd:730:13 */
  assign n822 = n815 ? n820 : n821;
  /*# t80.vhd:745:28 */
  assign n823 = i_inrc & t_res;
  /*# t80.vhd:748:60 */
  assign n826 = di_reg[3]; // extract
  /*# t80.vhd:749:60 */
  assign n827 = di_reg[5]; // extract
  /*# t80.vhd:750:39 */
  assign n829 = di_reg == 8'b00000000;
  /*# t80.vhd:750:17 */
  assign n832 = n829 ? 1'b1 : 1'b0;
  /*# t80.vhd:755:36 */
  assign n833 = di_reg[7]; // extract
  /*# t80.vhd:756:41 */
  assign n834 = di_reg[0]; // extract
  /*# t80.vhd:756:55 */
  assign n835 = di_reg[1]; // extract
  /*# t80.vhd:756:45 */
  assign n836 = n834 ^ n835;
  /*# t80.vhd:756:69 */
  assign n837 = di_reg[2]; // extract
  /*# t80.vhd:756:59 */
  assign n838 = n836 ^ n837;
  /*# t80.vhd:756:83 */
  assign n839 = di_reg[3]; // extract
  /*# t80.vhd:756:73 */
  assign n840 = n838 ^ n839;
  /*# t80.vhd:757:27 */
  assign n841 = di_reg[4]; // extract
  /*# t80.vhd:756:87 */
  assign n842 = n840 ^ n841;
  /*# t80.vhd:757:41 */
  assign n843 = di_reg[5]; // extract
  /*# t80.vhd:757:31 */
  assign n844 = n842 ^ n843;
  /*# t80.vhd:757:55 */
  assign n845 = di_reg[6]; // extract
  /*# t80.vhd:757:45 */
  assign n846 = n844 ^ n845;
  /*# t80.vhd:757:69 */
  assign n847 = di_reg[7]; // extract
  /*# t80.vhd:757:59 */
  assign n848 = n846 ^ n847;
  /*# t80.vhd:756:30 */
  assign n849 = ~n848;
  /*# t80.vhd:745:13 */
  assign n850 = {n833, n832, n827, 1'b0, n826, n849, 1'b0};
  /*# t80.vhd:141:17 */
  assign n851 = n822[7:1]; // extract
  /*# t80.vhd:745:13 */
  assign n852 = n823 ? n850 : n851;
  /*# t80.vhd:141:17 */
  assign n853 = n822[0]; // extract
  /*# t80.vhd:760:23 */
  assign n854 = {28'b0, tstate};  // uext
  /*# t80.vhd:760:23 */
  assign n856 = n854 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:760:44 */
  assign n857 = ~auto_wait_t1;
  /*# t80.vhd:760:27 */
  assign n858 = n857 & n856;
  /*# t80.vhd:762:57 */
  assign n859 = i_rld | i_rrd;
  /*# t80.vhd:763:50 */
  assign n860 = ~i_rxdd;
  /*# t80.vhd:763:41 */
  assign n861 = n860 ? busb : n1864;
  /*# t80.vhd:767:43 */
  assign n862 = busa[3:0]; // extract
  /*# t80.vhd:768:43 */
  assign n863 = busb[3:0]; // extract
  /*# t80.vhd:766:17 */
  assign n864 = {n863, n862};
  /*# t80.vhd:766:17 */
  assign n865 = i_rld ? n864 : n861;
  /*# t80.vhd:771:43 */
  assign n866 = busb[7:4]; // extract
  /*# t80.vhd:772:43 */
  assign n867 = busa[3:0]; // extract
  /*# t80.vhd:770:17 */
  assign n868 = {n867, n866};
  /*# t80.vhd:770:17 */
  assign n869 = i_rrd ? n868 : n865;
  /*# t80.vhd:760:13 */
  assign n870 = n858 ? n869 : n1864;
  /*# t80.vhd:429:12 */
  assign n871 = n977 ? n859 : i_rxdd;
  /*# t80.vhd:779:17 */
  assign n874 = {1'b1, 4'b0111};
  /*# t80.vhd:203:12 */
  assign n875 = {read_to_reg, set_busa_to};
  /*# t80.vhd:779:17 */
  assign n876 = read_to_acc ? n874 : n875;
  /*# t80.vhd:776:13 */
  assign n878 = t_res ? n876 : 5'b00000;
  /*# t80.vhd:785:23 */
  assign n880 = {28'b0, tstate};  // uext
  /*# t80.vhd:785:23 */
  assign n882 = n880 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:785:27 */
  assign n883 = i_bt & n882;
  /*# t80.vhd:786:35 */
  assign n884 = alu_q[3]; // extract
  /*# t80.vhd:787:35 */
  assign n885 = alu_q[1]; // extract
  /*# t80.vhd:785:13 */
  assign n888 = {n885, 1'b0, n884};
  /*# t80.vhd:141:17 */
  assign n889 = n852[0]; // extract
  /*# t80.vhd:785:13 */
  assign n890 = n883 ? 1'b0 : n889;
  /*# t80.vhd:141:17 */
  assign n891 = n852[4:2]; // extract
  /*# t80.vhd:785:13 */
  assign n892 = n883 ? n888 : n891;
  /*# t80.vhd:141:17 */
  assign n894 = n852[6:5]; // extract
  /*# t80.vhd:141:17 */
  assign n895 = n852[1]; // extract
  /*# t80.vhd:791:43 */
  assign n896 = {28'b0, tstate};  // uext
  /*# t80.vhd:791:43 */
  assign n898 = n896 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:791:47 */
  assign n899 = i_bc & n898;
  /*# t80.vhd:792:72 */
  assign n900 = f_out[4]; // extract
  /*# t80.vhd:792:65 */
  assign n902 = {7'b0000000, n900};
  /*# t80.vhd:792:52 */
  assign n903 = alu_q - n902;
  /*# t80.vhd:793:55 */
  assign n904 = n903[3]; // extract
  /*# t80.vhd:794:55 */
  assign n905 = n903[1]; // extract
  /*# t80.vhd:141:17 */
  assign n906 = n892[0]; // extract
  /*# t80.vhd:791:33 */
  assign n907 = n899 ? n904 : n906;
  /*# t80.vhd:141:17 */
  assign n908 = n892[2]; // extract
  /*# t80.vhd:791:33 */
  assign n909 = n899 ? n905 : n908;
  /*# t80.vhd:141:17 */
  assign n911 = n892[1]; // extract
  /*# t80.vhd:796:27 */
  assign n913 = i_bc | i_bt;
  /*# t80.vhd:796:13 */
  assign n914 = n913 ? incdecz : n895;
  /*# t80.vhd:800:24 */
  assign n915 = {28'b0, tstate};  // uext
  /*# t80.vhd:800:24 */
  assign n917 = n915 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:800:43 */
  assign n918 = ~save_alu_r;
  /*# t80.vhd:800:28 */
  assign n919 = n918 & n917;
  /*# t80.vhd:800:66 */
  assign n920 = ~auto_wait_t1;
  /*# t80.vhd:800:49 */
  assign n921 = n920 & n919;
  /*# t80.vhd:801:48 */
  assign n923 = alu_op_r != 4'b0111;
  /*# t80.vhd:801:35 */
  assign n924 = n923 & save_alu_r;
  /*# t80.vhd:800:73 */
  assign n925 = n921 | n924;
  /*# t80.vhd:803:17 */
  assign n927 = read_to_reg_r == 5'b10111;
  /*# t80.vhd:805:17 */
  assign n929 = read_to_reg_r == 5'b10110;
  /*# t80.vhd:807:17 */
  assign n931 = read_to_reg_r == 5'b11000;
  /*# t80.vhd:809:17 */
  assign n933 = read_to_reg_r == 5'b11001;
  /*# t80.vhd:811:17 */
  assign n935 = read_to_reg_r == 5'b11011;
  /*# t80.vhd:802:17 */
  assign n936 = {n935, n933, n931, n929, n927};
  /*# t80.vhd:802:17 */
  always @*
    case (n936)
      5'b10000: n937 = n870;
      5'b01000: n937 = n870;
      5'b00100: n937 = n870;
      5'b00010: n937 = save_mux;
      5'b00001: n937 = n870;
      default: n937 = n870;
    endcase
  /*# t80.vhd:802:17 */
  always @*
    case (n936)
      5'b10000: n938 = n793;
      5'b01000: n938 = n793;
      5'b00100: n938 = n793;
      5'b00010: n938 = n793;
      5'b00001: n938 = save_mux;
      default: n938 = n793;
    endcase
  /*# t80.vhd:141:17 */
  assign n939 = {n894, n909, n911, n907, n914, n890, n853};
  /*# t80.vhd:802:17 */
  always @*
    case (n936)
      5'b10000: n940 = save_mux;
      5'b01000: n940 = n939;
      5'b00100: n940 = n939;
      5'b00010: n940 = n939;
      5'b00001: n940 = n939;
      default: n940 = n939;
    endcase
  /*# t80.vhd:145:12 */
  assign n941 = n722[7:0]; // extract
  /*# t80.vhd:802:17 */
  always @*
    case (n936)
      5'b10000: n942 = n941;
      5'b01000: n942 = n941;
      5'b00100: n942 = save_mux;
      5'b00010: n942 = n941;
      5'b00001: n942 = n941;
      default: n942 = n941;
    endcase
  /*# t80.vhd:145:12 */
  assign n943 = n722[15:8]; // extract
  /*# t80.vhd:802:17 */
  always @*
    case (n936)
      5'b10000: n944 = n943;
      5'b01000: n944 = save_mux;
      5'b00100: n944 = n943;
      5'b00010: n944 = n943;
      5'b00001: n944 = n943;
      default: n944 = n943;
    endcase
  /*# t80.vhd:815:17 */
  assign n945 = xybit_undoc ? alu_q : n937;
  /*# t80.vhd:800:13 */
  assign n946 = n925 ? n945 : n870;
  /*# t80.vhd:800:13 */
  assign n947 = n925 ? n938 : n793;
  /*# t80.vhd:141:17 */
  assign n948 = {n894, n909, n911, n907, n914, n890, n853};
  /*# t80.vhd:800:13 */
  assign n949 = n925 ? n940 : n948;
  /*# t80.vhd:800:13 */
  assign n950 = {n944, n942};
  /*# t80.vhd:800:13 */
  assign n951 = n925 ? n950 : n722;
  /*# t80.vhd:429:12 */
  assign n952 = clken ? n715 : n1863;
  /*# t80.vhd:429:12 */
  assign n953 = clken ? n946 : n1864;
  /*# t80.vhd:429:12 */
  assign n954 = clken ? n947 : acc;
  /*# t80.vhd:429:12 */
  assign n955 = clken ? n949 : f;
  /*# t80.vhd:429:12 */
  assign n956 = clken ? n718 : ap;
  /*# t80.vhd:429:12 */
  assign n957 = clken ? n719 : fp;
  /*# t80.vhd:429:12 */
  assign n958 = n805 & clken;
  /*# t80.vhd:429:12 */
  assign n959 = clken ? n808 : r;
  /*# t80.vhd:429:12 */
  assign n960 = clken ? n951 : sp;
  /*# t80.vhd:429:12 */
  assign n961 = clken ? n723 : pc;
  /*# t80.vhd:429:12 */
  assign n962 = clken ? n724 : alternate;
  /*# t80.vhd:429:12 */
  assign n963 = clken ? n810 : wz;
  /*# t80.vhd:429:12 */
  assign n964 = clken ? n726 : ir;
  /*# t80.vhd:429:12 */
  assign n965 = clken ? n727 : iset;
  /*# t80.vhd:429:12 */
  assign n966 = n321 & clken;
  /*# t80.vhd:429:12 */
  assign n967 = n728 & clken;
  /*# t80.vhd:429:12 */
  assign n968 = clken ? n729 : xy_ind;
  /*# t80.vhd:429:12 */
  assign n969 = clken ? n730 : btr_r;
  /*# t80.vhd:429:12 */
  assign n970 = clken ? n878 : read_to_reg_r;
  /*# t80.vhd:429:12 */
  assign n971 = clken ? arith16 : arith16_r;
  /*# t80.vhd:429:12 */
  assign n972 = clken ? n335 : z16_r;
  /*# t80.vhd:429:12 */
  assign n973 = clken ? n732 : alu_op_r;
  /*# t80.vhd:429:12 */
  assign n974 = clken ? n735 : save_alu_r;
  /*# t80.vhd:429:12 */
  assign n975 = clken ? preservec : preservec_r;
  /*# t80.vhd:429:12 */
  assign n976 = clken ? mcycles_d : mcycles;
  /*# t80.vhd:429:12 */
  assign n977 = n858 & clken;
  /*# t80.vhd:417:12 */
  assign n980 = dirset ? n318 : n952;
  /*# t80.vhd:417:12 */
  assign n981 = dirset ? n1864 : n953;
  /*# t80.vhd:417:12 */
  assign n982 = dirset ? n310 : n954;
  /*# t80.vhd:417:12 */
  assign n983 = dirset ? n311 : n955;
  /*# t80.vhd:417:12 */
  assign n984 = dirset ? n312 : n956;
  /*# t80.vhd:417:12 */
  assign n985 = dirset ? n313 : n957;
  /*# t80.vhd:417:12 */
  assign n986 = dirset ? n314 : n797;
  /*# t80.vhd:417:12 */
  assign n987 = dirset ? n315 : n959;
  /*# t80.vhd:417:12 */
  assign n988 = dirset ? n316 : n960;
  /*# t80.vhd:417:12 */
  assign n989 = dirset ? n317 : n961;
  /*# t80.vhd:417:12 */
  assign n990 = dirset ? alternate : n962;
  /*# t80.vhd:417:12 */
  assign n991 = dirset ? wz : n963;
  /*# t80.vhd:417:12 */
  assign n992 = dirset ? ir : n964;
  /*# t80.vhd:417:12 */
  assign n993 = dirset ? iset : n965;
  /*# t80.vhd:417:12 */
  assign n994 = dirset ? n319 : n322;
  /*# t80.vhd:417:12 */
  assign n995 = dirset ? xy_state : n405;
  /*# t80.vhd:417:12 */
  assign n996 = dirset ? xy_ind : n968;
  /*# t80.vhd:417:12 */
  assign n997 = dirset ? btr_r : n969;
  /*# t80.vhd:417:12 */
  assign n998 = dirset ? read_to_reg_r : n970;
  /*# t80.vhd:417:12 */
  assign n999 = dirset ? arith16_r : n971;
  /*# t80.vhd:417:12 */
  assign n1000 = dirset ? z16_r : n972;
  /*# t80.vhd:417:12 */
  assign n1001 = dirset ? alu_op_r : n973;
  /*# t80.vhd:417:12 */
  assign n1002 = dirset ? save_alu_r : n974;
  /*# t80.vhd:417:12 */
  assign n1003 = dirset ? preservec_r : n975;
  /*# t80.vhd:417:12 */
  assign n1004 = dirset ? mcycles : n976;
  /*# t80.vhd:417:12 */
  assign n1005 = dirset ? i_rxdd : n871;
  /*# t80.vhd:834:94 */
  assign n1093 = mulu_prod32[3:0]; // extract
  /*# t80.vhd:834:73 */
  assign n1094 = {4'b0, mulu_fakt1};  // uext
  /*# t80.vhd:834:73 */
  assign n1095 = {16'b0, n1093};  // uext
  /*# t80.vhd:834:73 */
  assign n1096 = n1094 * n1095; // umul
  /*# t80.vhd:834:136 */
  assign n1097 = mulu_prod32[31:16]; // extract
  /*# t80.vhd:834:124 */
  assign n1099 = {4'b0000, n1097};
  /*# t80.vhd:834:108 */
  assign n1100 = n1096 + n1099;
  /*# t80.vhd:835:45 */
  assign n1101 = mulu_prod32[15:4]; // extract
  /*# t80.vhd:845:39 */
  assign n1106 = set_busb_to[0]; // extract
  /*# t80.vhd:846:63 */
  assign n1107 = regbusb[7:0]; // extract
  /*# t80.vhd:848:63 */
  assign n1108 = regbusb[15:8]; // extract
  /*# t80.vhd:845:25 */
  assign n1109 = n1106 ? n1107 : n1108;
  /*# t80.vhd:840:21 */
  assign n1111 = {16'b0000000000000000, regbusa};
  /*# t80.vhd:840:21 */
  assign n1112 = {16'b0000000000000000, 8'bX, acc};
  /*# t80.vhd:840:21 */
  assign n1113 = i_mulub ? n1112 : n1111;
  /*# t80.vhd:840:21 */
  assign n1114 = {n1109, 8'b00000000};
  /*# t80.vhd:840:21 */
  assign n1115 = i_mulub ? n1114 : regbusb;
  /*# t80.vhd:839:17 */
  assign n1116 = t_res ? n1113 : mulu_tmp;
  /*# t80.vhd:838:13 */
  assign n1119 = t_res & clken;
  /*# t80.vhd:873:54 */
  assign n1126 = set_busa_to[2:1]; // extract
  /*# t80.vhd:873:41 */
  assign n1127 = {alternate, n1126};
  /*# t80.vhd:874:27 */
  assign n1128 = ~xy_ind;
  /*# t80.vhd:874:46 */
  assign n1130 = xy_state != 2'b00;
  /*# t80.vhd:874:33 */
  assign n1131 = n1130 & n1128;
  /*# t80.vhd:874:69 */
  assign n1132 = set_busa_to[2:1]; // extract
  /*# t80.vhd:874:82 */
  assign n1134 = n1132 == 2'b10;
  /*# t80.vhd:874:54 */
  assign n1135 = n1134 & n1131;
  /*# t80.vhd:875:43 */
  assign n1136 = xy_state[1]; // extract
  /*# t80.vhd:875:47 */
  assign n1138 = {n1136, 2'b11};
  /*# t80.vhd:874:17 */
  assign n1139 = n1135 ? n1138 : n1127;
  /*# t80.vhd:879:54 */
  assign n1140 = set_busb_to[2:1]; // extract
  /*# t80.vhd:879:41 */
  assign n1141 = {alternate, n1140};
  /*# t80.vhd:880:27 */
  assign n1142 = ~xy_ind;
  /*# t80.vhd:880:46 */
  assign n1144 = xy_state != 2'b00;
  /*# t80.vhd:880:33 */
  assign n1145 = n1144 & n1142;
  /*# t80.vhd:880:69 */
  assign n1146 = set_busb_to[2:1]; // extract
  /*# t80.vhd:880:82 */
  assign n1148 = n1146 == 2'b10;
  /*# t80.vhd:880:54 */
  assign n1149 = n1148 & n1145;
  /*# t80.vhd:881:43 */
  assign n1150 = xy_state[1]; // extract
  /*# t80.vhd:881:47 */
  assign n1152 = {n1150, 2'b11};
  /*# t80.vhd:880:17 */
  assign n1153 = n1149 ? n1152 : n1141;
  /*# t80.vhd:885:52 */
  assign n1154 = set_addr_to[1:0]; // extract
  /*# t80.vhd:885:39 */
  assign n1155 = {alternate, n1154};
  /*# t80.vhd:887:34 */
  assign n1156 = jumpxy | ldsphl;
  /*# t80.vhd:888:43 */
  assign n1158 = {alternate, 2'b10};
  /*# t80.vhd:887:17 */
  assign n1159 = n1156 ? n1158 : n1155;
  /*# t80.vhd:890:35 */
  assign n1160 = jumpxy | ldsphl;
  /*# t80.vhd:890:65 */
  assign n1162 = xy_state != 2'b00;
  /*# t80.vhd:890:52 */
  assign n1163 = n1162 & n1160;
  /*# t80.vhd:890:85 */
  assign n1165 = mcycle == 3'b110;
  /*# t80.vhd:890:74 */
  assign n1166 = n1163 | n1165;
  /*# t80.vhd:891:41 */
  assign n1167 = xy_state[1]; // extract
  /*# t80.vhd:891:45 */
  assign n1169 = {n1167, 2'b11};
  /*# t80.vhd:890:17 */
  assign n1170 = n1166 ? n1169 : n1159;
  /*# t80.vhd:894:33 */
  assign n1171 = save_alu_r & i_djnz;
  /*# t80.vhd:894:54 */
  assign n1173 = 1'b1 & n1171;
  /*# t80.vhd:895:37 */
  assign n1174 = f_out[6]; // extract
  /*# t80.vhd:894:17 */
  assign n1175 = n1173 ? n1174 : incdecz;
  /*# t80.vhd:897:28 */
  assign n1176 = {28'b0, tstate};  // uext
  /*# t80.vhd:897:28 */
  assign n1178 = n1176 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:897:43 */
  assign n1179 = {28'b0, tstate};  // uext
  /*# t80.vhd:897:43 */
  assign n1181 = n1179 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:897:58 */
  assign n1183 = mcycle == 3'b001;
  /*# t80.vhd:897:47 */
  assign n1184 = n1183 & n1181;
  /*# t80.vhd:897:32 */
  assign n1185 = n1178 | n1184;
  /*# t80.vhd:897:81 */
  assign n1186 = incdec_16[2:0]; // extract
  /*# t80.vhd:897:94 */
  assign n1188 = n1186 == 3'b100;
  /*# t80.vhd:897:68 */
  assign n1189 = n1188 & n1185;
  /*# t80.vhd:898:29 */
  assign n1190 = {{16{id16[15]}}, id16}; // sext
  /*# t80.vhd:898:29 */
  assign n1192 = n1190 == 32'b00000000000000000000000000000000;
  /*# t80.vhd:898:21 */
  assign n1195 = n1192 ? 1'b0 : 1'b1;
  /*# t80.vhd:897:17 */
  assign n1196 = n1189 ? n1195 : n1175;
  /*# t80.vhd:912:34 */
  assign n1208 = incdec_16[1:0]; // extract
  /*# t80.vhd:912:23 */
  assign n1209 = {alternate, n1208};
  /*# t80.vhd:912:60 */
  assign n1210 = {28'b0, tstate};  // uext
  /*# t80.vhd:912:60 */
  assign n1212 = n1210 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:913:25 */
  assign n1213 = {28'b0, tstate};  // uext
  /*# t80.vhd:913:25 */
  assign n1215 = n1213 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:913:40 */
  assign n1217 = mcycle == 3'b001;
  /*# t80.vhd:913:29 */
  assign n1218 = n1217 & n1215;
  /*# t80.vhd:913:61 */
  assign n1219 = incdec_16[2]; // extract
  /*# t80.vhd:913:48 */
  assign n1220 = n1219 & n1218;
  /*# t80.vhd:912:64 */
  assign n1221 = n1212 | n1220;
  /*# t80.vhd:913:86 */
  assign n1223 = xy_state == 2'b00;
  /*# t80.vhd:913:73 */
  assign n1224 = n1223 & n1221;
  /*# t80.vhd:912:47 */
  assign n1225 = n1224 ? n1209 : n1245;
  /*# t80.vhd:914:21 */
  assign n1226 = xy_state[1]; // extract
  /*# t80.vhd:914:25 */
  assign n1228 = {n1226, 2'b11};
  /*# t80.vhd:914:45 */
  assign n1229 = {28'b0, tstate};  // uext
  /*# t80.vhd:914:45 */
  assign n1231 = n1229 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:915:25 */
  assign n1232 = {28'b0, tstate};  // uext
  /*# t80.vhd:915:25 */
  assign n1234 = n1232 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:915:40 */
  assign n1236 = mcycle == 3'b001;
  /*# t80.vhd:915:29 */
  assign n1237 = n1236 & n1234;
  /*# t80.vhd:915:61 */
  assign n1238 = incdec_16[2]; // extract
  /*# t80.vhd:915:48 */
  assign n1239 = n1238 & n1237;
  /*# t80.vhd:914:49 */
  assign n1240 = n1231 | n1239;
  /*# t80.vhd:915:86 */
  assign n1241 = incdec_16[1:0]; // extract
  /*# t80.vhd:915:99 */
  assign n1243 = n1241 == 2'b10;
  /*# t80.vhd:915:73 */
  assign n1244 = n1243 & n1240;
  /*# t80.vhd:913:93 */
  assign n1245 = n1244 ? n1228 : n1252;
  /*# t80.vhd:917:23 */
  assign n1247 = {alternate, 2'b10};
  /*# t80.vhd:917:63 */
  assign n1248 = {28'b0, tstate};  // uext
  /*# t80.vhd:917:63 */
  assign n1250 = n1248 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:917:52 */
  assign n1251 = n1250 & exchangedh;
  /*# t80.vhd:915:106 */
  assign n1252 = n1251 ? n1247 : n1260;
  /*# t80.vhd:918:23 */
  assign n1254 = {alternate, 2'b01};
  /*# t80.vhd:918:53 */
  assign n1255 = exchangedh | i_mulu;
  /*# t80.vhd:918:81 */
  assign n1256 = {28'b0, tstate};  // uext
  /*# t80.vhd:918:81 */
  assign n1258 = n1256 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:918:70 */
  assign n1259 = n1258 & n1255;
  /*# t80.vhd:917:67 */
  assign n1260 = n1259 ? n1254 : regaddra_r;
  /*# t80.vhd:924:23 */
  assign n1262 = {alternate, 2'b01};
  /*# t80.vhd:924:63 */
  assign n1263 = {28'b0, tstate};  // uext
  /*# t80.vhd:924:63 */
  assign n1265 = n1263 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:924:52 */
  assign n1266 = n1265 & exchangedh;
  /*# t80.vhd:924:30 */
  assign n1267 = n1266 ? n1262 : regaddrb_r;
  /*# t80.vhd:928:29 */
  assign n1269 = regbusa - 16'b0000000000000001;
  /*# t80.vhd:928:47 */
  assign n1270 = incdec_16[3]; // extract
  /*# t80.vhd:928:33 */
  assign n1271 = n1270 ? n1269 : n1273;
  /*# t80.vhd:929:29 */
  assign n1273 = regbusa + 16'b0000000000000001;
  /*# t80.vhd:936:20 */
  assign n1276 = {28'b0, tstate};  // uext
  /*# t80.vhd:936:20 */
  assign n1278 = n1276 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:936:39 */
  assign n1279 = ~save_alu_r;
  /*# t80.vhd:936:24 */
  assign n1280 = n1279 & n1278;
  /*# t80.vhd:936:62 */
  assign n1281 = ~auto_wait_t1;
  /*# t80.vhd:936:45 */
  assign n1282 = n1281 & n1280;
  /*# t80.vhd:937:44 */
  assign n1284 = alu_op_r != 4'b0111;
  /*# t80.vhd:937:31 */
  assign n1285 = n1284 & save_alu_r;
  /*# t80.vhd:936:69 */
  assign n1286 = n1282 | n1285;
  /*# t80.vhd:940:44 */
  assign n1287 = read_to_reg_r[0]; // extract
  /*# t80.vhd:940:27 */
  assign n1288 = ~n1287;
  /*# t80.vhd:941:40 */
  assign n1289 = read_to_reg_r[0]; // extract
  /*# t80.vhd:939:13 */
  assign n1291 = read_to_reg_r == 5'b10000;
  /*# t80.vhd:939:26 */
  assign n1293 = read_to_reg_r == 5'b10001;
  /*# t80.vhd:939:26 */
  assign n1294 = n1291 | n1293;
  /*# t80.vhd:939:36 */
  assign n1296 = read_to_reg_r == 5'b10010;
  /*# t80.vhd:939:36 */
  assign n1297 = n1294 | n1296;
  /*# t80.vhd:939:46 */
  assign n1299 = read_to_reg_r == 5'b10011;
  /*# t80.vhd:939:46 */
  assign n1300 = n1297 | n1299;
  /*# t80.vhd:939:56 */
  assign n1302 = read_to_reg_r == 5'b10100;
  /*# t80.vhd:939:56 */
  assign n1303 = n1300 | n1302;
  /*# t80.vhd:939:66 */
  assign n1305 = read_to_reg_r == 5'b10101;
  /*# t80.vhd:939:66 */
  assign n1306 = n1303 | n1305;
  /*# t80.vhd:938:13 */
  always @*
    case (n1306)
      1'b1: n1308 = n1288;
      default: n1308 = 1'b0;
    endcase
  /*# t80.vhd:938:13 */
  always @*
    case (n1306)
      1'b1: n1310 = n1289;
      default: n1310 = 1'b0;
    endcase
  /*# t80.vhd:936:9 */
  assign n1312 = n1286 ? n1308 : 1'b0;
  /*# t80.vhd:936:9 */
  assign n1315 = n1286 ? n1310 : 1'b0;
  /*# t80.vhd:946:52 */
  assign n1317 = {28'b0, tstate};  // uext
  /*# t80.vhd:946:52 */
  assign n1319 = n1317 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:946:42 */
  assign n1320 = t_res | n1319;
  /*# t80.vhd:946:25 */
  assign n1321 = n1320 & i_mulu;
  /*# t80.vhd:946:9 */
  assign n1323 = n1321 ? 1'b1 : n1312;
  /*# t80.vhd:946:9 */
  assign n1325 = n1321 ? 1'b1 : n1315;
  /*# t80.vhd:950:41 */
  assign n1326 = {28'b0, tstate};  // uext
  /*# t80.vhd:950:41 */
  assign n1328 = n1326 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:950:55 */
  assign n1329 = {28'b0, tstate};  // uext
  /*# t80.vhd:950:55 */
  assign n1331 = n1329 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:950:45 */
  assign n1332 = n1328 | n1331;
  /*# t80.vhd:950:29 */
  assign n1333 = n1332 & exchangedh;
  /*# t80.vhd:950:9 */
  assign n1335 = n1333 ? 1'b1 : n1323;
  /*# t80.vhd:950:9 */
  assign n1337 = n1333 ? 1'b1 : n1325;
  /*# t80.vhd:955:21 */
  assign n1338 = incdec_16[2]; // extract
  /*# t80.vhd:955:44 */
  assign n1339 = {28'b0, tstate};  // uext
  /*# t80.vhd:955:44 */
  assign n1341 = n1339 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:955:48 */
  assign n1342 = wait_n & n1341;
  /*# t80.vhd:955:76 */
  assign n1344 = mcycle != 3'b001;
  /*# t80.vhd:955:65 */
  assign n1345 = n1344 & n1342;
  /*# t80.vhd:955:97 */
  assign n1346 = {28'b0, tstate};  // uext
  /*# t80.vhd:955:97 */
  assign n1348 = n1346 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:955:112 */
  assign n1350 = mcycle == 3'b001;
  /*# t80.vhd:955:101 */
  assign n1351 = n1350 & n1348;
  /*# t80.vhd:955:86 */
  assign n1352 = n1345 | n1351;
  /*# t80.vhd:955:31 */
  assign n1353 = n1352 & n1338;
  /*# t80.vhd:956:27 */
  assign n1354 = incdec_16[1:0]; // extract
  /*# t80.vhd:957:13 */
  assign n1356 = n1354 == 2'b00;
  /*# t80.vhd:957:23 */
  assign n1358 = n1354 == 2'b01;
  /*# t80.vhd:957:23 */
  assign n1359 = n1356 | n1358;
  /*# t80.vhd:957:30 */
  assign n1361 = n1354 == 2'b10;
  /*# t80.vhd:957:30 */
  assign n1362 = n1359 | n1361;
  /*# t80.vhd:956:13 */
  always @*
    case (n1362)
      1'b1: n1364 = 1'b1;
      default: n1364 = n1335;
    endcase
  /*# t80.vhd:956:13 */
  always @*
    case (n1362)
      1'b1: n1366 = 1'b1;
      default: n1366 = n1337;
    endcase
  /*# t80.vhd:955:9 */
  assign n1367 = n1353 ? n1364 : n1335;
  /*# t80.vhd:955:9 */
  assign n1368 = n1353 ? n1366 : n1337;
  /*# t80.vhd:973:38 */
  assign n1372 = mulu_prod32[31:24]; // extract
  /*# t80.vhd:974:38 */
  assign n1373 = mulu_prod32[23:16]; // extract
  /*# t80.vhd:976:35 */
  assign n1374 = mulu_tmp[15:8]; // extract
  /*# t80.vhd:977:35 */
  assign n1375 = mulu_tmp[7:0]; // extract
  /*# t80.vhd:972:13 */
  assign n1376 = t_res ? n1372 : n1374;
  /*# t80.vhd:972:13 */
  assign n1377 = t_res ? n1373 : n1375;
  /*# t80.vhd:971:9 */
  assign n1378 = i_mulu ? n1376 : save_mux;
  /*# t80.vhd:971:9 */
  assign n1379 = i_mulu ? n1377 : save_mux;
  /*# t80.vhd:981:40 */
  assign n1380 = {28'b0, tstate};  // uext
  /*# t80.vhd:981:40 */
  assign n1382 = n1380 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:981:29 */
  assign n1383 = n1382 & exchangedh;
  /*# t80.vhd:982:30 */
  assign n1384 = regbusb[15:8]; // extract
  /*# t80.vhd:983:30 */
  assign n1385 = regbusb[7:0]; // extract
  /*# t80.vhd:981:9 */
  assign n1386 = n1383 ? n1384 : n1378;
  /*# t80.vhd:981:9 */
  assign n1387 = n1383 ? n1385 : n1379;
  /*# t80.vhd:985:40 */
  assign n1388 = {28'b0, tstate};  // uext
  /*# t80.vhd:985:40 */
  assign n1390 = n1388 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:985:29 */
  assign n1391 = n1390 & exchangedh;
  /*# t80.vhd:986:32 */
  assign n1392 = regbusa_r[15:8]; // extract
  /*# t80.vhd:987:32 */
  assign n1393 = regbusa_r[7:0]; // extract
  /*# t80.vhd:985:9 */
  assign n1394 = n1391 ? n1392 : n1386;
  /*# t80.vhd:985:9 */
  assign n1395 = n1391 ? n1393 : n1387;
  /*# t80.vhd:990:21 */
  assign n1396 = incdec_16[2]; // extract
  /*# t80.vhd:990:44 */
  assign n1397 = {28'b0, tstate};  // uext
  /*# t80.vhd:990:44 */
  assign n1399 = n1397 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:990:59 */
  assign n1401 = mcycle != 3'b001;
  /*# t80.vhd:990:48 */
  assign n1402 = n1401 & n1399;
  /*# t80.vhd:990:80 */
  assign n1403 = {28'b0, tstate};  // uext
  /*# t80.vhd:990:80 */
  assign n1405 = n1403 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:990:95 */
  assign n1407 = mcycle == 3'b001;
  /*# t80.vhd:990:84 */
  assign n1408 = n1407 & n1405;
  /*# t80.vhd:990:69 */
  assign n1409 = n1402 | n1408;
  /*# t80.vhd:990:31 */
  assign n1410 = n1409 & n1396;
  /*# t80.vhd:991:44 */
  assign n1411 = id16[15:8]; // extract
  /*# t80.vhd:992:44 */
  assign n1412 = id16[7:0]; // extract
  /*# t80.vhd:990:9 */
  assign n1413 = n1410 ? n1411 : n1394;
  /*# t80.vhd:990:9 */
  assign n1414 = n1410 ? n1412 : n1395;
  /*# t80.vhd:996:9 */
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
    .dir(n1423),
    .doah(\regs.doah ),
    .doal(\regs.doal ),
    .dobh(\regs.dobh ),
    .dobl(\regs.dobl ),
    .doch(\regs.doch ),
    .docl(\regs.docl ),
    .dor(dor));
  /*# t80.vhd:1015:36 */
  assign n1423 = dir[207:80]; // extract
  /*# t80.vhd:1027:13 */
  assign n1428 = set_busb_to == 4'b0111;
  /*# t80.vhd:1030:31 */
  assign n1429 = set_busb_to[0]; // extract
  /*# t80.vhd:1031:36 */
  assign n1430 = regbusb[7:0]; // extract
  /*# t80.vhd:1033:36 */
  assign n1431 = regbusb[15:8]; // extract
  /*# t80.vhd:1030:17 */
  assign n1432 = n1429 ? n1430 : n1431;
  /*# t80.vhd:1029:13 */
  assign n1434 = set_busb_to == 4'b0000;
  /*# t80.vhd:1029:25 */
  assign n1436 = set_busb_to == 4'b0001;
  /*# t80.vhd:1029:25 */
  assign n1437 = n1434 | n1436;
  /*# t80.vhd:1029:34 */
  assign n1439 = set_busb_to == 4'b0010;
  /*# t80.vhd:1029:34 */
  assign n1440 = n1437 | n1439;
  /*# t80.vhd:1029:43 */
  assign n1442 = set_busb_to == 4'b0011;
  /*# t80.vhd:1029:43 */
  assign n1443 = n1440 | n1442;
  /*# t80.vhd:1029:52 */
  assign n1445 = set_busb_to == 4'b0100;
  /*# t80.vhd:1029:52 */
  assign n1446 = n1443 | n1445;
  /*# t80.vhd:1029:61 */
  assign n1448 = set_busb_to == 4'b0101;
  /*# t80.vhd:1029:61 */
  assign n1449 = n1446 | n1448;
  /*# t80.vhd:1035:13 */
  assign n1451 = set_busb_to == 4'b0110;
  /*# t80.vhd:1038:44 */
  assign n1452 = sp[7:0]; // extract
  /*# t80.vhd:1037:13 */
  assign n1454 = set_busb_to == 4'b1000;
  /*# t80.vhd:1040:44 */
  assign n1455 = sp[15:8]; // extract
  /*# t80.vhd:1039:13 */
  assign n1457 = set_busb_to == 4'b1001;
  /*# t80.vhd:1041:13 */
  assign n1459 = set_busb_to == 4'b1010;
  /*# t80.vhd:1043:13 */
  assign n1461 = set_busb_to == 4'b1011;
  /*# t80.vhd:1046:44 */
  assign n1462 = pc[7:0]; // extract
  /*# t80.vhd:1045:13 */
  assign n1464 = set_busb_to == 4'b1100;
  /*# t80.vhd:1048:44 */
  assign n1465 = pc[15:8]; // extract
  /*# t80.vhd:1047:13 */
  assign n1467 = set_busb_to == 4'b1101;
  /*# t80.vhd:1050:47 */
  assign n1469 = ir == 8'b01110001;
  /*# t80.vhd:1050:55 */
  assign n1470 = out0 & n1469;
  /*# t80.vhd:1050:41 */
  assign n1473 = n1470 ? 8'b11111111 : 8'b00000000;
  /*# t80.vhd:1049:13 */
  assign n1475 = set_busb_to == 4'b1110;
  /*# t80.vhd:1026:13 */
  assign n1476 = {n1475, n1467, n1464, n1461, n1459, n1457, n1454, n1451, n1449, n1428};
  /*# t80.vhd:1026:13 */
  always @*
    case (n1476)
      10'b1000000000: n1479 = n1473;
      10'b0100000000: n1479 = n1465;
      10'b0010000000: n1479 = n1462;
      10'b0001000000: n1479 = f;
      10'b0000100000: n1479 = 8'b00000001;
      10'b0000010000: n1479 = n1455;
      10'b0000001000: n1479 = n1452;
      10'b0000000100: n1479 = di_reg;
      10'b0000000010: n1479 = n1432;
      10'b0000000001: n1479 = acc;
      default: n1479 = 8'bX;
    endcase
  /*# t80.vhd:1060:13 */
  assign n1481 = set_busa_to == 4'b0111;
  /*# t80.vhd:1063:31 */
  assign n1482 = set_busa_to[0]; // extract
  /*# t80.vhd:1064:36 */
  assign n1483 = regbusa[7:0]; // extract
  /*# t80.vhd:1066:36 */
  assign n1484 = regbusa[15:8]; // extract
  /*# t80.vhd:1063:17 */
  assign n1485 = n1482 ? n1483 : n1484;
  /*# t80.vhd:1062:13 */
  assign n1487 = set_busa_to == 4'b0000;
  /*# t80.vhd:1062:25 */
  assign n1489 = set_busa_to == 4'b0001;
  /*# t80.vhd:1062:25 */
  assign n1490 = n1487 | n1489;
  /*# t80.vhd:1062:34 */
  assign n1492 = set_busa_to == 4'b0010;
  /*# t80.vhd:1062:34 */
  assign n1493 = n1490 | n1492;
  /*# t80.vhd:1062:43 */
  assign n1495 = set_busa_to == 4'b0011;
  /*# t80.vhd:1062:43 */
  assign n1496 = n1493 | n1495;
  /*# t80.vhd:1062:52 */
  assign n1498 = set_busa_to == 4'b0100;
  /*# t80.vhd:1062:52 */
  assign n1499 = n1496 | n1498;
  /*# t80.vhd:1062:61 */
  assign n1501 = set_busa_to == 4'b0101;
  /*# t80.vhd:1062:61 */
  assign n1502 = n1499 | n1501;
  /*# t80.vhd:1068:13 */
  assign n1504 = set_busa_to == 4'b0110;
  /*# t80.vhd:1071:44 */
  assign n1505 = sp[7:0]; // extract
  /*# t80.vhd:1070:13 */
  assign n1507 = set_busa_to == 4'b1000;
  /*# t80.vhd:1073:44 */
  assign n1508 = sp[15:8]; // extract
  /*# t80.vhd:1072:13 */
  assign n1510 = set_busa_to == 4'b1001;
  /*# t80.vhd:1074:13 */
  assign n1512 = set_busa_to == 4'b1010;
  /*# t80.vhd:1059:13 */
  assign n1513 = {n1512, n1510, n1507, n1504, n1502, n1481};
  /*# t80.vhd:1059:13 */
  always @*
    case (n1513)
      6'b100000: n1516 = 8'b00000000;
      6'b010000: n1516 = n1508;
      6'b001000: n1516 = n1505;
      6'b000100: n1516 = di_reg;
      6'b000010: n1516 = n1485;
      6'b000001: n1516 = acc;
      default: n1516 = 8'bX;
    endcase
  /*# t80.vhd:1079:13 */
  assign n1517 = xybit_undoc ? di_reg : n1479;
  /*# t80.vhd:1079:13 */
  assign n1518 = xybit_undoc ? di_reg : n1516;
  /*# t80.vhd:1094:20 */
  assign n1526 = ~reset_n;
  /*# t80.vhd:1097:35 */
  assign n1528 = ~dirset;
  /*# t80.vhd:1097:41 */
  assign n1529 = cen & n1528;
  /*# t80.vhd:1098:23 */
  assign n1531 = mcycle == 3'b001;
  /*# t80.vhd:1098:44 */
  assign n1532 = {28'b0, tstate};  // uext
  /*# t80.vhd:1098:44 */
  assign n1534 = n1532 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1098:49 */
  assign n1535 = wait_n & n1534;
  /*# t80.vhd:1098:77 */
  assign n1536 = {28'b0, tstate};  // uext
  /*# t80.vhd:1098:77 */
  assign n1538 = n1536 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1098:67 */
  assign n1539 = n1535 | n1538;
  /*# t80.vhd:1098:31 */
  assign n1540 = n1539 & n1531;
  /*# t80.vhd:1098:13 */
  assign n1543 = n1540 ? 1'b0 : 1'b1;
  /*# t80.vhd:1110:15 */
  assign n1549 = ~halt_ff;
  /*# t80.vhd:1111:16 */
  assign n1550 = ~busack;
  /*# t80.vhd:1112:19 */
  assign n1551 = ~intcycle;
  /*# t80.vhd:1123:26 */
  always @*
    n1552_oldnmi_n = n1923; // (isignal)
  initial
    n1552_oldnmi_n = 1'bX;
  /*# t80.vhd:1125:20 */
  assign n1555 = ~reset_n;
  /*# t80.vhd:1144:48 */
  assign n1557 = dir[211]; // extract
  /*# t80.vhd:1145:48 */
  assign n1558 = dir[210]; // extract
  /*# t80.vhd:1147:42 */
  assign n1559 = ~nmi_n;
  /*# t80.vhd:1147:48 */
  assign n1560 = n1552_oldnmi_n & n1559;
  /*# t80.vhd:1147:33 */
  assign n1562 = n1560 ? 1'b1 : nmi_s;
  /*# t80.vhd:1153:53 */
  assign n1563 = ~busrq_n;
  /*# t80.vhd:1159:43 */
  assign n1564 = auto_wait | iorq_i;
  /*# t80.vhd:1155:13 */
  assign n1566 = t_res ? 1'b0 : n1564;
  /*# t80.vhd:1155:13 */
  assign n1568 = t_res ? 1'b0 : auto_wait_t1;
  /*# t80.vhd:1161:40 */
  assign n1569 = ir[4]; // extract
  /*# t80.vhd:1161:34 */
  assign n1570 = ~n1569;
  /*# t80.vhd:1161:52 */
  assign n1571 = f[2]; // extract
  /*# t80.vhd:1161:47 */
  assign n1572 = ~n1571;
  /*# t80.vhd:1161:44 */
  assign n1573 = n1570 | n1572;
  /*# t80.vhd:1161:29 */
  assign n1574 = i_bt & n1573;
  /*# t80.vhd:1162:38 */
  assign n1575 = ir[4]; // extract
  /*# t80.vhd:1162:32 */
  assign n1576 = ~n1575;
  /*# t80.vhd:1162:46 */
  assign n1577 = f[6]; // extract
  /*# t80.vhd:1162:42 */
  assign n1578 = n1576 | n1577;
  /*# t80.vhd:1162:63 */
  assign n1579 = f[2]; // extract
  /*# t80.vhd:1162:58 */
  assign n1580 = ~n1579;
  /*# t80.vhd:1162:55 */
  assign n1581 = n1578 | n1580;
  /*# t80.vhd:1162:27 */
  assign n1582 = i_bc & n1581;
  /*# t80.vhd:1161:63 */
  assign n1583 = n1574 | n1582;
  /*# t80.vhd:1163:39 */
  assign n1584 = ir[4]; // extract
  /*# t80.vhd:1163:33 */
  assign n1585 = ~n1584;
  /*# t80.vhd:1163:47 */
  assign n1586 = f[6]; // extract
  /*# t80.vhd:1163:43 */
  assign n1587 = n1585 | n1586;
  /*# t80.vhd:1163:28 */
  assign n1588 = i_btr & n1587;
  /*# t80.vhd:1162:74 */
  assign n1589 = n1583 | n1588;
  /*# t80.vhd:1164:23 */
  assign n1590 = {28'b0, tstate};  // uext
  /*# t80.vhd:1164:23 */
  assign n1592 = n1590 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1165:17 */
  assign n1594 = setei ? 1'b1 : inte_ff1;
  /*# t80.vhd:1164:13 */
  assign n1596 = n1599 ? 1'b1 : inte_ff2;
  /*# t80.vhd:1169:17 */
  assign n1597 = i_retn ? inte_ff2 : n1594;
  /*# t80.vhd:1164:13 */
  assign n1598 = n1592 ? n1597 : inte_ff1;
  /*# t80.vhd:1164:13 */
  assign n1599 = setei & n1592;
  /*# t80.vhd:1173:23 */
  assign n1600 = {28'b0, tstate};  // uext
  /*# t80.vhd:1173:23 */
  assign n1602 = n1600 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1173:13 */
  assign n1604 = n1607 ? 1'b0 : n1598;
  /*# t80.vhd:1173:13 */
  assign n1606 = n1608 ? 1'b0 : n1596;
  /*# t80.vhd:1173:13 */
  assign n1607 = setdi & n1602;
  /*# t80.vhd:1173:13 */
  assign n1608 = setdi & n1602;
  /*# t80.vhd:1179:31 */
  assign n1609 = intcycle | nmicycle;
  /*# t80.vhd:1179:13 */
  assign n1611 = n1609 ? 1'b0 : halt_ff;
  /*# t80.vhd:1182:23 */
  assign n1613 = mcycle == 3'b001;
  /*# t80.vhd:1182:42 */
  assign n1614 = {28'b0, tstate};  // uext
  /*# t80.vhd:1182:42 */
  assign n1616 = n1614 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1182:31 */
  assign n1617 = n1616 & n1613;
  /*# t80.vhd:1182:46 */
  assign n1618 = wait_n & n1617;
  /*# t80.vhd:1182:13 */
  assign n1620 = n1618 ? 1'b1 : n1860;
  /*# t80.vhd:1185:31 */
  assign n1621 = busack & busreq_s;
  /*# t80.vhd:1188:27 */
  assign n1622 = {28'b0, tstate};  // uext
  /*# t80.vhd:1188:27 */
  assign n1624 = n1622 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1188:42 */
  assign n1625 = ~wait_n;
  /*# t80.vhd:1188:31 */
  assign n1626 = n1625 & n1624;
  /*# t80.vhd:1189:17 */
  assign n1628 = n1735 ? 1'b1 : n1611;
  /*# t80.vhd:1200:35 */
  assign n1630 = ir == 8'b00110110;
  /*# t80.vhd:1200:48 */
  assign n1632 = 1'b1 & n1630;
  /*# t80.vhd:1200:29 */
  assign n1634 = n1632 ? 3'b010 : mcycle;
  /*# t80.vhd:1203:79 */
  assign n1636 = mcycle == 3'b111;
  /*# t80.vhd:1203:88 */
  assign n1640 = n1636 | 1'b0;
  /*# t80.vhd:1204:77 */
  assign n1642 = pre_xy_f_m + 3'b001;
  /*# t80.vhd:1205:79 */
  assign n1643 = mcycle == mcycles;
  /*# t80.vhd:1205:90 */
  assign n1644 = n1643 | no_btr;
  /*# t80.vhd:1205:117 */
  assign n1646 = mcycle == 3'b010;
  /*# t80.vhd:1205:125 */
  assign n1647 = i_djnz & n1646;
  /*# t80.vhd:1205:142 */
  assign n1648 = incdecz & n1647;
  /*# t80.vhd:1205:106 */
  assign n1649 = n1644 | n1648;
  /*# t80.vhd:1210:55 */
  assign n1651 = prefix == 2'b00;
  /*# t80.vhd:1210:44 */
  assign n1652 = n1651 & nmi_s;
  /*# t80.vhd:1214:103 */
  assign n1653 = ~int_n;
  /*# t80.vhd:1214:94 */
  assign n1654 = n1653 & inte_ff1;
  /*# t80.vhd:1214:119 */
  assign n1656 = prefix == 2'b00;
  /*# t80.vhd:1214:108 */
  assign n1657 = n1656 & n1654;
  /*# t80.vhd:1214:136 */
  assign n1658 = ~setei;
  /*# t80.vhd:1214:126 */
  assign n1659 = n1658 & n1657;
  /*# t80.vhd:1214:73 */
  assign n1661 = n1659 ? 1'b0 : n1604;
  /*# t80.vhd:1214:73 */
  assign n1663 = n1659 ? 1'b0 : n1606;
  /*# t80.vhd:1214:73 */
  assign n1666 = n1659 ? 1'b1 : 1'b0;
  /*# t80.vhd:1210:29 */
  assign n1668 = n1652 ? 1'b0 : n1661;
  /*# t80.vhd:1210:29 */
  assign n1669 = n1652 ? n1606 : n1663;
  /*# t80.vhd:1205:65 */
  assign n1671 = n1687 ? 1'b0 : n1562;
  /*# t80.vhd:1210:29 */
  assign n1673 = n1652 ? 1'b0 : n1666;
  /*# t80.vhd:1210:29 */
  assign n1677 = n1652 ? 1'b1 : 1'b0;
  /*# t80.vhd:1220:73 */
  assign n1680 = mcycle + 3'b001;
  /*# t80.vhd:1205:65 */
  assign n1682 = n1649 ? 1'b0 : n1620;
  /*# t80.vhd:1205:65 */
  assign n1684 = n1649 ? 3'b001 : n1680;
  /*# t80.vhd:1205:65 */
  assign n1685 = n1649 ? n1668 : n1604;
  /*# t80.vhd:1205:65 */
  assign n1686 = n1649 ? n1669 : n1606;
  /*# t80.vhd:1205:65 */
  assign n1687 = n1652 & n1649;
  /*# t80.vhd:1205:65 */
  assign n1688 = n1649 ? n1673 : intcycle;
  /*# t80.vhd:1205:65 */
  assign n1689 = n1649 ? n1677 : nmicycle;
  /*# t80.vhd:1203:65 */
  assign n1690 = n1640 ? n1620 : n1682;
  /*# t80.vhd:1203:65 */
  assign n1691 = n1640 ? n1642 : n1684;
  /*# t80.vhd:1203:65 */
  assign n1692 = n1640 ? n1604 : n1685;
  /*# t80.vhd:1203:65 */
  assign n1693 = n1640 ? n1606 : n1686;
  /*# t80.vhd:1203:65 */
  assign n1694 = n1640 ? n1562 : n1671;
  /*# t80.vhd:1203:65 */
  assign n1695 = n1640 ? intcycle : n1688;
  /*# t80.vhd:1203:65 */
  assign n1696 = n1640 ? nmicycle : n1689;
  /*# t80.vhd:1197:25 */
  assign n1697 = nextis_xy_fetch ? n1620 : n1690;
  /*# t80.vhd:1197:25 */
  assign n1699 = nextis_xy_fetch ? 3'b110 : n1691;
  /*# t80.vhd:1197:25 */
  assign n1700 = nextis_xy_fetch ? n1604 : n1692;
  /*# t80.vhd:1197:25 */
  assign n1701 = nextis_xy_fetch ? n1606 : n1693;
  /*# t80.vhd:1197:25 */
  assign n1702 = nextis_xy_fetch ? n1562 : n1694;
  /*# t80.vhd:1197:25 */
  assign n1703 = nextis_xy_fetch ? n1634 : pre_xy_f_m;
  /*# t80.vhd:1197:25 */
  assign n1704 = nextis_xy_fetch ? intcycle : n1695;
  /*# t80.vhd:1197:25 */
  assign n1705 = nextis_xy_fetch ? nmicycle : n1696;
  /*# t80.vhd:1193:21 */
  assign n1706 = busreq_s ? n1620 : n1697;
  /*# t80.vhd:1193:21 */
  assign n1708 = busreq_s ? tstate : 3'b001;
  /*# t80.vhd:1193:21 */
  assign n1709 = busreq_s ? mcycle : n1699;
  /*# t80.vhd:1193:21 */
  assign n1710 = busreq_s ? n1604 : n1700;
  /*# t80.vhd:1193:21 */
  assign n1711 = busreq_s ? n1606 : n1701;
  /*# t80.vhd:1193:21 */
  assign n1714 = busreq_s ? 1'b1 : 1'b0;
  /*# t80.vhd:1193:21 */
  assign n1715 = busreq_s ? n1562 : n1702;
  /*# t80.vhd:1193:21 */
  assign n1716 = busreq_s ? pre_xy_f_m : n1703;
  /*# t80.vhd:1193:21 */
  assign n1717 = busreq_s ? intcycle : n1704;
  /*# t80.vhd:1193:21 */
  assign n1718 = busreq_s ? nmicycle : n1705;
  /*# t80.vhd:1224:58 */
  assign n1719 = ~auto_wait_t2;
  /*# t80.vhd:1224:41 */
  assign n1720 = n1719 & auto_wait;
  /*# t80.vhd:1225:37 */
  assign n1722 = iorq_i & 1'b1;
  /*# t80.vhd:1225:71 */
  assign n1723 = ~auto_wait_t1;
  /*# t80.vhd:1225:54 */
  assign n1724 = n1723 & n1722;
  /*# t80.vhd:1224:65 */
  assign n1725 = n1720 | n1724;
  /*# t80.vhd:1224:65 */
  assign n1726 = ~n1725;
  /*# t80.vhd:1226:42 */
  assign n1728 = tstate + 3'b001;
  /*# t80.vhd:1224:21 */
  assign n1729 = n1726 ? n1728 : tstate;
  /*# t80.vhd:1189:17 */
  assign n1730 = t_res ? n1706 : n1620;
  /*# t80.vhd:1189:17 */
  assign n1731 = t_res ? n1708 : n1729;
  /*# t80.vhd:1189:17 */
  assign n1732 = t_res ? n1709 : mcycle;
  /*# t80.vhd:1189:17 */
  assign n1733 = t_res ? n1710 : n1604;
  /*# t80.vhd:1189:17 */
  assign n1734 = t_res ? n1711 : n1606;
  /*# t80.vhd:1189:17 */
  assign n1735 = halt & t_res;
  /*# t80.vhd:1189:17 */
  assign n1737 = t_res ? n1714 : 1'b0;
  /*# t80.vhd:1189:17 */
  assign n1738 = t_res ? n1715 : n1562;
  /*# t80.vhd:1189:17 */
  assign n1739 = t_res ? n1716 : pre_xy_f_m;
  /*# t80.vhd:1189:17 */
  assign n1740 = t_res ? n1717 : intcycle;
  /*# t80.vhd:1189:17 */
  assign n1741 = t_res ? n1718 : nmicycle;
  /*# t80.vhd:1188:17 */
  assign n1742 = n1626 ? n1620 : n1730;
  /*# t80.vhd:1188:17 */
  assign n1743 = n1626 ? tstate : n1731;
  /*# t80.vhd:1188:17 */
  assign n1744 = n1626 ? mcycle : n1732;
  /*# t80.vhd:1188:17 */
  assign n1745 = n1626 ? n1604 : n1733;
  /*# t80.vhd:1188:17 */
  assign n1746 = n1626 ? n1606 : n1734;
  /*# t80.vhd:1188:17 */
  assign n1747 = n1626 ? n1611 : n1628;
  /*# t80.vhd:1188:17 */
  assign n1749 = n1626 ? 1'b0 : n1737;
  /*# t80.vhd:1188:17 */
  assign n1751 = n1626 ? n1562 : n1738;
  /*# t80.vhd:1188:17 */
  assign n1752 = n1626 ? pre_xy_f_m : n1739;
  /*# t80.vhd:1188:17 */
  assign n1753 = n1626 ? intcycle : n1740;
  /*# t80.vhd:1188:17 */
  assign n1754 = n1626 ? nmicycle : n1741;
  /*# t80.vhd:1185:13 */
  assign n1755 = n1621 ? n1620 : n1742;
  /*# t80.vhd:1185:13 */
  assign n1756 = n1621 ? tstate : n1743;
  /*# t80.vhd:1185:13 */
  assign n1757 = n1621 ? mcycle : n1744;
  /*# t80.vhd:1185:13 */
  assign n1758 = n1621 ? n1604 : n1745;
  /*# t80.vhd:1185:13 */
  assign n1759 = n1621 ? n1606 : n1746;
  /*# t80.vhd:1185:13 */
  assign n1760 = n1621 ? n1611 : n1747;
  /*# t80.vhd:1185:13 */
  assign n1761 = n1621 ? busack : n1749;
  /*# t80.vhd:1185:13 */
  assign n1762 = n1621 ? n1562 : n1751;
  /*# t80.vhd:1185:13 */
  assign n1763 = n1621 ? pre_xy_f_m : n1752;
  /*# t80.vhd:1185:13 */
  assign n1764 = n1621 ? intcycle : n1753;
  /*# t80.vhd:1185:13 */
  assign n1765 = n1621 ? nmicycle : n1754;
  /*# t80.vhd:1230:23 */
  assign n1766 = {28'b0, tstate};  // uext
  /*# t80.vhd:1230:23 */
  assign n1768 = n1766 == 31'b0000000000000000000000000000000;
  /*# t80.vhd:1230:13 */
  assign n1770 = n1768 ? 1'b0 : n1755;
  /*# t80.vhd:1152:13 */
  assign n1771 = cen ? n1770 : n1860;
  /*# t80.vhd:1152:13 */
  assign n1772 = cen ? n1756 : tstate;
  /*# t80.vhd:1152:13 */
  assign n1773 = cen ? n1757 : mcycle;
  /*# t80.vhd:1152:13 */
  assign n1774 = cen ? n1758 : inte_ff1;
  /*# t80.vhd:1152:13 */
  assign n1775 = cen ? n1759 : inte_ff2;
  /*# t80.vhd:1152:13 */
  assign n1776 = cen ? n1760 : halt_ff;
  /*# t80.vhd:1152:13 */
  assign n1777 = cen ? n1563 : busreq_s;
  /*# t80.vhd:1152:13 */
  assign n1778 = cen ? n1761 : busack;
  /*# t80.vhd:1152:13 */
  assign n1779 = cen ? n1762 : n1562;
  /*# t80.vhd:1152:13 */
  assign n1780 = cen ? n1763 : pre_xy_f_m;
  /*# t80.vhd:1152:13 */
  assign n1781 = cen ? n1589 : no_btr;
  /*# t80.vhd:1152:13 */
  assign n1782 = cen ? n1566 : auto_wait_t1;
  /*# t80.vhd:1152:13 */
  assign n1783 = cen ? n1568 : auto_wait_t2;
  /*# t80.vhd:1152:13 */
  assign n1784 = cen ? n1764 : intcycle;
  /*# t80.vhd:1152:13 */
  assign n1785 = cen ? n1765 : nmicycle;
  /*# t80.vhd:1143:25 */
  assign n1786 = dirset ? n1860 : n1771;
  /*# t80.vhd:1143:25 */
  assign n1787 = dirset ? tstate : n1772;
  /*# t80.vhd:1143:25 */
  assign n1788 = dirset ? mcycle : n1773;
  /*# t80.vhd:1143:25 */
  assign n1789 = dirset ? n1558 : n1774;
  /*# t80.vhd:1143:25 */
  assign n1790 = dirset ? n1557 : n1775;
  /*# t80.vhd:1143:25 */
  assign n1791 = dirset ? halt_ff : n1776;
  /*# t80.vhd:1143:25 */
  assign n1792 = dirset ? busreq_s : n1777;
  /*# t80.vhd:1143:25 */
  assign n1793 = dirset ? busack : n1778;
  /*# t80.vhd:1143:25 */
  assign n1794 = dirset ? nmi_s : n1779;
  /*# t80.vhd:1143:25 */
  assign n1795 = dirset ? pre_xy_f_m : n1780;
  /*# t80.vhd:1143:25 */
  assign n1796 = dirset ? no_btr : n1781;
  /*# t80.vhd:1143:25 */
  assign n1797 = dirset ? auto_wait_t1 : n1782;
  /*# t80.vhd:1143:25 */
  assign n1798 = dirset ? auto_wait_t2 : n1783;
  /*# t80.vhd:1143:25 */
  assign n1799 = dirset ? intcycle : n1784;
  /*# t80.vhd:1143:25 */
  assign n1800 = dirset ? nmicycle : n1785;
  /*# t80.vhd:1143:25 */
  assign n1801 = dirset ? n1552_oldnmi_n : nmi_n;
  /*# t80.vhd:1238:57 */
  assign n1852 = mcycle == 3'b001;
  /*# t80.vhd:1238:46 */
  assign n1853 = n1852 & intcycle;
  /*# t80.vhd:1238:26 */
  assign n1854 = n1853 ? 1'b1 : 1'b0;
  /*# t80.vhd:148:12 */
  assign n1856 = {\regs.doah , \regs.doal };
  /*# t80.vhd:149:12 */
  assign n1857 = {\regs.dobh , \regs.dobl };
  /*# t80.vhd:150:12 */
  assign n1858 = {\regs.doch , \regs.docl };
  /*# t80.vhd:166:12 */
  assign n1859 = {n1100, n1101};
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1860 <= 1'b1;
    else
      n1860 <= n1786;
  /*# t80.vhd:1096:17 */
  assign n1861 = n1529 ? n1543 : n1862;
  /*# t80.vhd:1096:17 */
  always @(posedge clk_n or posedge n1526)
    if (n1526)
      n1862 <= 1'b1;
    else
      n1862 <= n1861;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1863 <= 16'b0000000000000000;
    else
      n1863 <= n980;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1864 <= 8'b00000000;
    else
      n1864 <= n981;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1865 <= 8'b11111111;
    else
      n1865 <= n982;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1866 <= 8'b11111111;
    else
      n1866 <= n983;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1867 <= 8'b11111111;
    else
      n1867 <= n984;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1868 <= 8'b11111111;
    else
      n1868 <= n985;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1869 <= 8'b00000000;
    else
      n1869 <= n986;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1870 <= 8'b00000000;
    else
      n1870 <= n987;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1871 <= 16'b1111111111111111;
    else
      n1871 <= n988;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1872 <= 16'b0000000000000000;
    else
      n1872 <= n989;
  /*# t80.vhd:870:17 */
  assign n1873 = clken ? n1139 : regaddra_r;
  /*# t80.vhd:870:17 */
  always @(posedge clk_n)
    n1874 <= n1873;
  /*# t80.vhd:870:17 */
  assign n1875 = clken ? n1153 : regaddrb_r;
  /*# t80.vhd:870:17 */
  always @(posedge clk_n)
    n1876 <= n1875;
  /*# t80.vhd:870:17 */
  assign n1877 = clken ? n1170 : regaddrc;
  /*# t80.vhd:870:17 */
  always @(posedge clk_n)
    n1878 <= n1877;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1879 <= 1'b0;
    else
      n1879 <= n990;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1880 <= 16'b0000000000000000;
    else
      n1880 <= n991;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1881 <= 8'b00000000;
    else
      n1881 <= n992;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1882 <= 2'b00;
    else
      n1882 <= n993;
  /*# t80.vhd:870:17 */
  assign n1883 = clken ? regbusa : regbusa_r;
  /*# t80.vhd:870:17 */
  always @(posedge clk_n)
    n1884 <= n1883;
  /*# t80.vhd:837:9 */
  assign n1885 = clken ? n1116 : mulu_prod32;
  /*# t80.vhd:837:9 */
  always @(posedge clk_n)
    n1886 <= n1885;
  /*# t80.vhd:837:9 */
  assign n1887 = n1119 ? n1115 : mulu_fakt1;
  /*# t80.vhd:837:9 */
  always @(posedge clk_n)
    n1888 <= n1887;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1889 <= 3'b000;
    else
      n1889 <= n1787;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1890 <= 3'b001;
    else
      n1890 <= n1788;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1891 <= 1'b0;
    else
      n1891 <= n1789;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1892 <= 1'b0;
    else
      n1892 <= n1790;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1893 <= 1'b0;
    else
      n1893 <= n1791;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1894 <= 1'b0;
    else
      n1894 <= n1792;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1895 <= 1'b0;
    else
      n1895 <= n1793;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1896 <= 1'b0;
    else
      n1896 <= n1794;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1897 <= 2'b00;
    else
      n1897 <= n994;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1898 <= 2'b00;
    else
      n1898 <= n995;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1899 <= 3'b000;
    else
      n1899 <= n1795;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1900 <= 1'b0;
    else
      n1900 <= n996;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1901 <= 1'b0;
    else
      n1901 <= n1796;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1902 <= 1'b0;
    else
      n1902 <= n997;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1903 <= 1'b0;
    else
      n1903 <= n1797;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1904 <= 1'b0;
    else
      n1904 <= n1798;
  /*# t80.vhd:870:17 */
  assign n1905 = clken ? n1196 : incdecz;
  /*# t80.vhd:870:17 */
  always @(posedge clk_n)
    n1906 <= n1905;
  /*# t80.vhd:1024:17 */
  assign n1907 = clken ? n1517 : busb;
  /*# t80.vhd:1024:17 */
  always @(posedge clk_n)
    n1908 <= n1907;
  /*# t80.vhd:1024:17 */
  assign n1909 = clken ? n1518 : busa;
  /*# t80.vhd:1024:17 */
  always @(posedge clk_n)
    n1910 <= n1909;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1911 <= 5'b00000;
    else
      n1911 <= n998;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1912 <= 1'b0;
    else
      n1912 <= n999;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1913 <= 1'b0;
    else
      n1913 <= n1000;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1914 <= 4'b0000;
    else
      n1914 <= n1001;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1915 <= 1'b0;
    else
      n1915 <= n1002;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1916 <= 1'b0;
    else
      n1916 <= n1003;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1917 <= 3'b000;
    else
      n1917 <= n1004;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1918 <= 1'b0;
    else
      n1918 <= n1799;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n or posedge n1555)
    if (n1555)
      n1919 <= 1'b0;
    else
      n1919 <= n1800;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1920 <= 1'b0;
    else
      n1920 <= n1005;
  /*# t80.vhd:1123:26 */
  assign n1921 = ~n1555;
  /*# t80.vhd:1141:17 */
  assign n1922 = n1921 ? n1801 : n1552_oldnmi_n;
  /*# t80.vhd:1141:17 */
  always @(posedge clk_n)
    n1923 <= n1922;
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
  wire [7:0] n7773;
  wire [211:0] n7774;
  assign MREQ_n = n166; //(module output)
  assign IORQ_n = n167; //(module output)
  assign RD_n = n168; //(module output)
  assign WR_n = n169; //(module output)
  assign BUSAK_n = busak; //(module output)
  assign A = n13; //(module output)
  assign DO = n7773; //(module output)
  assign REG = n7774; //(module output)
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
    .\do (n7773),
    .mc(mcycle),
    .ts(tstate),
    .intcycle_n(intcycle_n),
    .inte(),
    .stop(),
    .\reg (n7774));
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

