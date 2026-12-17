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
  wire [7:0] n7681;
  wire [7:0] n7682;
  wire [7:0] n7683;
  wire [7:0] n7684;
  wire [7:0] n7685;
  wire [7:0] n7686;
  wire [7:0] n7687;
  wire [7:0] n7688;
  wire [7:0] n7689;
  wire [7:0] n7690;
  wire [7:0] n7691;
  wire [7:0] n7692;
  wire [7:0] n7693;
  wire [7:0] n7694;
  wire [7:0] n7695;
  wire [7:0] n7696;
  wire [2:0] n7699;
  wire [63:0] n7702;
  wire [2:0] n7705;
  wire [63:0] n7708;
  wire n7709;
  wire n7710;
  wire [63:0] n7711;
  wire [63:0] n7712;
  wire [63:0] n7713;
  wire [63:0] n7714;
  wire [2:0] n7720;
  wire [2:0] n7725;
  wire [2:0] n7730;
  wire [2:0] n7735;
  wire [2:0] n7740;
  wire [2:0] n7745;
  wire [7:0] n7748;
  wire [7:0] n7749;
  wire [15:0] n7750;
  wire [7:0] n7751;
  wire [23:0] n7752;
  wire [7:0] n7753;
  wire [31:0] n7754;
  wire [7:0] n7755;
  wire [39:0] n7756;
  wire [7:0] n7757;
  wire [47:0] n7758;
  wire [7:0] n7759;
  wire [55:0] n7760;
  wire [7:0] n7761;
  wire [63:0] n7762;
  wire [7:0] n7763;
  wire [71:0] n7764;
  wire [7:0] n7765;
  wire [79:0] n7766;
  wire [7:0] n7767;
  wire [87:0] n7768;
  wire [7:0] n7769;
  wire [95:0] n7770;
  wire [7:0] n7771;
  wire [103:0] n7772;
  wire [7:0] n7773;
  wire [111:0] n7774;
  wire [7:0] n7775;
  wire [119:0] n7776;
  wire [7:0] n7777;
  wire [127:0] n7778;
  reg [63:0] n7779;
  reg [63:0] n7780;
  wire n7781;
  wire n7782;
  wire n7783;
  wire n7784;
  wire n7785;
  wire n7786;
  wire n7787;
  wire n7788;
  wire n7789;
  wire n7790;
  wire n7791;
  wire n7792;
  wire n7793;
  wire n7794;
  wire n7795;
  wire n7796;
  wire n7797;
  wire n7798;
  wire [7:0] n7799;
  wire [7:0] n7800;
  wire [7:0] n7801;
  wire [7:0] n7802;
  wire [7:0] n7803;
  wire [7:0] n7804;
  wire [7:0] n7805;
  wire [7:0] n7806;
  wire [7:0] n7807;
  wire [7:0] n7808;
  wire [7:0] n7809;
  wire [7:0] n7810;
  wire [7:0] n7811;
  wire [7:0] n7812;
  wire [7:0] n7813;
  wire [7:0] n7814;
  wire [63:0] n7815;
  wire n7816;
  wire n7817;
  wire n7818;
  wire n7819;
  wire n7820;
  wire n7821;
  wire n7822;
  wire n7823;
  wire n7824;
  wire n7825;
  wire n7826;
  wire n7827;
  wire n7828;
  wire n7829;
  wire n7830;
  wire n7831;
  wire n7832;
  wire n7833;
  wire [7:0] n7834;
  wire [7:0] n7835;
  wire [7:0] n7836;
  wire [7:0] n7837;
  wire [7:0] n7838;
  wire [7:0] n7839;
  wire [7:0] n7840;
  wire [7:0] n7841;
  wire [7:0] n7842;
  wire [7:0] n7843;
  wire [7:0] n7844;
  wire [7:0] n7845;
  wire [7:0] n7846;
  wire [7:0] n7847;
  wire [7:0] n7848;
  wire [7:0] n7849;
  wire [63:0] n7850;
  wire [7:0] n7851;
  wire [7:0] n7852;
  wire [7:0] n7853;
  wire [7:0] n7854;
  wire [7:0] n7855;
  wire [7:0] n7856;
  assign doah = n7851; //(module output)
  assign doal = n7852; //(module output)
  assign dobh = n7853; //(module output)
  assign dobl = n7854; //(module output)
  assign doch = n7855; //(module output)
  assign docl = n7856; //(module output)
  assign dor = n7778; //(module output)
  /*# t80_reg.vhd:101:13 */
  assign regsh = n7779; // (signal)
  /*# t80_reg.vhd:102:13 */
  assign regsl = n7780; // (signal)
  /*# t80_reg.vhd:110:48 */
  assign n7681 = dir[7:0]; // extract
  /*# t80_reg.vhd:111:48 */
  assign n7682 = dir[15:8]; // extract
  /*# t80_reg.vhd:113:48 */
  assign n7683 = dir[23:16]; // extract
  /*# t80_reg.vhd:114:48 */
  assign n7684 = dir[31:24]; // extract
  /*# t80_reg.vhd:116:48 */
  assign n7685 = dir[39:32]; // extract
  /*# t80_reg.vhd:117:48 */
  assign n7686 = dir[47:40]; // extract
  /*# t80_reg.vhd:119:48 */
  assign n7687 = dir[55:48]; // extract
  /*# t80_reg.vhd:120:48 */
  assign n7688 = dir[63:56]; // extract
  /*# t80_reg.vhd:122:48 */
  assign n7689 = dir[71:64]; // extract
  /*# t80_reg.vhd:123:48 */
  assign n7690 = dir[79:72]; // extract
  /*# t80_reg.vhd:125:48 */
  assign n7691 = dir[87:80]; // extract
  /*# t80_reg.vhd:126:48 */
  assign n7692 = dir[95:88]; // extract
  /*# t80_reg.vhd:128:48 */
  assign n7693 = dir[103:96]; // extract
  /*# t80_reg.vhd:129:48 */
  assign n7694 = dir[111:104]; // extract
  /*# t80_reg.vhd:131:48 */
  assign n7695 = dir[119:112]; // extract
  /*# t80_reg.vhd:132:48 */
  assign n7696 = dir[127:120]; // extract
  /*# t80_reg.vhd:135:27 */
  assign n7699 = 3'b111 - addra;
  /*# t80_reg.vhd:133:25 */
  assign n7702 = n7709 ? n7815 : regsh;
  /*# t80_reg.vhd:138:27 */
  assign n7705 = 3'b111 - addra;
  /*# t80_reg.vhd:133:25 */
  assign n7708 = n7710 ? n7850 : regsl;
  /*# t80_reg.vhd:133:25 */
  assign n7709 = weh & cen;
  /*# t80_reg.vhd:133:25 */
  assign n7710 = wel & cen;
  /*# t80_reg.vhd:109:25 */
  assign n7711 = {n7682, n7684, n7686, n7688, n7690, n7692, n7694, n7696};
  /*# t80_reg.vhd:109:25 */
  assign n7712 = dirset ? n7711 : n7702;
  /*# t80_reg.vhd:109:25 */
  assign n7713 = {n7681, n7683, n7685, n7687, n7689, n7691, n7693, n7695};
  /*# t80_reg.vhd:109:25 */
  assign n7714 = dirset ? n7713 : n7708;
  /*# t80_reg.vhd:144:19 */
  assign n7720 = 3'b111 - addra;
  /*# t80_reg.vhd:145:19 */
  assign n7725 = 3'b111 - addra;
  /*# t80_reg.vhd:146:19 */
  assign n7730 = 3'b111 - addrb;
  /*# t80_reg.vhd:147:19 */
  assign n7735 = 3'b111 - addrb;
  /*# t80_reg.vhd:148:19 */
  assign n7740 = 3'b111 - addrc;
  /*# t80_reg.vhd:149:19 */
  assign n7745 = 3'b111 - addrc;
  /*# t80_reg.vhd:150:22 */
  assign n7748 = regsh[7:0]; // extract
  /*# t80_reg.vhd:150:33 */
  assign n7749 = regsl[7:0]; // extract
  /*# t80_reg.vhd:150:26 */
  assign n7750 = {n7748, n7749};
  /*# t80_reg.vhd:150:44 */
  assign n7751 = regsh[15:8]; // extract
  /*# t80_reg.vhd:150:37 */
  assign n7752 = {n7750, n7751};
  /*# t80_reg.vhd:150:55 */
  assign n7753 = regsl[15:8]; // extract
  /*# t80_reg.vhd:150:48 */
  assign n7754 = {n7752, n7753};
  /*# t80_reg.vhd:150:66 */
  assign n7755 = regsh[23:16]; // extract
  /*# t80_reg.vhd:150:59 */
  assign n7756 = {n7754, n7755};
  /*# t80_reg.vhd:150:77 */
  assign n7757 = regsl[23:16]; // extract
  /*# t80_reg.vhd:150:70 */
  assign n7758 = {n7756, n7757};
  /*# t80_reg.vhd:150:88 */
  assign n7759 = regsh[31:24]; // extract
  /*# t80_reg.vhd:150:81 */
  assign n7760 = {n7758, n7759};
  /*# t80_reg.vhd:150:99 */
  assign n7761 = regsl[31:24]; // extract
  /*# t80_reg.vhd:150:92 */
  assign n7762 = {n7760, n7761};
  /*# t80_reg.vhd:150:110 */
  assign n7763 = regsh[39:32]; // extract
  /*# t80_reg.vhd:150:103 */
  assign n7764 = {n7762, n7763};
  /*# t80_reg.vhd:150:121 */
  assign n7765 = regsl[39:32]; // extract
  /*# t80_reg.vhd:150:114 */
  assign n7766 = {n7764, n7765};
  /*# t80_reg.vhd:150:132 */
  assign n7767 = regsh[47:40]; // extract
  /*# t80_reg.vhd:150:125 */
  assign n7768 = {n7766, n7767};
  /*# t80_reg.vhd:150:143 */
  assign n7769 = regsl[47:40]; // extract
  /*# t80_reg.vhd:150:136 */
  assign n7770 = {n7768, n7769};
  /*# t80_reg.vhd:150:154 */
  assign n7771 = regsh[55:48]; // extract
  /*# t80_reg.vhd:150:147 */
  assign n7772 = {n7770, n7771};
  /*# t80_reg.vhd:150:165 */
  assign n7773 = regsl[55:48]; // extract
  /*# t80_reg.vhd:150:158 */
  assign n7774 = {n7772, n7773};
  /*# t80_reg.vhd:150:176 */
  assign n7775 = regsh[63:56]; // extract
  /*# t80_reg.vhd:150:169 */
  assign n7776 = {n7774, n7775};
  /*# t80_reg.vhd:150:187 */
  assign n7777 = regsl[63:56]; // extract
  /*# t80_reg.vhd:150:180 */
  assign n7778 = {n7776, n7777};
  /*# t80_reg.vhd:108:17 */
  always @(posedge clk)
    n7779 <= n7712;
  /*# t80_reg.vhd:108:17 */
  always @(posedge clk)
    n7780 <= n7714;
  /*# t80_reg.vhd:135:21 */
  assign n7781 = n7699[2]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7782 = ~n7781;
  /*# t80_reg.vhd:135:21 */
  assign n7783 = n7699[1]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7784 = ~n7783;
  /*# t80_reg.vhd:135:21 */
  assign n7785 = n7782 & n7784;
  /*# t80_reg.vhd:135:21 */
  assign n7786 = n7782 & n7783;
  /*# t80_reg.vhd:135:21 */
  assign n7787 = n7781 & n7784;
  /*# t80_reg.vhd:135:21 */
  assign n7788 = n7781 & n7783;
  /*# t80_reg.vhd:135:21 */
  assign n7789 = n7699[0]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7790 = ~n7789;
  /*# t80_reg.vhd:135:21 */
  assign n7791 = n7785 & n7790;
  /*# t80_reg.vhd:135:21 */
  assign n7792 = n7785 & n7789;
  /*# t80_reg.vhd:135:21 */
  assign n7793 = n7786 & n7790;
  /*# t80_reg.vhd:135:21 */
  assign n7794 = n7786 & n7789;
  /*# t80_reg.vhd:135:21 */
  assign n7795 = n7787 & n7790;
  /*# t80_reg.vhd:135:21 */
  assign n7796 = n7787 & n7789;
  /*# t80_reg.vhd:135:21 */
  assign n7797 = n7788 & n7790;
  /*# t80_reg.vhd:135:21 */
  assign n7798 = n7788 & n7789;
  /*# t80_reg.vhd:135:21 */
  assign n7799 = regsh[7:0]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7800 = n7791 ? dih : n7799;
  /*# t80_reg.vhd:135:21 */
  assign n7801 = regsh[15:8]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7802 = n7792 ? dih : n7801;
  /*# t80_reg.vhd:135:21 */
  assign n7803 = regsh[23:16]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7804 = n7793 ? dih : n7803;
  /*# t80_reg.vhd:135:21 */
  assign n7805 = regsh[31:24]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7806 = n7794 ? dih : n7805;
  /*# t80_reg.vhd:135:21 */
  assign n7807 = regsh[39:32]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7808 = n7795 ? dih : n7807;
  /*# t80_reg.vhd:135:21 */
  assign n7809 = regsh[47:40]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7810 = n7796 ? dih : n7809;
  /*# t80_reg.vhd:135:21 */
  assign n7811 = regsh[55:48]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7812 = n7797 ? dih : n7811;
  /*# t80_reg.vhd:135:21 */
  assign n7813 = regsh[63:56]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7814 = n7798 ? dih : n7813;
  /*# t80_reg.vhd:135:21 */
  assign n7815 = {n7814, n7812, n7810, n7808, n7806, n7804, n7802, n7800};
  /*# t80_reg.vhd:138:21 */
  assign n7816 = n7705[2]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7817 = ~n7816;
  /*# t80_reg.vhd:138:21 */
  assign n7818 = n7705[1]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7819 = ~n7818;
  /*# t80_reg.vhd:138:21 */
  assign n7820 = n7817 & n7819;
  /*# t80_reg.vhd:138:21 */
  assign n7821 = n7817 & n7818;
  /*# t80_reg.vhd:138:21 */
  assign n7822 = n7816 & n7819;
  /*# t80_reg.vhd:138:21 */
  assign n7823 = n7816 & n7818;
  /*# t80_reg.vhd:138:21 */
  assign n7824 = n7705[0]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7825 = ~n7824;
  /*# t80_reg.vhd:138:21 */
  assign n7826 = n7820 & n7825;
  /*# t80_reg.vhd:138:21 */
  assign n7827 = n7820 & n7824;
  /*# t80_reg.vhd:138:21 */
  assign n7828 = n7821 & n7825;
  /*# t80_reg.vhd:138:21 */
  assign n7829 = n7821 & n7824;
  /*# t80_reg.vhd:138:21 */
  assign n7830 = n7822 & n7825;
  /*# t80_reg.vhd:138:21 */
  assign n7831 = n7822 & n7824;
  /*# t80_reg.vhd:138:21 */
  assign n7832 = n7823 & n7825;
  /*# t80_reg.vhd:138:21 */
  assign n7833 = n7823 & n7824;
  /*# t80_reg.vhd:138:21 */
  assign n7834 = regsl[7:0]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7835 = n7826 ? dil : n7834;
  /*# t80_reg.vhd:138:21 */
  assign n7836 = regsl[15:8]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7837 = n7827 ? dil : n7836;
  /*# t80_reg.vhd:138:21 */
  assign n7838 = regsl[23:16]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7839 = n7828 ? dil : n7838;
  /*# t80_reg.vhd:138:21 */
  assign n7840 = regsl[31:24]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7841 = n7829 ? dil : n7840;
  /*# t80_reg.vhd:138:21 */
  assign n7842 = regsl[39:32]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7843 = n7830 ? dil : n7842;
  /*# t80_reg.vhd:138:21 */
  assign n7844 = regsl[47:40]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7845 = n7831 ? dil : n7844;
  /*# t80_reg.vhd:138:21 */
  assign n7846 = regsl[55:48]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7847 = n7832 ? dil : n7846;
  /*# t80_reg.vhd:138:21 */
  assign n7848 = regsl[63:56]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7849 = n7833 ? dil : n7848;
  /*# t80_reg.vhd:138:21 */
  assign n7850 = {n7849, n7847, n7845, n7843, n7841, n7839, n7837, n7835};
  /*# t80_reg.vhd:144:19 */
  assign n7851 = regsh[n7720 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:145:19 */
  assign n7852 = regsl[n7725 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:146:19 */
  assign n7853 = regsh[n7730 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:147:19 */
  assign n7854 = regsl[n7735 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:148:19 */
  assign n7855 = regsh[n7740 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:149:19 */
  assign n7856 = regsl[n7745 * 8 +: 8]; //(Bmux)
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
  wire [2:0] n7087;
  wire n7090;
  wire n7093;
  wire n7096;
  wire n7099;
  wire n7102;
  wire n7105;
  wire n7108;
  wire [6:0] n7110;
  reg [7:0] n7111;
  wire n7112;
  wire n7113;
  wire n7114;
  wire n7115;
  wire [3:0] n7117;
  wire [3:0] n7118;
  wire n7119;
  wire n7120;
  wire n7121;
  wire n7122;
  wire n7123;
  wire [3:0] n7128;
  wire [3:0] n7129;
  wire [4:0] n7132;
  wire [5:0] n7133;
  wire [4:0] n7135;
  wire [5:0] n7137;
  wire [5:0] n7138;
  wire n7140;
  wire [3:0] n7141;
  wire [2:0] n7143;
  wire [2:0] n7144;
  wire n7145;
  wire [2:0] n7150;
  wire [2:0] n7151;
  wire [3:0] n7154;
  wire [4:0] n7155;
  wire [3:0] n7157;
  wire [4:0] n7159;
  wire [4:0] n7160;
  wire n7162;
  wire [2:0] n7163;
  wire n7165;
  wire n7166;
  wire n7167;
  wire n7172;
  wire n7173;
  wire [1:0] n7176;
  wire [2:0] n7177;
  wire [1:0] n7179;
  wire [2:0] n7181;
  wire [2:0] n7182;
  wire n7184;
  wire n7185;
  wire n7188;
  wire [2:0] n7196;
  wire n7198;
  wire n7200;
  wire n7201;
  wire n7203;
  wire n7204;
  wire n7206;
  wire n7208;
  wire n7209;
  wire n7211;
  wire n7212;
  wire [7:0] n7213;
  wire n7216;
  wire [7:0] n7217;
  wire n7220;
  wire [7:0] n7221;
  wire [3:0] n7223;
  reg n7224;
  reg n7225;
  wire n7226;
  reg n7227;
  reg n7228;
  reg [7:0] n7229;
  wire [2:0] n7230;
  wire n7232;
  wire n7233;
  wire n7234;
  wire n7235;
  wire n7236;
  wire n7237;
  wire n7238;
  wire n7240;
  wire n7242;
  wire n7243;
  wire n7245;
  wire n7246;
  wire [2:0] n7247;
  wire n7249;
  wire n7251;
  wire n7252;
  wire n7254;
  wire n7255;
  wire n7257;
  wire n7258;
  wire n7260;
  wire n7261;
  wire n7262;
  wire n7263;
  wire n7264;
  wire n7265;
  wire n7266;
  wire n7267;
  wire n7268;
  wire n7269;
  wire n7270;
  wire n7271;
  wire n7272;
  wire n7273;
  wire n7274;
  wire n7275;
  wire n7276;
  wire n7277;
  reg n7278;
  wire n7279;
  wire n7280;
  wire n7281;
  wire [1:0] n7282;
  wire n7283;
  wire [1:0] n7284;
  wire [1:0] n7285;
  wire n7287;
  wire n7289;
  wire n7290;
  wire n7292;
  wire n7293;
  wire n7295;
  wire n7296;
  wire n7298;
  wire n7299;
  wire n7301;
  wire n7302;
  wire n7304;
  wire n7305;
  wire n7307;
  wire n7308;
  wire n7309;
  wire n7312;
  wire n7313;
  wire [8:0] n7314;
  wire [3:0] n7315;
  wire [30:0] n7316;
  wire n7318;
  wire n7319;
  wire n7320;
  wire [8:0] n7321;
  wire [3:0] n7322;
  wire [30:0] n7323;
  wire n7325;
  wire n7328;
  wire [8:0] n7329;
  wire [8:0] n7331;
  wire n7332;
  wire [8:0] n7333;
  wire [8:0] n7334;
  wire [4:0] n7335;
  wire [30:0] n7336;
  wire n7338;
  wire n7339;
  wire n7340;
  wire [8:0] n7342;
  wire [8:0] n7343;
  wire [8:0] n7344;
  wire [3:0] n7345;
  wire [30:0] n7346;
  wire n7348;
  wire n7349;
  wire n7350;
  wire [8:0] n7351;
  wire [3:0] n7352;
  wire [30:0] n7353;
  wire n7355;
  wire n7357;
  wire [8:0] n7358;
  wire [7:0] n7359;
  wire [7:0] n7361;
  wire n7362;
  wire [7:0] n7363;
  wire [30:0] n7364;
  wire n7366;
  wire n7367;
  wire n7368;
  wire [8:0] n7369;
  wire [8:0] n7371;
  wire [8:0] n7372;
  wire [8:0] n7373;
  wire n7374;
  wire [8:0] n7375;
  wire n7376;
  wire n7377;
  wire n7378;
  wire n7379;
  wire n7380;
  wire [7:0] n7381;
  wire [7:0] n7382;
  wire n7384;
  wire n7387;
  wire n7388;
  wire n7389;
  wire n7390;
  wire n7391;
  wire n7392;
  wire n7393;
  wire n7394;
  wire n7395;
  wire n7396;
  wire n7397;
  wire n7398;
  wire n7399;
  wire n7400;
  wire n7401;
  wire n7402;
  wire n7403;
  wire n7404;
  wire n7406;
  wire [3:0] n7407;
  wire n7408;
  wire [3:0] n7409;
  wire [3:0] n7410;
  wire [3:0] n7411;
  wire [7:0] n7414;
  wire n7415;
  wire [7:0] n7416;
  wire n7417;
  wire [7:0] n7419;
  wire n7420;
  wire n7423;
  wire [7:0] n7424;
  wire n7425;
  wire [7:0] n7426;
  wire n7427;
  wire [7:0] n7428;
  wire n7429;
  wire n7430;
  wire [7:0] n7431;
  wire n7432;
  wire n7433;
  wire [7:0] n7434;
  wire n7435;
  wire n7436;
  wire [7:0] n7437;
  wire n7438;
  wire n7439;
  wire [7:0] n7440;
  wire n7441;
  wire n7442;
  wire [7:0] n7443;
  wire n7444;
  wire n7445;
  wire [7:0] n7446;
  wire n7447;
  wire n7448;
  wire n7449;
  wire n7451;
  wire n7453;
  wire n7454;
  wire [7:0] n7455;
  wire n7456;
  wire n7458;
  wire n7463;
  wire n7464;
  wire [2:0] n7467;
  wire n7469;
  wire n7471;
  wire n7472;
  wire n7473;
  wire n7474;
  wire n7475;
  wire n7476;
  wire n7477;
  wire n7478;
  wire n7480;
  wire [7:0] n7481;
  wire n7483;
  wire [7:0] n7484;
  wire [7:0] n7485;
  wire n7487;
  wire [2:0] n7488;
  wire [6:0] n7489;
  wire n7490;
  wire n7491;
  wire n7493;
  wire [6:0] n7494;
  wire n7495;
  wire n7496;
  wire n7498;
  wire [6:0] n7499;
  wire n7500;
  wire n7501;
  wire n7503;
  wire [6:0] n7504;
  wire n7505;
  wire n7506;
  wire n7508;
  wire [6:0] n7509;
  wire n7511;
  wire n7513;
  wire [6:0] n7514;
  wire n7516;
  wire n7518;
  wire [6:0] n7519;
  wire n7520;
  wire n7521;
  wire n7523;
  wire [6:0] n7524;
  wire n7526;
  wire [6:0] n7527;
  reg n7528;
  wire n7529;
  wire n7530;
  wire n7531;
  wire n7532;
  reg n7533;
  wire [5:0] n7534;
  wire [5:0] n7535;
  wire [5:0] n7536;
  wire [5:0] n7537;
  wire [5:0] n7538;
  wire [5:0] n7539;
  wire [5:0] n7540;
  wire [5:0] n7541;
  reg [5:0] n7542;
  wire n7543;
  wire n7544;
  wire n7545;
  wire n7546;
  reg n7547;
  wire [7:0] n7550;
  wire n7551;
  wire [7:0] n7552;
  wire n7553;
  wire [7:0] n7554;
  wire n7555;
  wire [7:0] n7557;
  wire n7558;
  wire n7561;
  wire [7:0] n7562;
  wire n7563;
  wire [7:0] n7564;
  wire n7565;
  wire n7566;
  wire [7:0] n7567;
  wire n7568;
  wire n7569;
  wire [7:0] n7570;
  wire n7571;
  wire n7572;
  wire [7:0] n7573;
  wire n7574;
  wire n7575;
  wire [7:0] n7576;
  wire n7577;
  wire n7578;
  wire [7:0] n7579;
  wire n7580;
  wire n7581;
  wire [7:0] n7582;
  wire n7583;
  wire n7584;
  wire n7585;
  wire n7587;
  wire n7588;
  wire n7589;
  wire n7590;
  wire [1:0] n7591;
  wire n7592;
  wire [1:0] n7593;
  wire [1:0] n7594;
  wire n7596;
  wire [6:0] n7597;
  wire n7598;
  reg n7599;
  wire n7600;
  reg n7601;
  wire n7602;
  reg n7603;
  wire n7604;
  reg n7605;
  wire n7606;
  reg n7607;
  wire n7608;
  reg n7609;
  wire n7610;
  wire n7611;
  wire n7612;
  reg n7613;
  wire n7614;
  wire n7615;
  wire n7616;
  reg n7617;
  wire n7625;
  wire n7626;
  wire n7627;
  wire n7628;
  wire n7629;
  wire n7630;
  reg n7632;
  wire [2:0] n7633;
  wire [2:0] n7634;
  wire [2:0] n7635;
  wire [2:0] n7636;
  wire [2:0] n7637;
  wire [2:0] n7638;
  wire [2:0] n7639;
  reg [2:0] n7641;
  wire [2:0] n7642;
  wire [2:0] n7643;
  wire [2:0] n7644;
  wire [2:0] n7645;
  wire [2:0] n7646;
  wire [2:0] n7647;
  wire [2:0] n7648;
  reg [2:0] n7650;
  wire n7651;
  wire n7652;
  wire n7653;
  wire n7654;
  wire n7655;
  wire n7656;
  reg n7658;
  wire [7:0] n7666;
  wire [7:0] n7669;
  wire [7:0] n7670;
  assign q = n7666; //(module output)
  assign f_out = n7670; //(module output)
  /*# t80_alu.vhd:124:13 */
  assign usecarry = n7115; // (signal)
  /*# t80_alu.vhd:125:13 */
  assign carry7_v = n7162; // (signal)
  /*# t80_alu.vhd:126:13 */
  assign overflow_v = n7188; // (signal)
  /*# t80_alu.vhd:127:13 */
  assign halfcarry_v = n7140; // (signal)
  /*# t80_alu.vhd:128:13 */
  assign carry_v = n7184; // (signal)
  /*# t80_alu.vhd:129:13 */
  assign q_v = n7669; // (signal)
  /*# t80_alu.vhd:131:13 */
  assign bitmask = n7111; // (signal)
  /*# t80_alu.vhd:135:12 */
  assign n7087 = ir[5:3]; // extract
  /*# t80_alu.vhd:135:54 */
  assign n7090 = n7087 == 3'b000;
  /*# t80_alu.vhd:136:48 */
  assign n7093 = n7087 == 3'b001;
  /*# t80_alu.vhd:137:48 */
  assign n7096 = n7087 == 3'b010;
  /*# t80_alu.vhd:138:48 */
  assign n7099 = n7087 == 3'b011;
  /*# t80_alu.vhd:139:48 */
  assign n7102 = n7087 == 3'b100;
  /*# t80_alu.vhd:140:48 */
  assign n7105 = n7087 == 3'b101;
  /*# t80_alu.vhd:141:48 */
  assign n7108 = n7087 == 3'b110;
  /*# t80_alu.vhd:135:5 */
  assign n7110 = {n7108, n7105, n7102, n7099, n7096, n7093, n7090};
  /*# t80_alu.vhd:135:5 */
  always @*
    case (n7110)
      7'b1000000: n7111 = 8'b01000000;
      7'b0100000: n7111 = 8'b00100000;
      7'b0010000: n7111 = 8'b00010000;
      7'b0001000: n7111 = 8'b00001000;
      7'b0000100: n7111 = 8'b00000100;
      7'b0000010: n7111 = 8'b00000010;
      7'b0000001: n7111 = 8'b00000001;
      default: n7111 = 8'b10000000;
    endcase
  /*# t80_alu.vhd:144:27 */
  assign n7112 = alu_op[2]; // extract
  /*# t80_alu.vhd:144:17 */
  assign n7113 = ~n7112;
  /*# t80_alu.vhd:144:41 */
  assign n7114 = alu_op[0]; // extract
  /*# t80_alu.vhd:144:31 */
  assign n7115 = n7113 & n7114;
  /*# t80_alu.vhd:145:16 */
  assign n7117 = busa[3:0]; // extract
  /*# t80_alu.vhd:145:34 */
  assign n7118 = busb[3:0]; // extract
  /*# t80_alu.vhd:145:54 */
  assign n7119 = alu_op[1]; // extract
  /*# t80_alu.vhd:145:65 */
  assign n7120 = alu_op[1]; // extract
  /*# t80_alu.vhd:145:91 */
  assign n7121 = f_in[0]; // extract
  /*# t80_alu.vhd:145:83 */
  assign n7122 = usecarry & n7121;
  /*# t80_alu.vhd:145:69 */
  assign n7123 = n7120 ^ n7122;
  /*# t80_alu.vhd:114:20 */
  assign n7128 = ~n7118;
  /*# t80_alu.vhd:113:9 */
  assign n7129 = n7119 ? n7128 : n7118;
  /*# t80_alu.vhd:118:31 */
  assign n7132 = {1'b0, n7117};
  /*# t80_alu.vhd:118:35 */
  assign n7133 = {n7132, n7123};
  /*# t80_alu.vhd:118:62 */
  assign n7135 = {1'b0, n7129};
  /*# t80_alu.vhd:118:68 */
  assign n7137 = {n7135, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7138 = n7133 + n7137;
  /*# t80_alu.vhd:119:23 */
  assign n7140 = n7138[5]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7141 = n7138[4:1]; // extract
  /*# t80_alu.vhd:146:16 */
  assign n7143 = busa[6:4]; // extract
  /*# t80_alu.vhd:146:34 */
  assign n7144 = busb[6:4]; // extract
  /*# t80_alu.vhd:146:54 */
  assign n7145 = alu_op[1]; // extract
  /*# t80_alu.vhd:114:20 */
  assign n7150 = ~n7144;
  /*# t80_alu.vhd:113:9 */
  assign n7151 = n7145 ? n7150 : n7144;
  /*# t80_alu.vhd:118:31 */
  assign n7154 = {1'b0, n7143};
  /*# t80_alu.vhd:118:35 */
  assign n7155 = {n7154, halfcarry_v};
  /*# t80_alu.vhd:118:62 */
  assign n7157 = {1'b0, n7151};
  /*# t80_alu.vhd:118:68 */
  assign n7159 = {n7157, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7160 = n7155 + n7159;
  /*# t80_alu.vhd:119:23 */
  assign n7162 = n7160[4]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7163 = n7160[3:1]; // extract
  /*# t80_alu.vhd:147:16 */
  assign n7165 = busa[7]; // extract
  /*# t80_alu.vhd:147:34 */
  assign n7166 = busb[7]; // extract
  /*# t80_alu.vhd:147:54 */
  assign n7167 = alu_op[1]; // extract
  /*# t80_alu.vhd:114:20 */
  assign n7172 = ~n7166;
  /*# t80_alu.vhd:113:9 */
  assign n7173 = n7167 ? n7172 : n7166;
  /*# t80_alu.vhd:118:31 */
  assign n7176 = {1'b0, n7165};
  /*# t80_alu.vhd:118:35 */
  assign n7177 = {n7176, carry7_v};
  /*# t80_alu.vhd:118:62 */
  assign n7179 = {1'b0, n7173};
  /*# t80_alu.vhd:118:68 */
  assign n7181 = {n7179, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7182 = n7177 + n7181;
  /*# t80_alu.vhd:119:23 */
  assign n7184 = n7182[2]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7185 = n7182[1]; // extract
  /*# t80_alu.vhd:155:47 */
  assign n7188 = carry_v ^ carry7_v;
  /*# t80_alu.vhd:170:24 */
  assign n7196 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:171:13 */
  assign n7198 = n7196 == 3'b000;
  /*# t80_alu.vhd:171:24 */
  assign n7200 = n7196 == 3'b001;
  /*# t80_alu.vhd:171:24 */
  assign n7201 = n7198 | n7200;
  /*# t80_alu.vhd:179:34 */
  assign n7203 = ~carry_v;
  /*# t80_alu.vhd:180:34 */
  assign n7204 = ~halfcarry_v;
  /*# t80_alu.vhd:176:13 */
  assign n7206 = n7196 == 3'b010;
  /*# t80_alu.vhd:176:24 */
  assign n7208 = n7196 == 3'b011;
  /*# t80_alu.vhd:176:24 */
  assign n7209 = n7206 | n7208;
  /*# t80_alu.vhd:176:32 */
  assign n7211 = n7196 == 3'b111;
  /*# t80_alu.vhd:176:32 */
  assign n7212 = n7209 | n7211;
  /*# t80_alu.vhd:183:41 */
  assign n7213 = busa & busb;
  /*# t80_alu.vhd:182:13 */
  assign n7216 = n7196 == 3'b100;
  /*# t80_alu.vhd:186:41 */
  assign n7217 = busa ^ busb;
  /*# t80_alu.vhd:185:13 */
  assign n7220 = n7196 == 3'b101;
  /*# t80_alu.vhd:189:41 */
  assign n7221 = busa | busb;
  /*# t80_alu.vhd:170:13 */
  assign n7223 = {n7220, n7216, n7212, n7201};
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7223)
      4'b1000: n7224 = 1'b0;
      4'b0100: n7224 = 1'b0;
      4'b0010: n7224 = n7203;
      4'b0001: n7224 = carry_v;
      default: n7224 = 1'b0;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7223)
      4'b1000: n7225 = 1'b0;
      4'b0100: n7225 = 1'b0;
      4'b0010: n7225 = 1'b1;
      4'b0001: n7225 = 1'b0;
      default: n7225 = 1'b0;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7226 = f_in[2]; // extract
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7223)
      4'b1000: n7227 = n7226;
      4'b0100: n7227 = n7226;
      4'b0010: n7227 = overflow_v;
      4'b0001: n7227 = overflow_v;
      default: n7227 = n7226;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7223)
      4'b1000: n7228 = 1'b0;
      4'b0100: n7228 = 1'b1;
      4'b0010: n7228 = n7204;
      4'b0001: n7228 = halfcarry_v;
      default: n7228 = 1'b0;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7223)
      4'b1000: n7229 = n7217;
      4'b0100: n7229 = n7213;
      4'b0010: n7229 = q_v;
      4'b0001: n7229 = q_v;
      default: n7229 = n7221;
    endcase
  /*# t80_alu.vhd:192:22 */
  assign n7230 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:192:35 */
  assign n7232 = n7230 == 3'b111;
  /*# t80_alu.vhd:193:42 */
  assign n7233 = busb[3]; // extract
  /*# t80_alu.vhd:194:42 */
  assign n7234 = busb[5]; // extract
  /*# t80_alu.vhd:196:37 */
  assign n7235 = n7229[3]; // extract
  /*# t80_alu.vhd:197:37 */
  assign n7236 = n7229[5]; // extract
  /*# t80_alu.vhd:192:13 */
  assign n7237 = n7232 ? n7233 : n7235;
  /*# t80_alu.vhd:192:13 */
  assign n7238 = n7232 ? n7234 : n7236;
  /*# t80_alu.vhd:199:32 */
  assign n7240 = n7229 == 8'b00000000;
  /*# t80_alu.vhd:202:42 */
  assign n7242 = f_in[6]; // extract
  /*# t80_alu.vhd:201:17 */
  assign n7243 = z16 ? n7242 : 1'b1;
  /*# t80_alu.vhd:199:13 */
  assign n7245 = n7240 ? n7243 : 1'b0;
  /*# t80_alu.vhd:207:33 */
  assign n7246 = n7229[7]; // extract
  /*# t80_alu.vhd:208:24 */
  assign n7247 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:209:13 */
  assign n7249 = n7247 == 3'b000;
  /*# t80_alu.vhd:209:24 */
  assign n7251 = n7247 == 3'b001;
  /*# t80_alu.vhd:209:24 */
  assign n7252 = n7249 | n7251;
  /*# t80_alu.vhd:209:32 */
  assign n7254 = n7247 == 3'b010;
  /*# t80_alu.vhd:209:32 */
  assign n7255 = n7252 | n7254;
  /*# t80_alu.vhd:209:40 */
  assign n7257 = n7247 == 3'b011;
  /*# t80_alu.vhd:209:40 */
  assign n7258 = n7255 | n7257;
  /*# t80_alu.vhd:209:48 */
  assign n7260 = n7247 == 3'b111;
  /*# t80_alu.vhd:209:48 */
  assign n7261 = n7258 | n7260;
  /*# t80_alu.vhd:211:42 */
  assign n7262 = n7229[0]; // extract
  /*# t80_alu.vhd:211:53 */
  assign n7263 = n7229[1]; // extract
  /*# t80_alu.vhd:211:46 */
  assign n7264 = n7262 ^ n7263;
  /*# t80_alu.vhd:211:64 */
  assign n7265 = n7229[2]; // extract
  /*# t80_alu.vhd:211:57 */
  assign n7266 = n7264 ^ n7265;
  /*# t80_alu.vhd:211:75 */
  assign n7267 = n7229[3]; // extract
  /*# t80_alu.vhd:211:68 */
  assign n7268 = n7266 ^ n7267;
  /*# t80_alu.vhd:212:24 */
  assign n7269 = n7229[4]; // extract
  /*# t80_alu.vhd:211:79 */
  assign n7270 = n7268 ^ n7269;
  /*# t80_alu.vhd:212:35 */
  assign n7271 = n7229[5]; // extract
  /*# t80_alu.vhd:212:28 */
  assign n7272 = n7270 ^ n7271;
  /*# t80_alu.vhd:212:46 */
  assign n7273 = n7229[6]; // extract
  /*# t80_alu.vhd:212:39 */
  assign n7274 = n7272 ^ n7273;
  /*# t80_alu.vhd:212:57 */
  assign n7275 = n7229[7]; // extract
  /*# t80_alu.vhd:212:50 */
  assign n7276 = n7274 ^ n7275;
  /*# t80_alu.vhd:211:34 */
  assign n7277 = ~n7276;
  /*# t80_alu.vhd:208:13 */
  always @*
    case (n7261)
      1'b1: n7278 = n7227;
      default: n7278 = n7277;
    endcase
  /*# t80_alu.vhd:215:38 */
  assign n7279 = f_in[7]; // extract
  /*# t80_alu.vhd:216:38 */
  assign n7280 = f_in[6]; // extract
  /*# t80_alu.vhd:217:38 */
  assign n7281 = f_in[2]; // extract
  /*# t80_alu.vhd:214:13 */
  assign n7282 = {n7279, n7280};
  /*# t80_alu.vhd:214:13 */
  assign n7283 = arith16 ? n7281 : n7278;
  /*# t80_alu.vhd:98:9 */
  assign n7284 = {n7246, n7245};
  /*# t80_alu.vhd:214:13 */
  assign n7285 = arith16 ? n7282 : n7284;
  /*# t80_alu.vhd:167:9 */
  assign n7287 = alu_op == 4'b0000;
  /*# t80_alu.vhd:167:21 */
  assign n7289 = alu_op == 4'b0001;
  /*# t80_alu.vhd:167:21 */
  assign n7290 = n7287 | n7289;
  /*# t80_alu.vhd:167:30 */
  assign n7292 = alu_op == 4'b0010;
  /*# t80_alu.vhd:167:30 */
  assign n7293 = n7290 | n7292;
  /*# t80_alu.vhd:167:40 */
  assign n7295 = alu_op == 4'b0011;
  /*# t80_alu.vhd:167:40 */
  assign n7296 = n7293 | n7295;
  /*# t80_alu.vhd:167:49 */
  assign n7298 = alu_op == 4'b0100;
  /*# t80_alu.vhd:167:49 */
  assign n7299 = n7296 | n7298;
  /*# t80_alu.vhd:167:58 */
  assign n7301 = alu_op == 4'b0101;
  /*# t80_alu.vhd:167:58 */
  assign n7302 = n7299 | n7301;
  /*# t80_alu.vhd:167:67 */
  assign n7304 = alu_op == 4'b0110;
  /*# t80_alu.vhd:167:67 */
  assign n7305 = n7302 | n7304;
  /*# t80_alu.vhd:167:76 */
  assign n7307 = alu_op == 4'b0111;
  /*# t80_alu.vhd:167:76 */
  assign n7308 = n7305 | n7307;
  /*# t80_alu.vhd:221:34 */
  assign n7309 = f_in[4]; // extract
  /*# t80_alu.vhd:225:20 */
  assign n7312 = f_in[1]; // extract
  /*# t80_alu.vhd:225:29 */
  assign n7313 = ~n7312;
  /*# t80_alu.vhd:161:18 */
  assign n7314 = {1'b0, busa};
  /*# t80_alu.vhd:228:25 */
  assign n7315 = n7314[3:0]; // extract
  /*# t80_alu.vhd:228:38 */
  assign n7316 = {27'b0, n7315};  // uext
  /*# t80_alu.vhd:228:38 */
  assign n7318 = $unsigned(n7316) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:228:49 */
  assign n7319 = f_in[4]; // extract
  /*# t80_alu.vhd:228:42 */
  assign n7320 = n7318 | n7319;
  /*# t80_alu.vhd:161:18 */
  assign n7321 = {1'b0, busa};
  /*# t80_alu.vhd:229:30 */
  assign n7322 = n7321[3:0]; // extract
  /*# t80_alu.vhd:229:43 */
  assign n7323 = {27'b0, n7322};  // uext
  /*# t80_alu.vhd:229:43 */
  assign n7325 = $unsigned(n7323) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:229:21 */
  assign n7328 = n7325 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:161:18 */
  assign n7329 = {1'b0, busa};
  /*# t80_alu.vhd:234:36 */
  assign n7331 = n7329 + 9'b000000110;
  /*# t80_alu.vhd:228:17 */
  assign n7332 = n7320 ? n7328 : n7309;
  /*# t80_alu.vhd:161:18 */
  assign n7333 = {1'b0, busa};
  /*# t80_alu.vhd:228:17 */
  assign n7334 = n7320 ? n7331 : n7333;
  /*# t80_alu.vhd:237:25 */
  assign n7335 = n7334[8:4]; // extract
  /*# t80_alu.vhd:237:38 */
  assign n7336 = {26'b0, n7335};  // uext
  /*# t80_alu.vhd:237:38 */
  assign n7338 = $unsigned(n7336) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:237:49 */
  assign n7339 = f_in[0]; // extract
  /*# t80_alu.vhd:237:42 */
  assign n7340 = n7338 | n7339;
  /*# t80_alu.vhd:238:36 */
  assign n7342 = n7334 + 9'b001100000;
  /*# t80_alu.vhd:237:17 */
  assign n7343 = n7340 ? n7342 : n7334;
  /*# t80_alu.vhd:161:18 */
  assign n7344 = {1'b0, busa};
  /*# t80_alu.vhd:242:25 */
  assign n7345 = n7344[3:0]; // extract
  /*# t80_alu.vhd:242:38 */
  assign n7346 = {27'b0, n7345};  // uext
  /*# t80_alu.vhd:242:38 */
  assign n7348 = $unsigned(n7346) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:242:49 */
  assign n7349 = f_in[4]; // extract
  /*# t80_alu.vhd:242:42 */
  assign n7350 = n7348 | n7349;
  /*# t80_alu.vhd:161:18 */
  assign n7351 = {1'b0, busa};
  /*# t80_alu.vhd:243:29 */
  assign n7352 = n7351[3:0]; // extract
  /*# t80_alu.vhd:243:42 */
  assign n7353 = {27'b0, n7352};  // uext
  /*# t80_alu.vhd:243:42 */
  assign n7355 = $unsigned(n7353) > $unsigned(31'b0000000000000000000000000000101);
  /*# t80_alu.vhd:242:17 */
  assign n7357 = n7362 ? 1'b0 : n7309;
  /*# t80_alu.vhd:161:18 */
  assign n7358 = {1'b0, busa};
  /*# t80_alu.vhd:246:47 */
  assign n7359 = n7358[7:0]; // extract
  /*# t80_alu.vhd:246:60 */
  assign n7361 = n7359 - 8'b00000110;
  /*# t80_alu.vhd:242:17 */
  assign n7362 = n7355 & n7350;
  /*# t80_alu.vhd:242:17 */
  assign n7363 = n7350 ? n7361 : busa;
  /*# t80_alu.vhd:248:35 */
  assign n7364 = {23'b0, busa};  // uext
  /*# t80_alu.vhd:248:35 */
  assign n7366 = $unsigned(n7364) > $unsigned(31'b0000000000000000000000010011001);
  /*# t80_alu.vhd:248:48 */
  assign n7367 = f_in[0]; // extract
  /*# t80_alu.vhd:248:41 */
  assign n7368 = n7366 | n7367;
  /*# t80_alu.vhd:161:18 */
  assign n7369 = {1'b0, n7363};
  /*# t80_alu.vhd:249:36 */
  assign n7371 = n7369 - 9'b101100000;
  /*# t80_alu.vhd:161:18 */
  assign n7372 = {1'b0, n7363};
  /*# t80_alu.vhd:248:17 */
  assign n7373 = n7368 ? n7371 : n7372;
  /*# t80_alu.vhd:225:13 */
  assign n7374 = n7313 ? n7332 : n7357;
  /*# t80_alu.vhd:225:13 */
  assign n7375 = n7313 ? n7343 : n7373;
  /*# t80_alu.vhd:252:35 */
  assign n7376 = n7375[3]; // extract
  /*# t80_alu.vhd:253:35 */
  assign n7377 = n7375[5]; // extract
  /*# t80_alu.vhd:254:34 */
  assign n7378 = f_in[0]; // extract
  /*# t80_alu.vhd:254:51 */
  assign n7379 = n7375[8]; // extract
  /*# t80_alu.vhd:254:43 */
  assign n7380 = n7378 | n7379;
  /*# t80_alu.vhd:255:42 */
  assign n7381 = n7375[7:0]; // extract
  /*# t80_alu.vhd:256:21 */
  assign n7382 = n7375[7:0]; // extract
  /*# t80_alu.vhd:256:34 */
  assign n7384 = n7382 == 8'b00000000;
  /*# t80_alu.vhd:256:13 */
  assign n7387 = n7384 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:261:35 */
  assign n7388 = n7375[7]; // extract
  /*# t80_alu.vhd:262:40 */
  assign n7389 = n7375[0]; // extract
  /*# t80_alu.vhd:262:53 */
  assign n7390 = n7375[1]; // extract
  /*# t80_alu.vhd:262:44 */
  assign n7391 = n7389 ^ n7390;
  /*# t80_alu.vhd:262:66 */
  assign n7392 = n7375[2]; // extract
  /*# t80_alu.vhd:262:57 */
  assign n7393 = n7391 ^ n7392;
  /*# t80_alu.vhd:262:79 */
  assign n7394 = n7375[3]; // extract
  /*# t80_alu.vhd:262:70 */
  assign n7395 = n7393 ^ n7394;
  /*# t80_alu.vhd:263:22 */
  assign n7396 = n7375[4]; // extract
  /*# t80_alu.vhd:262:83 */
  assign n7397 = n7395 ^ n7396;
  /*# t80_alu.vhd:263:35 */
  assign n7398 = n7375[5]; // extract
  /*# t80_alu.vhd:263:26 */
  assign n7399 = n7397 ^ n7398;
  /*# t80_alu.vhd:263:48 */
  assign n7400 = n7375[6]; // extract
  /*# t80_alu.vhd:263:39 */
  assign n7401 = n7399 ^ n7400;
  /*# t80_alu.vhd:263:61 */
  assign n7402 = n7375[7]; // extract
  /*# t80_alu.vhd:263:52 */
  assign n7403 = n7401 ^ n7402;
  /*# t80_alu.vhd:262:30 */
  assign n7404 = ~n7403;
  /*# t80_alu.vhd:219:9 */
  assign n7406 = alu_op == 4'b1100;
  /*# t80_alu.vhd:266:36 */
  assign n7407 = busa[7:4]; // extract
  /*# t80_alu.vhd:267:22 */
  assign n7408 = alu_op[0]; // extract
  /*# t80_alu.vhd:268:40 */
  assign n7409 = busb[7:4]; // extract
  /*# t80_alu.vhd:270:40 */
  assign n7410 = busb[3:0]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7411 = n7408 ? n7409 : n7410;
  /*# t80_alu.vhd:160:18 */
  assign n7414 = {n7407, n7411};
  /*# t80_alu.vhd:274:33 */
  assign n7415 = n7414[3]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7416 = {n7407, n7411};
  /*# t80_alu.vhd:275:33 */
  assign n7417 = n7416[5]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7419 = {n7407, n7411};
  /*# t80_alu.vhd:276:32 */
  assign n7420 = n7419 == 8'b00000000;
  /*# t80_alu.vhd:276:13 */
  assign n7423 = n7420 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:160:18 */
  assign n7424 = {n7407, n7411};
  /*# t80_alu.vhd:281:33 */
  assign n7425 = n7424[7]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7426 = {n7407, n7411};
  /*# t80_alu.vhd:282:38 */
  assign n7427 = n7426[0]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7428 = {n7407, n7411};
  /*# t80_alu.vhd:282:49 */
  assign n7429 = n7428[1]; // extract
  /*# t80_alu.vhd:282:42 */
  assign n7430 = n7427 ^ n7429;
  /*# t80_alu.vhd:160:18 */
  assign n7431 = {n7407, n7411};
  /*# t80_alu.vhd:282:60 */
  assign n7432 = n7431[2]; // extract
  /*# t80_alu.vhd:282:53 */
  assign n7433 = n7430 ^ n7432;
  /*# t80_alu.vhd:160:18 */
  assign n7434 = {n7407, n7411};
  /*# t80_alu.vhd:282:71 */
  assign n7435 = n7434[3]; // extract
  /*# t80_alu.vhd:282:64 */
  assign n7436 = n7433 ^ n7435;
  /*# t80_alu.vhd:160:18 */
  assign n7437 = {n7407, n7411};
  /*# t80_alu.vhd:283:20 */
  assign n7438 = n7437[4]; // extract
  /*# t80_alu.vhd:282:75 */
  assign n7439 = n7436 ^ n7438;
  /*# t80_alu.vhd:160:18 */
  assign n7440 = {n7407, n7411};
  /*# t80_alu.vhd:283:31 */
  assign n7441 = n7440[5]; // extract
  /*# t80_alu.vhd:283:24 */
  assign n7442 = n7439 ^ n7441;
  /*# t80_alu.vhd:160:18 */
  assign n7443 = {n7407, n7411};
  /*# t80_alu.vhd:283:42 */
  assign n7444 = n7443[6]; // extract
  /*# t80_alu.vhd:283:35 */
  assign n7445 = n7442 ^ n7444;
  /*# t80_alu.vhd:160:18 */
  assign n7446 = {n7407, n7411};
  /*# t80_alu.vhd:283:53 */
  assign n7447 = n7446[7]; // extract
  /*# t80_alu.vhd:283:46 */
  assign n7448 = n7445 ^ n7447;
  /*# t80_alu.vhd:282:30 */
  assign n7449 = ~n7448;
  /*# t80_alu.vhd:264:9 */
  assign n7451 = alu_op == 4'b1101;
  /*# t80_alu.vhd:264:21 */
  assign n7453 = alu_op == 4'b1110;
  /*# t80_alu.vhd:264:21 */
  assign n7454 = n7451 | n7453;
  /*# t80_alu.vhd:286:37 */
  assign n7455 = busb & bitmask;
  /*# t80_alu.vhd:287:33 */
  assign n7456 = n7455[7]; // extract
  /*# t80_alu.vhd:288:32 */
  assign n7458 = n7455 == 8'b00000000;
  /*# t80_alu.vhd:288:13 */
  assign n7463 = n7458 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:288:13 */
  assign n7464 = n7458 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:297:30 */
  assign n7467 = ir[2:0]; // extract
  /*# t80_alu.vhd:297:43 */
  assign n7469 = n7467 == 3'b110;
  /*# t80_alu.vhd:297:63 */
  assign n7471 = xy_state != 2'b00;
  /*# t80_alu.vhd:297:51 */
  assign n7472 = n7469 | n7471;
  /*# t80_alu.vhd:298:52 */
  assign n7473 = wz[11]; // extract
  /*# t80_alu.vhd:299:52 */
  assign n7474 = wz[13]; // extract
  /*# t80_alu.vhd:301:38 */
  assign n7475 = busb[3]; // extract
  /*# t80_alu.vhd:302:38 */
  assign n7476 = busb[5]; // extract
  /*# t80_alu.vhd:297:25 */
  assign n7477 = n7472 ? n7473 : n7475;
  /*# t80_alu.vhd:297:25 */
  assign n7478 = n7472 ? n7474 : n7476;
  /*# t80_alu.vhd:284:9 */
  assign n7480 = alu_op == 4'b1001;
  /*# t80_alu.vhd:306:37 */
  assign n7481 = busb | bitmask;
  /*# t80_alu.vhd:304:9 */
  assign n7483 = alu_op == 4'b1010;
  /*# t80_alu.vhd:309:41 */
  assign n7484 = ~bitmask;
  /*# t80_alu.vhd:309:37 */
  assign n7485 = busb & n7484;
  /*# t80_alu.vhd:307:9 */
  assign n7487 = alu_op == 4'b1011;
  /*# t80_alu.vhd:312:20 */
  assign n7488 = ir[5:3]; // extract
  /*# t80_alu.vhd:314:40 */
  assign n7489 = busa[6:0]; // extract
  /*# t80_alu.vhd:315:31 */
  assign n7490 = busa[7]; // extract
  /*# t80_alu.vhd:316:38 */
  assign n7491 = busa[7]; // extract
  /*# t80_alu.vhd:313:13 */
  assign n7493 = n7488 == 3'b000;
  /*# t80_alu.vhd:318:40 */
  assign n7494 = busa[6:0]; // extract
  /*# t80_alu.vhd:319:31 */
  assign n7495 = f_in[0]; // extract
  /*# t80_alu.vhd:320:38 */
  assign n7496 = busa[7]; // extract
  /*# t80_alu.vhd:317:13 */
  assign n7498 = n7488 == 3'b010;
  /*# t80_alu.vhd:322:40 */
  assign n7499 = busa[7:1]; // extract
  /*# t80_alu.vhd:323:31 */
  assign n7500 = busa[0]; // extract
  /*# t80_alu.vhd:324:38 */
  assign n7501 = busa[0]; // extract
  /*# t80_alu.vhd:321:13 */
  assign n7503 = n7488 == 3'b001;
  /*# t80_alu.vhd:326:40 */
  assign n7504 = busa[7:1]; // extract
  /*# t80_alu.vhd:327:31 */
  assign n7505 = f_in[0]; // extract
  /*# t80_alu.vhd:328:38 */
  assign n7506 = busa[0]; // extract
  /*# t80_alu.vhd:325:13 */
  assign n7508 = n7488 == 3'b011;
  /*# t80_alu.vhd:330:40 */
  assign n7509 = busa[6:0]; // extract
  /*# t80_alu.vhd:332:38 */
  assign n7511 = busa[7]; // extract
  /*# t80_alu.vhd:329:13 */
  assign n7513 = n7488 == 3'b100;
  /*# t80_alu.vhd:339:44 */
  assign n7514 = busa[6:0]; // extract
  /*# t80_alu.vhd:341:42 */
  assign n7516 = busa[7]; // extract
  /*# t80_alu.vhd:333:13 */
  assign n7518 = n7488 == 3'b110;
  /*# t80_alu.vhd:344:40 */
  assign n7519 = busa[7:1]; // extract
  /*# t80_alu.vhd:345:31 */
  assign n7520 = busa[7]; // extract
  /*# t80_alu.vhd:346:38 */
  assign n7521 = busa[0]; // extract
  /*# t80_alu.vhd:343:13 */
  assign n7523 = n7488 == 3'b101;
  /*# t80_alu.vhd:348:40 */
  assign n7524 = busa[7:1]; // extract
  /*# t80_alu.vhd:350:38 */
  assign n7526 = busa[0]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7527 = {n7523, n7518, n7513, n7508, n7503, n7498, n7493};
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7527)
      7'b1000000: n7528 = n7521;
      7'b0100000: n7528 = n7516;
      7'b0010000: n7528 = n7511;
      7'b0001000: n7528 = n7506;
      7'b0000100: n7528 = n7501;
      7'b0000010: n7528 = n7496;
      7'b0000001: n7528 = n7491;
      default: n7528 = n7526;
    endcase
  /*# t80_alu.vhd:322:40 */
  assign n7529 = n7499[0]; // extract
  /*# t80_alu.vhd:326:40 */
  assign n7530 = n7504[0]; // extract
  /*# t80_alu.vhd:344:40 */
  assign n7531 = n7519[0]; // extract
  /*# t80_alu.vhd:348:40 */
  assign n7532 = n7524[0]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7527)
      7'b1000000: n7533 = n7531;
      7'b0100000: n7533 = 1'b1;
      7'b0010000: n7533 = 1'b0;
      7'b0001000: n7533 = n7530;
      7'b0000100: n7533 = n7529;
      7'b0000010: n7533 = n7495;
      7'b0000001: n7533 = n7490;
      default: n7533 = n7532;
    endcase
  /*# t80_alu.vhd:314:40 */
  assign n7534 = n7489[5:0]; // extract
  /*# t80_alu.vhd:318:40 */
  assign n7535 = n7494[5:0]; // extract
  /*# t80_alu.vhd:322:40 */
  assign n7536 = n7499[6:1]; // extract
  /*# t80_alu.vhd:326:40 */
  assign n7537 = n7504[6:1]; // extract
  /*# t80_alu.vhd:330:40 */
  assign n7538 = n7509[5:0]; // extract
  /*# t80_alu.vhd:339:44 */
  assign n7539 = n7514[5:0]; // extract
  /*# t80_alu.vhd:344:40 */
  assign n7540 = n7519[6:1]; // extract
  /*# t80_alu.vhd:348:40 */
  assign n7541 = n7524[6:1]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7527)
      7'b1000000: n7542 = n7540;
      7'b0100000: n7542 = n7539;
      7'b0010000: n7542 = n7538;
      7'b0001000: n7542 = n7537;
      7'b0000100: n7542 = n7536;
      7'b0000010: n7542 = n7535;
      7'b0000001: n7542 = n7534;
      default: n7542 = n7541;
    endcase
  /*# t80_alu.vhd:314:40 */
  assign n7543 = n7489[6]; // extract
  /*# t80_alu.vhd:318:40 */
  assign n7544 = n7494[6]; // extract
  /*# t80_alu.vhd:330:40 */
  assign n7545 = n7509[6]; // extract
  /*# t80_alu.vhd:339:44 */
  assign n7546 = n7514[6]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7527)
      7'b1000000: n7547 = n7520;
      7'b0100000: n7547 = n7546;
      7'b0010000: n7547 = n7545;
      7'b0001000: n7547 = n7505;
      7'b0000100: n7547 = n7500;
      7'b0000010: n7547 = n7544;
      7'b0000001: n7547 = n7543;
      default: n7547 = 1'b0;
    endcase
  /*# t80_alu.vhd:160:18 */
  assign n7550 = {n7547, n7542, n7533};
  /*# t80_alu.vhd:354:33 */
  assign n7551 = n7550[3]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7552 = {n7547, n7542, n7533};
  /*# t80_alu.vhd:355:33 */
  assign n7553 = n7552[5]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7554 = {n7547, n7542, n7533};
  /*# t80_alu.vhd:356:33 */
  assign n7555 = n7554[7]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7557 = {n7547, n7542, n7533};
  /*# t80_alu.vhd:357:32 */
  assign n7558 = n7557 == 8'b00000000;
  /*# t80_alu.vhd:357:13 */
  assign n7561 = n7558 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:160:18 */
  assign n7562 = {n7547, n7542, n7533};
  /*# t80_alu.vhd:362:38 */
  assign n7563 = n7562[0]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7564 = {n7547, n7542, n7533};
  /*# t80_alu.vhd:362:49 */
  assign n7565 = n7564[1]; // extract
  /*# t80_alu.vhd:362:42 */
  assign n7566 = n7563 ^ n7565;
  /*# t80_alu.vhd:160:18 */
  assign n7567 = {n7547, n7542, n7533};
  /*# t80_alu.vhd:362:60 */
  assign n7568 = n7567[2]; // extract
  /*# t80_alu.vhd:362:53 */
  assign n7569 = n7566 ^ n7568;
  /*# t80_alu.vhd:160:18 */
  assign n7570 = {n7547, n7542, n7533};
  /*# t80_alu.vhd:362:71 */
  assign n7571 = n7570[3]; // extract
  /*# t80_alu.vhd:362:64 */
  assign n7572 = n7569 ^ n7571;
  /*# t80_alu.vhd:160:18 */
  assign n7573 = {n7547, n7542, n7533};
  /*# t80_alu.vhd:363:20 */
  assign n7574 = n7573[4]; // extract
  /*# t80_alu.vhd:362:75 */
  assign n7575 = n7572 ^ n7574;
  /*# t80_alu.vhd:160:18 */
  assign n7576 = {n7547, n7542, n7533};
  /*# t80_alu.vhd:363:31 */
  assign n7577 = n7576[5]; // extract
  /*# t80_alu.vhd:363:24 */
  assign n7578 = n7575 ^ n7577;
  /*# t80_alu.vhd:160:18 */
  assign n7579 = {n7547, n7542, n7533};
  /*# t80_alu.vhd:363:42 */
  assign n7580 = n7579[6]; // extract
  /*# t80_alu.vhd:363:35 */
  assign n7581 = n7578 ^ n7580;
  /*# t80_alu.vhd:160:18 */
  assign n7582 = {n7547, n7542, n7533};
  /*# t80_alu.vhd:363:53 */
  assign n7583 = n7582[7]; // extract
  /*# t80_alu.vhd:363:46 */
  assign n7584 = n7581 ^ n7583;
  /*# t80_alu.vhd:362:30 */
  assign n7585 = ~n7584;
  /*# t80_alu.vhd:364:21 */
  assign n7587 = iset == 2'b00;
  /*# t80_alu.vhd:365:38 */
  assign n7588 = f_in[2]; // extract
  /*# t80_alu.vhd:366:38 */
  assign n7589 = f_in[7]; // extract
  /*# t80_alu.vhd:367:38 */
  assign n7590 = f_in[6]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7591 = {n7589, n7590};
  /*# t80_alu.vhd:364:13 */
  assign n7592 = n7587 ? n7588 : n7585;
  /*# t80_alu.vhd:98:9 */
  assign n7593 = {n7555, n7561};
  /*# t80_alu.vhd:364:13 */
  assign n7594 = n7587 ? n7591 : n7593;
  /*# t80_alu.vhd:310:9 */
  assign n7596 = alu_op == 4'b1000;
  /*# t80_alu.vhd:166:9 */
  assign n7597 = {n7596, n7487, n7483, n7480, n7454, n7406, n7308};
  /*# t80_alu.vhd:98:9 */
  assign n7598 = f_in[0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7597)
      7'b1000000: n7599 = n7528;
      7'b0100000: n7599 = n7598;
      7'b0010000: n7599 = n7598;
      7'b0001000: n7599 = n7598;
      7'b0000100: n7599 = n7598;
      7'b0000010: n7599 = n7380;
      7'b0000001: n7599 = n7224;
      default: n7599 = n7598;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7600 = f_in[1]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7597)
      7'b1000000: n7601 = 1'b0;
      7'b0100000: n7601 = n7600;
      7'b0010000: n7601 = n7600;
      7'b0001000: n7601 = 1'b0;
      7'b0000100: n7601 = 1'b0;
      7'b0000010: n7601 = n7600;
      7'b0000001: n7601 = n7225;
      default: n7601 = n7600;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7602 = f_in[2]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7597)
      7'b1000000: n7603 = n7592;
      7'b0100000: n7603 = n7602;
      7'b0010000: n7603 = n7602;
      7'b0001000: n7603 = n7463;
      7'b0000100: n7603 = n7449;
      7'b0000010: n7603 = n7404;
      7'b0000001: n7603 = n7283;
      default: n7603 = n7602;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7604 = f_in[3]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7597)
      7'b1000000: n7605 = n7551;
      7'b0100000: n7605 = n7604;
      7'b0010000: n7605 = n7604;
      7'b0001000: n7605 = n7477;
      7'b0000100: n7605 = n7415;
      7'b0000010: n7605 = n7376;
      7'b0000001: n7605 = n7237;
      default: n7605 = n7604;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7606 = f_in[4]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7597)
      7'b1000000: n7607 = 1'b0;
      7'b0100000: n7607 = n7606;
      7'b0010000: n7607 = n7606;
      7'b0001000: n7607 = 1'b1;
      7'b0000100: n7607 = 1'b0;
      7'b0000010: n7607 = n7374;
      7'b0000001: n7607 = n7228;
      default: n7607 = n7606;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7608 = f_in[5]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7597)
      7'b1000000: n7609 = n7553;
      7'b0100000: n7609 = n7608;
      7'b0010000: n7609 = n7608;
      7'b0001000: n7609 = n7478;
      7'b0000100: n7609 = n7417;
      7'b0000010: n7609 = n7377;
      7'b0000001: n7609 = n7238;
      default: n7609 = n7608;
    endcase
  /*# t80_alu.vhd:214:13 */
  assign n7610 = n7285[0]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7611 = n7594[0]; // extract
  /*# t80_alu.vhd:98:9 */
  assign n7612 = f_in[6]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7597)
      7'b1000000: n7613 = n7611;
      7'b0100000: n7613 = n7612;
      7'b0010000: n7613 = n7612;
      7'b0001000: n7613 = n7464;
      7'b0000100: n7613 = n7423;
      7'b0000010: n7613 = n7387;
      7'b0000001: n7613 = n7610;
      default: n7613 = n7612;
    endcase
  /*# t80_alu.vhd:214:13 */
  assign n7614 = n7285[1]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7615 = n7594[1]; // extract
  /*# t80_alu.vhd:98:9 */
  assign n7616 = f_in[7]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7597)
      7'b1000000: n7617 = n7615;
      7'b0100000: n7617 = n7616;
      7'b0010000: n7617 = n7616;
      7'b0001000: n7617 = n7456;
      7'b0000100: n7617 = n7425;
      7'b0000010: n7617 = n7388;
      7'b0000001: n7617 = n7614;
      default: n7617 = n7616;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7625 = n7229[0]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7626 = n7381[0]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7627 = n7411[0]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7628 = n7455[0]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7629 = n7481[0]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7630 = n7485[0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7597)
      7'b1000000: n7632 = n7533;
      7'b0100000: n7632 = n7630;
      7'b0010000: n7632 = n7629;
      7'b0001000: n7632 = n7628;
      7'b0000100: n7632 = n7627;
      7'b0000010: n7632 = n7626;
      7'b0000001: n7632 = n7625;
      default: n7632 = 1'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7633 = n7229[3:1]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7634 = n7381[3:1]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7635 = n7411[3:1]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7636 = n7455[3:1]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7637 = n7481[3:1]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7638 = n7485[3:1]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7639 = n7542[2:0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7597)
      7'b1000000: n7641 = n7639;
      7'b0100000: n7641 = n7638;
      7'b0010000: n7641 = n7637;
      7'b0001000: n7641 = n7636;
      7'b0000100: n7641 = n7635;
      7'b0000010: n7641 = n7634;
      7'b0000001: n7641 = n7633;
      default: n7641 = 3'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7642 = n7229[6:4]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7643 = n7381[6:4]; // extract
  /*# t80_alu.vhd:266:36 */
  assign n7644 = n7407[2:0]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7645 = n7455[6:4]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7646 = n7481[6:4]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7647 = n7485[6:4]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7648 = n7542[5:3]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7597)
      7'b1000000: n7650 = n7648;
      7'b0100000: n7650 = n7647;
      7'b0010000: n7650 = n7646;
      7'b0001000: n7650 = n7645;
      7'b0000100: n7650 = n7644;
      7'b0000010: n7650 = n7643;
      7'b0000001: n7650 = n7642;
      default: n7650 = 3'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7651 = n7229[7]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7652 = n7381[7]; // extract
  /*# t80_alu.vhd:266:36 */
  assign n7653 = n7407[3]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7654 = n7455[7]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7655 = n7481[7]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7656 = n7485[7]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7597)
      7'b1000000: n7658 = n7547;
      7'b0100000: n7658 = n7656;
      7'b0010000: n7658 = n7655;
      7'b0001000: n7658 = n7654;
      7'b0000100: n7658 = n7653;
      7'b0000010: n7658 = n7652;
      7'b0000001: n7658 = n7651;
      default: n7658 = 1'bX;
    endcase
  /*# t80_alu.vhd:160:18 */
  assign n7666 = {n7658, n7650, n7641, n7632};
  /*# t80_alu.vhd:129:13 */
  assign n7669 = {n7185, n7163, n7141};
  /*# t80_alu.vhd:98:9 */
  assign n7670 = {n7617, n7613, n7609, n7607, n7605, n7603, n7601, n7599};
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
  wire [2:0] n2049;
  wire [2:0] n2050;
  wire [1:0] n2051;
  wire n2053;
  wire [2:0] n2056;
  wire [2:0] n2057;
  wire [3:0] n2059;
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
  wire n2138;
  wire n2139;
  wire n2141;
  wire n2142;
  wire n2144;
  wire n2145;
  wire n2147;
  wire n2148;
  wire n2150;
  wire n2151;
  wire n2153;
  wire n2154;
  wire n2156;
  wire n2157;
  wire n2159;
  wire n2160;
  wire n2162;
  wire n2163;
  wire n2165;
  wire n2166;
  wire n2168;
  wire n2169;
  wire n2171;
  wire n2172;
  wire n2174;
  wire n2175;
  wire n2177;
  wire n2178;
  wire n2180;
  wire n2181;
  wire n2183;
  wire n2184;
  wire n2186;
  wire n2187;
  wire n2189;
  wire n2190;
  wire n2192;
  wire n2193;
  wire n2195;
  wire n2196;
  wire n2198;
  wire n2199;
  wire n2201;
  wire n2202;
  wire n2204;
  wire n2205;
  wire [30:0] n2206;
  wire n2208;
  reg n2211;
  reg n2214;
  reg [2:0] n2216;
  wire n2218;
  wire n2220;
  wire n2221;
  wire n2223;
  wire n2224;
  wire n2226;
  wire n2227;
  wire n2229;
  wire n2230;
  wire n2232;
  wire n2233;
  wire n2235;
  wire n2236;
  wire [30:0] n2237;
  wire n2239;
  wire n2241;
  wire [1:0] n2242;
  reg n2245;
  reg [2:0] n2247;
  reg [2:0] n2250;
  wire n2252;
  wire n2254;
  wire n2255;
  wire n2257;
  wire n2258;
  wire n2260;
  wire n2261;
  wire n2263;
  wire n2264;
  wire n2266;
  wire n2267;
  wire n2269;
  wire n2270;
  wire [30:0] n2271;
  wire n2274;
  wire n2276;
  wire [1:0] n2277;
  reg [2:0] n2279;
  reg n2281;
  reg [2:0] n2284;
  reg n2287;
  wire n2289;
  wire n2291;
  wire n2292;
  wire n2294;
  wire n2295;
  wire n2297;
  wire n2298;
  wire n2300;
  wire n2301;
  wire n2303;
  wire n2304;
  wire n2306;
  wire n2307;
  wire [30:0] n2308;
  wire n2311;
  wire n2313;
  wire [1:0] n2314;
  reg n2317;
  reg [2:0] n2319;
  reg n2321;
  reg [2:0] n2324;
  reg n2327;
  wire n2329;
  wire [30:0] n2330;
  wire n2332;
  wire n2334;
  wire [1:0] n2335;
  reg n2338;
  reg [2:0] n2341;
  reg [1:0] n2344;
  wire n2346;
  wire [30:0] n2347;
  wire n2349;
  wire n2351;
  wire [1:0] n2352;
  reg n2355;
  reg [2:0] n2358;
  reg [1:0] n2361;
  wire n2363;
  wire [30:0] n2364;
  wire n2366;
  wire n2368;
  wire n2370;
  wire [2:0] n2371;
  reg n2375;
  reg n2378;
  reg [2:0] n2381;
  reg n2384;
  reg [1:0] n2387;
  wire n2389;
  wire [30:0] n2390;
  wire n2392;
  wire n2394;
  wire [1:0] n2395;
  reg [3:0] n2398;
  reg [2:0] n2401;
  reg [1:0] n2404;
  reg n2407;
  wire n2409;
  wire [30:0] n2410;
  wire n2412;
  wire n2414;
  wire [1:0] n2415;
  reg [3:0] n2418;
  reg [2:0] n2421;
  reg [1:0] n2424;
  reg n2427;
  wire n2429;
  wire [30:0] n2430;
  wire n2432;
  wire n2434;
  wire n2436;
  wire [2:0] n2437;
  reg n2441;
  reg [3:0] n2444;
  reg [2:0] n2447;
  reg n2450;
  reg [1:0] n2453;
  reg n2456;
  wire n2458;
  wire [30:0] n2459;
  wire n2461;
  wire [2:0] n2463;
  wire [2:0] n2465;
  wire n2468;
  wire n2470;
  wire n2472;
  wire [2:0] n2474;
  wire [2:0] n2476;
  wire n2479;
  wire n2481;
  wire [1:0] n2482;
  reg n2486;
  reg n2490;
  reg [2:0] n2492;
  reg n2494;
  wire n2496;
  wire n2498;
  wire n2499;
  wire n2501;
  wire n2502;
  wire n2504;
  wire n2505;
  wire [30:0] n2506;
  wire n2508;
  wire n2510;
  wire n2513;
  wire n2516;
  wire [3:0] n2517;
  reg n2521;
  reg n2524;
  reg n2528;
  reg [2:0] n2530;
  reg [2:0] n2534;
  reg n2537;
  reg n2540;
  wire n2542;
  wire [30:0] n2543;
  wire n2545;
  wire n2547;
  wire n2549;
  wire n2551;
  wire [3:0] n2552;
  reg n2556;
  reg n2559;
  reg [3:0] n2563;
  reg [2:0] n2567;
  reg n2570;
  reg n2573;
  reg n2577;
  wire n2579;
  wire n2581;
  wire [30:0] n2582;
  wire n2584;
  wire [3:0] n2587;
  wire [3:0] n2589;
  wire n2591;
  wire n2593;
  wire [3:0] n2596;
  wire [3:0] n2598;
  wire n2600;
  wire n2602;
  wire [2:0] n2603;
  reg [2:0] n2605;
  reg [3:0] n2609;
  reg [3:0] n2611;
  reg [2:0] n2615;
  reg n2619;
  wire n2621;
  wire n2623;
  wire n2624;
  wire n2626;
  wire n2627;
  wire n2629;
  wire n2630;
  wire [30:0] n2631;
  wire n2633;
  wire n2635;
  wire [2:0] n2637;
  wire [2:0] n2639;
  wire n2642;
  wire n2644;
  wire n2646;
  wire [2:0] n2648;
  wire [2:0] n2650;
  wire n2653;
  wire n2655;
  wire [2:0] n2656;
  reg [3:0] n2660;
  reg n2664;
  reg [2:0] n2666;
  reg n2668;
  reg [2:0] n2672;
  wire n2674;
  wire n2676;
  wire n2677;
  wire n2679;
  wire n2680;
  wire n2682;
  wire n2683;
  wire n2685;
  wire n2687;
  wire n2689;
  wire [30:0] n2690;
  wire n2692;
  wire n2694;
  wire n2696;
  wire n2698;
  wire n2700;
  wire [4:0] n2701;
  reg [2:0] n2704;
  reg [3:0] n2708;
  reg n2712;
  reg [3:0] n2716;
  reg [3:0] n2720;
  reg [2:0] n2726;
  reg n2729;
  reg n2732;
  reg n2736;
  wire n2738;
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
  wire n2830;
  wire n2831;
  wire n2833;
  wire n2834;
  wire n2836;
  wire n2837;
  wire n2839;
  wire n2840;
  wire n2842;
  wire n2843;
  wire n2845;
  wire n2846;
  wire n2848;
  wire n2849;
  wire n2851;
  wire n2852;
  wire n2854;
  wire n2855;
  wire n2857;
  wire n2858;
  wire n2860;
  wire n2861;
  wire n2863;
  wire n2864;
  wire n2866;
  wire n2867;
  wire n2869;
  wire n2870;
  wire n2872;
  wire n2873;
  wire n2875;
  wire n2876;
  wire n2878;
  wire n2879;
  wire n2881;
  wire n2882;
  wire n2884;
  wire n2885;
  wire n2887;
  wire n2888;
  wire n2890;
  wire n2891;
  wire n2893;
  wire n2894;
  wire n2896;
  wire n2897;
  wire n2899;
  wire n2900;
  wire n2902;
  wire n2903;
  wire n2905;
  wire n2906;
  wire [30:0] n2907;
  wire n2909;
  wire n2912;
  wire [1:0] n2913;
  reg n2916;
  reg [2:0] n2918;
  reg [2:0] n2920;
  reg n2923;
  reg [2:0] n2926;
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
  wire n2945;
  wire n2946;
  wire n2948;
  wire n2949;
  wire n2951;
  wire n2955;
  wire n2958;
  wire [2:0] n2960;
  wire [2:0] n2962;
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
  wire n2987;
  wire n2988;
  wire n2990;
  wire n2992;
  wire n2993;
  wire n2995;
  wire n2996;
  wire n2998;
  wire n2999;
  wire n3001;
  wire n3002;
  wire n3004;
  wire n3005;
  wire n3007;
  wire n3008;
  wire [30:0] n3009;
  wire n3011;
  wire n3013;
  wire n3015;
  wire [2:0] n3016;
  reg [2:0] n3018;
  reg n3021;
  reg [2:0] n3023;
  reg [3:0] n3026;
  reg [3:0] n3028;
  reg n3031;
  reg n3034;
  reg [2:0] n3038;
  reg n3041;
  wire n3043;
  wire n3045;
  wire n3047;
  wire n3048;
  wire n3050;
  wire n3051;
  wire n3053;
  wire n3054;
  wire n3056;
  wire n3057;
  wire n3059;
  wire n3060;
  wire n3062;
  wire n3063;
  wire [30:0] n3064;
  wire n3066;
  wire n3068;
  wire n3070;
  wire [2:0] n3071;
  reg [2:0] n3073;
  reg n3076;
  reg [2:0] n3078;
  reg [3:0] n3081;
  reg [3:0] n3083;
  reg n3086;
  reg n3089;
  reg [2:0] n3093;
  reg n3096;
  wire n3098;
  wire n3101;
  wire n3103;
  wire n3105;
  wire n3107;
  wire [30:0] n3108;
  wire n3110;
  wire n3112;
  wire n3114;
  wire [2:0] n3115;
  reg [2:0] n3117;
  reg [3:0] n3121;
  reg [3:0] n3125;
  reg [2:0] n3129;
  reg n3133;
  wire [30:0] n3134;
  wire n3136;
  wire n3138;
  wire n3140;
  wire n3142;
  wire n3144;
  wire [4:0] n3145;
  reg [2:0] n3147;
  reg n3150;
  reg [3:0] n3154;
  reg [3:0] n3158;
  reg [2:0] n3162;
  reg n3165;
  reg n3169;
  reg n3173;
  wire [2:0] n3176;
  wire [2:0] n3177;
  wire n3179;
  wire [3:0] n3181;
  wire [3:0] n3183;
  wire [2:0] n3185;
  wire n3187;
  wire n3189;
  wire n3191;
  wire [2:0] n3193;
  wire [2:0] n3194;
  wire n3196;
  wire [3:0] n3197;
  wire [3:0] n3198;
  wire [2:0] n3199;
  wire n3201;
  wire n3203;
  wire n3204;
  wire n3206;
  wire n3208;
  wire n3210;
  wire n3212;
  wire [30:0] n3213;
  wire [1:0] n3215;
  wire [30:0] n3216;
  wire [1:0] n3217;
  wire n3220;
  wire n3222;
  wire n3223;
  wire n3225;
  wire n3226;
  reg n3228;
  reg [1:0] n3230;
  reg n3233;
  wire n3235;
  wire [1:0] n3237;
  wire [30:0] n3238;
  wire [1:0] n3239;
  wire n3241;
  wire n3243;
  wire n3244;
  wire n3246;
  wire n3247;
  reg n3250;
  reg [1:0] n3252;
  reg n3255;
  wire n3257;
  wire [1:0] n3258;
  reg [2:0] n3260;
  reg n3264;
  reg [2:0] n3266;
  reg n3268;
  reg [1:0] n3270;
  reg n3272;
  reg [3:0] n3275;
  reg n3279;
  reg n3283;
  reg [1:0] n3286;
  reg n3290;
  wire n3292;
  wire n3294;
  wire n3295;
  wire n3297;
  wire n3298;
  wire n3300;
  wire n3301;
  wire n3304;
  wire n3306;
  wire n3307;
  wire n3309;
  wire n3310;
  wire n3312;
  wire n3313;
  wire n3316;
  wire n3318;
  wire n3319;
  wire n3321;
  wire n3322;
  wire n3324;
  wire n3325;
  wire n3328;
  wire n3330;
  wire n3331;
  wire n3333;
  wire n3334;
  wire n3336;
  wire n3337;
  wire [30:0] n3338;
  wire n3340;
  wire n3342;
  wire [1:0] n3343;
  reg n3347;
  reg n3350;
  reg n3353;
  reg n3356;
  wire n3358;
  wire [30:0] n3360;
  wire n3362;
  wire [2:0] n3364;
  wire n3369;
  wire n3370;
  wire n3372;
  wire n3373;
  wire n3375;
  wire n3376;
  wire n3377;
  wire n3379;
  wire n3380;
  wire n3382;
  wire n3383;
  wire n3384;
  wire n3386;
  wire n3387;
  wire n3389;
  wire n3390;
  wire n3391;
  wire n3393;
  wire n3394;
  wire n3396;
  wire [7:0] n3397;
  reg n3399;
  wire n3402;
  wire n3404;
  wire [1:0] n3405;
  reg n3409;
  reg n3411;
  reg n3414;
  reg n3417;
  wire n3419;
  wire n3421;
  wire n3422;
  wire n3424;
  wire n3425;
  wire n3427;
  wire n3428;
  wire n3430;
  wire n3431;
  wire n3433;
  wire n3434;
  wire n3436;
  wire n3437;
  wire n3439;
  wire n3440;
  wire [30:0] n3441;
  wire n3443;
  wire n3445;
  wire [1:0] n3446;
  reg [2:0] n3448;
  reg n3451;
  reg n3454;
  reg n3457;
  wire n3459;
  wire [30:0] n3460;
  wire n3461;
  wire n3462;
  wire [2:0] n3465;
  wire n3467;
  wire n3469;
  wire [1:0] n3470;
  reg [2:0] n3472;
  reg [2:0] n3475;
  reg n3478;
  reg n3481;
  reg n3484;
  wire n3486;
  wire [30:0] n3487;
  wire n3488;
  wire [2:0] n3491;
  wire n3493;
  wire n3495;
  wire [1:0] n3496;
  reg [2:0] n3498;
  reg [2:0] n3501;
  reg n3504;
  reg n3507;
  reg n3510;
  wire n3512;
  wire [30:0] n3513;
  wire n3514;
  wire n3515;
  wire [2:0] n3518;
  wire n3520;
  wire n3522;
  wire [1:0] n3523;
  reg [2:0] n3525;
  reg [2:0] n3528;
  reg n3531;
  reg n3534;
  reg n3537;
  wire n3539;
  wire [30:0] n3540;
  wire n3541;
  wire [2:0] n3544;
  wire n3546;
  wire n3548;
  wire [1:0] n3549;
  reg [2:0] n3551;
  reg [2:0] n3554;
  reg n3557;
  reg n3560;
  reg n3563;
  wire n3565;
  wire n3567;
  wire [30:0] n3568;
  wire n3571;
  wire n3573;
  wire n3575;
  wire [2:0] n3576;
  reg [2:0] n3579;
  reg n3582;
  reg n3585;
  reg [2:0] n3587;
  reg [3:0] n3590;
  reg [3:0] n3592;
  reg n3595;
  reg n3598;
  reg n3602;
  reg n3605;
  wire n3607;
  wire [30:0] n3608;
  wire n3610;
  wire n3612;
  wire n3614;
  wire n3616;
  wire [3:0] n3617;
  reg [2:0] n3619;
  reg n3623;
  reg [3:0] n3627;
  reg [3:0] n3631;
  reg [2:0] n3635;
  reg n3638;
  reg n3641;
  reg n3644;
  reg n3648;
  wire n3650;
  wire [30:0] n3653;
  wire n3655;
  wire [2:0] n3657;
  wire n3662;
  wire n3663;
  wire n3665;
  wire n3666;
  wire n3668;
  wire n3669;
  wire n3670;
  wire n3672;
  wire n3673;
  wire n3675;
  wire n3676;
  wire n3677;
  wire n3679;
  wire n3680;
  wire n3682;
  wire n3683;
  wire n3684;
  wire n3686;
  wire n3687;
  wire n3689;
  wire [7:0] n3690;
  reg n3692;
  wire [2:0] n3695;
  wire [2:0] n3697;
  wire [3:0] n3700;
  wire [3:0] n3703;
  wire [2:0] n3706;
  wire n3708;
  wire n3710;
  wire n3712;
  wire [3:0] n3713;
  reg [2:0] n3715;
  reg [2:0] n3717;
  reg n3721;
  reg [3:0] n3724;
  reg [3:0] n3727;
  reg [2:0] n3730;
  reg n3733;
  reg n3736;
  reg n3739;
  reg n3743;
  wire n3745;
  wire n3747;
  wire n3748;
  wire n3750;
  wire n3751;
  wire n3753;
  wire n3754;
  wire n3756;
  wire n3757;
  wire n3759;
  wire n3760;
  wire n3762;
  wire n3763;
  wire n3765;
  wire n3766;
  wire [30:0] n3767;
  wire n3769;
  wire n3771;
  wire n3773;
  wire [2:0] n3774;
  reg [3:0] n3778;
  reg [2:0] n3782;
  reg n3785;
  reg n3788;
  wire n3790;
  wire [30:0] n3792;
  wire [2:0] n3794;
  wire n3799;
  wire n3800;
  wire n3802;
  wire n3803;
  wire n3805;
  wire n3806;
  wire n3807;
  wire n3809;
  wire n3810;
  wire n3812;
  wire n3813;
  wire n3814;
  wire n3816;
  wire n3817;
  wire n3819;
  wire n3820;
  wire n3821;
  wire n3823;
  wire n3824;
  wire n3826;
  wire [7:0] n3827;
  reg n3829;
  wire [2:0] n3832;
  wire [2:0] n3835;
  wire n3837;
  wire n3839;
  wire n3841;
  wire [2:0] n3842;
  reg [2:0] n3844;
  reg [2:0] n3847;
  reg [3:0] n3851;
  reg [2:0] n3854;
  reg n3857;
  reg n3860;
  wire n3862;
  wire n3864;
  wire n3865;
  wire n3867;
  wire n3868;
  wire n3870;
  wire n3871;
  wire n3873;
  wire n3874;
  wire n3876;
  wire n3877;
  wire n3879;
  wire n3880;
  wire n3882;
  wire n3883;
  wire [30:0] n3884;
  wire n3886;
  wire n3888;
  wire n3890;
  wire [2:0] n3891;
  reg [2:0] n3893;
  reg [3:0] n3897;
  reg [3:0] n3901;
  reg [2:0] n3905;
  reg n3908;
  reg n3912;
  wire n3914;
  wire n3916;
  wire n3917;
  wire n3919;
  wire n3920;
  wire n3922;
  wire n3923;
  wire n3925;
  wire n3926;
  wire n3928;
  wire n3929;
  wire n3931;
  wire n3932;
  wire n3934;
  wire n3935;
  wire [30:0] n3936;
  wire n3938;
  wire n3940;
  wire [1:0] n3941;
  reg n3944;
  reg n3947;
  reg [2:0] n3950;
  reg n3953;
  wire n3955;
  wire [30:0] n3956;
  wire n3958;
  wire n3960;
  wire [1:0] n3961;
  reg n3964;
  reg [3:0] n3967;
  reg [2:0] n3970;
  reg n3973;
  reg n3976;
  wire n3978;
  wire n3980;
  wire n3982;
  wire n3984;
  wire n3986;
  wire n3987;
  wire [58:0] n3988;
  reg [2:0] n4021;
  reg [2:0] n4026;
  reg [1:0] n4032;
  reg n4035;
  reg n4038;
  wire [1:0] n4039;
  wire [1:0] n4040;
  wire [1:0] n4041;
  wire [1:0] n4042;
  wire [1:0] n4043;
  wire [1:0] n4044;
  wire [1:0] n4045;
  wire [1:0] n4046;
  wire [1:0] n4047;
  reg [1:0] n4050;
  wire [1:0] n4051;
  wire [1:0] n4052;
  wire [1:0] n4053;
  wire [1:0] n4054;
  wire [1:0] n4055;
  wire [1:0] n4056;
  wire [1:0] n4057;
  wire [1:0] n4058;
  wire [1:0] n4059;
  reg [1:0] n4062;
  reg n4071;
  reg n4074;
  wire [2:0] n4075;
  reg [2:0] n4078;
  wire n4079;
  reg n4082;
  wire n4083;
  wire n4084;
  wire n4085;
  wire n4086;
  wire n4087;
  wire n4088;
  wire n4089;
  wire n4090;
  wire n4091;
  wire n4092;
  wire n4093;
  wire n4094;
  wire n4096;
  wire n4098;
  wire n4099;
  wire n4100;
  wire n4101;
  wire n4102;
  wire n4103;
  wire n4104;
  reg n4107;
  wire [1:0] n4108;
  wire [1:0] n4109;
  wire [1:0] n4110;
  wire [1:0] n4111;
  wire [1:0] n4112;
  wire [1:0] n4113;
  wire [1:0] n4114;
  wire [1:0] n4115;
  wire [1:0] n4116;
  wire [1:0] n4117;
  wire [1:0] n4118;
  wire [1:0] n4119;
  wire [1:0] n4121;
  wire [1:0] n4123;
  wire [1:0] n4124;
  wire [1:0] n4125;
  wire [1:0] n4126;
  wire [1:0] n4127;
  wire [1:0] n4128;
  wire [1:0] n4129;
  reg [1:0] n4132;
  wire n4133;
  wire n4134;
  wire n4135;
  wire n4136;
  wire n4137;
  wire n4138;
  wire n4140;
  wire n4142;
  wire n4143;
  wire n4144;
  wire n4145;
  wire n4146;
  wire n4147;
  wire n4148;
  reg n4151;
  reg [3:0] n4157;
  reg n4165;
  reg n4170;
  reg n4173;
  reg [2:0] n4176;
  reg n4179;
  reg n4182;
  reg n4185;
  reg n4189;
  reg n4192;
  reg n4195;
  reg n4198;
  reg n4201;
  reg n4205;
  reg n4209;
  reg n4213;
  reg n4217;
  reg n4221;
  reg n4224;
  reg n4228;
  reg n4232;
  reg n4236;
  reg [1:0] n4239;
  reg n4243;
  reg n4247;
  reg n4251;
  reg n4254;
  reg n4257;
  wire n4259;
  wire [2:0] n4260;
  wire [2:0] n4261;
  wire n4263;
  wire n4265;
  wire n4268;
  wire [3:0] n4270;
  wire n4273;
  wire [30:0] n4274;
  wire n4276;
  wire n4278;
  wire n4279;
  wire n4281;
  wire n4283;
  wire [2:0] n4284;
  reg [2:0] n4286;
  reg n4289;
  reg [3:0] n4291;
  reg n4294;
  reg [2:0] n4298;
  reg n4301;
  wire [2:0] n4304;
  wire [2:0] n4305;
  wire n4306;
  wire [3:0] n4307;
  wire n4308;
  wire [2:0] n4310;
  wire n4312;
  wire n4315;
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
  wire n4406;
  wire n4407;
  wire n4409;
  wire n4410;
  wire n4412;
  wire n4413;
  wire n4415;
  wire n4416;
  wire n4418;
  wire n4419;
  wire n4421;
  wire n4422;
  wire n4424;
  wire n4425;
  wire n4427;
  wire n4428;
  wire n4430;
  wire n4431;
  wire n4433;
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
  wire n4458;
  wire n4460;
  wire n4461;
  wire n4463;
  wire n4464;
  wire n4466;
  wire n4467;
  wire n4469;
  wire n4470;
  wire n4472;
  wire n4473;
  wire n4475;
  wire n4476;
  wire n4478;
  wire n4479;
  wire n4481;
  wire n4482;
  wire [30:0] n4483;
  wire n4485;
  wire n4487;
  wire n4488;
  wire n4490;
  wire n4492;
  wire [2:0] n4493;
  reg [2:0] n4495;
  reg n4498;
  reg [3:0] n4500;
  reg n4503;
  reg [2:0] n4507;
  reg n4510;
  wire n4512;
  wire n4514;
  wire n4515;
  wire n4517;
  wire n4518;
  wire n4520;
  wire n4521;
  wire n4523;
  wire n4524;
  wire n4526;
  wire n4527;
  wire n4529;
  wire n4530;
  wire n4532;
  wire n4533;
  wire n4535;
  wire n4537;
  wire [2:0] n4538;
  wire [2:0] n4539;
  wire [3:0] n4541;
  wire [30:0] n4542;
  wire n4544;
  wire n4546;
  wire n4547;
  wire n4549;
  wire [1:0] n4550;
  reg [2:0] n4552;
  reg [3:0] n4554;
  reg [2:0] n4557;
  wire [2:0] n4560;
  wire [2:0] n4561;
  wire n4562;
  wire [3:0] n4563;
  wire [2:0] n4565;
  wire n4568;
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
  wire n4659;
  wire n4660;
  wire n4662;
  wire n4663;
  wire n4665;
  wire n4666;
  wire n4668;
  wire n4669;
  wire n4671;
  wire n4672;
  wire n4674;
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
  wire n4699;
  wire n4701;
  wire n4702;
  wire n4704;
  wire n4705;
  wire n4707;
  wire n4708;
  wire n4710;
  wire n4711;
  wire n4713;
  wire n4714;
  wire n4716;
  wire n4717;
  wire n4719;
  wire n4720;
  wire n4722;
  wire n4723;
  wire n4725;
  wire n4726;
  wire n4728;
  wire n4729;
  wire n4731;
  wire n4732;
  wire n4734;
  wire n4735;
  wire [30:0] n4736;
  wire n4738;
  wire n4740;
  wire n4741;
  wire n4743;
  wire [1:0] n4744;
  reg [2:0] n4746;
  reg [3:0] n4748;
  reg [2:0] n4751;
  wire n4753;
  wire n4755;
  wire n4756;
  wire n4758;
  wire n4759;
  wire n4761;
  wire n4762;
  wire n4764;
  wire n4765;
  wire n4767;
  wire n4768;
  wire n4770;
  wire n4771;
  wire n4773;
  wire n4774;
  wire n4776;
  wire n4778;
  wire n4781;
  wire [3:0] n4783;
  wire n4786;
  wire [30:0] n4787;
  wire n4789;
  wire n4791;
  wire n4792;
  wire n4794;
  wire n4796;
  wire [2:0] n4797;
  reg [2:0] n4799;
  reg n4802;
  reg [3:0] n4804;
  reg n4807;
  reg [2:0] n4811;
  reg n4814;
  wire [2:0] n4817;
  wire [2:0] n4818;
  wire n4819;
  wire [3:0] n4820;
  wire n4821;
  wire [2:0] n4823;
  wire n4825;
  wire n4828;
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
  wire n4919;
  wire n4920;
  wire n4922;
  wire n4923;
  wire n4925;
  wire n4926;
  wire n4928;
  wire n4929;
  wire n4931;
  wire n4932;
  wire n4934;
  wire n4935;
  wire n4937;
  wire n4938;
  wire n4940;
  wire n4941;
  wire n4943;
  wire n4944;
  wire n4946;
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
  wire n4971;
  wire n4973;
  wire n4974;
  wire n4976;
  wire n4977;
  wire n4979;
  wire n4980;
  wire n4982;
  wire n4983;
  wire n4985;
  wire n4986;
  wire n4988;
  wire n4989;
  wire n4991;
  wire n4992;
  wire n4994;
  wire n4995;
  wire [30:0] n4996;
  wire n4998;
  wire n5000;
  wire n5001;
  wire n5003;
  wire n5005;
  wire [2:0] n5006;
  reg [2:0] n5008;
  reg n5011;
  reg [3:0] n5013;
  reg n5016;
  reg [2:0] n5020;
  reg n5023;
  wire n5025;
  wire n5027;
  wire n5028;
  wire n5030;
  wire n5031;
  wire n5033;
  wire n5034;
  wire n5036;
  wire n5037;
  wire n5039;
  wire n5040;
  wire n5042;
  wire n5043;
  wire n5045;
  wire n5046;
  wire n5048;
  wire n5050;
  wire n5053;
  wire [3:0] n5055;
  wire n5058;
  wire [30:0] n5059;
  wire n5061;
  wire n5063;
  wire n5064;
  wire n5066;
  wire n5068;
  wire [2:0] n5069;
  reg [2:0] n5071;
  reg n5074;
  reg [3:0] n5076;
  reg n5079;
  reg [2:0] n5083;
  reg n5086;
  wire [2:0] n5089;
  wire [2:0] n5090;
  wire n5091;
  wire [3:0] n5092;
  wire n5093;
  wire [2:0] n5095;
  wire n5097;
  wire n5100;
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
  wire n5191;
  wire n5192;
  wire n5194;
  wire n5195;
  wire n5197;
  wire n5198;
  wire n5200;
  wire n5201;
  wire n5203;
  wire n5204;
  wire n5206;
  wire n5207;
  wire n5209;
  wire n5210;
  wire n5212;
  wire n5213;
  wire n5215;
  wire n5216;
  wire n5218;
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
  wire n5242;
  wire n5243;
  wire n5245;
  wire n5246;
  wire n5248;
  wire n5249;
  wire n5251;
  wire n5252;
  wire n5254;
  wire n5255;
  wire n5257;
  wire n5258;
  wire n5260;
  wire n5261;
  wire n5263;
  wire n5264;
  wire n5266;
  wire n5267;
  wire [30:0] n5268;
  wire n5270;
  wire n5272;
  wire n5273;
  wire n5275;
  wire n5277;
  wire [2:0] n5278;
  reg [2:0] n5280;
  reg n5283;
  reg [3:0] n5285;
  reg n5288;
  reg [2:0] n5292;
  reg n5295;
  wire n5297;
  wire n5299;
  wire n5300;
  wire n5302;
  wire n5303;
  wire n5305;
  wire n5306;
  wire n5308;
  wire n5309;
  wire n5311;
  wire n5312;
  wire n5314;
  wire n5315;
  wire n5317;
  wire n5318;
  wire [7:0] n5319;
  reg [2:0] n5325;
  reg [2:0] n5327;
  reg n5330;
  reg [2:0] n5332;
  reg [3:0] n5334;
  reg n5337;
  reg [2:0] n5339;
  reg n5342;
  reg n5345;
  wire n5347;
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
  wire n5781;
  wire n5783;
  wire n5784;
  wire n5786;
  wire n5787;
  wire n5789;
  wire n5790;
  wire n5792;
  wire n5793;
  wire n5795;
  wire n5796;
  wire n5798;
  wire n5799;
  wire n5801;
  wire n5802;
  wire n5804;
  wire n5805;
  wire n5807;
  wire n5808;
  wire n5810;
  wire n5811;
  wire n5813;
  wire n5814;
  wire n5816;
  wire n5817;
  wire n5819;
  wire n5820;
  wire n5822;
  wire n5823;
  wire n5825;
  wire n5826;
  wire n5828;
  wire n5829;
  wire n5831;
  wire n5832;
  wire n5834;
  wire n5835;
  wire n5837;
  wire n5838;
  wire n5840;
  wire n5841;
  wire n5843;
  wire n5844;
  wire n5846;
  wire n5847;
  wire n5849;
  wire n5850;
  wire n5852;
  wire n5853;
  wire n5855;
  wire n5856;
  wire n5858;
  wire n5860;
  wire n5861;
  wire n5863;
  wire n5865;
  wire n5867;
  wire n5869;
  wire [30:0] n5870;
  wire n5872;
  wire n5874;
  wire [1:0] n5875;
  wire n5877;
  wire [1:0] n5878;
  wire [2:0] n5880;
  wire [2:0] n5882;
  wire n5885;
  wire n5887;
  wire [1:0] n5888;
  wire n5890;
  wire [1:0] n5891;
  wire [2:0] n5893;
  wire [2:0] n5895;
  wire n5898;
  wire n5900;
  wire [3:0] n5901;
  reg n5905;
  reg n5908;
  reg n5912;
  reg [2:0] n5914;
  reg n5916;
  reg [2:0] n5920;
  reg n5923;
  reg n5926;
  wire n5928;
  wire n5930;
  wire n5931;
  wire n5933;
  wire n5934;
  wire n5936;
  wire n5937;
  wire [30:0] n5938;
  wire n5940;
  wire [1:0] n5941;
  wire n5943;
  wire [1:0] n5944;
  wire [3:0] n5947;
  wire [3:0] n5949;
  wire n5951;
  wire [1:0] n5952;
  wire n5954;
  wire [1:0] n5955;
  wire [3:0] n5958;
  wire [3:0] n5960;
  wire n5962;
  wire n5964;
  wire [3:0] n5965;
  reg n5969;
  reg n5972;
  reg [3:0] n5974;
  reg [2:0] n5978;
  reg n5981;
  reg n5984;
  reg n5988;
  wire n5990;
  wire n5992;
  wire n5993;
  wire n5995;
  wire n5996;
  wire n5998;
  wire n5999;
  wire [30:0] n6000;
  wire n6002;
  wire n6004;
  wire n6005;
  wire [3:0] n6008;
  wire n6010;
  wire n6011;
  wire n6012;
  wire [3:0] n6015;
  wire n6017;
  wire n6019;
  wire [3:0] n6020;
  reg [2:0] n6023;
  reg [3:0] n6026;
  reg [2:0] n6028;
  reg [3:0] n6031;
  reg [3:0] n6033;
  reg [2:0] n6037;
  reg n6040;
  reg n6043;
  reg n6046;
  wire n6048;
  wire n6050;
  wire n6051;
  wire n6053;
  wire n6054;
  wire n6056;
  wire n6057;
  wire [30:0] n6058;
  wire n6060;
  wire n6062;
  wire n6063;
  wire [3:0] n6066;
  wire n6068;
  wire n6070;
  wire n6072;
  wire [3:0] n6073;
  reg [2:0] n6076;
  reg [3:0] n6079;
  reg [2:0] n6081;
  reg [3:0] n6084;
  reg [3:0] n6086;
  reg n6089;
  reg n6092;
  reg [2:0] n6095;
  reg n6098;
  reg n6102;
  wire n6104;
  wire n6106;
  wire n6107;
  wire n6109;
  wire n6110;
  wire n6112;
  wire n6113;
  wire n6115;
  wire n6117;
  wire n6118;
  wire n6120;
  wire n6121;
  wire n6123;
  wire n6124;
  wire n6126;
  wire n6127;
  wire n6129;
  wire n6130;
  wire n6132;
  wire n6133;
  wire n6135;
  wire n6136;
  wire n6138;
  wire n6140;
  wire n6141;
  wire n6143;
  wire n6144;
  wire n6146;
  wire n6147;
  wire n6149;
  wire n6151;
  wire n6152;
  wire n6154;
  wire n6156;
  wire n6157;
  wire [30:0] n6158;
  wire [1:0] n6160;
  wire [30:0] n6161;
  wire [1:0] n6162;
  wire n6165;
  wire n6167;
  wire n6168;
  wire n6170;
  wire n6171;
  reg n6173;
  reg [1:0] n6175;
  reg n6178;
  wire n6180;
  wire [1:0] n6182;
  wire [30:0] n6183;
  wire [1:0] n6184;
  wire n6187;
  wire n6189;
  wire n6190;
  wire n6192;
  wire n6193;
  reg n6195;
  reg [1:0] n6197;
  reg n6200;
  wire n6202;
  wire [1:0] n6203;
  reg [2:0] n6205;
  reg n6209;
  reg [2:0] n6211;
  reg n6213;
  reg [1:0] n6215;
  reg n6217;
  reg [3:0] n6220;
  reg n6224;
  reg [1:0] n6227;
  reg n6231;
  wire n6233;
  wire n6235;
  wire n6236;
  wire n6238;
  wire n6239;
  wire n6241;
  wire n6242;
  wire [30:0] n6243;
  wire [1:0] n6245;
  wire [30:0] n6246;
  wire [1:0] n6247;
  wire n6250;
  wire n6252;
  wire n6253;
  wire n6255;
  wire n6256;
  reg n6258;
  reg [1:0] n6260;
  reg n6263;
  wire n6265;
  wire [1:0] n6267;
  wire [30:0] n6268;
  wire [1:0] n6269;
  wire n6271;
  wire n6273;
  wire n6274;
  wire n6276;
  wire n6277;
  reg n6280;
  reg [1:0] n6282;
  reg n6285;
  wire n6287;
  wire [1:0] n6288;
  reg [2:0] n6290;
  reg n6294;
  reg [2:0] n6296;
  reg n6298;
  reg [1:0] n6300;
  reg n6302;
  reg [3:0] n6305;
  reg n6309;
  reg [1:0] n6312;
  reg n6316;
  wire n6318;
  wire n6320;
  wire n6321;
  wire n6323;
  wire n6324;
  wire n6326;
  wire n6327;
  wire [30:0] n6328;
  wire n6330;
  wire n6334;
  wire n6336;
  wire n6338;
  wire [3:0] n6339;
  reg [2:0] n6341;
  reg n6344;
  reg [2:0] n6346;
  reg [2:0] n6348;
  reg [3:0] n6350;
  reg n6353;
  reg [2:0] n6357;
  reg n6360;
  reg [1:0] n6363;
  reg n6366;
  reg n6369;
  wire n6371;
  wire [30:0] n6372;
  wire n6374;
  wire n6378;
  wire n6380;
  wire n6382;
  wire [3:0] n6383;
  reg [2:0] n6385;
  reg n6388;
  reg [2:0] n6390;
  reg [2:0] n6392;
  reg [3:0] n6394;
  reg n6397;
  reg [2:0] n6401;
  reg n6404;
  reg [1:0] n6407;
  reg n6410;
  reg n6413;
  wire n6415;
  wire [30:0] n6416;
  wire n6418;
  wire n6420;
  wire n6422;
  wire [2:0] n6423;
  reg [3:0] n6427;
  reg [2:0] n6431;
  reg n6434;
  reg n6437;
  reg n6440;
  reg n6443;
  wire n6445;
  wire n6447;
  wire n6448;
  wire n6450;
  wire n6451;
  wire n6453;
  wire n6454;
  wire n6456;
  wire n6457;
  wire n6459;
  wire n6460;
  wire n6462;
  wire n6463;
  wire n6465;
  wire n6466;
  wire [30:0] n6467;
  wire n6469;
  wire [2:0] n6470;
  wire n6472;
  wire [2:0] n6473;
  wire n6476;
  wire [2:0] n6478;
  wire n6480;
  wire [1:0] n6481;
  reg n6483;
  reg [2:0] n6485;
  reg [2:0] n6488;
  reg n6491;
  reg n6494;
  reg [1:0] n6497;
  wire n6499;
  wire n6501;
  wire n6502;
  wire n6504;
  wire n6505;
  wire n6507;
  wire n6508;
  wire n6510;
  wire n6511;
  wire n6513;
  wire n6514;
  wire n6516;
  wire n6517;
  wire n6519;
  wire n6520;
  wire [30:0] n6521;
  wire [2:0] n6522;
  wire [2:0] n6523;
  wire n6525;
  wire n6528;
  wire n6530;
  wire n6532;
  wire [1:0] n6533;
  reg [2:0] n6535;
  reg n6537;
  reg [2:0] n6540;
  reg n6543;
  reg [1:0] n6546;
  reg n6549;
  wire n6551;
  wire n6553;
  wire n6554;
  wire n6556;
  wire n6557;
  wire n6559;
  wire n6560;
  wire n6562;
  wire n6563;
  wire n6565;
  wire n6566;
  wire n6568;
  wire n6569;
  wire n6571;
  wire n6572;
  wire [30:0] n6573;
  wire n6574;
  wire n6576;
  wire n6578;
  wire n6579;
  wire n6580;
  wire [3:0] n6583;
  wire n6585;
  wire n6587;
  wire [3:0] n6588;
  reg [2:0] n6591;
  wire [2:0] n6592;
  reg [2:0] n6594;
  wire n6595;
  reg n6597;
  reg n6600;
  reg [3:0] n6603;
  reg [3:0] n6607;
  reg [3:0] n6609;
  reg n6612;
  reg [2:0] n6616;
  reg n6619;
  reg n6622;
  reg [1:0] n6625;
  reg n6628;
  reg n6631;
  wire n6633;
  wire n6635;
  wire n6636;
  wire n6638;
  wire n6639;
  wire n6641;
  wire n6642;
  wire [30:0] n6643;
  wire n6645;
  wire n6646;
  wire n6648;
  wire n6649;
  wire n6650;
  wire [3:0] n6653;
  wire n6655;
  wire n6657;
  wire [3:0] n6658;
  reg [2:0] n6661;
  wire [2:0] n6662;
  reg [2:0] n6664;
  wire n6665;
  reg n6667;
  reg n6670;
  reg [3:0] n6673;
  reg [3:0] n6677;
  reg [3:0] n6679;
  reg n6682;
  reg [2:0] n6686;
  reg n6689;
  reg n6692;
  reg [1:0] n6695;
  reg n6698;
  reg n6701;
  wire n6703;
  wire n6705;
  wire n6706;
  wire n6708;
  wire n6709;
  wire n6711;
  wire n6712;
  wire n6714;
  wire n6716;
  wire n6717;
  wire n6719;
  wire n6720;
  wire n6722;
  wire n6723;
  wire n6725;
  wire n6727;
  wire n6728;
  wire [24:0] n6729;
  reg [2:0] n6745;
  reg [2:0] n6751;
  reg n6754;
  reg n6757;
  wire [2:0] n6758;
  wire [2:0] n6759;
  wire [2:0] n6760;
  reg [2:0] n6763;
  wire n6764;
  wire n6765;
  wire n6766;
  reg n6769;
  reg n6772;
  reg n6776;
  wire [2:0] n6778;
  wire [2:0] n6779;
  reg [2:0] n6782;
  wire n6784;
  wire n6785;
  reg n6788;
  wire n6789;
  wire n6790;
  wire n6791;
  wire n6793;
  wire n6794;
  wire n6795;
  wire n6796;
  wire n6797;
  reg n6800;
  wire [1:0] n6801;
  wire [1:0] n6802;
  wire [1:0] n6803;
  wire [1:0] n6805;
  wire [1:0] n6806;
  wire [1:0] n6807;
  wire [1:0] n6808;
  wire [1:0] n6809;
  reg [1:0] n6812;
  wire n6813;
  wire n6814;
  wire n6815;
  wire n6817;
  wire n6818;
  reg n6821;
  reg [3:0] n6824;
  reg n6828;
  reg n6831;
  reg [2:0] n6834;
  reg n6837;
  reg n6840;
  reg n6843;
  reg n6846;
  reg [2:0] n6853;
  reg n6856;
  reg n6859;
  reg n6862;
  reg n6865;
  reg n6868;
  reg n6871;
  reg n6874;
  reg [1:0] n6877;
  reg [1:0] n6883;
  reg n6886;
  reg n6889;
  wire [1:0] n6890;
  reg [2:0] n6891;
  reg [2:0] n6893;
  reg [1:0] n6895;
  reg n6898;
  reg n6901;
  wire [1:0] n6903;
  reg [1:0] n6905;
  wire n6906;
  wire n6907;
  reg n6909;
  wire n6910;
  reg n6912;
  reg n6916;
  reg n6919;
  reg [2:0] n6921;
  reg n6923;
  wire n6926;
  reg n6927;
  wire [1:0] n6928;
  reg [1:0] n6929;
  reg n6931;
  reg [3:0] n6935;
  reg n6936;
  reg n6939;
  reg n6942;
  reg [2:0] n6944;
  reg n6947;
  reg n6950;
  reg n6953;
  reg n6956;
  reg n6959;
  reg n6962;
  reg n6965;
  reg n6968;
  reg n6971;
  reg [2:0] n6974;
  reg n6977;
  reg n6980;
  reg n6983;
  reg n6986;
  reg n6989;
  reg n6992;
  reg n6995;
  reg n6998;
  reg n7001;
  reg n7004;
  reg n7007;
  reg n7010;
  reg n7013;
  reg n7016;
  reg n7019;
  reg [1:0] n7022;
  reg n7025;
  reg n7028;
  reg [1:0] n7031;
  reg n7034;
  reg n7037;
  reg n7039;
  reg n7042;
  wire n7045;
  wire n7047;
  wire n7049;
  wire n7050;
  wire [2:0] n7052;
  wire n7054;
  wire n7055;
  wire n7057;
  wire n7059;
  wire [2:0] n7061;
  wire n7064;
  wire n7066;
  wire n7067;
  wire n7069;
  wire n7071;
  wire [2:0] n7073;
  wire n7074;
  wire [3:0] n7075;
  wire [3:0] n7076;
  wire [3:0] n7077;
  wire n7078;
  wire n7079;
  localparam n7081 = 1'b0;
  localparam n7082 = 1'b0;
  wire [3:0] n7083;
  wire [3:0] n7084;
  assign mcycles = n6891; //(module output)
  assign tstates = n7073; //(module output)
  assign prefix = n6895; //(module output)
  assign inc_pc = n7069; //(module output)
  assign inc_wz = n6901; //(module output)
  assign incdec_16 = n7083; //(module output)
  assign read_to_reg = n6916; //(module output)
  assign read_to_acc = n6919; //(module output)
  assign set_busa_to = n7084; //(module output)
  assign set_busb_to = n7077; //(module output)
  assign alu_op = n6935; //(module output)
  assign save_alu = n6936; //(module output)
  assign preservec = n6939; //(module output)
  assign arith16 = n6942; //(module output)
  assign set_addr_to = n7061; //(module output)
  assign iorq = n6947; //(module output)
  assign jump = n6950; //(module output)
  assign jumpe = n6953; //(module output)
  assign jumpxy = n6956; //(module output)
  assign call = n6959; //(module output)
  assign rstp = n6962; //(module output)
  assign ldz = n6965; //(module output)
  assign ldw = n6968; //(module output)
  assign ldsphl = n6971; //(module output)
  assign special_ld = n6974; //(module output)
  assign exchangedh = n6977; //(module output)
  assign exchangerp = n6980; //(module output)
  assign exchangeaf = n6983; //(module output)
  assign exchangers = n6986; //(module output)
  assign i_djnz = n6989; //(module output)
  assign i_cpl = n6992; //(module output)
  assign i_ccf = n6995; //(module output)
  assign i_scf = n6998; //(module output)
  assign i_retn = n7001; //(module output)
  assign i_bt = n7004; //(module output)
  assign i_bc = n7007; //(module output)
  assign i_btr = n7010; //(module output)
  assign i_rld = n7013; //(module output)
  assign i_rrd = n7016; //(module output)
  assign i_inrc = n7019; //(module output)
  assign i_mulub = n7081; //(module output)
  assign i_mulu = n7082; //(module output)
  assign setwz = n7022; //(module output)
  assign setdi = n7025; //(module output)
  assign setei = n7028; //(module output)
  assign imode = n7031; //(module output)
  assign halt = n7034; //(module output)
  assign noread = n7079; //(module output)
  assign write = n7039; //(module output)
  assign xybit_undoc = n7042; //(module output)
  /*# t80_mcode.vhd:202:26 */
  assign n2049 = ir[5:3]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n2050 = ir[2:0]; // extract
  /*# t80_mcode.vhd:204:28 */
  assign n2051 = ir[5:4]; // extract
  /*# t80_mcode.vhd:208:27 */
  assign n2053 = mcycle == 3'b001;
  /*# t80_mcode.vhd:208:17 */
  assign n2056 = n2053 ? 3'b100 : 3'b011;
  /*# t80_mcode.vhd:221:35 */
  assign n2057 = ir[5:3]; // extract
  /*# t80_mcode.vhd:221:31 */
  assign n2059 = {1'b0, n2057};
  /*# t80_mcode.vhd:273:17 */
  assign n2061 = ir == 8'b01000000;
  /*# t80_mcode.vhd:273:32 */
  assign n2063 = ir == 8'b01000001;
  /*# t80_mcode.vhd:273:32 */
  assign n2064 = n2061 | n2063;
  /*# t80_mcode.vhd:273:43 */
  assign n2066 = ir == 8'b01000010;
  /*# t80_mcode.vhd:273:43 */
  assign n2067 = n2064 | n2066;
  /*# t80_mcode.vhd:273:54 */
  assign n2069 = ir == 8'b01000011;
  /*# t80_mcode.vhd:273:54 */
  assign n2070 = n2067 | n2069;
  /*# t80_mcode.vhd:273:65 */
  assign n2072 = ir == 8'b01000100;
  /*# t80_mcode.vhd:273:65 */
  assign n2073 = n2070 | n2072;
  /*# t80_mcode.vhd:273:76 */
  assign n2075 = ir == 8'b01000101;
  /*# t80_mcode.vhd:273:76 */
  assign n2076 = n2073 | n2075;
  /*# t80_mcode.vhd:273:87 */
  assign n2078 = ir == 8'b01000111;
  /*# t80_mcode.vhd:273:87 */
  assign n2079 = n2076 | n2078;
  /*# t80_mcode.vhd:274:25 */
  assign n2081 = ir == 8'b01001000;
  /*# t80_mcode.vhd:274:25 */
  assign n2082 = n2079 | n2081;
  /*# t80_mcode.vhd:274:36 */
  assign n2084 = ir == 8'b01001001;
  /*# t80_mcode.vhd:274:36 */
  assign n2085 = n2082 | n2084;
  /*# t80_mcode.vhd:274:47 */
  assign n2087 = ir == 8'b01001010;
  /*# t80_mcode.vhd:274:47 */
  assign n2088 = n2085 | n2087;
  /*# t80_mcode.vhd:274:58 */
  assign n2090 = ir == 8'b01001011;
  /*# t80_mcode.vhd:274:58 */
  assign n2091 = n2088 | n2090;
  /*# t80_mcode.vhd:274:69 */
  assign n2093 = ir == 8'b01001100;
  /*# t80_mcode.vhd:274:69 */
  assign n2094 = n2091 | n2093;
  /*# t80_mcode.vhd:274:80 */
  assign n2096 = ir == 8'b01001101;
  /*# t80_mcode.vhd:274:80 */
  assign n2097 = n2094 | n2096;
  /*# t80_mcode.vhd:274:91 */
  assign n2099 = ir == 8'b01001111;
  /*# t80_mcode.vhd:274:91 */
  assign n2100 = n2097 | n2099;
  /*# t80_mcode.vhd:275:25 */
  assign n2102 = ir == 8'b01010000;
  /*# t80_mcode.vhd:275:25 */
  assign n2103 = n2100 | n2102;
  /*# t80_mcode.vhd:275:36 */
  assign n2105 = ir == 8'b01010001;
  /*# t80_mcode.vhd:275:36 */
  assign n2106 = n2103 | n2105;
  /*# t80_mcode.vhd:275:47 */
  assign n2108 = ir == 8'b01010010;
  /*# t80_mcode.vhd:275:47 */
  assign n2109 = n2106 | n2108;
  /*# t80_mcode.vhd:275:58 */
  assign n2111 = ir == 8'b01010011;
  /*# t80_mcode.vhd:275:58 */
  assign n2112 = n2109 | n2111;
  /*# t80_mcode.vhd:275:69 */
  assign n2114 = ir == 8'b01010100;
  /*# t80_mcode.vhd:275:69 */
  assign n2115 = n2112 | n2114;
  /*# t80_mcode.vhd:275:80 */
  assign n2117 = ir == 8'b01010101;
  /*# t80_mcode.vhd:275:80 */
  assign n2118 = n2115 | n2117;
  /*# t80_mcode.vhd:275:91 */
  assign n2120 = ir == 8'b01010111;
  /*# t80_mcode.vhd:275:91 */
  assign n2121 = n2118 | n2120;
  /*# t80_mcode.vhd:276:25 */
  assign n2123 = ir == 8'b01011000;
  /*# t80_mcode.vhd:276:25 */
  assign n2124 = n2121 | n2123;
  /*# t80_mcode.vhd:276:36 */
  assign n2126 = ir == 8'b01011001;
  /*# t80_mcode.vhd:276:36 */
  assign n2127 = n2124 | n2126;
  /*# t80_mcode.vhd:276:47 */
  assign n2129 = ir == 8'b01011010;
  /*# t80_mcode.vhd:276:47 */
  assign n2130 = n2127 | n2129;
  /*# t80_mcode.vhd:276:58 */
  assign n2132 = ir == 8'b01011011;
  /*# t80_mcode.vhd:276:58 */
  assign n2133 = n2130 | n2132;
  /*# t80_mcode.vhd:276:69 */
  assign n2135 = ir == 8'b01011100;
  /*# t80_mcode.vhd:276:69 */
  assign n2136 = n2133 | n2135;
  /*# t80_mcode.vhd:276:80 */
  assign n2138 = ir == 8'b01011101;
  /*# t80_mcode.vhd:276:80 */
  assign n2139 = n2136 | n2138;
  /*# t80_mcode.vhd:276:91 */
  assign n2141 = ir == 8'b01011111;
  /*# t80_mcode.vhd:276:91 */
  assign n2142 = n2139 | n2141;
  /*# t80_mcode.vhd:277:25 */
  assign n2144 = ir == 8'b01100000;
  /*# t80_mcode.vhd:277:25 */
  assign n2145 = n2142 | n2144;
  /*# t80_mcode.vhd:277:36 */
  assign n2147 = ir == 8'b01100001;
  /*# t80_mcode.vhd:277:36 */
  assign n2148 = n2145 | n2147;
  /*# t80_mcode.vhd:277:47 */
  assign n2150 = ir == 8'b01100010;
  /*# t80_mcode.vhd:277:47 */
  assign n2151 = n2148 | n2150;
  /*# t80_mcode.vhd:277:58 */
  assign n2153 = ir == 8'b01100011;
  /*# t80_mcode.vhd:277:58 */
  assign n2154 = n2151 | n2153;
  /*# t80_mcode.vhd:277:69 */
  assign n2156 = ir == 8'b01100100;
  /*# t80_mcode.vhd:277:69 */
  assign n2157 = n2154 | n2156;
  /*# t80_mcode.vhd:277:80 */
  assign n2159 = ir == 8'b01100101;
  /*# t80_mcode.vhd:277:80 */
  assign n2160 = n2157 | n2159;
  /*# t80_mcode.vhd:277:91 */
  assign n2162 = ir == 8'b01100111;
  /*# t80_mcode.vhd:277:91 */
  assign n2163 = n2160 | n2162;
  /*# t80_mcode.vhd:278:25 */
  assign n2165 = ir == 8'b01101000;
  /*# t80_mcode.vhd:278:25 */
  assign n2166 = n2163 | n2165;
  /*# t80_mcode.vhd:278:36 */
  assign n2168 = ir == 8'b01101001;
  /*# t80_mcode.vhd:278:36 */
  assign n2169 = n2166 | n2168;
  /*# t80_mcode.vhd:278:47 */
  assign n2171 = ir == 8'b01101010;
  /*# t80_mcode.vhd:278:47 */
  assign n2172 = n2169 | n2171;
  /*# t80_mcode.vhd:278:58 */
  assign n2174 = ir == 8'b01101011;
  /*# t80_mcode.vhd:278:58 */
  assign n2175 = n2172 | n2174;
  /*# t80_mcode.vhd:278:69 */
  assign n2177 = ir == 8'b01101100;
  /*# t80_mcode.vhd:278:69 */
  assign n2178 = n2175 | n2177;
  /*# t80_mcode.vhd:278:80 */
  assign n2180 = ir == 8'b01101101;
  /*# t80_mcode.vhd:278:80 */
  assign n2181 = n2178 | n2180;
  /*# t80_mcode.vhd:278:91 */
  assign n2183 = ir == 8'b01101111;
  /*# t80_mcode.vhd:278:91 */
  assign n2184 = n2181 | n2183;
  /*# t80_mcode.vhd:279:25 */
  assign n2186 = ir == 8'b01111000;
  /*# t80_mcode.vhd:279:25 */
  assign n2187 = n2184 | n2186;
  /*# t80_mcode.vhd:279:36 */
  assign n2189 = ir == 8'b01111001;
  /*# t80_mcode.vhd:279:36 */
  assign n2190 = n2187 | n2189;
  /*# t80_mcode.vhd:279:47 */
  assign n2192 = ir == 8'b01111010;
  /*# t80_mcode.vhd:279:47 */
  assign n2193 = n2190 | n2192;
  /*# t80_mcode.vhd:279:58 */
  assign n2195 = ir == 8'b01111011;
  /*# t80_mcode.vhd:279:58 */
  assign n2196 = n2193 | n2195;
  /*# t80_mcode.vhd:279:69 */
  assign n2198 = ir == 8'b01111100;
  /*# t80_mcode.vhd:279:69 */
  assign n2199 = n2196 | n2198;
  /*# t80_mcode.vhd:279:80 */
  assign n2201 = ir == 8'b01111101;
  /*# t80_mcode.vhd:279:80 */
  assign n2202 = n2199 | n2201;
  /*# t80_mcode.vhd:279:91 */
  assign n2204 = ir == 8'b01111111;
  /*# t80_mcode.vhd:279:91 */
  assign n2205 = n2202 | n2204;
  /*# t80_mcode.vhd:288:30 */
  assign n2206 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:289:25 */
  assign n2208 = n2206 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2208)
      1'b1: n2211 = 1'b1;
      default: n2211 = 1'b0;
    endcase
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2208)
      1'b1: n2214 = 1'b1;
      default: n2214 = 1'b0;
    endcase
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2208)
      1'b1: n2216 = n2049;
      default: n2216 = 3'b000;
    endcase
  /*# t80_mcode.vhd:285:17 */
  assign n2218 = ir == 8'b00000110;
  /*# t80_mcode.vhd:285:32 */
  assign n2220 = ir == 8'b00001110;
  /*# t80_mcode.vhd:285:32 */
  assign n2221 = n2218 | n2220;
  /*# t80_mcode.vhd:285:43 */
  assign n2223 = ir == 8'b00010110;
  /*# t80_mcode.vhd:285:43 */
  assign n2224 = n2221 | n2223;
  /*# t80_mcode.vhd:285:54 */
  assign n2226 = ir == 8'b00011110;
  /*# t80_mcode.vhd:285:54 */
  assign n2227 = n2224 | n2226;
  /*# t80_mcode.vhd:285:65 */
  assign n2229 = ir == 8'b00100110;
  /*# t80_mcode.vhd:285:65 */
  assign n2230 = n2227 | n2229;
  /*# t80_mcode.vhd:285:76 */
  assign n2232 = ir == 8'b00101110;
  /*# t80_mcode.vhd:285:76 */
  assign n2233 = n2230 | n2232;
  /*# t80_mcode.vhd:285:87 */
  assign n2235 = ir == 8'b00111110;
  /*# t80_mcode.vhd:285:87 */
  assign n2236 = n2233 | n2235;
  /*# t80_mcode.vhd:298:30 */
  assign n2237 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:299:25 */
  assign n2239 = n2237 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:301:25 */
  assign n2241 = n2237 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:298:25 */
  assign n2242 = {n2241, n2239};
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2242)
      2'b10: n2245 = 1'b1;
      2'b01: n2245 = 1'b0;
      default: n2245 = 1'b0;
    endcase
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2242)
      2'b10: n2247 = n2049;
      2'b01: n2247 = 3'b000;
      default: n2247 = 3'b000;
    endcase
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2242)
      2'b10: n2250 = 3'b111;
      2'b01: n2250 = 3'b010;
      default: n2250 = 3'b111;
    endcase
  /*# t80_mcode.vhd:295:17 */
  assign n2252 = ir == 8'b01000110;
  /*# t80_mcode.vhd:295:32 */
  assign n2254 = ir == 8'b01001110;
  /*# t80_mcode.vhd:295:32 */
  assign n2255 = n2252 | n2254;
  /*# t80_mcode.vhd:295:43 */
  assign n2257 = ir == 8'b01010110;
  /*# t80_mcode.vhd:295:43 */
  assign n2258 = n2255 | n2257;
  /*# t80_mcode.vhd:295:54 */
  assign n2260 = ir == 8'b01011110;
  /*# t80_mcode.vhd:295:54 */
  assign n2261 = n2258 | n2260;
  /*# t80_mcode.vhd:295:65 */
  assign n2263 = ir == 8'b01100110;
  /*# t80_mcode.vhd:295:65 */
  assign n2264 = n2261 | n2263;
  /*# t80_mcode.vhd:295:76 */
  assign n2266 = ir == 8'b01101110;
  /*# t80_mcode.vhd:295:76 */
  assign n2267 = n2264 | n2266;
  /*# t80_mcode.vhd:295:87 */
  assign n2269 = ir == 8'b01111110;
  /*# t80_mcode.vhd:295:87 */
  assign n2270 = n2267 | n2269;
  /*# t80_mcode.vhd:309:30 */
  assign n2271 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:310:25 */
  assign n2274 = n2271 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:314:25 */
  assign n2276 = n2271 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:309:25 */
  assign n2277 = {n2276, n2274};
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2277)
      2'b10: n2279 = 3'b000;
      2'b01: n2279 = n2050;
      default: n2279 = 3'b000;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2277)
      2'b10: n2281 = 1'b0;
      2'b01: n2281 = 1'b0;
      default: n2281 = 1'b0;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2277)
      2'b10: n2284 = 3'b111;
      2'b01: n2284 = 3'b010;
      default: n2284 = 3'b111;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2277)
      2'b10: n2287 = 1'b1;
      2'b01: n2287 = 1'b0;
      default: n2287 = 1'b0;
    endcase
  /*# t80_mcode.vhd:306:17 */
  assign n2289 = ir == 8'b01110000;
  /*# t80_mcode.vhd:306:32 */
  assign n2291 = ir == 8'b01110001;
  /*# t80_mcode.vhd:306:32 */
  assign n2292 = n2289 | n2291;
  /*# t80_mcode.vhd:306:43 */
  assign n2294 = ir == 8'b01110010;
  /*# t80_mcode.vhd:306:43 */
  assign n2295 = n2292 | n2294;
  /*# t80_mcode.vhd:306:54 */
  assign n2297 = ir == 8'b01110011;
  /*# t80_mcode.vhd:306:54 */
  assign n2298 = n2295 | n2297;
  /*# t80_mcode.vhd:306:65 */
  assign n2300 = ir == 8'b01110100;
  /*# t80_mcode.vhd:306:65 */
  assign n2301 = n2298 | n2300;
  /*# t80_mcode.vhd:306:76 */
  assign n2303 = ir == 8'b01110101;
  /*# t80_mcode.vhd:306:76 */
  assign n2304 = n2301 | n2303;
  /*# t80_mcode.vhd:306:87 */
  assign n2306 = ir == 8'b01110111;
  /*# t80_mcode.vhd:306:87 */
  assign n2307 = n2304 | n2306;
  /*# t80_mcode.vhd:321:30 */
  assign n2308 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:322:25 */
  assign n2311 = n2308 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:327:25 */
  assign n2313 = n2308 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:321:25 */
  assign n2314 = {n2313, n2311};
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2314)
      2'b10: n2317 = 1'b0;
      2'b01: n2317 = 1'b1;
      default: n2317 = 1'b0;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2314)
      2'b10: n2319 = 3'b000;
      2'b01: n2319 = n2050;
      default: n2319 = 3'b000;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2314)
      2'b10: n2321 = 1'b0;
      2'b01: n2321 = 1'b0;
      default: n2321 = 1'b0;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2314)
      2'b10: n2324 = 3'b111;
      2'b01: n2324 = 3'b010;
      default: n2324 = 3'b111;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2314)
      2'b10: n2327 = 1'b1;
      2'b01: n2327 = 1'b0;
      default: n2327 = 1'b0;
    endcase
  /*# t80_mcode.vhd:318:17 */
  assign n2329 = ir == 8'b00110110;
  /*# t80_mcode.vhd:334:30 */
  assign n2330 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:335:25 */
  assign n2332 = n2330 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:338:25 */
  assign n2334 = n2330 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:334:25 */
  assign n2335 = {n2334, n2332};
  /*# t80_mcode.vhd:334:25 */
  always @*
    case (n2335)
      2'b10: n2338 = 1'b1;
      2'b01: n2338 = 1'b0;
      default: n2338 = 1'b0;
    endcase
  /*# t80_mcode.vhd:334:25 */
  always @*
    case (n2335)
      2'b10: n2341 = 3'b111;
      2'b01: n2341 = 3'b000;
      default: n2341 = 3'b111;
    endcase
  /*# t80_mcode.vhd:334:25 */
  always @*
    case (n2335)
      2'b10: n2344 = 2'b00;
      2'b01: n2344 = 2'b01;
      default: n2344 = 2'b00;
    endcase
  /*# t80_mcode.vhd:331:17 */
  assign n2346 = ir == 8'b00001010;
  /*# t80_mcode.vhd:345:30 */
  assign n2347 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:346:25 */
  assign n2349 = n2347 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:349:25 */
  assign n2351 = n2347 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:345:25 */
  assign n2352 = {n2351, n2349};
  /*# t80_mcode.vhd:345:25 */
  always @*
    case (n2352)
      2'b10: n2355 = 1'b1;
      2'b01: n2355 = 1'b0;
      default: n2355 = 1'b0;
    endcase
  /*# t80_mcode.vhd:345:25 */
  always @*
    case (n2352)
      2'b10: n2358 = 3'b111;
      2'b01: n2358 = 3'b001;
      default: n2358 = 3'b111;
    endcase
  /*# t80_mcode.vhd:345:25 */
  always @*
    case (n2352)
      2'b10: n2361 = 2'b00;
      2'b01: n2361 = 2'b01;
      default: n2361 = 2'b00;
    endcase
  /*# t80_mcode.vhd:342:17 */
  assign n2363 = ir == 8'b00011010;
  /*# t80_mcode.vhd:368:38 */
  assign n2364 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:369:33 */
  assign n2366 = n2364 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:372:33 */
  assign n2368 = n2364 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:376:33 */
  assign n2370 = n2364 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:368:33 */
  assign n2371 = {n2370, n2368, n2366};
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2371)
      3'b100: n2375 = 1'b0;
      3'b010: n2375 = 1'b1;
      3'b001: n2375 = 1'b1;
      default: n2375 = 1'b0;
    endcase
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2371)
      3'b100: n2378 = 1'b1;
      3'b010: n2378 = 1'b0;
      3'b001: n2378 = 1'b0;
      default: n2378 = 1'b0;
    endcase
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2371)
      3'b100: n2381 = 3'b111;
      3'b010: n2381 = 3'b110;
      3'b001: n2381 = 3'b111;
      default: n2381 = 3'b111;
    endcase
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2371)
      3'b100: n2384 = 1'b0;
      3'b010: n2384 = 1'b0;
      3'b001: n2384 = 1'b1;
      default: n2384 = 1'b0;
    endcase
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2371)
      3'b100: n2387 = 2'b00;
      3'b010: n2387 = 2'b01;
      3'b001: n2387 = 2'b00;
      default: n2387 = 2'b00;
    endcase
  /*# t80_mcode.vhd:353:17 */
  assign n2389 = ir == 8'b00111010;
  /*# t80_mcode.vhd:384:30 */
  assign n2390 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:385:25 */
  assign n2392 = n2390 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:389:25 */
  assign n2394 = n2390 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:384:25 */
  assign n2395 = {n2394, n2392};
  /*# t80_mcode.vhd:384:25 */
  always @*
    case (n2395)
      2'b10: n2398 = 4'b0000;
      2'b01: n2398 = 4'b0111;
      default: n2398 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:384:25 */
  always @*
    case (n2395)
      2'b10: n2401 = 3'b111;
      2'b01: n2401 = 3'b000;
      default: n2401 = 3'b111;
    endcase
  /*# t80_mcode.vhd:384:25 */
  always @*
    case (n2395)
      2'b10: n2404 = 2'b00;
      2'b01: n2404 = 2'b10;
      default: n2404 = 2'b00;
    endcase
  /*# t80_mcode.vhd:384:25 */
  always @*
    case (n2395)
      2'b10: n2407 = 1'b1;
      2'b01: n2407 = 1'b0;
      default: n2407 = 1'b0;
    endcase
  /*# t80_mcode.vhd:381:17 */
  assign n2409 = ir == 8'b00000010;
  /*# t80_mcode.vhd:396:30 */
  assign n2410 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:397:25 */
  assign n2412 = n2410 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:401:25 */
  assign n2414 = n2410 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:396:25 */
  assign n2415 = {n2414, n2412};
  /*# t80_mcode.vhd:396:25 */
  always @*
    case (n2415)
      2'b10: n2418 = 4'b0000;
      2'b01: n2418 = 4'b0111;
      default: n2418 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:396:25 */
  always @*
    case (n2415)
      2'b10: n2421 = 3'b111;
      2'b01: n2421 = 3'b001;
      default: n2421 = 3'b111;
    endcase
  /*# t80_mcode.vhd:396:25 */
  always @*
    case (n2415)
      2'b10: n2424 = 2'b00;
      2'b01: n2424 = 2'b10;
      default: n2424 = 2'b00;
    endcase
  /*# t80_mcode.vhd:396:25 */
  always @*
    case (n2415)
      2'b10: n2427 = 1'b1;
      2'b01: n2427 = 1'b0;
      default: n2427 = 1'b0;
    endcase
  /*# t80_mcode.vhd:393:17 */
  assign n2429 = ir == 8'b00010010;
  /*# t80_mcode.vhd:421:38 */
  assign n2430 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:422:33 */
  assign n2432 = n2430 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:425:33 */
  assign n2434 = n2430 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:430:33 */
  assign n2436 = n2430 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:421:33 */
  assign n2437 = {n2436, n2434, n2432};
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2437)
      3'b100: n2441 = 1'b0;
      3'b010: n2441 = 1'b1;
      3'b001: n2441 = 1'b1;
      default: n2441 = 1'b0;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2437)
      3'b100: n2444 = 4'b0000;
      3'b010: n2444 = 4'b0111;
      3'b001: n2444 = 4'b0000;
      default: n2444 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2437)
      3'b100: n2447 = 3'b111;
      3'b010: n2447 = 3'b110;
      3'b001: n2447 = 3'b111;
      default: n2447 = 3'b111;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2437)
      3'b100: n2450 = 1'b0;
      3'b010: n2450 = 1'b0;
      3'b001: n2450 = 1'b1;
      default: n2450 = 1'b0;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2437)
      3'b100: n2453 = 2'b00;
      3'b010: n2453 = 2'b10;
      3'b001: n2453 = 2'b00;
      default: n2453 = 2'b00;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2437)
      3'b100: n2456 = 1'b1;
      3'b010: n2456 = 1'b0;
      3'b001: n2456 = 1'b0;
      default: n2456 = 1'b0;
    endcase
  /*# t80_mcode.vhd:405:17 */
  assign n2458 = ir == 8'b00110010;
  /*# t80_mcode.vhd:440:30 */
  assign n2459 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:444:42 */
  assign n2461 = n2051 == 2'b11;
  /*# t80_mcode.vhd:444:33 */
  assign n2463 = {n2051, 1'b1};
  /*# t80_mcode.vhd:444:33 */
  assign n2465 = n2461 ? 3'b000 : n2463;
  /*# t80_mcode.vhd:444:33 */
  assign n2468 = n2461 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:441:25 */
  assign n2470 = n2459 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:453:42 */
  assign n2472 = n2051 == 2'b11;
  /*# t80_mcode.vhd:453:33 */
  assign n2474 = {n2051, 1'b0};
  /*# t80_mcode.vhd:453:33 */
  assign n2476 = n2472 ? 3'b001 : n2474;
  /*# t80_mcode.vhd:453:33 */
  assign n2479 = n2472 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:450:25 */
  assign n2481 = n2459 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:440:25 */
  assign n2482 = {n2481, n2470};
  /*# t80_mcode.vhd:440:25 */
  always @*
    case (n2482)
      2'b10: n2486 = 1'b1;
      2'b01: n2486 = 1'b1;
      default: n2486 = 1'b0;
    endcase
  /*# t80_mcode.vhd:440:25 */
  always @*
    case (n2482)
      2'b10: n2490 = 1'b1;
      2'b01: n2490 = 1'b1;
      default: n2490 = 1'b0;
    endcase
  /*# t80_mcode.vhd:440:25 */
  always @*
    case (n2482)
      2'b10: n2492 = n2476;
      2'b01: n2492 = n2465;
      default: n2492 = 3'b000;
    endcase
  /*# t80_mcode.vhd:440:25 */
  always @*
    case (n2482)
      2'b10: n2494 = n2479;
      2'b01: n2494 = n2468;
      default: n2494 = 1'b0;
    endcase
  /*# t80_mcode.vhd:437:17 */
  assign n2496 = ir == 8'b00000001;
  /*# t80_mcode.vhd:437:32 */
  assign n2498 = ir == 8'b00010001;
  /*# t80_mcode.vhd:437:32 */
  assign n2499 = n2496 | n2498;
  /*# t80_mcode.vhd:437:43 */
  assign n2501 = ir == 8'b00100001;
  /*# t80_mcode.vhd:437:43 */
  assign n2502 = n2499 | n2501;
  /*# t80_mcode.vhd:437:54 */
  assign n2504 = ir == 8'b00110001;
  /*# t80_mcode.vhd:437:54 */
  assign n2505 = n2502 | n2504;
  /*# t80_mcode.vhd:476:38 */
  assign n2506 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:477:33 */
  assign n2508 = n2506 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:480:33 */
  assign n2510 = n2506 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:484:33 */
  assign n2513 = n2506 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:489:33 */
  assign n2516 = n2506 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:476:33 */
  assign n2517 = {n2516, n2513, n2510, n2508};
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2517)
      4'b1000: n2521 = 1'b0;
      4'b0100: n2521 = 1'b0;
      4'b0010: n2521 = 1'b1;
      4'b0001: n2521 = 1'b1;
      default: n2521 = 1'b0;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2517)
      4'b1000: n2524 = 1'b0;
      4'b0100: n2524 = 1'b1;
      4'b0010: n2524 = 1'b0;
      4'b0001: n2524 = 1'b0;
      default: n2524 = 1'b0;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2517)
      4'b1000: n2528 = 1'b1;
      4'b0100: n2528 = 1'b1;
      4'b0010: n2528 = 1'b0;
      4'b0001: n2528 = 1'b0;
      default: n2528 = 1'b0;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2517)
      4'b1000: n2530 = 3'b100;
      4'b0100: n2530 = 3'b101;
      4'b0010: n2530 = 3'b000;
      4'b0001: n2530 = 3'b000;
      default: n2530 = 3'b000;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2517)
      4'b1000: n2534 = 3'b111;
      4'b0100: n2534 = 3'b110;
      4'b0010: n2534 = 3'b110;
      4'b0001: n2534 = 3'b111;
      default: n2534 = 3'b111;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2517)
      4'b1000: n2537 = 1'b0;
      4'b0100: n2537 = 1'b0;
      4'b0010: n2537 = 1'b0;
      4'b0001: n2537 = 1'b1;
      default: n2537 = 1'b0;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2517)
      4'b1000: n2540 = 1'b0;
      4'b0100: n2540 = 1'b0;
      4'b0010: n2540 = 1'b1;
      4'b0001: n2540 = 1'b0;
      default: n2540 = 1'b0;
    endcase
  /*# t80_mcode.vhd:461:17 */
  assign n2542 = ir == 8'b00101010;
  /*# t80_mcode.vhd:511:38 */
  assign n2543 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:512:33 */
  assign n2545 = n2543 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:515:33 */
  assign n2547 = n2543 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:520:33 */
  assign n2549 = n2543 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:525:33 */
  assign n2551 = n2543 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:511:33 */
  assign n2552 = {n2551, n2549, n2547, n2545};
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2552)
      4'b1000: n2556 = 1'b0;
      4'b0100: n2556 = 1'b0;
      4'b0010: n2556 = 1'b1;
      4'b0001: n2556 = 1'b1;
      default: n2556 = 1'b0;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2552)
      4'b1000: n2559 = 1'b0;
      4'b0100: n2559 = 1'b1;
      4'b0010: n2559 = 1'b0;
      4'b0001: n2559 = 1'b0;
      default: n2559 = 1'b0;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2552)
      4'b1000: n2563 = 4'b0000;
      4'b0100: n2563 = 4'b0100;
      4'b0010: n2563 = 4'b0101;
      4'b0001: n2563 = 4'b0000;
      default: n2563 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2552)
      4'b1000: n2567 = 3'b111;
      4'b0100: n2567 = 3'b110;
      4'b0010: n2567 = 3'b110;
      4'b0001: n2567 = 3'b111;
      default: n2567 = 3'b111;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2552)
      4'b1000: n2570 = 1'b0;
      4'b0100: n2570 = 1'b0;
      4'b0010: n2570 = 1'b0;
      4'b0001: n2570 = 1'b1;
      default: n2570 = 1'b0;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2552)
      4'b1000: n2573 = 1'b0;
      4'b0100: n2573 = 1'b0;
      4'b0010: n2573 = 1'b1;
      4'b0001: n2573 = 1'b0;
      default: n2573 = 1'b0;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2552)
      4'b1000: n2577 = 1'b1;
      4'b0100: n2577 = 1'b1;
      4'b0010: n2577 = 1'b0;
      4'b0001: n2577 = 1'b0;
      default: n2577 = 1'b0;
    endcase
  /*# t80_mcode.vhd:495:17 */
  assign n2579 = ir == 8'b00100010;
  /*# t80_mcode.vhd:530:17 */
  assign n2581 = ir == 8'b11111001;
  /*# t80_mcode.vhd:537:30 */
  assign n2582 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:542:42 */
  assign n2584 = n2051 == 2'b11;
  /*# t80_mcode.vhd:542:33 */
  assign n2587 = {1'b0, n2051, 1'b0};
  /*# t80_mcode.vhd:542:33 */
  assign n2589 = n2584 ? 4'b0111 : n2587;
  /*# t80_mcode.vhd:538:25 */
  assign n2591 = n2582 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:552:42 */
  assign n2593 = n2051 == 2'b11;
  /*# t80_mcode.vhd:552:33 */
  assign n2596 = {1'b0, n2051, 1'b1};
  /*# t80_mcode.vhd:552:33 */
  assign n2598 = n2593 ? 4'b1011 : n2596;
  /*# t80_mcode.vhd:549:25 */
  assign n2600 = n2582 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:560:25 */
  assign n2602 = n2582 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:537:25 */
  assign n2603 = {n2602, n2600, n2591};
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2603)
      3'b100: n2605 = n2056;
      3'b010: n2605 = n2056;
      3'b001: n2605 = 3'b101;
      default: n2605 = n2056;
    endcase
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2603)
      3'b100: n2609 = 4'b0000;
      3'b010: n2609 = 4'b1111;
      3'b001: n2609 = 4'b1111;
      default: n2609 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2603)
      3'b100: n2611 = 4'b0000;
      3'b010: n2611 = n2598;
      3'b001: n2611 = n2589;
      default: n2611 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2603)
      3'b100: n2615 = 3'b111;
      3'b010: n2615 = 3'b101;
      3'b001: n2615 = 3'b101;
      default: n2615 = 3'b111;
    endcase
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2603)
      3'b100: n2619 = 1'b1;
      3'b010: n2619 = 1'b1;
      3'b001: n2619 = 1'b0;
      default: n2619 = 1'b0;
    endcase
  /*# t80_mcode.vhd:534:17 */
  assign n2621 = ir == 8'b11000101;
  /*# t80_mcode.vhd:534:32 */
  assign n2623 = ir == 8'b11010101;
  /*# t80_mcode.vhd:534:32 */
  assign n2624 = n2621 | n2623;
  /*# t80_mcode.vhd:534:43 */
  assign n2626 = ir == 8'b11100101;
  /*# t80_mcode.vhd:534:43 */
  assign n2627 = n2624 | n2626;
  /*# t80_mcode.vhd:534:54 */
  assign n2629 = ir == 8'b11110101;
  /*# t80_mcode.vhd:534:54 */
  assign n2630 = n2627 | n2629;
  /*# t80_mcode.vhd:567:30 */
  assign n2631 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:568:25 */
  assign n2633 = n2631 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:574:42 */
  assign n2635 = n2051 == 2'b11;
  /*# t80_mcode.vhd:574:33 */
  assign n2637 = {n2051, 1'b1};
  /*# t80_mcode.vhd:574:33 */
  assign n2639 = n2635 ? 3'b011 : n2637;
  /*# t80_mcode.vhd:574:33 */
  assign n2642 = n2635 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:570:25 */
  assign n2644 = n2631 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:583:42 */
  assign n2646 = n2051 == 2'b11;
  /*# t80_mcode.vhd:583:33 */
  assign n2648 = {n2051, 1'b0};
  /*# t80_mcode.vhd:583:33 */
  assign n2650 = n2646 ? 3'b111 : n2648;
  /*# t80_mcode.vhd:583:33 */
  assign n2653 = n2646 ? 1'b0 : 1'b0;
  /*# t80_mcode.vhd:580:25 */
  assign n2655 = n2631 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:567:25 */
  assign n2656 = {n2655, n2644, n2633};
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2656)
      3'b100: n2660 = 4'b0111;
      3'b010: n2660 = 4'b0111;
      3'b001: n2660 = 4'b0000;
      default: n2660 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2656)
      3'b100: n2664 = 1'b1;
      3'b010: n2664 = 1'b1;
      3'b001: n2664 = 1'b0;
      default: n2664 = 1'b0;
    endcase
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2656)
      3'b100: n2666 = n2650;
      3'b010: n2666 = n2639;
      3'b001: n2666 = 3'b000;
      default: n2666 = 3'b000;
    endcase
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2656)
      3'b100: n2668 = n2653;
      3'b010: n2668 = n2642;
      3'b001: n2668 = 1'b0;
      default: n2668 = 1'b0;
    endcase
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2656)
      3'b100: n2672 = 3'b111;
      3'b010: n2672 = 3'b101;
      3'b001: n2672 = 3'b101;
      default: n2672 = 3'b111;
    endcase
  /*# t80_mcode.vhd:564:17 */
  assign n2674 = ir == 8'b11000001;
  /*# t80_mcode.vhd:564:32 */
  assign n2676 = ir == 8'b11010001;
  /*# t80_mcode.vhd:564:32 */
  assign n2677 = n2674 | n2676;
  /*# t80_mcode.vhd:564:43 */
  assign n2679 = ir == 8'b11100001;
  /*# t80_mcode.vhd:564:43 */
  assign n2680 = n2677 | n2679;
  /*# t80_mcode.vhd:564:54 */
  assign n2682 = ir == 8'b11110001;
  /*# t80_mcode.vhd:564:54 */
  assign n2683 = n2680 | n2682;
  /*# t80_mcode.vhd:593:17 */
  assign n2685 = ir == 8'b11101011;
  /*# t80_mcode.vhd:598:17 */
  assign n2687 = ir == 8'b00001000;
  /*# t80_mcode.vhd:624:17 */
  assign n2689 = ir == 8'b11011001;
  /*# t80_mcode.vhd:650:38 */
  assign n2690 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:651:33 */
  assign n2692 = n2690 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:653:33 */
  assign n2694 = n2690 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:659:33 */
  assign n2696 = n2690 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:664:33 */
  assign n2698 = n2690 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:670:33 */
  assign n2700 = n2690 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:650:33 */
  assign n2701 = {n2700, n2698, n2696, n2694, n2692};
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2701)
      5'b10000: n2704 = 3'b101;
      5'b01000: n2704 = n2056;
      5'b00100: n2704 = 3'b100;
      5'b00010: n2704 = n2056;
      5'b00001: n2704 = n2056;
      default: n2704 = n2056;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2701)
      5'b10000: n2708 = 4'b1111;
      5'b01000: n2708 = 4'b0000;
      5'b00100: n2708 = 4'b0111;
      5'b00010: n2708 = 4'b0000;
      5'b00001: n2708 = 4'b0000;
      default: n2708 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2701)
      5'b10000: n2712 = 1'b0;
      5'b01000: n2712 = 1'b1;
      5'b00100: n2712 = 1'b0;
      5'b00010: n2712 = 1'b1;
      5'b00001: n2712 = 1'b0;
      default: n2712 = 1'b0;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2701)
      5'b10000: n2716 = 4'b0000;
      5'b01000: n2716 = 4'b0100;
      5'b00100: n2716 = 4'b0000;
      5'b00010: n2716 = 4'b0101;
      5'b00001: n2716 = 4'b0000;
      default: n2716 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2701)
      5'b10000: n2720 = 4'b0000;
      5'b01000: n2720 = 4'b0100;
      5'b00100: n2720 = 4'b0000;
      5'b00010: n2720 = 4'b0101;
      5'b00001: n2720 = 4'b0000;
      default: n2720 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2701)
      5'b10000: n2726 = 3'b111;
      5'b01000: n2726 = 3'b101;
      5'b00100: n2726 = 3'b101;
      5'b00010: n2726 = 3'b101;
      5'b00001: n2726 = 3'b101;
      default: n2726 = 3'b111;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2701)
      5'b10000: n2729 = 1'b0;
      5'b01000: n2729 = 1'b0;
      5'b00100: n2729 = 1'b0;
      5'b00010: n2729 = 1'b1;
      5'b00001: n2729 = 1'b0;
      default: n2729 = 1'b0;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2701)
      5'b10000: n2732 = 1'b0;
      5'b01000: n2732 = 1'b1;
      5'b00100: n2732 = 1'b0;
      5'b00010: n2732 = 1'b0;
      5'b00001: n2732 = 1'b0;
      default: n2732 = 1'b0;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2701)
      5'b10000: n2736 = 1'b1;
      5'b01000: n2736 = 1'b0;
      5'b00100: n2736 = 1'b1;
      5'b00010: n2736 = 1'b0;
      5'b00001: n2736 = 1'b0;
      default: n2736 = 1'b0;
    endcase
  /*# t80_mcode.vhd:646:17 */
  assign n2738 = ir == 8'b11100011;
  /*# t80_mcode.vhd:679:17 */
  assign n2741 = ir == 8'b10000000;
  /*# t80_mcode.vhd:679:32 */
  assign n2743 = ir == 8'b10000001;
  /*# t80_mcode.vhd:679:32 */
  assign n2744 = n2741 | n2743;
  /*# t80_mcode.vhd:679:43 */
  assign n2746 = ir == 8'b10000010;
  /*# t80_mcode.vhd:679:43 */
  assign n2747 = n2744 | n2746;
  /*# t80_mcode.vhd:679:54 */
  assign n2749 = ir == 8'b10000011;
  /*# t80_mcode.vhd:679:54 */
  assign n2750 = n2747 | n2749;
  /*# t80_mcode.vhd:679:65 */
  assign n2752 = ir == 8'b10000100;
  /*# t80_mcode.vhd:679:65 */
  assign n2753 = n2750 | n2752;
  /*# t80_mcode.vhd:679:76 */
  assign n2755 = ir == 8'b10000101;
  /*# t80_mcode.vhd:679:76 */
  assign n2756 = n2753 | n2755;
  /*# t80_mcode.vhd:679:87 */
  assign n2758 = ir == 8'b10000111;
  /*# t80_mcode.vhd:679:87 */
  assign n2759 = n2756 | n2758;
  /*# t80_mcode.vhd:680:25 */
  assign n2761 = ir == 8'b10001000;
  /*# t80_mcode.vhd:680:25 */
  assign n2762 = n2759 | n2761;
  /*# t80_mcode.vhd:680:36 */
  assign n2764 = ir == 8'b10001001;
  /*# t80_mcode.vhd:680:36 */
  assign n2765 = n2762 | n2764;
  /*# t80_mcode.vhd:680:47 */
  assign n2767 = ir == 8'b10001010;
  /*# t80_mcode.vhd:680:47 */
  assign n2768 = n2765 | n2767;
  /*# t80_mcode.vhd:680:58 */
  assign n2770 = ir == 8'b10001011;
  /*# t80_mcode.vhd:680:58 */
  assign n2771 = n2768 | n2770;
  /*# t80_mcode.vhd:680:69 */
  assign n2773 = ir == 8'b10001100;
  /*# t80_mcode.vhd:680:69 */
  assign n2774 = n2771 | n2773;
  /*# t80_mcode.vhd:680:80 */
  assign n2776 = ir == 8'b10001101;
  /*# t80_mcode.vhd:680:80 */
  assign n2777 = n2774 | n2776;
  /*# t80_mcode.vhd:680:91 */
  assign n2779 = ir == 8'b10001111;
  /*# t80_mcode.vhd:680:91 */
  assign n2780 = n2777 | n2779;
  /*# t80_mcode.vhd:681:25 */
  assign n2782 = ir == 8'b10010000;
  /*# t80_mcode.vhd:681:25 */
  assign n2783 = n2780 | n2782;
  /*# t80_mcode.vhd:681:36 */
  assign n2785 = ir == 8'b10010001;
  /*# t80_mcode.vhd:681:36 */
  assign n2786 = n2783 | n2785;
  /*# t80_mcode.vhd:681:47 */
  assign n2788 = ir == 8'b10010010;
  /*# t80_mcode.vhd:681:47 */
  assign n2789 = n2786 | n2788;
  /*# t80_mcode.vhd:681:58 */
  assign n2791 = ir == 8'b10010011;
  /*# t80_mcode.vhd:681:58 */
  assign n2792 = n2789 | n2791;
  /*# t80_mcode.vhd:681:69 */
  assign n2794 = ir == 8'b10010100;
  /*# t80_mcode.vhd:681:69 */
  assign n2795 = n2792 | n2794;
  /*# t80_mcode.vhd:681:80 */
  assign n2797 = ir == 8'b10010101;
  /*# t80_mcode.vhd:681:80 */
  assign n2798 = n2795 | n2797;
  /*# t80_mcode.vhd:681:91 */
  assign n2800 = ir == 8'b10010111;
  /*# t80_mcode.vhd:681:91 */
  assign n2801 = n2798 | n2800;
  /*# t80_mcode.vhd:682:25 */
  assign n2803 = ir == 8'b10011000;
  /*# t80_mcode.vhd:682:25 */
  assign n2804 = n2801 | n2803;
  /*# t80_mcode.vhd:682:36 */
  assign n2806 = ir == 8'b10011001;
  /*# t80_mcode.vhd:682:36 */
  assign n2807 = n2804 | n2806;
  /*# t80_mcode.vhd:682:47 */
  assign n2809 = ir == 8'b10011010;
  /*# t80_mcode.vhd:682:47 */
  assign n2810 = n2807 | n2809;
  /*# t80_mcode.vhd:682:58 */
  assign n2812 = ir == 8'b10011011;
  /*# t80_mcode.vhd:682:58 */
  assign n2813 = n2810 | n2812;
  /*# t80_mcode.vhd:682:69 */
  assign n2815 = ir == 8'b10011100;
  /*# t80_mcode.vhd:682:69 */
  assign n2816 = n2813 | n2815;
  /*# t80_mcode.vhd:682:80 */
  assign n2818 = ir == 8'b10011101;
  /*# t80_mcode.vhd:682:80 */
  assign n2819 = n2816 | n2818;
  /*# t80_mcode.vhd:682:91 */
  assign n2821 = ir == 8'b10011111;
  /*# t80_mcode.vhd:682:91 */
  assign n2822 = n2819 | n2821;
  /*# t80_mcode.vhd:683:25 */
  assign n2824 = ir == 8'b10100000;
  /*# t80_mcode.vhd:683:25 */
  assign n2825 = n2822 | n2824;
  /*# t80_mcode.vhd:683:36 */
  assign n2827 = ir == 8'b10100001;
  /*# t80_mcode.vhd:683:36 */
  assign n2828 = n2825 | n2827;
  /*# t80_mcode.vhd:683:47 */
  assign n2830 = ir == 8'b10100010;
  /*# t80_mcode.vhd:683:47 */
  assign n2831 = n2828 | n2830;
  /*# t80_mcode.vhd:683:58 */
  assign n2833 = ir == 8'b10100011;
  /*# t80_mcode.vhd:683:58 */
  assign n2834 = n2831 | n2833;
  /*# t80_mcode.vhd:683:69 */
  assign n2836 = ir == 8'b10100100;
  /*# t80_mcode.vhd:683:69 */
  assign n2837 = n2834 | n2836;
  /*# t80_mcode.vhd:683:80 */
  assign n2839 = ir == 8'b10100101;
  /*# t80_mcode.vhd:683:80 */
  assign n2840 = n2837 | n2839;
  /*# t80_mcode.vhd:683:91 */
  assign n2842 = ir == 8'b10100111;
  /*# t80_mcode.vhd:683:91 */
  assign n2843 = n2840 | n2842;
  /*# t80_mcode.vhd:684:25 */
  assign n2845 = ir == 8'b10101000;
  /*# t80_mcode.vhd:684:25 */
  assign n2846 = n2843 | n2845;
  /*# t80_mcode.vhd:684:36 */
  assign n2848 = ir == 8'b10101001;
  /*# t80_mcode.vhd:684:36 */
  assign n2849 = n2846 | n2848;
  /*# t80_mcode.vhd:684:47 */
  assign n2851 = ir == 8'b10101010;
  /*# t80_mcode.vhd:684:47 */
  assign n2852 = n2849 | n2851;
  /*# t80_mcode.vhd:684:58 */
  assign n2854 = ir == 8'b10101011;
  /*# t80_mcode.vhd:684:58 */
  assign n2855 = n2852 | n2854;
  /*# t80_mcode.vhd:684:69 */
  assign n2857 = ir == 8'b10101100;
  /*# t80_mcode.vhd:684:69 */
  assign n2858 = n2855 | n2857;
  /*# t80_mcode.vhd:684:80 */
  assign n2860 = ir == 8'b10101101;
  /*# t80_mcode.vhd:684:80 */
  assign n2861 = n2858 | n2860;
  /*# t80_mcode.vhd:684:91 */
  assign n2863 = ir == 8'b10101111;
  /*# t80_mcode.vhd:684:91 */
  assign n2864 = n2861 | n2863;
  /*# t80_mcode.vhd:685:25 */
  assign n2866 = ir == 8'b10110000;
  /*# t80_mcode.vhd:685:25 */
  assign n2867 = n2864 | n2866;
  /*# t80_mcode.vhd:685:36 */
  assign n2869 = ir == 8'b10110001;
  /*# t80_mcode.vhd:685:36 */
  assign n2870 = n2867 | n2869;
  /*# t80_mcode.vhd:685:47 */
  assign n2872 = ir == 8'b10110010;
  /*# t80_mcode.vhd:685:47 */
  assign n2873 = n2870 | n2872;
  /*# t80_mcode.vhd:685:58 */
  assign n2875 = ir == 8'b10110011;
  /*# t80_mcode.vhd:685:58 */
  assign n2876 = n2873 | n2875;
  /*# t80_mcode.vhd:685:69 */
  assign n2878 = ir == 8'b10110100;
  /*# t80_mcode.vhd:685:69 */
  assign n2879 = n2876 | n2878;
  /*# t80_mcode.vhd:685:80 */
  assign n2881 = ir == 8'b10110101;
  /*# t80_mcode.vhd:685:80 */
  assign n2882 = n2879 | n2881;
  /*# t80_mcode.vhd:685:91 */
  assign n2884 = ir == 8'b10110111;
  /*# t80_mcode.vhd:685:91 */
  assign n2885 = n2882 | n2884;
  /*# t80_mcode.vhd:686:25 */
  assign n2887 = ir == 8'b10111000;
  /*# t80_mcode.vhd:686:25 */
  assign n2888 = n2885 | n2887;
  /*# t80_mcode.vhd:686:36 */
  assign n2890 = ir == 8'b10111001;
  /*# t80_mcode.vhd:686:36 */
  assign n2891 = n2888 | n2890;
  /*# t80_mcode.vhd:686:47 */
  assign n2893 = ir == 8'b10111010;
  /*# t80_mcode.vhd:686:47 */
  assign n2894 = n2891 | n2893;
  /*# t80_mcode.vhd:686:58 */
  assign n2896 = ir == 8'b10111011;
  /*# t80_mcode.vhd:686:58 */
  assign n2897 = n2894 | n2896;
  /*# t80_mcode.vhd:686:69 */
  assign n2899 = ir == 8'b10111100;
  /*# t80_mcode.vhd:686:69 */
  assign n2900 = n2897 | n2899;
  /*# t80_mcode.vhd:686:80 */
  assign n2902 = ir == 8'b10111101;
  /*# t80_mcode.vhd:686:80 */
  assign n2903 = n2900 | n2902;
  /*# t80_mcode.vhd:686:91 */
  assign n2905 = ir == 8'b10111111;
  /*# t80_mcode.vhd:686:91 */
  assign n2906 = n2903 | n2905;
  /*# t80_mcode.vhd:709:30 */
  assign n2907 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:710:25 */
  assign n2909 = n2907 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:712:25 */
  assign n2912 = n2907 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:709:25 */
  assign n2913 = {n2912, n2909};
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2913)
      2'b10: n2916 = 1'b1;
      2'b01: n2916 = 1'b0;
      default: n2916 = 1'b0;
    endcase
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2913)
      2'b10: n2918 = 3'b111;
      2'b01: n2918 = 3'b000;
      default: n2918 = 3'b000;
    endcase
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2913)
      2'b10: n2920 = n2050;
      2'b01: n2920 = 3'b000;
      default: n2920 = 3'b000;
    endcase
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2913)
      2'b10: n2923 = 1'b1;
      2'b01: n2923 = 1'b0;
      default: n2923 = 1'b0;
    endcase
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2913)
      2'b10: n2926 = 3'b111;
      2'b01: n2926 = 3'b010;
      default: n2926 = 3'b111;
    endcase
  /*# t80_mcode.vhd:699:17 */
  assign n2928 = ir == 8'b10000110;
  /*# t80_mcode.vhd:699:32 */
  assign n2930 = ir == 8'b10001110;
  /*# t80_mcode.vhd:699:32 */
  assign n2931 = n2928 | n2930;
  /*# t80_mcode.vhd:699:43 */
  assign n2933 = ir == 8'b10010110;
  /*# t80_mcode.vhd:699:43 */
  assign n2934 = n2931 | n2933;
  /*# t80_mcode.vhd:699:54 */
  assign n2936 = ir == 8'b10011110;
  /*# t80_mcode.vhd:699:54 */
  assign n2937 = n2934 | n2936;
  /*# t80_mcode.vhd:699:65 */
  assign n2939 = ir == 8'b10100110;
  /*# t80_mcode.vhd:699:65 */
  assign n2940 = n2937 | n2939;
  /*# t80_mcode.vhd:699:76 */
  assign n2942 = ir == 8'b10101110;
  /*# t80_mcode.vhd:699:76 */
  assign n2943 = n2940 | n2942;
  /*# t80_mcode.vhd:699:87 */
  assign n2945 = ir == 8'b10110110;
  /*# t80_mcode.vhd:699:87 */
  assign n2946 = n2943 | n2945;
  /*# t80_mcode.vhd:699:98 */
  assign n2948 = ir == 8'b10111110;
  /*# t80_mcode.vhd:699:98 */
  assign n2949 = n2946 | n2948;
  /*# t80_mcode.vhd:729:35 */
  assign n2951 = mcycle == 3'b010;
  /*# t80_mcode.vhd:729:25 */
  assign n2955 = n2951 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:729:25 */
  assign n2958 = n2951 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:729:25 */
  assign n2960 = n2951 ? 3'b111 : 3'b000;
  /*# t80_mcode.vhd:729:25 */
  assign n2962 = n2951 ? n2050 : 3'b000;
  /*# t80_mcode.vhd:729:25 */
  assign n2965 = n2951 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:719:17 */
  assign n2967 = ir == 8'b11000110;
  /*# t80_mcode.vhd:719:32 */
  assign n2969 = ir == 8'b11001110;
  /*# t80_mcode.vhd:719:32 */
  assign n2970 = n2967 | n2969;
  /*# t80_mcode.vhd:719:43 */
  assign n2972 = ir == 8'b11010110;
  /*# t80_mcode.vhd:719:43 */
  assign n2973 = n2970 | n2972;
  /*# t80_mcode.vhd:719:54 */
  assign n2975 = ir == 8'b11011110;
  /*# t80_mcode.vhd:719:54 */
  assign n2976 = n2973 | n2975;
  /*# t80_mcode.vhd:719:65 */
  assign n2978 = ir == 8'b11100110;
  /*# t80_mcode.vhd:719:65 */
  assign n2979 = n2976 | n2978;
  /*# t80_mcode.vhd:719:76 */
  assign n2981 = ir == 8'b11101110;
  /*# t80_mcode.vhd:719:76 */
  assign n2982 = n2979 | n2981;
  /*# t80_mcode.vhd:719:87 */
  assign n2984 = ir == 8'b11110110;
  /*# t80_mcode.vhd:719:87 */
  assign n2985 = n2982 | n2984;
  /*# t80_mcode.vhd:719:98 */
  assign n2987 = ir == 8'b11111110;
  /*# t80_mcode.vhd:719:98 */
  assign n2988 = n2985 | n2987;
  /*# t80_mcode.vhd:736:17 */
  assign n2990 = ir == 8'b00000100;
  /*# t80_mcode.vhd:736:32 */
  assign n2992 = ir == 8'b00001100;
  /*# t80_mcode.vhd:736:32 */
  assign n2993 = n2990 | n2992;
  /*# t80_mcode.vhd:736:43 */
  assign n2995 = ir == 8'b00010100;
  /*# t80_mcode.vhd:736:43 */
  assign n2996 = n2993 | n2995;
  /*# t80_mcode.vhd:736:54 */
  assign n2998 = ir == 8'b00011100;
  /*# t80_mcode.vhd:736:54 */
  assign n2999 = n2996 | n2998;
  /*# t80_mcode.vhd:736:65 */
  assign n3001 = ir == 8'b00100100;
  /*# t80_mcode.vhd:736:65 */
  assign n3002 = n2999 | n3001;
  /*# t80_mcode.vhd:736:76 */
  assign n3004 = ir == 8'b00101100;
  /*# t80_mcode.vhd:736:76 */
  assign n3005 = n3002 | n3004;
  /*# t80_mcode.vhd:736:87 */
  assign n3007 = ir == 8'b00111100;
  /*# t80_mcode.vhd:736:87 */
  assign n3008 = n3005 | n3007;
  /*# t80_mcode.vhd:747:30 */
  assign n3009 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:748:25 */
  assign n3011 = n3009 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:750:25 */
  assign n3013 = n3009 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:759:25 */
  assign n3015 = n3009 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:747:25 */
  assign n3016 = {n3015, n3013, n3011};
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3016)
      3'b100: n3018 = n2056;
      3'b010: n3018 = 3'b100;
      3'b001: n3018 = n2056;
      default: n3018 = n2056;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3016)
      3'b100: n3021 = 1'b0;
      3'b010: n3021 = 1'b1;
      3'b001: n3021 = 1'b0;
      default: n3021 = 1'b0;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3016)
      3'b100: n3023 = 3'b000;
      3'b010: n3023 = n2049;
      3'b001: n3023 = 3'b000;
      default: n3023 = 3'b000;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3016)
      3'b100: n3026 = 4'b0000;
      3'b010: n3026 = 4'b1010;
      3'b001: n3026 = 4'b0000;
      default: n3026 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3016)
      3'b100: n3028 = n2059;
      3'b010: n3028 = 4'b0000;
      3'b001: n3028 = n2059;
      default: n3028 = n2059;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3016)
      3'b100: n3031 = 1'b0;
      3'b010: n3031 = 1'b1;
      3'b001: n3031 = 1'b0;
      default: n3031 = 1'b0;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3016)
      3'b100: n3034 = 1'b0;
      3'b010: n3034 = 1'b1;
      3'b001: n3034 = 1'b0;
      default: n3034 = 1'b0;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3016)
      3'b100: n3038 = 3'b111;
      3'b010: n3038 = 3'b010;
      3'b001: n3038 = 3'b010;
      default: n3038 = 3'b111;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n3016)
      3'b100: n3041 = 1'b1;
      3'b010: n3041 = 1'b0;
      3'b001: n3041 = 1'b0;
      default: n3041 = 1'b0;
    endcase
  /*# t80_mcode.vhd:744:17 */
  assign n3043 = ir == 8'b00110100;
  /*# t80_mcode.vhd:763:17 */
  assign n3045 = ir == 8'b00000101;
  /*# t80_mcode.vhd:763:32 */
  assign n3047 = ir == 8'b00001101;
  /*# t80_mcode.vhd:763:32 */
  assign n3048 = n3045 | n3047;
  /*# t80_mcode.vhd:763:43 */
  assign n3050 = ir == 8'b00010101;
  /*# t80_mcode.vhd:763:43 */
  assign n3051 = n3048 | n3050;
  /*# t80_mcode.vhd:763:54 */
  assign n3053 = ir == 8'b00011101;
  /*# t80_mcode.vhd:763:54 */
  assign n3054 = n3051 | n3053;
  /*# t80_mcode.vhd:763:65 */
  assign n3056 = ir == 8'b00100101;
  /*# t80_mcode.vhd:763:65 */
  assign n3057 = n3054 | n3056;
  /*# t80_mcode.vhd:763:76 */
  assign n3059 = ir == 8'b00101101;
  /*# t80_mcode.vhd:763:76 */
  assign n3060 = n3057 | n3059;
  /*# t80_mcode.vhd:763:87 */
  assign n3062 = ir == 8'b00111101;
  /*# t80_mcode.vhd:763:87 */
  assign n3063 = n3060 | n3062;
  /*# t80_mcode.vhd:774:30 */
  assign n3064 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:775:25 */
  assign n3066 = n3064 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:777:25 */
  assign n3068 = n3064 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:786:25 */
  assign n3070 = n3064 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:774:25 */
  assign n3071 = {n3070, n3068, n3066};
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3071)
      3'b100: n3073 = n2056;
      3'b010: n3073 = 3'b100;
      3'b001: n3073 = n2056;
      default: n3073 = n2056;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3071)
      3'b100: n3076 = 1'b0;
      3'b010: n3076 = 1'b1;
      3'b001: n3076 = 1'b0;
      default: n3076 = 1'b0;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3071)
      3'b100: n3078 = 3'b000;
      3'b010: n3078 = n2049;
      3'b001: n3078 = 3'b000;
      default: n3078 = 3'b000;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3071)
      3'b100: n3081 = 4'b0000;
      3'b010: n3081 = 4'b1010;
      3'b001: n3081 = 4'b0000;
      default: n3081 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3071)
      3'b100: n3083 = n2059;
      3'b010: n3083 = 4'b0010;
      3'b001: n3083 = n2059;
      default: n3083 = n2059;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3071)
      3'b100: n3086 = 1'b0;
      3'b010: n3086 = 1'b1;
      3'b001: n3086 = 1'b0;
      default: n3086 = 1'b0;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3071)
      3'b100: n3089 = 1'b0;
      3'b010: n3089 = 1'b1;
      3'b001: n3089 = 1'b0;
      default: n3089 = 1'b0;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3071)
      3'b100: n3093 = 3'b111;
      3'b010: n3093 = 3'b010;
      3'b001: n3093 = 3'b010;
      default: n3093 = 3'b111;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3071)
      3'b100: n3096 = 1'b1;
      3'b010: n3096 = 1'b0;
      3'b001: n3096 = 1'b0;
      default: n3096 = 1'b0;
    endcase
  /*# t80_mcode.vhd:771:17 */
  assign n3098 = ir == 8'b00110101;
  /*# t80_mcode.vhd:792:17 */
  assign n3101 = ir == 8'b00100111;
  /*# t80_mcode.vhd:798:17 */
  assign n3103 = ir == 8'b00101111;
  /*# t80_mcode.vhd:801:17 */
  assign n3105 = ir == 8'b00111111;
  /*# t80_mcode.vhd:804:17 */
  assign n3107 = ir == 8'b00110111;
  /*# t80_mcode.vhd:811:38 */
  assign n3108 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:812:33 */
  assign n3110 = n3108 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:817:33 */
  assign n3112 = n3108 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:822:33 */
  assign n3114 = n3108 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:811:33 */
  assign n3115 = {n3114, n3112, n3110};
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3115)
      3'b100: n3117 = n2056;
      3'b010: n3117 = n2056;
      3'b001: n3117 = 3'b101;
      default: n3117 = n2056;
    endcase
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3115)
      3'b100: n3121 = 4'b0000;
      3'b010: n3121 = 4'b1111;
      3'b001: n3121 = 4'b1111;
      default: n3121 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3115)
      3'b100: n3125 = 4'b0000;
      3'b010: n3125 = 4'b1100;
      3'b001: n3125 = 4'b1101;
      default: n3125 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3115)
      3'b100: n3129 = 3'b111;
      3'b010: n3129 = 3'b101;
      3'b001: n3129 = 3'b101;
      default: n3129 = 3'b111;
    endcase
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3115)
      3'b100: n3133 = 1'b1;
      3'b010: n3133 = 1'b1;
      3'b001: n3133 = 1'b0;
      default: n3133 = 1'b0;
    endcase
  /*# t80_mcode.vhd:829:38 */
  assign n3134 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:830:33 */
  assign n3136 = n3134 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:836:33 */
  assign n3138 = n3134 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:842:33 */
  assign n3140 = n3134 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:845:33 */
  assign n3142 = n3134 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:848:33 */
  assign n3144 = n3134 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:829:33 */
  assign n3145 = {n3144, n3142, n3140, n3138, n3136};
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3145)
      5'b10000: n3147 = n2056;
      5'b01000: n3147 = n2056;
      5'b00100: n3147 = n2056;
      5'b00010: n3147 = n2056;
      5'b00001: n3147 = 3'b101;
      default: n3147 = n2056;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3145)
      5'b10000: n3150 = 1'b0;
      5'b01000: n3150 = 1'b1;
      5'b00100: n3150 = 1'b0;
      5'b00010: n3150 = 1'b0;
      5'b00001: n3150 = 1'b0;
      default: n3150 = 1'b0;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3145)
      5'b10000: n3154 = 4'b0000;
      5'b01000: n3154 = 4'b0000;
      5'b00100: n3154 = 4'b0000;
      5'b00010: n3154 = 4'b1111;
      5'b00001: n3154 = 4'b1111;
      default: n3154 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3145)
      5'b10000: n3158 = 4'b0000;
      5'b01000: n3158 = 4'b0000;
      5'b00100: n3158 = 4'b0000;
      5'b00010: n3158 = 4'b1100;
      5'b00001: n3158 = 4'b1101;
      default: n3158 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3145)
      5'b10000: n3162 = 3'b111;
      5'b01000: n3162 = 3'b111;
      5'b00100: n3162 = 3'b111;
      5'b00010: n3162 = 3'b101;
      5'b00001: n3162 = 3'b101;
      default: n3162 = 3'b111;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3145)
      5'b10000: n3165 = 1'b1;
      5'b01000: n3165 = 1'b0;
      5'b00100: n3165 = 1'b0;
      5'b00010: n3165 = 1'b0;
      5'b00001: n3165 = 1'b0;
      default: n3165 = 1'b0;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3145)
      5'b10000: n3169 = 1'b0;
      5'b01000: n3169 = 1'b1;
      5'b00100: n3169 = 1'b0;
      5'b00010: n3169 = 1'b0;
      5'b00001: n3169 = 1'b1;
      default: n3169 = 1'b0;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3145)
      5'b10000: n3173 = 1'b0;
      5'b01000: n3173 = 1'b0;
      5'b00100: n3173 = 1'b1;
      5'b00010: n3173 = 1'b1;
      5'b00001: n3173 = 1'b0;
      default: n3173 = 1'b0;
    endcase
  /*# t80_mcode.vhd:826:25 */
  assign n3176 = intcycle ? 3'b101 : 3'b001;
  /*# t80_mcode.vhd:826:25 */
  assign n3177 = intcycle ? n3147 : n2056;
  /*# t80_mcode.vhd:826:25 */
  assign n3179 = intcycle ? n3150 : 1'b0;
  /*# t80_mcode.vhd:826:25 */
  assign n3181 = intcycle ? n3154 : 4'b0000;
  /*# t80_mcode.vhd:826:25 */
  assign n3183 = intcycle ? n3158 : 4'b0000;
  /*# t80_mcode.vhd:826:25 */
  assign n3185 = intcycle ? n3162 : 3'b111;
  /*# t80_mcode.vhd:826:25 */
  assign n3187 = intcycle ? n3165 : 1'b0;
  /*# t80_mcode.vhd:826:25 */
  assign n3189 = intcycle ? n3169 : 1'b0;
  /*# t80_mcode.vhd:826:25 */
  assign n3191 = intcycle ? n3173 : 1'b0;
  /*# t80_mcode.vhd:808:25 */
  assign n3193 = nmicycle ? 3'b011 : n3176;
  /*# t80_mcode.vhd:808:25 */
  assign n3194 = nmicycle ? n3117 : n3177;
  /*# t80_mcode.vhd:808:25 */
  assign n3196 = nmicycle ? 1'b0 : n3179;
  /*# t80_mcode.vhd:808:25 */
  assign n3197 = nmicycle ? n3121 : n3181;
  /*# t80_mcode.vhd:808:25 */
  assign n3198 = nmicycle ? n3125 : n3183;
  /*# t80_mcode.vhd:808:25 */
  assign n3199 = nmicycle ? n3129 : n3185;
  /*# t80_mcode.vhd:808:25 */
  assign n3201 = nmicycle ? 1'b0 : n3187;
  /*# t80_mcode.vhd:808:25 */
  assign n3203 = nmicycle ? 1'b0 : n3189;
  /*# t80_mcode.vhd:808:25 */
  assign n3204 = nmicycle ? n3133 : n3191;
  /*# t80_mcode.vhd:807:17 */
  assign n3206 = ir == 8'b00000000;
  /*# t80_mcode.vhd:855:17 */
  assign n3208 = ir == 8'b01110110;
  /*# t80_mcode.vhd:858:17 */
  assign n3210 = ir == 8'b11110011;
  /*# t80_mcode.vhd:861:17 */
  assign n3212 = ir == 8'b11111011;
  /*# t80_mcode.vhd:869:30 */
  assign n3213 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:876:60 */
  assign n3215 = ir[5:4]; // extract
  /*# t80_mcode.vhd:876:38 */
  assign n3216 = {29'b0, n3215};  // uext
  /*# t80_mcode.vhd:878:70 */
  assign n3217 = ir[5:4]; // extract
  /*# t80_mcode.vhd:877:33 */
  assign n3220 = n3216 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:877:39 */
  assign n3222 = n3216 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:877:39 */
  assign n3223 = n3220 | n3222;
  /*# t80_mcode.vhd:877:41 */
  assign n3225 = n3216 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:877:41 */
  assign n3226 = n3223 | n3225;
  /*# t80_mcode.vhd:876:33 */
  always @*
    case (n3226)
      1'b1: n3228 = 1'b1;
      default: n3228 = 1'b0;
    endcase
  /*# t80_mcode.vhd:876:33 */
  always @*
    case (n3226)
      1'b1: n3230 = n3217;
      default: n3230 = 2'b00;
    endcase
  /*# t80_mcode.vhd:876:33 */
  always @*
    case (n3226)
      1'b1: n3233 = 1'b0;
      default: n3233 = 1'b1;
    endcase
  /*# t80_mcode.vhd:870:25 */
  assign n3235 = n3213 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:892:60 */
  assign n3237 = ir[5:4]; // extract
  /*# t80_mcode.vhd:892:38 */
  assign n3238 = {29'b0, n3237};  // uext
  /*# t80_mcode.vhd:894:70 */
  assign n3239 = ir[5:4]; // extract
  /*# t80_mcode.vhd:893:33 */
  assign n3241 = n3238 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:893:39 */
  assign n3243 = n3238 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:893:39 */
  assign n3244 = n3241 | n3243;
  /*# t80_mcode.vhd:893:41 */
  assign n3246 = n3238 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:893:41 */
  assign n3247 = n3244 | n3246;
  /*# t80_mcode.vhd:892:33 */
  always @*
    case (n3247)
      1'b1: n3250 = 1'b0;
      default: n3250 = 1'b1;
    endcase
  /*# t80_mcode.vhd:892:33 */
  always @*
    case (n3247)
      1'b1: n3252 = n3239;
      default: n3252 = 2'b00;
    endcase
  /*# t80_mcode.vhd:892:33 */
  always @*
    case (n3247)
      1'b1: n3255 = 1'b0;
      default: n3255 = 1'b1;
    endcase
  /*# t80_mcode.vhd:886:25 */
  assign n3257 = n3213 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:869:25 */
  assign n3258 = {n3257, n3235};
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3258)
      2'b10: n3260 = n2056;
      2'b01: n3260 = 3'b100;
      default: n3260 = n2056;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3258)
      2'b10: n3264 = 1'b1;
      2'b01: n3264 = 1'b1;
      default: n3264 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3258)
      2'b10: n3266 = 3'b100;
      2'b01: n3266 = 3'b101;
      default: n3266 = 3'b000;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3258)
      2'b10: n3268 = n3250;
      2'b01: n3268 = n3228;
      default: n3268 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3258)
      2'b10: n3270 = n3252;
      2'b01: n3270 = n3230;
      default: n3270 = 2'b00;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3258)
      2'b10: n3272 = n3255;
      2'b01: n3272 = n3233;
      default: n3272 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3258)
      2'b10: n3275 = 4'b0001;
      2'b01: n3275 = 4'b0000;
      default: n3275 = n2059;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3258)
      2'b10: n3279 = 1'b1;
      2'b01: n3279 = 1'b1;
      default: n3279 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3258)
      2'b10: n3283 = 1'b1;
      2'b01: n3283 = 1'b1;
      default: n3283 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3258)
      2'b10: n3286 = 2'b00;
      2'b01: n3286 = 2'b11;
      default: n3286 = 2'b00;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3258)
      2'b10: n3290 = 1'b1;
      2'b01: n3290 = 1'b1;
      default: n3290 = 1'b0;
    endcase
  /*# t80_mcode.vhd:866:17 */
  assign n3292 = ir == 8'b00001001;
  /*# t80_mcode.vhd:866:32 */
  assign n3294 = ir == 8'b00011001;
  /*# t80_mcode.vhd:866:32 */
  assign n3295 = n3292 | n3294;
  /*# t80_mcode.vhd:866:43 */
  assign n3297 = ir == 8'b00101001;
  /*# t80_mcode.vhd:866:43 */
  assign n3298 = n3295 | n3297;
  /*# t80_mcode.vhd:866:54 */
  assign n3300 = ir == 8'b00111001;
  /*# t80_mcode.vhd:866:54 */
  assign n3301 = n3298 | n3300;
  /*# t80_mcode.vhd:901:17 */
  assign n3304 = ir == 8'b00000011;
  /*# t80_mcode.vhd:901:32 */
  assign n3306 = ir == 8'b00010011;
  /*# t80_mcode.vhd:901:32 */
  assign n3307 = n3304 | n3306;
  /*# t80_mcode.vhd:901:43 */
  assign n3309 = ir == 8'b00100011;
  /*# t80_mcode.vhd:901:43 */
  assign n3310 = n3307 | n3309;
  /*# t80_mcode.vhd:901:54 */
  assign n3312 = ir == 8'b00110011;
  /*# t80_mcode.vhd:901:54 */
  assign n3313 = n3310 | n3312;
  /*# t80_mcode.vhd:906:17 */
  assign n3316 = ir == 8'b00001011;
  /*# t80_mcode.vhd:906:32 */
  assign n3318 = ir == 8'b00011011;
  /*# t80_mcode.vhd:906:32 */
  assign n3319 = n3316 | n3318;
  /*# t80_mcode.vhd:906:43 */
  assign n3321 = ir == 8'b00101011;
  /*# t80_mcode.vhd:906:43 */
  assign n3322 = n3319 | n3321;
  /*# t80_mcode.vhd:906:54 */
  assign n3324 = ir == 8'b00111011;
  /*# t80_mcode.vhd:906:54 */
  assign n3325 = n3322 | n3324;
  /*# t80_mcode.vhd:913:17 */
  assign n3328 = ir == 8'b00000111;
  /*# t80_mcode.vhd:915:25 */
  assign n3330 = ir == 8'b00010111;
  /*# t80_mcode.vhd:915:25 */
  assign n3331 = n3328 | n3330;
  /*# t80_mcode.vhd:917:25 */
  assign n3333 = ir == 8'b00001111;
  /*# t80_mcode.vhd:917:25 */
  assign n3334 = n3331 | n3333;
  /*# t80_mcode.vhd:919:25 */
  assign n3336 = ir == 8'b00011111;
  /*# t80_mcode.vhd:919:25 */
  assign n3337 = n3334 | n3336;
  /*# t80_mcode.vhd:930:30 */
  assign n3338 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:931:25 */
  assign n3340 = n3338 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:934:25 */
  assign n3342 = n3338 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:930:25 */
  assign n3343 = {n3342, n3340};
  /*# t80_mcode.vhd:930:25 */
  always @*
    case (n3343)
      2'b10: n3347 = 1'b1;
      2'b01: n3347 = 1'b1;
      default: n3347 = 1'b0;
    endcase
  /*# t80_mcode.vhd:930:25 */
  always @*
    case (n3343)
      2'b10: n3350 = 1'b1;
      2'b01: n3350 = 1'b0;
      default: n3350 = 1'b0;
    endcase
  /*# t80_mcode.vhd:930:25 */
  always @*
    case (n3343)
      2'b10: n3353 = 1'b0;
      2'b01: n3353 = 1'b1;
      default: n3353 = 1'b0;
    endcase
  /*# t80_mcode.vhd:930:25 */
  always @*
    case (n3343)
      2'b10: n3356 = 1'b1;
      2'b01: n3356 = 1'b0;
      default: n3356 = 1'b0;
    endcase
  /*# t80_mcode.vhd:927:17 */
  assign n3358 = ir == 8'b11000011;
  /*# t80_mcode.vhd:999:38 */
  assign n3360 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1000:33 */
  assign n3362 = n3360 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1006:73 */
  assign n3364 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3369 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3370 = ~n3369;
  /*# t80_mcode.vhd:182:25 */
  assign n3372 = n3364 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3373 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3375 = n3364 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3376 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3377 = ~n3376;
  /*# t80_mcode.vhd:184:25 */
  assign n3379 = n3364 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3380 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3382 = n3364 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3383 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3384 = ~n3383;
  /*# t80_mcode.vhd:186:25 */
  assign n3386 = n3364 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3387 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3389 = n3364 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3390 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3391 = ~n3390;
  /*# t80_mcode.vhd:188:25 */
  assign n3393 = n3364 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3394 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3396 = n3364 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3397 = {n3396, n3393, n3389, n3386, n3382, n3379, n3375, n3372};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3397)
      8'b10000000: n3399 = n3394;
      8'b01000000: n3399 = n3391;
      8'b00100000: n3399 = n3387;
      8'b00010000: n3399 = n3384;
      8'b00001000: n3399 = n3380;
      8'b00000100: n3399 = n3377;
      8'b00000010: n3399 = n3373;
      8'b00000001: n3399 = n3370;
      default: n3399 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1006:41 */
  assign n3402 = n3399 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1003:33 */
  assign n3404 = n3360 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:999:33 */
  assign n3405 = {n3404, n3362};
  /*# t80_mcode.vhd:999:33 */
  always @*
    case (n3405)
      2'b10: n3409 = 1'b1;
      2'b01: n3409 = 1'b1;
      default: n3409 = 1'b0;
    endcase
  /*# t80_mcode.vhd:999:33 */
  always @*
    case (n3405)
      2'b10: n3411 = n3402;
      2'b01: n3411 = 1'b0;
      default: n3411 = 1'b0;
    endcase
  /*# t80_mcode.vhd:999:33 */
  always @*
    case (n3405)
      2'b10: n3414 = 1'b0;
      2'b01: n3414 = 1'b1;
      default: n3414 = 1'b0;
    endcase
  /*# t80_mcode.vhd:999:33 */
  always @*
    case (n3405)
      2'b10: n3417 = 1'b1;
      2'b01: n3417 = 1'b0;
      default: n3417 = 1'b0;
    endcase
  /*# t80_mcode.vhd:940:17 */
  assign n3419 = ir == 8'b11000010;
  /*# t80_mcode.vhd:940:32 */
  assign n3421 = ir == 8'b11001010;
  /*# t80_mcode.vhd:940:32 */
  assign n3422 = n3419 | n3421;
  /*# t80_mcode.vhd:940:43 */
  assign n3424 = ir == 8'b11010010;
  /*# t80_mcode.vhd:940:43 */
  assign n3425 = n3422 | n3424;
  /*# t80_mcode.vhd:940:54 */
  assign n3427 = ir == 8'b11011010;
  /*# t80_mcode.vhd:940:54 */
  assign n3428 = n3425 | n3427;
  /*# t80_mcode.vhd:940:65 */
  assign n3430 = ir == 8'b11100010;
  /*# t80_mcode.vhd:940:65 */
  assign n3431 = n3428 | n3430;
  /*# t80_mcode.vhd:940:76 */
  assign n3433 = ir == 8'b11101010;
  /*# t80_mcode.vhd:940:76 */
  assign n3434 = n3431 | n3433;
  /*# t80_mcode.vhd:940:87 */
  assign n3436 = ir == 8'b11110010;
  /*# t80_mcode.vhd:940:87 */
  assign n3437 = n3434 | n3436;
  /*# t80_mcode.vhd:940:98 */
  assign n3439 = ir == 8'b11111010;
  /*# t80_mcode.vhd:940:98 */
  assign n3440 = n3437 | n3439;
  /*# t80_mcode.vhd:1016:38 */
  assign n3441 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1017:33 */
  assign n3443 = n3441 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1019:33 */
  assign n3445 = n3441 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1016:33 */
  assign n3446 = {n3445, n3443};
  /*# t80_mcode.vhd:1016:33 */
  always @*
    case (n3446)
      2'b10: n3448 = 3'b101;
      2'b01: n3448 = n2056;
      default: n3448 = n2056;
    endcase
  /*# t80_mcode.vhd:1016:33 */
  always @*
    case (n3446)
      2'b10: n3451 = 1'b0;
      2'b01: n3451 = 1'b1;
      default: n3451 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1016:33 */
  always @*
    case (n3446)
      2'b10: n3454 = 1'b1;
      2'b01: n3454 = 1'b0;
      default: n3454 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1016:33 */
  always @*
    case (n3446)
      2'b10: n3457 = 1'b1;
      2'b01: n3457 = 1'b0;
      default: n3457 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1012:17 */
  assign n3459 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1030:38 */
  assign n3460 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1033:45 */
  assign n3461 = f[0]; // extract
  /*# t80_mcode.vhd:1033:54 */
  assign n3462 = ~n3461;
  /*# t80_mcode.vhd:1033:41 */
  assign n3465 = n3462 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1031:33 */
  assign n3467 = n3460 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1036:33 */
  assign n3469 = n3460 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1030:33 */
  assign n3470 = {n3469, n3467};
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3470)
      2'b10: n3472 = 3'b011;
      2'b01: n3472 = n3465;
      default: n3472 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3470)
      2'b10: n3475 = 3'b101;
      2'b01: n3475 = n2056;
      default: n3475 = n2056;
    endcase
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3470)
      2'b10: n3478 = 1'b0;
      2'b01: n3478 = 1'b1;
      default: n3478 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3470)
      2'b10: n3481 = 1'b1;
      2'b01: n3481 = 1'b0;
      default: n3481 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3470)
      2'b10: n3484 = 1'b1;
      2'b01: n3484 = 1'b0;
      default: n3484 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1026:17 */
  assign n3486 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1047:38 */
  assign n3487 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1050:45 */
  assign n3488 = f[0]; // extract
  /*# t80_mcode.vhd:1050:41 */
  assign n3491 = n3488 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1048:33 */
  assign n3493 = n3487 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1053:33 */
  assign n3495 = n3487 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1047:33 */
  assign n3496 = {n3495, n3493};
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3496)
      2'b10: n3498 = 3'b011;
      2'b01: n3498 = n3491;
      default: n3498 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3496)
      2'b10: n3501 = 3'b101;
      2'b01: n3501 = n2056;
      default: n3501 = n2056;
    endcase
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3496)
      2'b10: n3504 = 1'b0;
      2'b01: n3504 = 1'b1;
      default: n3504 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3496)
      2'b10: n3507 = 1'b1;
      2'b01: n3507 = 1'b0;
      default: n3507 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3496)
      2'b10: n3510 = 1'b1;
      2'b01: n3510 = 1'b0;
      default: n3510 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1043:17 */
  assign n3512 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1064:38 */
  assign n3513 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1067:45 */
  assign n3514 = f[6]; // extract
  /*# t80_mcode.vhd:1067:54 */
  assign n3515 = ~n3514;
  /*# t80_mcode.vhd:1067:41 */
  assign n3518 = n3515 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1065:33 */
  assign n3520 = n3513 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1070:33 */
  assign n3522 = n3513 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1064:33 */
  assign n3523 = {n3522, n3520};
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3523)
      2'b10: n3525 = 3'b011;
      2'b01: n3525 = n3518;
      default: n3525 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3523)
      2'b10: n3528 = 3'b101;
      2'b01: n3528 = n2056;
      default: n3528 = n2056;
    endcase
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3523)
      2'b10: n3531 = 1'b0;
      2'b01: n3531 = 1'b1;
      default: n3531 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3523)
      2'b10: n3534 = 1'b1;
      2'b01: n3534 = 1'b0;
      default: n3534 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3523)
      2'b10: n3537 = 1'b1;
      2'b01: n3537 = 1'b0;
      default: n3537 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1060:17 */
  assign n3539 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1081:38 */
  assign n3540 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1084:45 */
  assign n3541 = f[6]; // extract
  /*# t80_mcode.vhd:1084:41 */
  assign n3544 = n3541 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1082:33 */
  assign n3546 = n3540 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1087:33 */
  assign n3548 = n3540 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1081:33 */
  assign n3549 = {n3548, n3546};
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3549)
      2'b10: n3551 = 3'b011;
      2'b01: n3551 = n3544;
      default: n3551 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3549)
      2'b10: n3554 = 3'b101;
      2'b01: n3554 = n2056;
      default: n3554 = n2056;
    endcase
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3549)
      2'b10: n3557 = 1'b0;
      2'b01: n3557 = 1'b1;
      default: n3557 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3549)
      2'b10: n3560 = 1'b1;
      2'b01: n3560 = 1'b0;
      default: n3560 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3549)
      2'b10: n3563 = 1'b1;
      2'b01: n3563 = 1'b0;
      default: n3563 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1077:17 */
  assign n3565 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1094:17 */
  assign n3567 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1103:38 */
  assign n3568 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1104:33 */
  assign n3571 = n3568 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1112:33 */
  assign n3573 = n3568 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1115:33 */
  assign n3575 = n3568 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1103:33 */
  assign n3576 = {n3575, n3573, n3571};
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3576)
      3'b100: n3579 = 3'b101;
      3'b010: n3579 = n2056;
      3'b001: n3579 = 3'b101;
      default: n3579 = n2056;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3576)
      3'b100: n3582 = 1'b0;
      3'b010: n3582 = 1'b1;
      3'b001: n3582 = 1'b0;
      default: n3582 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3576)
      3'b100: n3585 = 1'b0;
      3'b010: n3585 = 1'b0;
      3'b001: n3585 = 1'b1;
      default: n3585 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3576)
      3'b100: n3587 = 3'b000;
      3'b010: n3587 = 3'b000;
      3'b001: n3587 = 3'b000;
      default: n3587 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3576)
      3'b100: n3590 = 4'b0000;
      3'b010: n3590 = 4'b0000;
      3'b001: n3590 = 4'b1010;
      default: n3590 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3576)
      3'b100: n3592 = n2059;
      3'b010: n3592 = n2059;
      3'b001: n3592 = 4'b0010;
      default: n3592 = n2059;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3576)
      3'b100: n3595 = 1'b0;
      3'b010: n3595 = 1'b0;
      3'b001: n3595 = 1'b1;
      default: n3595 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3576)
      3'b100: n3598 = 1'b1;
      3'b010: n3598 = 1'b0;
      3'b001: n3598 = 1'b0;
      default: n3598 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3576)
      3'b100: n3602 = 1'b0;
      3'b010: n3602 = 1'b1;
      3'b001: n3602 = 1'b1;
      default: n3602 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3576)
      3'b100: n3605 = 1'b1;
      3'b010: n3605 = 1'b0;
      3'b001: n3605 = 1'b0;
      default: n3605 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1097:17 */
  assign n3607 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1127:30 */
  assign n3608 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1128:25 */
  assign n3610 = n3608 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1131:25 */
  assign n3612 = n3608 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1138:25 */
  assign n3614 = n3608 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1143:25 */
  assign n3616 = n3608 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1127:25 */
  assign n3617 = {n3616, n3614, n3612, n3610};
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3617)
      4'b1000: n3619 = n2056;
      4'b0100: n3619 = n2056;
      4'b0010: n3619 = 3'b100;
      4'b0001: n3619 = n2056;
      default: n3619 = n2056;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3617)
      4'b1000: n3623 = 1'b0;
      4'b0100: n3623 = 1'b0;
      4'b0010: n3623 = 1'b1;
      4'b0001: n3623 = 1'b1;
      default: n3623 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3617)
      4'b1000: n3627 = 4'b0000;
      4'b0100: n3627 = 4'b1111;
      4'b0010: n3627 = 4'b1111;
      4'b0001: n3627 = 4'b0000;
      default: n3627 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3617)
      4'b1000: n3631 = 4'b0000;
      4'b0100: n3631 = 4'b1100;
      4'b0010: n3631 = 4'b1101;
      4'b0001: n3631 = 4'b0000;
      default: n3631 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3617)
      4'b1000: n3635 = 3'b111;
      4'b0100: n3635 = 3'b101;
      4'b0010: n3635 = 3'b101;
      4'b0001: n3635 = 3'b111;
      default: n3635 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3617)
      4'b1000: n3638 = 1'b1;
      4'b0100: n3638 = 1'b0;
      4'b0010: n3638 = 1'b0;
      4'b0001: n3638 = 1'b0;
      default: n3638 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3617)
      4'b1000: n3641 = 1'b0;
      4'b0100: n3641 = 1'b0;
      4'b0010: n3641 = 1'b0;
      4'b0001: n3641 = 1'b1;
      default: n3641 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3617)
      4'b1000: n3644 = 1'b0;
      4'b0100: n3644 = 1'b0;
      4'b0010: n3644 = 1'b1;
      4'b0001: n3644 = 1'b0;
      default: n3644 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3617)
      4'b1000: n3648 = 1'b1;
      4'b0100: n3648 = 1'b1;
      4'b0010: n3648 = 1'b0;
      4'b0001: n3648 = 1'b0;
      default: n3648 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1124:17 */
  assign n3650 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1152:38 */
  assign n3653 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1153:33 */
  assign n3655 = n3653 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1159:73 */
  assign n3657 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3662 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3663 = ~n3662;
  /*# t80_mcode.vhd:182:25 */
  assign n3665 = n3657 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3666 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3668 = n3657 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3669 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3670 = ~n3669;
  /*# t80_mcode.vhd:184:25 */
  assign n3672 = n3657 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3673 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3675 = n3657 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3676 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3677 = ~n3676;
  /*# t80_mcode.vhd:186:25 */
  assign n3679 = n3657 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3680 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3682 = n3657 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3683 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3684 = ~n3683;
  /*# t80_mcode.vhd:188:25 */
  assign n3686 = n3657 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3687 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3689 = n3657 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3690 = {n3689, n3686, n3682, n3679, n3675, n3672, n3668, n3665};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3690)
      8'b10000000: n3692 = n3687;
      8'b01000000: n3692 = n3684;
      8'b00100000: n3692 = n3680;
      8'b00010000: n3692 = n3677;
      8'b00001000: n3692 = n3673;
      8'b00000100: n3692 = n3670;
      8'b00000010: n3692 = n3666;
      8'b00000001: n3692 = n3663;
      default: n3692 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1159:41 */
  assign n3695 = n3692 ? 3'b101 : 3'b011;
  /*# t80_mcode.vhd:1159:41 */
  assign n3697 = n3692 ? 3'b100 : n2056;
  /*# t80_mcode.vhd:1159:41 */
  assign n3700 = n3692 ? 4'b1111 : 4'b0000;
  /*# t80_mcode.vhd:1159:41 */
  assign n3703 = n3692 ? 4'b1101 : 4'b0000;
  /*# t80_mcode.vhd:1159:41 */
  assign n3706 = n3692 ? 3'b101 : 3'b111;
  /*# t80_mcode.vhd:1156:33 */
  assign n3708 = n3653 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1167:33 */
  assign n3710 = n3653 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1172:33 */
  assign n3712 = n3653 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1152:33 */
  assign n3713 = {n3712, n3710, n3708, n3655};
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3713)
      4'b1000: n3715 = 3'b101;
      4'b0100: n3715 = 3'b101;
      4'b0010: n3715 = n3695;
      4'b0001: n3715 = 3'b101;
      default: n3715 = 3'b101;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3713)
      4'b1000: n3717 = n2056;
      4'b0100: n3717 = n2056;
      4'b0010: n3717 = n3697;
      4'b0001: n3717 = n2056;
      default: n3717 = n2056;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3713)
      4'b1000: n3721 = 1'b0;
      4'b0100: n3721 = 1'b0;
      4'b0010: n3721 = 1'b1;
      4'b0001: n3721 = 1'b1;
      default: n3721 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3713)
      4'b1000: n3724 = 4'b0000;
      4'b0100: n3724 = 4'b1111;
      4'b0010: n3724 = n3700;
      4'b0001: n3724 = 4'b0000;
      default: n3724 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3713)
      4'b1000: n3727 = 4'b0000;
      4'b0100: n3727 = 4'b1100;
      4'b0010: n3727 = n3703;
      4'b0001: n3727 = 4'b0000;
      default: n3727 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3713)
      4'b1000: n3730 = 3'b111;
      4'b0100: n3730 = 3'b101;
      4'b0010: n3730 = n3706;
      4'b0001: n3730 = 3'b111;
      default: n3730 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3713)
      4'b1000: n3733 = 1'b1;
      4'b0100: n3733 = 1'b0;
      4'b0010: n3733 = 1'b0;
      4'b0001: n3733 = 1'b0;
      default: n3733 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3713)
      4'b1000: n3736 = 1'b0;
      4'b0100: n3736 = 1'b0;
      4'b0010: n3736 = 1'b0;
      4'b0001: n3736 = 1'b1;
      default: n3736 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3713)
      4'b1000: n3739 = 1'b0;
      4'b0100: n3739 = 1'b0;
      4'b0010: n3739 = 1'b1;
      4'b0001: n3739 = 1'b0;
      default: n3739 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3713)
      4'b1000: n3743 = 1'b1;
      4'b0100: n3743 = 1'b1;
      4'b0010: n3743 = 1'b0;
      4'b0001: n3743 = 1'b0;
      default: n3743 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1148:17 */
  assign n3745 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1148:32 */
  assign n3747 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1148:32 */
  assign n3748 = n3745 | n3747;
  /*# t80_mcode.vhd:1148:43 */
  assign n3750 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1148:43 */
  assign n3751 = n3748 | n3750;
  /*# t80_mcode.vhd:1148:54 */
  assign n3753 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1148:54 */
  assign n3754 = n3751 | n3753;
  /*# t80_mcode.vhd:1148:65 */
  assign n3756 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1148:65 */
  assign n3757 = n3754 | n3756;
  /*# t80_mcode.vhd:1148:76 */
  assign n3759 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1148:76 */
  assign n3760 = n3757 | n3759;
  /*# t80_mcode.vhd:1148:87 */
  assign n3762 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1148:87 */
  assign n3763 = n3760 | n3762;
  /*# t80_mcode.vhd:1148:98 */
  assign n3765 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1148:98 */
  assign n3766 = n3763 | n3765;
  /*# t80_mcode.vhd:1181:30 */
  assign n3767 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1182:25 */
  assign n3769 = n3767 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1185:25 */
  assign n3771 = n3767 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1189:25 */
  assign n3773 = n3767 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1181:25 */
  assign n3774 = {n3773, n3771, n3769};
  /*# t80_mcode.vhd:1181:25 */
  always @*
    case (n3774)
      3'b100: n3778 = 4'b0111;
      3'b010: n3778 = 4'b0111;
      3'b001: n3778 = 4'b0000;
      default: n3778 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1181:25 */
  always @*
    case (n3774)
      3'b100: n3782 = 3'b111;
      3'b010: n3782 = 3'b101;
      3'b001: n3782 = 3'b101;
      default: n3782 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1181:25 */
  always @*
    case (n3774)
      3'b100: n3785 = 1'b1;
      3'b010: n3785 = 1'b0;
      3'b001: n3785 = 1'b0;
      default: n3785 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1181:25 */
  always @*
    case (n3774)
      3'b100: n3788 = 1'b0;
      3'b010: n3788 = 1'b1;
      3'b001: n3788 = 1'b0;
      default: n3788 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1178:17 */
  assign n3790 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1265:38 */
  assign n3792 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1267:73 */
  assign n3794 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3799 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3800 = ~n3799;
  /*# t80_mcode.vhd:182:25 */
  assign n3802 = n3794 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3803 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3805 = n3794 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3806 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3807 = ~n3806;
  /*# t80_mcode.vhd:184:25 */
  assign n3809 = n3794 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3810 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3812 = n3794 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3813 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3814 = ~n3813;
  /*# t80_mcode.vhd:186:25 */
  assign n3816 = n3794 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3817 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3819 = n3794 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3820 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3821 = ~n3820;
  /*# t80_mcode.vhd:188:25 */
  assign n3823 = n3794 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3824 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3826 = n3794 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3827 = {n3826, n3823, n3819, n3816, n3812, n3809, n3805, n3802};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3827)
      8'b10000000: n3829 = n3824;
      8'b01000000: n3829 = n3821;
      8'b00100000: n3829 = n3817;
      8'b00010000: n3829 = n3814;
      8'b00001000: n3829 = n3810;
      8'b00000100: n3829 = n3807;
      8'b00000010: n3829 = n3803;
      8'b00000001: n3829 = n3800;
      default: n3829 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1267:41 */
  assign n3832 = n3829 ? 3'b011 : 3'b001;
  /*# t80_mcode.vhd:1267:41 */
  assign n3835 = n3829 ? 3'b101 : 3'b111;
  /*# t80_mcode.vhd:1266:33 */
  assign n3837 = n3792 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1273:33 */
  assign n3839 = n3792 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1277:33 */
  assign n3841 = n3792 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1265:33 */
  assign n3842 = {n3841, n3839, n3837};
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3842)
      3'b100: n3844 = 3'b011;
      3'b010: n3844 = 3'b011;
      3'b001: n3844 = n3832;
      default: n3844 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3842)
      3'b100: n3847 = n2056;
      3'b010: n3847 = n2056;
      3'b001: n3847 = 3'b101;
      default: n3847 = n2056;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3842)
      3'b100: n3851 = 4'b0111;
      3'b010: n3851 = 4'b0111;
      3'b001: n3851 = 4'b0000;
      default: n3851 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3842)
      3'b100: n3854 = 3'b111;
      3'b010: n3854 = 3'b101;
      3'b001: n3854 = n3835;
      default: n3854 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3842)
      3'b100: n3857 = 1'b1;
      3'b010: n3857 = 1'b0;
      3'b001: n3857 = 1'b0;
      default: n3857 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3842)
      3'b100: n3860 = 1'b0;
      3'b010: n3860 = 1'b1;
      3'b001: n3860 = 1'b0;
      default: n3860 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1194:17 */
  assign n3862 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1194:32 */
  assign n3864 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1194:32 */
  assign n3865 = n3862 | n3864;
  /*# t80_mcode.vhd:1194:43 */
  assign n3867 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1194:43 */
  assign n3868 = n3865 | n3867;
  /*# t80_mcode.vhd:1194:54 */
  assign n3870 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1194:54 */
  assign n3871 = n3868 | n3870;
  /*# t80_mcode.vhd:1194:65 */
  assign n3873 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1194:65 */
  assign n3874 = n3871 | n3873;
  /*# t80_mcode.vhd:1194:76 */
  assign n3876 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1194:76 */
  assign n3877 = n3874 | n3876;
  /*# t80_mcode.vhd:1194:87 */
  assign n3879 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1194:87 */
  assign n3880 = n3877 | n3879;
  /*# t80_mcode.vhd:1194:98 */
  assign n3882 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1194:98 */
  assign n3883 = n3880 | n3882;
  /*# t80_mcode.vhd:1286:30 */
  assign n3884 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1287:25 */
  assign n3886 = n3884 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1292:25 */
  assign n3888 = n3884 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1297:25 */
  assign n3890 = n3884 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1286:25 */
  assign n3891 = {n3890, n3888, n3886};
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3891)
      3'b100: n3893 = n2056;
      3'b010: n3893 = n2056;
      3'b001: n3893 = 3'b101;
      default: n3893 = n2056;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3891)
      3'b100: n3897 = 4'b0000;
      3'b010: n3897 = 4'b1111;
      3'b001: n3897 = 4'b1111;
      default: n3897 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3891)
      3'b100: n3901 = 4'b0000;
      3'b010: n3901 = 4'b1100;
      3'b001: n3901 = 4'b1101;
      default: n3901 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3891)
      3'b100: n3905 = 3'b111;
      3'b010: n3905 = 3'b101;
      3'b001: n3905 = 3'b101;
      default: n3905 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3891)
      3'b100: n3908 = 1'b1;
      3'b010: n3908 = 1'b0;
      3'b001: n3908 = 1'b0;
      default: n3908 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3891)
      3'b100: n3912 = 1'b1;
      3'b010: n3912 = 1'b1;
      3'b001: n3912 = 1'b0;
      default: n3912 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1283:17 */
  assign n3914 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1283:32 */
  assign n3916 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1283:32 */
  assign n3917 = n3914 | n3916;
  /*# t80_mcode.vhd:1283:43 */
  assign n3919 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1283:43 */
  assign n3920 = n3917 | n3919;
  /*# t80_mcode.vhd:1283:54 */
  assign n3922 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1283:54 */
  assign n3923 = n3920 | n3922;
  /*# t80_mcode.vhd:1283:65 */
  assign n3925 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1283:65 */
  assign n3926 = n3923 | n3925;
  /*# t80_mcode.vhd:1283:76 */
  assign n3928 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1283:76 */
  assign n3929 = n3926 | n3928;
  /*# t80_mcode.vhd:1283:87 */
  assign n3931 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1283:87 */
  assign n3932 = n3929 | n3931;
  /*# t80_mcode.vhd:1283:98 */
  assign n3934 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1283:98 */
  assign n3935 = n3932 | n3934;
  /*# t80_mcode.vhd:1308:38 */
  assign n3936 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1309:33 */
  assign n3938 = n3936 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1312:33 */
  assign n3940 = n3936 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1308:33 */
  assign n3941 = {n3940, n3938};
  /*# t80_mcode.vhd:1308:33 */
  always @*
    case (n3941)
      2'b10: n3944 = 1'b0;
      2'b01: n3944 = 1'b1;
      default: n3944 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1308:33 */
  always @*
    case (n3941)
      2'b10: n3947 = 1'b1;
      2'b01: n3947 = 1'b0;
      default: n3947 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1308:33 */
  always @*
    case (n3941)
      2'b10: n3950 = 3'b111;
      2'b01: n3950 = 3'b100;
      default: n3950 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1308:33 */
  always @*
    case (n3941)
      2'b10: n3953 = 1'b1;
      2'b01: n3953 = 1'b0;
      default: n3953 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1304:17 */
  assign n3955 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1322:38 */
  assign n3956 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1323:33 */
  assign n3958 = n3956 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1327:33 */
  assign n3960 = n3956 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1322:33 */
  assign n3961 = {n3960, n3958};
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3961)
      2'b10: n3964 = 1'b0;
      2'b01: n3964 = 1'b1;
      default: n3964 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3961)
      2'b10: n3967 = 4'b0000;
      2'b01: n3967 = 4'b0111;
      default: n3967 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3961)
      2'b10: n3970 = 3'b111;
      2'b01: n3970 = 3'b100;
      default: n3970 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3961)
      2'b10: n3973 = 1'b1;
      2'b01: n3973 = 1'b0;
      default: n3973 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3961)
      2'b10: n3976 = 1'b1;
      2'b01: n3976 = 1'b0;
      default: n3976 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1318:17 */
  assign n3978 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1340:17 */
  assign n3980 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1345:17 */
  assign n3982 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1350:17 */
  assign n3984 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1350:32 */
  assign n3986 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1350:32 */
  assign n3987 = n3984 | n3986;
  /*# t80_mcode.vhd:271:17 */
  assign n3988 = {n3987, n3982, n3980, n3978, n3955, n3935, n3883, n3790, n3766, n3650, n3607, n3567, n3565, n3539, n3512, n3486, n3459, n3440, n3358, n3337, n3325, n3313, n3301, n3212, n3210, n3208, n3206, n3107, n3105, n3103, n3101, n3098, n3063, n3043, n3008, n2988, n2949, n2906, n2738, n2689, n2687, n2685, n2683, n2630, n2581, n2579, n2542, n2505, n2458, n2429, n2409, n2389, n2363, n2346, n2329, n2307, n2270, n2236, n2205};
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4021 = 3'b001;
      59'b01000000000000000000000000000000000000000000000000000000000: n4021 = 3'b001;
      59'b00100000000000000000000000000000000000000000000000000000000: n4021 = 3'b001;
      59'b00010000000000000000000000000000000000000000000000000000000: n4021 = 3'b011;
      59'b00001000000000000000000000000000000000000000000000000000000: n4021 = 3'b011;
      59'b00000100000000000000000000000000000000000000000000000000000: n4021 = 3'b011;
      59'b00000010000000000000000000000000000000000000000000000000000: n4021 = n3844;
      59'b00000001000000000000000000000000000000000000000000000000000: n4021 = 3'b011;
      59'b00000000100000000000000000000000000000000000000000000000000: n4021 = n3715;
      59'b00000000010000000000000000000000000000000000000000000000000: n4021 = 3'b101;
      59'b00000000001000000000000000000000000000000000000000000000000: n4021 = 3'b011;
      59'b00000000000100000000000000000000000000000000000000000000000: n4021 = 3'b001;
      59'b00000000000010000000000000000000000000000000000000000000000: n4021 = n3551;
      59'b00000000000001000000000000000000000000000000000000000000000: n4021 = n3525;
      59'b00000000000000100000000000000000000000000000000000000000000: n4021 = n3498;
      59'b00000000000000010000000000000000000000000000000000000000000: n4021 = n3472;
      59'b00000000000000001000000000000000000000000000000000000000000: n4021 = 3'b011;
      59'b00000000000000000100000000000000000000000000000000000000000: n4021 = 3'b011;
      59'b00000000000000000010000000000000000000000000000000000000000: n4021 = 3'b011;
      59'b00000000000000000001000000000000000000000000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000100000000000000000000000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000010000000000000000000000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000001000000000000000000000000000000000000: n4021 = 3'b011;
      59'b00000000000000000000000100000000000000000000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000000010000000000000000000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000000001000000000000000000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000000000100000000000000000000000000000000: n4021 = n3193;
      59'b00000000000000000000000000010000000000000000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000000000001000000000000000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000000000000100000000000000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000000000000010000000000000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000000000000001000000000000000000000000000: n4021 = 3'b011;
      59'b00000000000000000000000000000000100000000000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000000000000000010000000000000000000000000: n4021 = 3'b011;
      59'b00000000000000000000000000000000001000000000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000000000000000000100000000000000000000000: n4021 = 3'b010;
      59'b00000000000000000000000000000000000010000000000000000000000: n4021 = 3'b010;
      59'b00000000000000000000000000000000000001000000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000000000000000000000100000000000000000000: n4021 = 3'b101;
      59'b00000000000000000000000000000000000000010000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000000000000000000000001000000000000000000: n4021 = 3'b001;
      59'b00000000000000000000000000000000000000000100000000000000000: n4021 = 3'b001;
      59'b00000000000000000000000000000000000000000010000000000000000: n4021 = 3'b011;
      59'b00000000000000000000000000000000000000000001000000000000000: n4021 = 3'b011;
      59'b00000000000000000000000000000000000000000000100000000000000: n4021 = 3'b001;
      59'b00000000000000000000000000000000000000000000010000000000000: n4021 = 3'b101;
      59'b00000000000000000000000000000000000000000000001000000000000: n4021 = 3'b101;
      59'b00000000000000000000000000000000000000000000000100000000000: n4021 = 3'b011;
      59'b00000000000000000000000000000000000000000000000010000000000: n4021 = 3'b100;
      59'b00000000000000000000000000000000000000000000000001000000000: n4021 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000100000000: n4021 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000010000000: n4021 = 3'b100;
      59'b00000000000000000000000000000000000000000000000000001000000: n4021 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000100000: n4021 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000010000: n4021 = 3'b011;
      59'b00000000000000000000000000000000000000000000000000000001000: n4021 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000100: n4021 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000010: n4021 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000001: n4021 = 3'b001;
      default: n4021 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4026 = n2056;
      59'b01000000000000000000000000000000000000000000000000000000000: n4026 = n2056;
      59'b00100000000000000000000000000000000000000000000000000000000: n4026 = n2056;
      59'b00010000000000000000000000000000000000000000000000000000000: n4026 = n2056;
      59'b00001000000000000000000000000000000000000000000000000000000: n4026 = n2056;
      59'b00000100000000000000000000000000000000000000000000000000000: n4026 = n3893;
      59'b00000010000000000000000000000000000000000000000000000000000: n4026 = n3847;
      59'b00000001000000000000000000000000000000000000000000000000000: n4026 = n2056;
      59'b00000000100000000000000000000000000000000000000000000000000: n4026 = n3717;
      59'b00000000010000000000000000000000000000000000000000000000000: n4026 = n3619;
      59'b00000000001000000000000000000000000000000000000000000000000: n4026 = n3579;
      59'b00000000000100000000000000000000000000000000000000000000000: n4026 = n2056;
      59'b00000000000010000000000000000000000000000000000000000000000: n4026 = n3554;
      59'b00000000000001000000000000000000000000000000000000000000000: n4026 = n3528;
      59'b00000000000000100000000000000000000000000000000000000000000: n4026 = n3501;
      59'b00000000000000010000000000000000000000000000000000000000000: n4026 = n3475;
      59'b00000000000000001000000000000000000000000000000000000000000: n4026 = n3448;
      59'b00000000000000000100000000000000000000000000000000000000000: n4026 = n2056;
      59'b00000000000000000010000000000000000000000000000000000000000: n4026 = n2056;
      59'b00000000000000000001000000000000000000000000000000000000000: n4026 = n2056;
      59'b00000000000000000000100000000000000000000000000000000000000: n4026 = 3'b110;
      59'b00000000000000000000010000000000000000000000000000000000000: n4026 = 3'b110;
      59'b00000000000000000000001000000000000000000000000000000000000: n4026 = n3260;
      59'b00000000000000000000000100000000000000000000000000000000000: n4026 = n2056;
      59'b00000000000000000000000010000000000000000000000000000000000: n4026 = n2056;
      59'b00000000000000000000000001000000000000000000000000000000000: n4026 = n2056;
      59'b00000000000000000000000000100000000000000000000000000000000: n4026 = n3194;
      59'b00000000000000000000000000010000000000000000000000000000000: n4026 = n2056;
      59'b00000000000000000000000000001000000000000000000000000000000: n4026 = n2056;
      59'b00000000000000000000000000000100000000000000000000000000000: n4026 = n2056;
      59'b00000000000000000000000000000010000000000000000000000000000: n4026 = n2056;
      59'b00000000000000000000000000000001000000000000000000000000000: n4026 = n3073;
      59'b00000000000000000000000000000000100000000000000000000000000: n4026 = n2056;
      59'b00000000000000000000000000000000010000000000000000000000000: n4026 = n3018;
      59'b00000000000000000000000000000000001000000000000000000000000: n4026 = n2056;
      59'b00000000000000000000000000000000000100000000000000000000000: n4026 = n2056;
      59'b00000000000000000000000000000000000010000000000000000000000: n4026 = n2056;
      59'b00000000000000000000000000000000000001000000000000000000000: n4026 = n2056;
      59'b00000000000000000000000000000000000000100000000000000000000: n4026 = n2704;
      59'b00000000000000000000000000000000000000010000000000000000000: n4026 = n2056;
      59'b00000000000000000000000000000000000000001000000000000000000: n4026 = n2056;
      59'b00000000000000000000000000000000000000000100000000000000000: n4026 = n2056;
      59'b00000000000000000000000000000000000000000010000000000000000: n4026 = n2056;
      59'b00000000000000000000000000000000000000000001000000000000000: n4026 = n2605;
      59'b00000000000000000000000000000000000000000000100000000000000: n4026 = 3'b110;
      59'b00000000000000000000000000000000000000000000010000000000000: n4026 = n2056;
      59'b00000000000000000000000000000000000000000000001000000000000: n4026 = n2056;
      59'b00000000000000000000000000000000000000000000000100000000000: n4026 = n2056;
      59'b00000000000000000000000000000000000000000000000010000000000: n4026 = n2056;
      59'b00000000000000000000000000000000000000000000000001000000000: n4026 = n2056;
      59'b00000000000000000000000000000000000000000000000000100000000: n4026 = n2056;
      59'b00000000000000000000000000000000000000000000000000010000000: n4026 = n2056;
      59'b00000000000000000000000000000000000000000000000000001000000: n4026 = n2056;
      59'b00000000000000000000000000000000000000000000000000000100000: n4026 = n2056;
      59'b00000000000000000000000000000000000000000000000000000010000: n4026 = n2056;
      59'b00000000000000000000000000000000000000000000000000000001000: n4026 = n2056;
      59'b00000000000000000000000000000000000000000000000000000000100: n4026 = n2056;
      59'b00000000000000000000000000000000000000000000000000000000010: n4026 = n2056;
      59'b00000000000000000000000000000000000000000000000000000000001: n4026 = n2056;
      default: n4026 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4032 = 2'b11;
      59'b01000000000000000000000000000000000000000000000000000000000: n4032 = 2'b10;
      59'b00100000000000000000000000000000000000000000000000000000000: n4032 = 2'b01;
      59'b00010000000000000000000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000010000000000000000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000010000000000000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000001000000000000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000010000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000010000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000100000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4032 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4032 = 2'b00;
      default: n4032 = 2'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4035 = n3964;
      59'b00001000000000000000000000000000000000000000000000000000000: n4035 = n3944;
      59'b00000100000000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4035 = n3721;
      59'b00000000010000000000000000000000000000000000000000000000000: n4035 = n3623;
      59'b00000000001000000000000000000000000000000000000000000000000: n4035 = n3582;
      59'b00000000000100000000000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4035 = n3557;
      59'b00000000000001000000000000000000000000000000000000000000000: n4035 = n3531;
      59'b00000000000000100000000000000000000000000000000000000000000: n4035 = n3504;
      59'b00000000000000010000000000000000000000000000000000000000000: n4035 = n3478;
      59'b00000000000000001000000000000000000000000000000000000000000: n4035 = n3451;
      59'b00000000000000000100000000000000000000000000000000000000000: n4035 = n3409;
      59'b00000000000000000010000000000000000000000000000000000000000: n4035 = n3347;
      59'b00000000000000000001000000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4035 = n3196;
      59'b00000000000000000000000000010000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4035 = n2955;
      59'b00000000000000000000000000000000000010000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4035 = n2556;
      59'b00000000000000000000000000000000000000000000001000000000000: n4035 = n2521;
      59'b00000000000000000000000000000000000000000000000100000000000: n4035 = n2486;
      59'b00000000000000000000000000000000000000000000000010000000000: n4035 = n2441;
      59'b00000000000000000000000000000000000000000000000001000000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4035 = n2375;
      59'b00000000000000000000000000000000000000000000000000001000000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4035 = n2317;
      59'b00000000000000000000000000000000000000000000000000000001000: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4035 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4035 = n2211;
      59'b00000000000000000000000000000000000000000000000000000000001: n4035 = 1'b0;
      default: n4035 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4038 = n2559;
      59'b00000000000000000000000000000000000000000000001000000000000: n4038 = n2524;
      59'b00000000000000000000000000000000000000000000000100000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4038 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4038 = 1'b0;
      default: n4038 = 1'bX;
    endcase
  /*# t80_mcode.vhd:537:25 */
  assign n4039 = n2609[1:0]; // extract
  /*# t80_mcode.vhd:567:25 */
  assign n4040 = n2660[1:0]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4041 = n2708[1:0]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4042 = n3197[1:0]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4043 = n3627[1:0]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4044 = n3724[1:0]; // extract
  /*# t80_mcode.vhd:1181:25 */
  assign n4045 = n3778[1:0]; // extract
  /*# t80_mcode.vhd:1265:33 */
  assign n4046 = n3851[1:0]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4047 = n3897[1:0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4050 = n4047;
      59'b00000010000000000000000000000000000000000000000000000000000: n4050 = n4046;
      59'b00000001000000000000000000000000000000000000000000000000000: n4050 = n4045;
      59'b00000000100000000000000000000000000000000000000000000000000: n4050 = n4044;
      59'b00000000010000000000000000000000000000000000000000000000000: n4050 = n4043;
      59'b00000000001000000000000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4050 = n2051;
      59'b00000000000000000000010000000000000000000000000000000000000: n4050 = n2051;
      59'b00000000000000000000001000000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4050 = n4042;
      59'b00000000000000000000000000010000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n4050 = n4041;
      59'b00000000000000000000000000000000000000010000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4050 = n4040;
      59'b00000000000000000000000000000000000000000001000000000000000: n4050 = n4039;
      59'b00000000000000000000000000000000000000000000100000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4050 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4050 = 2'b00;
      default: n4050 = 2'bX;
    endcase
  /*# t80_mcode.vhd:537:25 */
  assign n4051 = n2609[3:2]; // extract
  /*# t80_mcode.vhd:567:25 */
  assign n4052 = n2660[3:2]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4053 = n2708[3:2]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4054 = n3197[3:2]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4055 = n3627[3:2]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4056 = n3724[3:2]; // extract
  /*# t80_mcode.vhd:1181:25 */
  assign n4057 = n3778[3:2]; // extract
  /*# t80_mcode.vhd:1265:33 */
  assign n4058 = n3851[3:2]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4059 = n3897[3:2]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4062 = n4059;
      59'b00000010000000000000000000000000000000000000000000000000000: n4062 = n4058;
      59'b00000001000000000000000000000000000000000000000000000000000: n4062 = n4057;
      59'b00000000100000000000000000000000000000000000000000000000000: n4062 = n4056;
      59'b00000000010000000000000000000000000000000000000000000000000: n4062 = n4055;
      59'b00000000001000000000000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4062 = 2'b11;
      59'b00000000000000000000010000000000000000000000000000000000000: n4062 = 2'b01;
      59'b00000000000000000000001000000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4062 = n4054;
      59'b00000000000000000000000000010000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n4062 = n4053;
      59'b00000000000000000000000000000000000000010000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4062 = n4052;
      59'b00000000000000000000000000000000000000000001000000000000000: n4062 = n4051;
      59'b00000000000000000000000000000000000000000000100000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4062 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4062 = 2'b00;
      default: n4062 = 2'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4071 = n3585;
      59'b00000000000100000000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4071 = 1'b1;
      59'b00000000000000000000100000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4071 = n3264;
      59'b00000000000000000000000100000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4071 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4071 = 1'b1;
      59'b00000000000000000000000000000001000000000000000000000000000: n4071 = n3076;
      59'b00000000000000000000000000000000100000000000000000000000000: n4071 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4071 = n3021;
      59'b00000000000000000000000000000000001000000000000000000000000: n4071 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4071 = n2958;
      59'b00000000000000000000000000000000000010000000000000000000000: n4071 = n2916;
      59'b00000000000000000000000000000000000001000000000000000000000: n4071 = 1'b1;
      59'b00000000000000000000000000000000000000100000000000000000000: n4071 = n2712;
      59'b00000000000000000000000000000000000000010000000000000000000: n4071 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4071 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4071 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4071 = n2664;
      59'b00000000000000000000000000000000000000000001000000000000000: n4071 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4071 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4071 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4071 = n2528;
      59'b00000000000000000000000000000000000000000000000100000000000: n4071 = n2490;
      59'b00000000000000000000000000000000000000000000000010000000000: n4071 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4071 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4071 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4071 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4071 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4071 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4071 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4071 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4071 = n2245;
      59'b00000000000000000000000000000000000000000000000000000000010: n4071 = n2214;
      59'b00000000000000000000000000000000000000000000000000000000001: n4071 = 1'b1;
      default: n4071 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4074 = n3947;
      59'b00000100000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4074 = n2378;
      59'b00000000000000000000000000000000000000000000000000001000000: n4074 = n2355;
      59'b00000000000000000000000000000000000000000000000000000100000: n4074 = n2338;
      59'b00000000000000000000000000000000000000000000000000000010000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4074 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4074 = 1'b0;
      default: n4074 = 1'bX;
    endcase
  /*# t80_mcode.vhd:650:33 */
  assign n4075 = n2716[2:0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b01000000000000000000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00100000000000000000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00010000000000000000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00001000000000000000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000100000000000000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000010000000000000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000001000000000000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000100000000000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000010000000000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000001000000000000000000000000000000000000000000000000: n4078 = n3587;
      59'b00000000000100000000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000010000000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000001000000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000100000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000010000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000001000000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000000100000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000000010000000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000000001000000000000000000000000000000000000000: n4078 = 3'b111;
      59'b00000000000000000000100000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000000000010000000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000000000001000000000000000000000000000000000000: n4078 = n3266;
      59'b00000000000000000000000100000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000000000000010000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000000000000001000000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000000000000000100000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000000000000000010000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000000000000000001000000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000000000000000000100000000000000000000000000000: n4078 = 3'b000;
      59'b00000000000000000000000000000010000000000000000000000000000: n4078 = 3'b111;
      59'b00000000000000000000000000000001000000000000000000000000000: n4078 = n3078;
      59'b00000000000000000000000000000000100000000000000000000000000: n4078 = n2049;
      59'b00000000000000000000000000000000010000000000000000000000000: n4078 = n3023;
      59'b00000000000000000000000000000000001000000000000000000000000: n4078 = n2049;
      59'b00000000000000000000000000000000000100000000000000000000000: n4078 = n2960;
      59'b00000000000000000000000000000000000010000000000000000000000: n4078 = n2918;
      59'b00000000000000000000000000000000000001000000000000000000000: n4078 = 3'b111;
      59'b00000000000000000000000000000000000000100000000000000000000: n4078 = n4075;
      59'b00000000000000000000000000000000000000010000000000000000000: n4078 = 3'b000;
      59'b00000000000000000000000000000000000000001000000000000000000: n4078 = 3'b000;
      59'b00000000000000000000000000000000000000000100000000000000000: n4078 = 3'b000;
      59'b00000000000000000000000000000000000000000010000000000000000: n4078 = n2666;
      59'b00000000000000000000000000000000000000000001000000000000000: n4078 = 3'b000;
      59'b00000000000000000000000000000000000000000000100000000000000: n4078 = 3'b000;
      59'b00000000000000000000000000000000000000000000010000000000000: n4078 = 3'b000;
      59'b00000000000000000000000000000000000000000000001000000000000: n4078 = n2530;
      59'b00000000000000000000000000000000000000000000000100000000000: n4078 = n2492;
      59'b00000000000000000000000000000000000000000000000010000000000: n4078 = 3'b000;
      59'b00000000000000000000000000000000000000000000000001000000000: n4078 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000100000000: n4078 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000010000000: n4078 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000001000000: n4078 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000100000: n4078 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000010000: n4078 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000001000: n4078 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000000100: n4078 = n2247;
      59'b00000000000000000000000000000000000000000000000000000000010: n4078 = n2216;
      59'b00000000000000000000000000000000000000000000000000000000001: n4078 = n2049;
      default: n4078 = 3'bX;
    endcase
  /*# t80_mcode.vhd:650:33 */
  assign n4079 = n2716[3]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4082 = n4079;
      59'b00000000000000000000000000000000000000010000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4082 = n2668;
      59'b00000000000000000000000000000000000000000001000000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4082 = n2494;
      59'b00000000000000000000000000000000000000000000000010000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4082 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4082 = 1'b0;
      default: n4082 = 1'bX;
    endcase
  /*# t80_mcode.vhd:203:26 */
  assign n4083 = n2050[0]; // extract
  /*# t80_mcode.vhd:309:25 */
  assign n4084 = n2279[0]; // extract
  /*# t80_mcode.vhd:321:25 */
  assign n4085 = n2319[0]; // extract
  /*# t80_mcode.vhd:384:25 */
  assign n4086 = n2398[0]; // extract
  /*# t80_mcode.vhd:396:25 */
  assign n4087 = n2418[0]; // extract
  /*# t80_mcode.vhd:421:33 */
  assign n4088 = n2444[0]; // extract
  /*# t80_mcode.vhd:511:33 */
  assign n4089 = n2563[0]; // extract
  /*# t80_mcode.vhd:537:25 */
  assign n4090 = n2611[0]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4091 = n2720[0]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n4092 = n2050[0]; // extract
  /*# t80_mcode.vhd:709:25 */
  assign n4093 = n2920[0]; // extract
  /*# t80_mcode.vhd:729:25 */
  assign n4094 = n2962[0]; // extract
  /*# t80_mcode.vhd:747:25 */
  assign n4096 = n3026[0]; // extract
  /*# t80_mcode.vhd:774:25 */
  assign n4098 = n3081[0]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4099 = n3198[0]; // extract
  /*# t80_mcode.vhd:1103:33 */
  assign n4100 = n3590[0]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4101 = n3631[0]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4102 = n3727[0]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4103 = n3901[0]; // extract
  /*# t80_mcode.vhd:1322:33 */
  assign n4104 = n3967[0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4107 = n4104;
      59'b00001000000000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4107 = n4103;
      59'b00000010000000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4107 = n4102;
      59'b00000000010000000000000000000000000000000000000000000000000: n4107 = n4101;
      59'b00000000001000000000000000000000000000000000000000000000000: n4107 = n4100;
      59'b00000000000100000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4107 = n3268;
      59'b00000000000000000000000100000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4107 = n4099;
      59'b00000000000000000000000000010000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4107 = n4098;
      59'b00000000000000000000000000000000100000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4107 = n4096;
      59'b00000000000000000000000000000000001000000000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4107 = n4094;
      59'b00000000000000000000000000000000000010000000000000000000000: n4107 = n4093;
      59'b00000000000000000000000000000000000001000000000000000000000: n4107 = n4092;
      59'b00000000000000000000000000000000000000100000000000000000000: n4107 = n4091;
      59'b00000000000000000000000000000000000000010000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4107 = n4090;
      59'b00000000000000000000000000000000000000000000100000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4107 = n4089;
      59'b00000000000000000000000000000000000000000000001000000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4107 = n4088;
      59'b00000000000000000000000000000000000000000000000001000000000: n4107 = n4087;
      59'b00000000000000000000000000000000000000000000000000100000000: n4107 = n4086;
      59'b00000000000000000000000000000000000000000000000000010000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4107 = n4085;
      59'b00000000000000000000000000000000000000000000000000000001000: n4107 = n4084;
      59'b00000000000000000000000000000000000000000000000000000000100: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4107 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4107 = n4083;
      default: n4107 = 1'bX;
    endcase
  /*# t80_mcode.vhd:203:26 */
  assign n4108 = n2050[2:1]; // extract
  /*# t80_mcode.vhd:309:25 */
  assign n4109 = n2279[2:1]; // extract
  /*# t80_mcode.vhd:321:25 */
  assign n4110 = n2319[2:1]; // extract
  /*# t80_mcode.vhd:384:25 */
  assign n4111 = n2398[2:1]; // extract
  /*# t80_mcode.vhd:396:25 */
  assign n4112 = n2418[2:1]; // extract
  /*# t80_mcode.vhd:421:33 */
  assign n4113 = n2444[2:1]; // extract
  /*# t80_mcode.vhd:511:33 */
  assign n4114 = n2563[2:1]; // extract
  /*# t80_mcode.vhd:537:25 */
  assign n4115 = n2611[2:1]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4116 = n2720[2:1]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n4117 = n2050[2:1]; // extract
  /*# t80_mcode.vhd:709:25 */
  assign n4118 = n2920[2:1]; // extract
  /*# t80_mcode.vhd:729:25 */
  assign n4119 = n2962[2:1]; // extract
  /*# t80_mcode.vhd:747:25 */
  assign n4121 = n3026[2:1]; // extract
  /*# t80_mcode.vhd:774:25 */
  assign n4123 = n3081[2:1]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4124 = n3198[2:1]; // extract
  /*# t80_mcode.vhd:1103:33 */
  assign n4125 = n3590[2:1]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4126 = n3631[2:1]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4127 = n3727[2:1]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4128 = n3901[2:1]; // extract
  /*# t80_mcode.vhd:1322:33 */
  assign n4129 = n3967[2:1]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4132 = n4129;
      59'b00001000000000000000000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4132 = n4128;
      59'b00000010000000000000000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n4132 = n4127;
      59'b00000000010000000000000000000000000000000000000000000000000: n4132 = n4126;
      59'b00000000001000000000000000000000000000000000000000000000000: n4132 = n4125;
      59'b00000000000100000000000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n4132 = n3270;
      59'b00000000000000000000000100000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4132 = n4124;
      59'b00000000000000000000000000010000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4132 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4132 = n4123;
      59'b00000000000000000000000000000000100000000000000000000000000: n4132 = 2'b01;
      59'b00000000000000000000000000000000010000000000000000000000000: n4132 = n4121;
      59'b00000000000000000000000000000000001000000000000000000000000: n4132 = 2'b01;
      59'b00000000000000000000000000000000000100000000000000000000000: n4132 = n4119;
      59'b00000000000000000000000000000000000010000000000000000000000: n4132 = n4118;
      59'b00000000000000000000000000000000000001000000000000000000000: n4132 = n4117;
      59'b00000000000000000000000000000000000000100000000000000000000: n4132 = n4116;
      59'b00000000000000000000000000000000000000010000000000000000000: n4132 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4132 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4132 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4132 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n4132 = n4115;
      59'b00000000000000000000000000000000000000000000100000000000000: n4132 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4132 = n4114;
      59'b00000000000000000000000000000000000000000000001000000000000: n4132 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4132 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4132 = n4113;
      59'b00000000000000000000000000000000000000000000000001000000000: n4132 = n4112;
      59'b00000000000000000000000000000000000000000000000000100000000: n4132 = n4111;
      59'b00000000000000000000000000000000000000000000000000010000000: n4132 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4132 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4132 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4132 = n4110;
      59'b00000000000000000000000000000000000000000000000000000001000: n4132 = n4109;
      59'b00000000000000000000000000000000000000000000000000000000100: n4132 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4132 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4132 = n4108;
      default: n4132 = 2'bX;
    endcase
  /*# t80_mcode.vhd:384:25 */
  assign n4133 = n2398[3]; // extract
  /*# t80_mcode.vhd:396:25 */
  assign n4134 = n2418[3]; // extract
  /*# t80_mcode.vhd:421:33 */
  assign n4135 = n2444[3]; // extract
  /*# t80_mcode.vhd:511:33 */
  assign n4136 = n2563[3]; // extract
  /*# t80_mcode.vhd:537:25 */
  assign n4137 = n2611[3]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4138 = n2720[3]; // extract
  /*# t80_mcode.vhd:747:25 */
  assign n4140 = n3026[3]; // extract
  /*# t80_mcode.vhd:774:25 */
  assign n4142 = n3081[3]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4143 = n3198[3]; // extract
  /*# t80_mcode.vhd:1103:33 */
  assign n4144 = n3590[3]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4145 = n3631[3]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4146 = n3727[3]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4147 = n3901[3]; // extract
  /*# t80_mcode.vhd:1322:33 */
  assign n4148 = n3967[3]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4151 = n4148;
      59'b00001000000000000000000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4151 = n4147;
      59'b00000010000000000000000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4151 = n4146;
      59'b00000000010000000000000000000000000000000000000000000000000: n4151 = n4145;
      59'b00000000001000000000000000000000000000000000000000000000000: n4151 = n4144;
      59'b00000000000100000000000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4151 = n3272;
      59'b00000000000000000000000100000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4151 = n4143;
      59'b00000000000000000000000000010000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4151 = n4142;
      59'b00000000000000000000000000000000100000000000000000000000000: n4151 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4151 = n4140;
      59'b00000000000000000000000000000000001000000000000000000000000: n4151 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4151 = n4138;
      59'b00000000000000000000000000000000000000010000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4151 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4151 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4151 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4151 = n4137;
      59'b00000000000000000000000000000000000000000000100000000000000: n4151 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4151 = n4136;
      59'b00000000000000000000000000000000000000000000001000000000000: n4151 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4151 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4151 = n4135;
      59'b00000000000000000000000000000000000000000000000001000000000: n4151 = n4134;
      59'b00000000000000000000000000000000000000000000000000100000000: n4151 = n4133;
      59'b00000000000000000000000000000000000000000000000000010000000: n4151 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4151 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4151 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4151 = n2321;
      59'b00000000000000000000000000000000000000000000000000000001000: n4151 = n2281;
      59'b00000000000000000000000000000000000000000000000000000000100: n4151 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4151 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4151 = 1'b0;
      default: n4151 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4157 = n2059;
      59'b01000000000000000000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00100000000000000000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00010000000000000000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00001000000000000000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00000100000000000000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00000010000000000000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00000001000000000000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00000000100000000000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00000000010000000000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00000000001000000000000000000000000000000000000000000000000: n4157 = n3592;
      59'b00000000000100000000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00000000000010000000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00000000000001000000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00000000000000100000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00000000000000010000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00000000000000001000000000000000000000000000000000000000000: n4157 = n2059;
      59'b00000000000000000100000000000000000000000000000000000000000: n4157 = n2059;
      59'b00000000000000000010000000000000000000000000000000000000000: n4157 = n2059;
      59'b00000000000000000001000000000000000000000000000000000000000: n4157 = 4'b1000;
      59'b00000000000000000000100000000000000000000000000000000000000: n4157 = n2059;
      59'b00000000000000000000010000000000000000000000000000000000000: n4157 = n2059;
      59'b00000000000000000000001000000000000000000000000000000000000: n4157 = n3275;
      59'b00000000000000000000000100000000000000000000000000000000000: n4157 = n2059;
      59'b00000000000000000000000010000000000000000000000000000000000: n4157 = n2059;
      59'b00000000000000000000000001000000000000000000000000000000000: n4157 = n2059;
      59'b00000000000000000000000000100000000000000000000000000000000: n4157 = n2059;
      59'b00000000000000000000000000010000000000000000000000000000000: n4157 = n2059;
      59'b00000000000000000000000000001000000000000000000000000000000: n4157 = n2059;
      59'b00000000000000000000000000000100000000000000000000000000000: n4157 = n2059;
      59'b00000000000000000000000000000010000000000000000000000000000: n4157 = 4'b1100;
      59'b00000000000000000000000000000001000000000000000000000000000: n4157 = n3083;
      59'b00000000000000000000000000000000100000000000000000000000000: n4157 = 4'b0010;
      59'b00000000000000000000000000000000010000000000000000000000000: n4157 = n3028;
      59'b00000000000000000000000000000000001000000000000000000000000: n4157 = 4'b0000;
      59'b00000000000000000000000000000000000100000000000000000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000010000000000000000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000001000000000000000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000100000000000000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000010000000000000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000001000000000000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000100000000000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000010000000000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000001000000000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000100000000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000010000000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000001000000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000000100000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000000010000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000000001000000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000000000100000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000000000010000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000000000001000000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000000000000100000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000000000000010000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000000000000001000: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000000000000000100: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000000000000000010: n4157 = n2059;
      59'b00000000000000000000000000000000000000000000000000000000001: n4157 = n2059;
      default: n4157 = 4'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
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
      59'b00000000001000000000000000000000000000000000000000000000000: n4165 = n3595;
      59'b00000000000100000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4165 = 1'b1;
      59'b00000000000000000000100000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4165 = n3279;
      59'b00000000000000000000000100000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4165 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4165 = 1'b1;
      59'b00000000000000000000000000000001000000000000000000000000000: n4165 = n3086;
      59'b00000000000000000000000000000000100000000000000000000000000: n4165 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4165 = n3031;
      59'b00000000000000000000000000000000001000000000000000000000000: n4165 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4165 = n2965;
      59'b00000000000000000000000000000000000010000000000000000000000: n4165 = n2923;
      59'b00000000000000000000000000000000000001000000000000000000000: n4165 = 1'b1;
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
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4170 = n3089;
      59'b00000000000000000000000000000000100000000000000000000000000: n4170 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4170 = n3034;
      59'b00000000000000000000000000000000001000000000000000000000000: n4170 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4170 = 1'b0;
      default: n4170 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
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
      59'b00000000000000000000001000000000000000000000000000000000000: n4173 = n3283;
      59'b00000000000000000000000100000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4173 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4173 = 1'b0;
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
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4176 = 3'b111;
      59'b01000000000000000000000000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00100000000000000000000000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00010000000000000000000000000000000000000000000000000000000: n4176 = n3970;
      59'b00001000000000000000000000000000000000000000000000000000000: n4176 = n3950;
      59'b00000100000000000000000000000000000000000000000000000000000: n4176 = n3905;
      59'b00000010000000000000000000000000000000000000000000000000000: n4176 = n3854;
      59'b00000001000000000000000000000000000000000000000000000000000: n4176 = n3782;
      59'b00000000100000000000000000000000000000000000000000000000000: n4176 = n3730;
      59'b00000000010000000000000000000000000000000000000000000000000: n4176 = n3635;
      59'b00000000001000000000000000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000100000000000000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000010000000000000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000001000000000000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000100000000000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000010000000000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000001000000000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000100000000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000010000000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000001000000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000100000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000010000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000001000000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000100000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000010000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000001000000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000000100000000000000000000000000000000: n4176 = n3199;
      59'b00000000000000000000000000010000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000000001000000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000000000100000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000000000010000000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000000000001000000000000000000000000000: n4176 = n3093;
      59'b00000000000000000000000000000000100000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000000000000010000000000000000000000000: n4176 = n3038;
      59'b00000000000000000000000000000000001000000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000000000000000100000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000000000000000010000000000000000000000: n4176 = n2926;
      59'b00000000000000000000000000000000000001000000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000000000000000000100000000000000000000: n4176 = n2726;
      59'b00000000000000000000000000000000000000010000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000000000000000000001000000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000000000000000000000100000000000000000: n4176 = 3'b111;
      59'b00000000000000000000000000000000000000000010000000000000000: n4176 = n2672;
      59'b00000000000000000000000000000000000000000001000000000000000: n4176 = n2615;
      59'b00000000000000000000000000000000000000000000100000000000000: n4176 = 3'b111;
      59'b00000000000000000000000000000000000000000000010000000000000: n4176 = n2567;
      59'b00000000000000000000000000000000000000000000001000000000000: n4176 = n2534;
      59'b00000000000000000000000000000000000000000000000100000000000: n4176 = 3'b111;
      59'b00000000000000000000000000000000000000000000000010000000000: n4176 = n2447;
      59'b00000000000000000000000000000000000000000000000001000000000: n4176 = n2421;
      59'b00000000000000000000000000000000000000000000000000100000000: n4176 = n2401;
      59'b00000000000000000000000000000000000000000000000000010000000: n4176 = n2381;
      59'b00000000000000000000000000000000000000000000000000001000000: n4176 = n2358;
      59'b00000000000000000000000000000000000000000000000000000100000: n4176 = n2341;
      59'b00000000000000000000000000000000000000000000000000000010000: n4176 = n2324;
      59'b00000000000000000000000000000000000000000000000000000001000: n4176 = n2284;
      59'b00000000000000000000000000000000000000000000000000000000100: n4176 = n2250;
      59'b00000000000000000000000000000000000000000000000000000000010: n4176 = 3'b111;
      59'b00000000000000000000000000000000000000000000000000000000001: n4176 = 3'b111;
      default: n4176 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4179 = n3973;
      59'b00001000000000000000000000000000000000000000000000000000000: n4179 = n3953;
      59'b00000100000000000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4179 = 1'b0;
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
      59'b00000000000000000000000000100000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4179 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4179 = 1'b0;
      default: n4179 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4182 = n3857;
      59'b00000001000000000000000000000000000000000000000000000000000: n4182 = n3785;
      59'b00000000100000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4182 = n3411;
      59'b00000000000000000010000000000000000000000000000000000000000: n4182 = n3350;
      59'b00000000000000000001000000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4182 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4182 = n3201;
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
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4185 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4185 = n3598;
      59'b00000000000100000000000000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4185 = n3560;
      59'b00000000000001000000000000000000000000000000000000000000000: n4185 = n3534;
      59'b00000000000000100000000000000000000000000000000000000000000: n4185 = n3507;
      59'b00000000000000010000000000000000000000000000000000000000000: n4185 = n3481;
      59'b00000000000000001000000000000000000000000000000000000000000: n4185 = n3454;
      59'b00000000000000000100000000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4185 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4185 = 1'b0;
      default: n4185 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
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
      59'b00000000001000000000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4189 = 1'b1;
      59'b00000000000010000000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4189 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4189 = 1'b0;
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
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4192 = n3733;
      59'b00000000010000000000000000000000000000000000000000000000000: n4192 = n3638;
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
      59'b00000000000000000000000000100000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4192 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4192 = 1'b0;
      default: n4192 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4195 = n3908;
      59'b00000010000000000000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4195 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4195 = 1'b0;
      default: n4195 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4198 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4198 = n3860;
      59'b00000001000000000000000000000000000000000000000000000000000: n4198 = n3788;
      59'b00000000100000000000000000000000000000000000000000000000000: n4198 = n3736;
      59'b00000000010000000000000000000000000000000000000000000000000: n4198 = n3641;
      59'b00000000001000000000000000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4198 = n3414;
      59'b00000000000000000010000000000000000000000000000000000000000: n4198 = n3353;
      59'b00000000000000000001000000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4198 = n3203;
      59'b00000000000000000000000000010000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4198 = n2729;
      59'b00000000000000000000000000000000000000010000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4198 = n2570;
      59'b00000000000000000000000000000000000000000000001000000000000: n4198 = n2537;
      59'b00000000000000000000000000000000000000000000000100000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4198 = n2450;
      59'b00000000000000000000000000000000000000000000000001000000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4198 = n2384;
      59'b00000000000000000000000000000000000000000000000000001000000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4198 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4198 = 1'b0;
      default: n4198 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4201 = n3739;
      59'b00000000010000000000000000000000000000000000000000000000000: n4201 = n3644;
      59'b00000000001000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4201 = n3417;
      59'b00000000000000000010000000000000000000000000000000000000000: n4201 = n3356;
      59'b00000000000000000001000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4201 = n2732;
      59'b00000000000000000000000000000000000000010000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4201 = n2573;
      59'b00000000000000000000000000000000000000000000001000000000000: n4201 = n2540;
      59'b00000000000000000000000000000000000000000000000100000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4201 = 1'b0;
      default: n4201 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4205 = 1'b1;
      59'b00000000000000000000000000000000000000000000010000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4205 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4205 = 1'b0;
      default: n4205 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4209 = 1'b1;
      59'b00000000000000000000000000000000000000000010000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4209 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4209 = 1'b0;
      default: n4209 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4213 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4213 = 1'b1;
      default: n4213 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4217 = 1'b1;
      59'b00000000000000000000000000000000000000000100000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4217 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4217 = 1'b0;
      default: n4217 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4221 = 1'b1;
      59'b00000000000000000000000000000000000000001000000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4221 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4221 = 1'b0;
      default: n4221 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4224 = n3602;
      59'b00000000000100000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4224 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4224 = 1'b0;
      default: n4224 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4228 = 1'b1;
      59'b00000000000000000000000000000010000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4228 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4228 = 1'b0;
      default: n4228 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4232 = 1'b1;
      59'b00000000000000000000000000000100000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4232 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4232 = 1'b0;
      default: n4232 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4236 = 1'b1;
      59'b00000000000000000000000000001000000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4236 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4236 = 1'b0;
      default: n4236 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000010000000000000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000010000000000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000001000000000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n4239 = n3286;
      59'b00000000000000000000000100000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000010000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000010000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000000000100000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4239 = n2453;
      59'b00000000000000000000000000000000000000000000000001000000000: n4239 = n2424;
      59'b00000000000000000000000000000000000000000000000000100000000: n4239 = n2404;
      59'b00000000000000000000000000000000000000000000000000010000000: n4239 = n2387;
      59'b00000000000000000000000000000000000000000000000000001000000: n4239 = n2361;
      59'b00000000000000000000000000000000000000000000000000000100000: n4239 = n2344;
      59'b00000000000000000000000000000000000000000000000000000010000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4239 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4239 = 2'b00;
      default: n4239 = 2'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4243 = 1'b1;
      59'b00000000000000000000000001000000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4243 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4243 = 1'b0;
      default: n4243 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4247 = 1'b1;
      59'b00000000000000000000000010000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4247 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4247 = 1'b0;
      default: n4247 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4251 = 1'b1;
      59'b00000000000000000000000000100000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4251 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4251 = 1'b0;
      default: n4251 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4254 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4254 = n3605;
      59'b00000000000100000000000000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4254 = n3563;
      59'b00000000000001000000000000000000000000000000000000000000000: n4254 = n3537;
      59'b00000000000000100000000000000000000000000000000000000000000: n4254 = n3510;
      59'b00000000000000010000000000000000000000000000000000000000000: n4254 = n3484;
      59'b00000000000000001000000000000000000000000000000000000000000: n4254 = n3457;
      59'b00000000000000000100000000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4254 = n3290;
      59'b00000000000000000000000100000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4254 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4254 = 1'b0;
      default: n4254 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3988)
      59'b10000000000000000000000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4257 = n3976;
      59'b00001000000000000000000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4257 = n3912;
      59'b00000010000000000000000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4257 = n3743;
      59'b00000000010000000000000000000000000000000000000000000000000: n4257 = n3648;
      59'b00000000001000000000000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4257 = n3204;
      59'b00000000000000000000000000010000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4257 = n3096;
      59'b00000000000000000000000000000000100000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4257 = n3041;
      59'b00000000000000000000000000000000001000000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4257 = n2736;
      59'b00000000000000000000000000000000000000010000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4257 = n2619;
      59'b00000000000000000000000000000000000000000000100000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4257 = n2577;
      59'b00000000000000000000000000000000000000000000001000000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4257 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4257 = n2456;
      59'b00000000000000000000000000000000000000000000000001000000000: n4257 = n2427;
      59'b00000000000000000000000000000000000000000000000000100000000: n4257 = n2407;
      59'b00000000000000000000000000000000000000000000000000010000000: n4257 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4257 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4257 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4257 = n2327;
      59'b00000000000000000000000000000000000000000000000000000001000: n4257 = n2287;
      59'b00000000000000000000000000000000000000000000000000000000100: n4257 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4257 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4257 = 1'b0;
      default: n4257 = 1'bX;
    endcase
  /*# t80_mcode.vhd:263:17 */
  assign n4259 = iset == 2'b00;
  /*# t80_mcode.vhd:1365:42 */
  assign n4260 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1366:42 */
  assign n4261 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1385:28 */
  assign n4263 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1386:31 */
  assign n4265 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1386:21 */
  assign n4268 = n4265 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1386:21 */
  assign n4270 = n4265 ? 4'b1000 : n2059;
  /*# t80_mcode.vhd:1386:21 */
  assign n4273 = n4265 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1395:26 */
  assign n4274 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1396:21 */
  assign n4276 = n4274 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1396:28 */
  assign n4278 = n4274 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1396:28 */
  assign n4279 = n4276 | n4278;
  /*# t80_mcode.vhd:1398:21 */
  assign n4281 = n4274 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1404:21 */
  assign n4283 = n4274 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1395:21 */
  assign n4284 = {n4283, n4281, n4279};
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4284)
      3'b100: n4286 = n2056;
      3'b010: n4286 = 3'b100;
      3'b001: n4286 = n2056;
      default: n4286 = n2056;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4284)
      3'b100: n4289 = 1'b0;
      3'b010: n4289 = 1'b1;
      3'b001: n4289 = 1'b0;
      default: n4289 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4284)
      3'b100: n4291 = n2059;
      3'b010: n4291 = 4'b1000;
      3'b001: n4291 = n2059;
      default: n4291 = n2059;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4284)
      3'b100: n4294 = 1'b0;
      3'b010: n4294 = 1'b1;
      3'b001: n4294 = 1'b0;
      default: n4294 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4284)
      3'b100: n4298 = 3'b111;
      3'b010: n4298 = 3'b010;
      3'b001: n4298 = 3'b010;
      default: n4298 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4284)
      3'b100: n4301 = 1'b1;
      3'b010: n4301 = 1'b0;
      3'b001: n4301 = 1'b0;
      default: n4301 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1385:17 */
  assign n4304 = n4263 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1385:17 */
  assign n4305 = n4263 ? n2056 : n4286;
  /*# t80_mcode.vhd:1385:17 */
  assign n4306 = n4263 ? n4268 : n4289;
  /*# t80_mcode.vhd:1385:17 */
  assign n4307 = n4263 ? n4270 : n4291;
  /*# t80_mcode.vhd:1385:17 */
  assign n4308 = n4263 ? n4273 : n4294;
  /*# t80_mcode.vhd:1385:17 */
  assign n4310 = n4263 ? 3'b111 : n4298;
  /*# t80_mcode.vhd:1385:17 */
  assign n4312 = n4263 ? 1'b0 : n4301;
  /*# t80_mcode.vhd:1385:17 */
  assign n4315 = n4263 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1369:13 */
  assign n4317 = ir == 8'b00000000;
  /*# t80_mcode.vhd:1369:28 */
  assign n4319 = ir == 8'b00000001;
  /*# t80_mcode.vhd:1369:28 */
  assign n4320 = n4317 | n4319;
  /*# t80_mcode.vhd:1369:39 */
  assign n4322 = ir == 8'b00000010;
  /*# t80_mcode.vhd:1369:39 */
  assign n4323 = n4320 | n4322;
  /*# t80_mcode.vhd:1369:50 */
  assign n4325 = ir == 8'b00000011;
  /*# t80_mcode.vhd:1369:50 */
  assign n4326 = n4323 | n4325;
  /*# t80_mcode.vhd:1369:61 */
  assign n4328 = ir == 8'b00000100;
  /*# t80_mcode.vhd:1369:61 */
  assign n4329 = n4326 | n4328;
  /*# t80_mcode.vhd:1369:72 */
  assign n4331 = ir == 8'b00000101;
  /*# t80_mcode.vhd:1369:72 */
  assign n4332 = n4329 | n4331;
  /*# t80_mcode.vhd:1369:83 */
  assign n4334 = ir == 8'b00000111;
  /*# t80_mcode.vhd:1369:83 */
  assign n4335 = n4332 | n4334;
  /*# t80_mcode.vhd:1370:17 */
  assign n4337 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1370:17 */
  assign n4338 = n4335 | n4337;
  /*# t80_mcode.vhd:1370:28 */
  assign n4340 = ir == 8'b00010001;
  /*# t80_mcode.vhd:1370:28 */
  assign n4341 = n4338 | n4340;
  /*# t80_mcode.vhd:1370:39 */
  assign n4343 = ir == 8'b00010010;
  /*# t80_mcode.vhd:1370:39 */
  assign n4344 = n4341 | n4343;
  /*# t80_mcode.vhd:1370:50 */
  assign n4346 = ir == 8'b00010011;
  /*# t80_mcode.vhd:1370:50 */
  assign n4347 = n4344 | n4346;
  /*# t80_mcode.vhd:1370:61 */
  assign n4349 = ir == 8'b00010100;
  /*# t80_mcode.vhd:1370:61 */
  assign n4350 = n4347 | n4349;
  /*# t80_mcode.vhd:1370:72 */
  assign n4352 = ir == 8'b00010101;
  /*# t80_mcode.vhd:1370:72 */
  assign n4353 = n4350 | n4352;
  /*# t80_mcode.vhd:1370:83 */
  assign n4355 = ir == 8'b00010111;
  /*# t80_mcode.vhd:1370:83 */
  assign n4356 = n4353 | n4355;
  /*# t80_mcode.vhd:1371:17 */
  assign n4358 = ir == 8'b00001000;
  /*# t80_mcode.vhd:1371:17 */
  assign n4359 = n4356 | n4358;
  /*# t80_mcode.vhd:1371:28 */
  assign n4361 = ir == 8'b00001001;
  /*# t80_mcode.vhd:1371:28 */
  assign n4362 = n4359 | n4361;
  /*# t80_mcode.vhd:1371:39 */
  assign n4364 = ir == 8'b00001010;
  /*# t80_mcode.vhd:1371:39 */
  assign n4365 = n4362 | n4364;
  /*# t80_mcode.vhd:1371:50 */
  assign n4367 = ir == 8'b00001011;
  /*# t80_mcode.vhd:1371:50 */
  assign n4368 = n4365 | n4367;
  /*# t80_mcode.vhd:1371:61 */
  assign n4370 = ir == 8'b00001100;
  /*# t80_mcode.vhd:1371:61 */
  assign n4371 = n4368 | n4370;
  /*# t80_mcode.vhd:1371:72 */
  assign n4373 = ir == 8'b00001101;
  /*# t80_mcode.vhd:1371:72 */
  assign n4374 = n4371 | n4373;
  /*# t80_mcode.vhd:1371:83 */
  assign n4376 = ir == 8'b00001111;
  /*# t80_mcode.vhd:1371:83 */
  assign n4377 = n4374 | n4376;
  /*# t80_mcode.vhd:1372:17 */
  assign n4379 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1372:17 */
  assign n4380 = n4377 | n4379;
  /*# t80_mcode.vhd:1372:28 */
  assign n4382 = ir == 8'b00011001;
  /*# t80_mcode.vhd:1372:28 */
  assign n4383 = n4380 | n4382;
  /*# t80_mcode.vhd:1372:39 */
  assign n4385 = ir == 8'b00011010;
  /*# t80_mcode.vhd:1372:39 */
  assign n4386 = n4383 | n4385;
  /*# t80_mcode.vhd:1372:50 */
  assign n4388 = ir == 8'b00011011;
  /*# t80_mcode.vhd:1372:50 */
  assign n4389 = n4386 | n4388;
  /*# t80_mcode.vhd:1372:61 */
  assign n4391 = ir == 8'b00011100;
  /*# t80_mcode.vhd:1372:61 */
  assign n4392 = n4389 | n4391;
  /*# t80_mcode.vhd:1372:72 */
  assign n4394 = ir == 8'b00011101;
  /*# t80_mcode.vhd:1372:72 */
  assign n4395 = n4392 | n4394;
  /*# t80_mcode.vhd:1372:83 */
  assign n4397 = ir == 8'b00011111;
  /*# t80_mcode.vhd:1372:83 */
  assign n4398 = n4395 | n4397;
  /*# t80_mcode.vhd:1373:17 */
  assign n4400 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1373:17 */
  assign n4401 = n4398 | n4400;
  /*# t80_mcode.vhd:1373:28 */
  assign n4403 = ir == 8'b00100001;
  /*# t80_mcode.vhd:1373:28 */
  assign n4404 = n4401 | n4403;
  /*# t80_mcode.vhd:1373:39 */
  assign n4406 = ir == 8'b00100010;
  /*# t80_mcode.vhd:1373:39 */
  assign n4407 = n4404 | n4406;
  /*# t80_mcode.vhd:1373:50 */
  assign n4409 = ir == 8'b00100011;
  /*# t80_mcode.vhd:1373:50 */
  assign n4410 = n4407 | n4409;
  /*# t80_mcode.vhd:1373:61 */
  assign n4412 = ir == 8'b00100100;
  /*# t80_mcode.vhd:1373:61 */
  assign n4413 = n4410 | n4412;
  /*# t80_mcode.vhd:1373:72 */
  assign n4415 = ir == 8'b00100101;
  /*# t80_mcode.vhd:1373:72 */
  assign n4416 = n4413 | n4415;
  /*# t80_mcode.vhd:1373:83 */
  assign n4418 = ir == 8'b00100111;
  /*# t80_mcode.vhd:1373:83 */
  assign n4419 = n4416 | n4418;
  /*# t80_mcode.vhd:1374:17 */
  assign n4421 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1374:17 */
  assign n4422 = n4419 | n4421;
  /*# t80_mcode.vhd:1374:28 */
  assign n4424 = ir == 8'b00101001;
  /*# t80_mcode.vhd:1374:28 */
  assign n4425 = n4422 | n4424;
  /*# t80_mcode.vhd:1374:39 */
  assign n4427 = ir == 8'b00101010;
  /*# t80_mcode.vhd:1374:39 */
  assign n4428 = n4425 | n4427;
  /*# t80_mcode.vhd:1374:50 */
  assign n4430 = ir == 8'b00101011;
  /*# t80_mcode.vhd:1374:50 */
  assign n4431 = n4428 | n4430;
  /*# t80_mcode.vhd:1374:61 */
  assign n4433 = ir == 8'b00101100;
  /*# t80_mcode.vhd:1374:61 */
  assign n4434 = n4431 | n4433;
  /*# t80_mcode.vhd:1374:72 */
  assign n4436 = ir == 8'b00101101;
  /*# t80_mcode.vhd:1374:72 */
  assign n4437 = n4434 | n4436;
  /*# t80_mcode.vhd:1374:83 */
  assign n4439 = ir == 8'b00101111;
  /*# t80_mcode.vhd:1374:83 */
  assign n4440 = n4437 | n4439;
  /*# t80_mcode.vhd:1375:17 */
  assign n4442 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1375:17 */
  assign n4443 = n4440 | n4442;
  /*# t80_mcode.vhd:1375:28 */
  assign n4445 = ir == 8'b00110001;
  /*# t80_mcode.vhd:1375:28 */
  assign n4446 = n4443 | n4445;
  /*# t80_mcode.vhd:1375:39 */
  assign n4448 = ir == 8'b00110010;
  /*# t80_mcode.vhd:1375:39 */
  assign n4449 = n4446 | n4448;
  /*# t80_mcode.vhd:1375:50 */
  assign n4451 = ir == 8'b00110011;
  /*# t80_mcode.vhd:1375:50 */
  assign n4452 = n4449 | n4451;
  /*# t80_mcode.vhd:1375:61 */
  assign n4454 = ir == 8'b00110100;
  /*# t80_mcode.vhd:1375:61 */
  assign n4455 = n4452 | n4454;
  /*# t80_mcode.vhd:1375:72 */
  assign n4457 = ir == 8'b00110101;
  /*# t80_mcode.vhd:1375:72 */
  assign n4458 = n4455 | n4457;
  /*# t80_mcode.vhd:1375:83 */
  assign n4460 = ir == 8'b00110111;
  /*# t80_mcode.vhd:1375:83 */
  assign n4461 = n4458 | n4460;
  /*# t80_mcode.vhd:1376:17 */
  assign n4463 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1376:17 */
  assign n4464 = n4461 | n4463;
  /*# t80_mcode.vhd:1376:28 */
  assign n4466 = ir == 8'b00111001;
  /*# t80_mcode.vhd:1376:28 */
  assign n4467 = n4464 | n4466;
  /*# t80_mcode.vhd:1376:39 */
  assign n4469 = ir == 8'b00111010;
  /*# t80_mcode.vhd:1376:39 */
  assign n4470 = n4467 | n4469;
  /*# t80_mcode.vhd:1376:50 */
  assign n4472 = ir == 8'b00111011;
  /*# t80_mcode.vhd:1376:50 */
  assign n4473 = n4470 | n4472;
  /*# t80_mcode.vhd:1376:61 */
  assign n4475 = ir == 8'b00111100;
  /*# t80_mcode.vhd:1376:61 */
  assign n4476 = n4473 | n4475;
  /*# t80_mcode.vhd:1376:72 */
  assign n4478 = ir == 8'b00111101;
  /*# t80_mcode.vhd:1376:72 */
  assign n4479 = n4476 | n4478;
  /*# t80_mcode.vhd:1376:83 */
  assign n4481 = ir == 8'b00111111;
  /*# t80_mcode.vhd:1376:83 */
  assign n4482 = n4479 | n4481;
  /*# t80_mcode.vhd:1420:22 */
  assign n4483 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1421:17 */
  assign n4485 = n4483 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1421:24 */
  assign n4487 = n4483 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1421:24 */
  assign n4488 = n4485 | n4487;
  /*# t80_mcode.vhd:1423:17 */
  assign n4490 = n4483 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1429:17 */
  assign n4492 = n4483 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1420:17 */
  assign n4493 = {n4492, n4490, n4488};
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4493)
      3'b100: n4495 = n2056;
      3'b010: n4495 = 3'b100;
      3'b001: n4495 = n2056;
      default: n4495 = n2056;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4493)
      3'b100: n4498 = 1'b0;
      3'b010: n4498 = 1'b1;
      3'b001: n4498 = 1'b0;
      default: n4498 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4493)
      3'b100: n4500 = n2059;
      3'b010: n4500 = 4'b1000;
      3'b001: n4500 = n2059;
      default: n4500 = n2059;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4493)
      3'b100: n4503 = 1'b0;
      3'b010: n4503 = 1'b1;
      3'b001: n4503 = 1'b0;
      default: n4503 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4493)
      3'b100: n4507 = 3'b111;
      3'b010: n4507 = 3'b010;
      3'b001: n4507 = 3'b010;
      default: n4507 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4493)
      3'b100: n4510 = 1'b1;
      3'b010: n4510 = 1'b0;
      3'b001: n4510 = 1'b0;
      default: n4510 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1410:13 */
  assign n4512 = ir == 8'b00000110;
  /*# t80_mcode.vhd:1410:28 */
  assign n4514 = ir == 8'b00010110;
  /*# t80_mcode.vhd:1410:28 */
  assign n4515 = n4512 | n4514;
  /*# t80_mcode.vhd:1410:39 */
  assign n4517 = ir == 8'b00001110;
  /*# t80_mcode.vhd:1410:39 */
  assign n4518 = n4515 | n4517;
  /*# t80_mcode.vhd:1410:50 */
  assign n4520 = ir == 8'b00011110;
  /*# t80_mcode.vhd:1410:50 */
  assign n4521 = n4518 | n4520;
  /*# t80_mcode.vhd:1410:61 */
  assign n4523 = ir == 8'b00101110;
  /*# t80_mcode.vhd:1410:61 */
  assign n4524 = n4521 | n4523;
  /*# t80_mcode.vhd:1410:72 */
  assign n4526 = ir == 8'b00111110;
  /*# t80_mcode.vhd:1410:72 */
  assign n4527 = n4524 | n4526;
  /*# t80_mcode.vhd:1410:83 */
  assign n4529 = ir == 8'b00100110;
  /*# t80_mcode.vhd:1410:83 */
  assign n4530 = n4527 | n4529;
  /*# t80_mcode.vhd:1410:94 */
  assign n4532 = ir == 8'b00110110;
  /*# t80_mcode.vhd:1410:94 */
  assign n4533 = n4530 | n4532;
  /*# t80_mcode.vhd:1442:28 */
  assign n4535 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1443:31 */
  assign n4537 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1444:52 */
  assign n4538 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1442:17 */
  assign n4539 = n4562 ? n4538 : n4261;
  /*# t80_mcode.vhd:1443:21 */
  assign n4541 = n4537 ? 4'b1001 : n2059;
  /*# t80_mcode.vhd:1451:26 */
  assign n4542 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1452:21 */
  assign n4544 = n4542 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1452:28 */
  assign n4546 = n4542 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1452:28 */
  assign n4547 = n4544 | n4546;
  /*# t80_mcode.vhd:1454:21 */
  assign n4549 = n4542 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1451:21 */
  assign n4550 = {n4549, n4547};
  /*# t80_mcode.vhd:1451:21 */
  always @*
    case (n4550)
      2'b10: n4552 = 3'b100;
      2'b01: n4552 = n2056;
      default: n4552 = n2056;
    endcase
  /*# t80_mcode.vhd:1451:21 */
  always @*
    case (n4550)
      2'b10: n4554 = 4'b1001;
      2'b01: n4554 = n2059;
      default: n4554 = n2059;
    endcase
  /*# t80_mcode.vhd:1451:21 */
  always @*
    case (n4550)
      2'b10: n4557 = 3'b111;
      2'b01: n4557 = 3'b010;
      default: n4557 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1442:17 */
  assign n4560 = n4535 ? 3'b001 : 3'b010;
  /*# t80_mcode.vhd:1442:17 */
  assign n4561 = n4535 ? n2056 : n4552;
  /*# t80_mcode.vhd:1442:17 */
  assign n4562 = n4537 & n4535;
  /*# t80_mcode.vhd:1442:17 */
  assign n4563 = n4535 ? n4541 : n4554;
  /*# t80_mcode.vhd:1442:17 */
  assign n4565 = n4535 ? 3'b111 : n4557;
  /*# t80_mcode.vhd:1442:17 */
  assign n4568 = n4535 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1433:13 */
  assign n4570 = ir == 8'b01000000;
  /*# t80_mcode.vhd:1433:28 */
  assign n4572 = ir == 8'b01000001;
  /*# t80_mcode.vhd:1433:28 */
  assign n4573 = n4570 | n4572;
  /*# t80_mcode.vhd:1433:39 */
  assign n4575 = ir == 8'b01000010;
  /*# t80_mcode.vhd:1433:39 */
  assign n4576 = n4573 | n4575;
  /*# t80_mcode.vhd:1433:50 */
  assign n4578 = ir == 8'b01000011;
  /*# t80_mcode.vhd:1433:50 */
  assign n4579 = n4576 | n4578;
  /*# t80_mcode.vhd:1433:61 */
  assign n4581 = ir == 8'b01000100;
  /*# t80_mcode.vhd:1433:61 */
  assign n4582 = n4579 | n4581;
  /*# t80_mcode.vhd:1433:72 */
  assign n4584 = ir == 8'b01000101;
  /*# t80_mcode.vhd:1433:72 */
  assign n4585 = n4582 | n4584;
  /*# t80_mcode.vhd:1433:83 */
  assign n4587 = ir == 8'b01000111;
  /*# t80_mcode.vhd:1433:83 */
  assign n4588 = n4585 | n4587;
  /*# t80_mcode.vhd:1434:17 */
  assign n4590 = ir == 8'b01001000;
  /*# t80_mcode.vhd:1434:17 */
  assign n4591 = n4588 | n4590;
  /*# t80_mcode.vhd:1434:28 */
  assign n4593 = ir == 8'b01001001;
  /*# t80_mcode.vhd:1434:28 */
  assign n4594 = n4591 | n4593;
  /*# t80_mcode.vhd:1434:39 */
  assign n4596 = ir == 8'b01001010;
  /*# t80_mcode.vhd:1434:39 */
  assign n4597 = n4594 | n4596;
  /*# t80_mcode.vhd:1434:50 */
  assign n4599 = ir == 8'b01001011;
  /*# t80_mcode.vhd:1434:50 */
  assign n4600 = n4597 | n4599;
  /*# t80_mcode.vhd:1434:61 */
  assign n4602 = ir == 8'b01001100;
  /*# t80_mcode.vhd:1434:61 */
  assign n4603 = n4600 | n4602;
  /*# t80_mcode.vhd:1434:72 */
  assign n4605 = ir == 8'b01001101;
  /*# t80_mcode.vhd:1434:72 */
  assign n4606 = n4603 | n4605;
  /*# t80_mcode.vhd:1434:83 */
  assign n4608 = ir == 8'b01001111;
  /*# t80_mcode.vhd:1434:83 */
  assign n4609 = n4606 | n4608;
  /*# t80_mcode.vhd:1435:17 */
  assign n4611 = ir == 8'b01010000;
  /*# t80_mcode.vhd:1435:17 */
  assign n4612 = n4609 | n4611;
  /*# t80_mcode.vhd:1435:28 */
  assign n4614 = ir == 8'b01010001;
  /*# t80_mcode.vhd:1435:28 */
  assign n4615 = n4612 | n4614;
  /*# t80_mcode.vhd:1435:39 */
  assign n4617 = ir == 8'b01010010;
  /*# t80_mcode.vhd:1435:39 */
  assign n4618 = n4615 | n4617;
  /*# t80_mcode.vhd:1435:50 */
  assign n4620 = ir == 8'b01010011;
  /*# t80_mcode.vhd:1435:50 */
  assign n4621 = n4618 | n4620;
  /*# t80_mcode.vhd:1435:61 */
  assign n4623 = ir == 8'b01010100;
  /*# t80_mcode.vhd:1435:61 */
  assign n4624 = n4621 | n4623;
  /*# t80_mcode.vhd:1435:72 */
  assign n4626 = ir == 8'b01010101;
  /*# t80_mcode.vhd:1435:72 */
  assign n4627 = n4624 | n4626;
  /*# t80_mcode.vhd:1435:83 */
  assign n4629 = ir == 8'b01010111;
  /*# t80_mcode.vhd:1435:83 */
  assign n4630 = n4627 | n4629;
  /*# t80_mcode.vhd:1436:17 */
  assign n4632 = ir == 8'b01011000;
  /*# t80_mcode.vhd:1436:17 */
  assign n4633 = n4630 | n4632;
  /*# t80_mcode.vhd:1436:28 */
  assign n4635 = ir == 8'b01011001;
  /*# t80_mcode.vhd:1436:28 */
  assign n4636 = n4633 | n4635;
  /*# t80_mcode.vhd:1436:39 */
  assign n4638 = ir == 8'b01011010;
  /*# t80_mcode.vhd:1436:39 */
  assign n4639 = n4636 | n4638;
  /*# t80_mcode.vhd:1436:50 */
  assign n4641 = ir == 8'b01011011;
  /*# t80_mcode.vhd:1436:50 */
  assign n4642 = n4639 | n4641;
  /*# t80_mcode.vhd:1436:61 */
  assign n4644 = ir == 8'b01011100;
  /*# t80_mcode.vhd:1436:61 */
  assign n4645 = n4642 | n4644;
  /*# t80_mcode.vhd:1436:72 */
  assign n4647 = ir == 8'b01011101;
  /*# t80_mcode.vhd:1436:72 */
  assign n4648 = n4645 | n4647;
  /*# t80_mcode.vhd:1436:83 */
  assign n4650 = ir == 8'b01011111;
  /*# t80_mcode.vhd:1436:83 */
  assign n4651 = n4648 | n4650;
  /*# t80_mcode.vhd:1437:17 */
  assign n4653 = ir == 8'b01100000;
  /*# t80_mcode.vhd:1437:17 */
  assign n4654 = n4651 | n4653;
  /*# t80_mcode.vhd:1437:28 */
  assign n4656 = ir == 8'b01100001;
  /*# t80_mcode.vhd:1437:28 */
  assign n4657 = n4654 | n4656;
  /*# t80_mcode.vhd:1437:39 */
  assign n4659 = ir == 8'b01100010;
  /*# t80_mcode.vhd:1437:39 */
  assign n4660 = n4657 | n4659;
  /*# t80_mcode.vhd:1437:50 */
  assign n4662 = ir == 8'b01100011;
  /*# t80_mcode.vhd:1437:50 */
  assign n4663 = n4660 | n4662;
  /*# t80_mcode.vhd:1437:61 */
  assign n4665 = ir == 8'b01100100;
  /*# t80_mcode.vhd:1437:61 */
  assign n4666 = n4663 | n4665;
  /*# t80_mcode.vhd:1437:72 */
  assign n4668 = ir == 8'b01100101;
  /*# t80_mcode.vhd:1437:72 */
  assign n4669 = n4666 | n4668;
  /*# t80_mcode.vhd:1437:83 */
  assign n4671 = ir == 8'b01100111;
  /*# t80_mcode.vhd:1437:83 */
  assign n4672 = n4669 | n4671;
  /*# t80_mcode.vhd:1438:17 */
  assign n4674 = ir == 8'b01101000;
  /*# t80_mcode.vhd:1438:17 */
  assign n4675 = n4672 | n4674;
  /*# t80_mcode.vhd:1438:28 */
  assign n4677 = ir == 8'b01101001;
  /*# t80_mcode.vhd:1438:28 */
  assign n4678 = n4675 | n4677;
  /*# t80_mcode.vhd:1438:39 */
  assign n4680 = ir == 8'b01101010;
  /*# t80_mcode.vhd:1438:39 */
  assign n4681 = n4678 | n4680;
  /*# t80_mcode.vhd:1438:50 */
  assign n4683 = ir == 8'b01101011;
  /*# t80_mcode.vhd:1438:50 */
  assign n4684 = n4681 | n4683;
  /*# t80_mcode.vhd:1438:61 */
  assign n4686 = ir == 8'b01101100;
  /*# t80_mcode.vhd:1438:61 */
  assign n4687 = n4684 | n4686;
  /*# t80_mcode.vhd:1438:72 */
  assign n4689 = ir == 8'b01101101;
  /*# t80_mcode.vhd:1438:72 */
  assign n4690 = n4687 | n4689;
  /*# t80_mcode.vhd:1438:83 */
  assign n4692 = ir == 8'b01101111;
  /*# t80_mcode.vhd:1438:83 */
  assign n4693 = n4690 | n4692;
  /*# t80_mcode.vhd:1439:17 */
  assign n4695 = ir == 8'b01110000;
  /*# t80_mcode.vhd:1439:17 */
  assign n4696 = n4693 | n4695;
  /*# t80_mcode.vhd:1439:28 */
  assign n4698 = ir == 8'b01110001;
  /*# t80_mcode.vhd:1439:28 */
  assign n4699 = n4696 | n4698;
  /*# t80_mcode.vhd:1439:39 */
  assign n4701 = ir == 8'b01110010;
  /*# t80_mcode.vhd:1439:39 */
  assign n4702 = n4699 | n4701;
  /*# t80_mcode.vhd:1439:50 */
  assign n4704 = ir == 8'b01110011;
  /*# t80_mcode.vhd:1439:50 */
  assign n4705 = n4702 | n4704;
  /*# t80_mcode.vhd:1439:61 */
  assign n4707 = ir == 8'b01110100;
  /*# t80_mcode.vhd:1439:61 */
  assign n4708 = n4705 | n4707;
  /*# t80_mcode.vhd:1439:72 */
  assign n4710 = ir == 8'b01110101;
  /*# t80_mcode.vhd:1439:72 */
  assign n4711 = n4708 | n4710;
  /*# t80_mcode.vhd:1439:83 */
  assign n4713 = ir == 8'b01110111;
  /*# t80_mcode.vhd:1439:83 */
  assign n4714 = n4711 | n4713;
  /*# t80_mcode.vhd:1440:17 */
  assign n4716 = ir == 8'b01111000;
  /*# t80_mcode.vhd:1440:17 */
  assign n4717 = n4714 | n4716;
  /*# t80_mcode.vhd:1440:28 */
  assign n4719 = ir == 8'b01111001;
  /*# t80_mcode.vhd:1440:28 */
  assign n4720 = n4717 | n4719;
  /*# t80_mcode.vhd:1440:39 */
  assign n4722 = ir == 8'b01111010;
  /*# t80_mcode.vhd:1440:39 */
  assign n4723 = n4720 | n4722;
  /*# t80_mcode.vhd:1440:50 */
  assign n4725 = ir == 8'b01111011;
  /*# t80_mcode.vhd:1440:50 */
  assign n4726 = n4723 | n4725;
  /*# t80_mcode.vhd:1440:61 */
  assign n4728 = ir == 8'b01111100;
  /*# t80_mcode.vhd:1440:61 */
  assign n4729 = n4726 | n4728;
  /*# t80_mcode.vhd:1440:72 */
  assign n4731 = ir == 8'b01111101;
  /*# t80_mcode.vhd:1440:72 */
  assign n4732 = n4729 | n4731;
  /*# t80_mcode.vhd:1440:83 */
  assign n4734 = ir == 8'b01111111;
  /*# t80_mcode.vhd:1440:83 */
  assign n4735 = n4732 | n4734;
  /*# t80_mcode.vhd:1463:22 */
  assign n4736 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1464:17 */
  assign n4738 = n4736 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1464:24 */
  assign n4740 = n4736 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1464:24 */
  assign n4741 = n4738 | n4740;
  /*# t80_mcode.vhd:1466:17 */
  assign n4743 = n4736 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1463:17 */
  assign n4744 = {n4743, n4741};
  /*# t80_mcode.vhd:1463:17 */
  always @*
    case (n4744)
      2'b10: n4746 = 3'b100;
      2'b01: n4746 = n2056;
      default: n4746 = n2056;
    endcase
  /*# t80_mcode.vhd:1463:17 */
  always @*
    case (n4744)
      2'b10: n4748 = 4'b1001;
      2'b01: n4748 = n2059;
      default: n4748 = n2059;
    endcase
  /*# t80_mcode.vhd:1463:17 */
  always @*
    case (n4744)
      2'b10: n4751 = 3'b111;
      2'b01: n4751 = 3'b010;
      default: n4751 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1460:13 */
  assign n4753 = ir == 8'b01000110;
  /*# t80_mcode.vhd:1460:28 */
  assign n4755 = ir == 8'b01001110;
  /*# t80_mcode.vhd:1460:28 */
  assign n4756 = n4753 | n4755;
  /*# t80_mcode.vhd:1460:39 */
  assign n4758 = ir == 8'b01010110;
  /*# t80_mcode.vhd:1460:39 */
  assign n4759 = n4756 | n4758;
  /*# t80_mcode.vhd:1460:50 */
  assign n4761 = ir == 8'b01011110;
  /*# t80_mcode.vhd:1460:50 */
  assign n4762 = n4759 | n4761;
  /*# t80_mcode.vhd:1460:61 */
  assign n4764 = ir == 8'b01100110;
  /*# t80_mcode.vhd:1460:61 */
  assign n4765 = n4762 | n4764;
  /*# t80_mcode.vhd:1460:72 */
  assign n4767 = ir == 8'b01101110;
  /*# t80_mcode.vhd:1460:72 */
  assign n4768 = n4765 | n4767;
  /*# t80_mcode.vhd:1460:83 */
  assign n4770 = ir == 8'b01110110;
  /*# t80_mcode.vhd:1460:83 */
  assign n4771 = n4768 | n4770;
  /*# t80_mcode.vhd:1460:94 */
  assign n4773 = ir == 8'b01111110;
  /*# t80_mcode.vhd:1460:94 */
  assign n4774 = n4771 | n4773;
  /*# t80_mcode.vhd:1480:28 */
  assign n4776 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1481:31 */
  assign n4778 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1481:21 */
  assign n4781 = n4778 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1481:21 */
  assign n4783 = n4778 ? 4'b1010 : n2059;
  /*# t80_mcode.vhd:1481:21 */
  assign n4786 = n4778 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1490:26 */
  assign n4787 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1491:21 */
  assign n4789 = n4787 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1491:28 */
  assign n4791 = n4787 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1491:28 */
  assign n4792 = n4789 | n4791;
  /*# t80_mcode.vhd:1493:21 */
  assign n4794 = n4787 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1499:21 */
  assign n4796 = n4787 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1490:21 */
  assign n4797 = {n4796, n4794, n4792};
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4797)
      3'b100: n4799 = n2056;
      3'b010: n4799 = 3'b100;
      3'b001: n4799 = n2056;
      default: n4799 = n2056;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4797)
      3'b100: n4802 = 1'b0;
      3'b010: n4802 = 1'b1;
      3'b001: n4802 = 1'b0;
      default: n4802 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4797)
      3'b100: n4804 = n2059;
      3'b010: n4804 = 4'b1010;
      3'b001: n4804 = n2059;
      default: n4804 = n2059;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4797)
      3'b100: n4807 = 1'b0;
      3'b010: n4807 = 1'b1;
      3'b001: n4807 = 1'b0;
      default: n4807 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4797)
      3'b100: n4811 = 3'b111;
      3'b010: n4811 = 3'b010;
      3'b001: n4811 = 3'b010;
      default: n4811 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4797)
      3'b100: n4814 = 1'b1;
      3'b010: n4814 = 1'b0;
      3'b001: n4814 = 1'b0;
      default: n4814 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1480:17 */
  assign n4817 = n4776 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1480:17 */
  assign n4818 = n4776 ? n2056 : n4799;
  /*# t80_mcode.vhd:1480:17 */
  assign n4819 = n4776 ? n4781 : n4802;
  /*# t80_mcode.vhd:1480:17 */
  assign n4820 = n4776 ? n4783 : n4804;
  /*# t80_mcode.vhd:1480:17 */
  assign n4821 = n4776 ? n4786 : n4807;
  /*# t80_mcode.vhd:1480:17 */
  assign n4823 = n4776 ? 3'b111 : n4811;
  /*# t80_mcode.vhd:1480:17 */
  assign n4825 = n4776 ? 1'b0 : n4814;
  /*# t80_mcode.vhd:1480:17 */
  assign n4828 = n4776 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1471:13 */
  assign n4830 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1471:28 */
  assign n4832 = ir == 8'b11000001;
  /*# t80_mcode.vhd:1471:28 */
  assign n4833 = n4830 | n4832;
  /*# t80_mcode.vhd:1471:39 */
  assign n4835 = ir == 8'b11000010;
  /*# t80_mcode.vhd:1471:39 */
  assign n4836 = n4833 | n4835;
  /*# t80_mcode.vhd:1471:50 */
  assign n4838 = ir == 8'b11000011;
  /*# t80_mcode.vhd:1471:50 */
  assign n4839 = n4836 | n4838;
  /*# t80_mcode.vhd:1471:61 */
  assign n4841 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1471:61 */
  assign n4842 = n4839 | n4841;
  /*# t80_mcode.vhd:1471:72 */
  assign n4844 = ir == 8'b11000101;
  /*# t80_mcode.vhd:1471:72 */
  assign n4845 = n4842 | n4844;
  /*# t80_mcode.vhd:1471:83 */
  assign n4847 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1471:83 */
  assign n4848 = n4845 | n4847;
  /*# t80_mcode.vhd:1472:17 */
  assign n4850 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1472:17 */
  assign n4851 = n4848 | n4850;
  /*# t80_mcode.vhd:1472:28 */
  assign n4853 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1472:28 */
  assign n4854 = n4851 | n4853;
  /*# t80_mcode.vhd:1472:39 */
  assign n4856 = ir == 8'b11001010;
  /*# t80_mcode.vhd:1472:39 */
  assign n4857 = n4854 | n4856;
  /*# t80_mcode.vhd:1472:50 */
  assign n4859 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1472:50 */
  assign n4860 = n4857 | n4859;
  /*# t80_mcode.vhd:1472:61 */
  assign n4862 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1472:61 */
  assign n4863 = n4860 | n4862;
  /*# t80_mcode.vhd:1472:72 */
  assign n4865 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1472:72 */
  assign n4866 = n4863 | n4865;
  /*# t80_mcode.vhd:1472:83 */
  assign n4868 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1472:83 */
  assign n4869 = n4866 | n4868;
  /*# t80_mcode.vhd:1473:17 */
  assign n4871 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1473:17 */
  assign n4872 = n4869 | n4871;
  /*# t80_mcode.vhd:1473:28 */
  assign n4874 = ir == 8'b11010001;
  /*# t80_mcode.vhd:1473:28 */
  assign n4875 = n4872 | n4874;
  /*# t80_mcode.vhd:1473:39 */
  assign n4877 = ir == 8'b11010010;
  /*# t80_mcode.vhd:1473:39 */
  assign n4878 = n4875 | n4877;
  /*# t80_mcode.vhd:1473:50 */
  assign n4880 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1473:50 */
  assign n4881 = n4878 | n4880;
  /*# t80_mcode.vhd:1473:61 */
  assign n4883 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1473:61 */
  assign n4884 = n4881 | n4883;
  /*# t80_mcode.vhd:1473:72 */
  assign n4886 = ir == 8'b11010101;
  /*# t80_mcode.vhd:1473:72 */
  assign n4887 = n4884 | n4886;
  /*# t80_mcode.vhd:1473:83 */
  assign n4889 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1473:83 */
  assign n4890 = n4887 | n4889;
  /*# t80_mcode.vhd:1474:17 */
  assign n4892 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1474:17 */
  assign n4893 = n4890 | n4892;
  /*# t80_mcode.vhd:1474:28 */
  assign n4895 = ir == 8'b11011001;
  /*# t80_mcode.vhd:1474:28 */
  assign n4896 = n4893 | n4895;
  /*# t80_mcode.vhd:1474:39 */
  assign n4898 = ir == 8'b11011010;
  /*# t80_mcode.vhd:1474:39 */
  assign n4899 = n4896 | n4898;
  /*# t80_mcode.vhd:1474:50 */
  assign n4901 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1474:50 */
  assign n4902 = n4899 | n4901;
  /*# t80_mcode.vhd:1474:61 */
  assign n4904 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1474:61 */
  assign n4905 = n4902 | n4904;
  /*# t80_mcode.vhd:1474:72 */
  assign n4907 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1474:72 */
  assign n4908 = n4905 | n4907;
  /*# t80_mcode.vhd:1474:83 */
  assign n4910 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1474:83 */
  assign n4911 = n4908 | n4910;
  /*# t80_mcode.vhd:1475:17 */
  assign n4913 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1475:17 */
  assign n4914 = n4911 | n4913;
  /*# t80_mcode.vhd:1475:28 */
  assign n4916 = ir == 8'b11100001;
  /*# t80_mcode.vhd:1475:28 */
  assign n4917 = n4914 | n4916;
  /*# t80_mcode.vhd:1475:39 */
  assign n4919 = ir == 8'b11100010;
  /*# t80_mcode.vhd:1475:39 */
  assign n4920 = n4917 | n4919;
  /*# t80_mcode.vhd:1475:50 */
  assign n4922 = ir == 8'b11100011;
  /*# t80_mcode.vhd:1475:50 */
  assign n4923 = n4920 | n4922;
  /*# t80_mcode.vhd:1475:61 */
  assign n4925 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1475:61 */
  assign n4926 = n4923 | n4925;
  /*# t80_mcode.vhd:1475:72 */
  assign n4928 = ir == 8'b11100101;
  /*# t80_mcode.vhd:1475:72 */
  assign n4929 = n4926 | n4928;
  /*# t80_mcode.vhd:1475:83 */
  assign n4931 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1475:83 */
  assign n4932 = n4929 | n4931;
  /*# t80_mcode.vhd:1476:17 */
  assign n4934 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1476:17 */
  assign n4935 = n4932 | n4934;
  /*# t80_mcode.vhd:1476:28 */
  assign n4937 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1476:28 */
  assign n4938 = n4935 | n4937;
  /*# t80_mcode.vhd:1476:39 */
  assign n4940 = ir == 8'b11101010;
  /*# t80_mcode.vhd:1476:39 */
  assign n4941 = n4938 | n4940;
  /*# t80_mcode.vhd:1476:50 */
  assign n4943 = ir == 8'b11101011;
  /*# t80_mcode.vhd:1476:50 */
  assign n4944 = n4941 | n4943;
  /*# t80_mcode.vhd:1476:61 */
  assign n4946 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1476:61 */
  assign n4947 = n4944 | n4946;
  /*# t80_mcode.vhd:1476:72 */
  assign n4949 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1476:72 */
  assign n4950 = n4947 | n4949;
  /*# t80_mcode.vhd:1476:83 */
  assign n4952 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1476:83 */
  assign n4953 = n4950 | n4952;
  /*# t80_mcode.vhd:1477:17 */
  assign n4955 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1477:17 */
  assign n4956 = n4953 | n4955;
  /*# t80_mcode.vhd:1477:28 */
  assign n4958 = ir == 8'b11110001;
  /*# t80_mcode.vhd:1477:28 */
  assign n4959 = n4956 | n4958;
  /*# t80_mcode.vhd:1477:39 */
  assign n4961 = ir == 8'b11110010;
  /*# t80_mcode.vhd:1477:39 */
  assign n4962 = n4959 | n4961;
  /*# t80_mcode.vhd:1477:50 */
  assign n4964 = ir == 8'b11110011;
  /*# t80_mcode.vhd:1477:50 */
  assign n4965 = n4962 | n4964;
  /*# t80_mcode.vhd:1477:61 */
  assign n4967 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1477:61 */
  assign n4968 = n4965 | n4967;
  /*# t80_mcode.vhd:1477:72 */
  assign n4970 = ir == 8'b11110101;
  /*# t80_mcode.vhd:1477:72 */
  assign n4971 = n4968 | n4970;
  /*# t80_mcode.vhd:1477:83 */
  assign n4973 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1477:83 */
  assign n4974 = n4971 | n4973;
  /*# t80_mcode.vhd:1478:17 */
  assign n4976 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1478:17 */
  assign n4977 = n4974 | n4976;
  /*# t80_mcode.vhd:1478:28 */
  assign n4979 = ir == 8'b11111001;
  /*# t80_mcode.vhd:1478:28 */
  assign n4980 = n4977 | n4979;
  /*# t80_mcode.vhd:1478:39 */
  assign n4982 = ir == 8'b11111010;
  /*# t80_mcode.vhd:1478:39 */
  assign n4983 = n4980 | n4982;
  /*# t80_mcode.vhd:1478:50 */
  assign n4985 = ir == 8'b11111011;
  /*# t80_mcode.vhd:1478:50 */
  assign n4986 = n4983 | n4985;
  /*# t80_mcode.vhd:1478:61 */
  assign n4988 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1478:61 */
  assign n4989 = n4986 | n4988;
  /*# t80_mcode.vhd:1478:72 */
  assign n4991 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1478:72 */
  assign n4992 = n4989 | n4991;
  /*# t80_mcode.vhd:1478:83 */
  assign n4994 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1478:83 */
  assign n4995 = n4992 | n4994;
  /*# t80_mcode.vhd:1507:22 */
  assign n4996 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1508:17 */
  assign n4998 = n4996 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1508:24 */
  assign n5000 = n4996 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1508:24 */
  assign n5001 = n4998 | n5000;
  /*# t80_mcode.vhd:1510:17 */
  assign n5003 = n4996 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1516:17 */
  assign n5005 = n4996 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1507:17 */
  assign n5006 = {n5005, n5003, n5001};
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n5006)
      3'b100: n5008 = n2056;
      3'b010: n5008 = 3'b100;
      3'b001: n5008 = n2056;
      default: n5008 = n2056;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n5006)
      3'b100: n5011 = 1'b0;
      3'b010: n5011 = 1'b1;
      3'b001: n5011 = 1'b0;
      default: n5011 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n5006)
      3'b100: n5013 = n2059;
      3'b010: n5013 = 4'b1010;
      3'b001: n5013 = n2059;
      default: n5013 = n2059;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n5006)
      3'b100: n5016 = 1'b0;
      3'b010: n5016 = 1'b1;
      3'b001: n5016 = 1'b0;
      default: n5016 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n5006)
      3'b100: n5020 = 3'b111;
      3'b010: n5020 = 3'b010;
      3'b001: n5020 = 3'b010;
      default: n5020 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n5006)
      3'b100: n5023 = 1'b1;
      3'b010: n5023 = 1'b0;
      3'b001: n5023 = 1'b0;
      default: n5023 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1504:13 */
  assign n5025 = ir == 8'b11000110;
  /*# t80_mcode.vhd:1504:28 */
  assign n5027 = ir == 8'b11001110;
  /*# t80_mcode.vhd:1504:28 */
  assign n5028 = n5025 | n5027;
  /*# t80_mcode.vhd:1504:39 */
  assign n5030 = ir == 8'b11010110;
  /*# t80_mcode.vhd:1504:39 */
  assign n5031 = n5028 | n5030;
  /*# t80_mcode.vhd:1504:50 */
  assign n5033 = ir == 8'b11011110;
  /*# t80_mcode.vhd:1504:50 */
  assign n5034 = n5031 | n5033;
  /*# t80_mcode.vhd:1504:61 */
  assign n5036 = ir == 8'b11100110;
  /*# t80_mcode.vhd:1504:61 */
  assign n5037 = n5034 | n5036;
  /*# t80_mcode.vhd:1504:72 */
  assign n5039 = ir == 8'b11101110;
  /*# t80_mcode.vhd:1504:72 */
  assign n5040 = n5037 | n5039;
  /*# t80_mcode.vhd:1504:83 */
  assign n5042 = ir == 8'b11110110;
  /*# t80_mcode.vhd:1504:83 */
  assign n5043 = n5040 | n5042;
  /*# t80_mcode.vhd:1504:94 */
  assign n5045 = ir == 8'b11111110;
  /*# t80_mcode.vhd:1504:94 */
  assign n5046 = n5043 | n5045;
  /*# t80_mcode.vhd:1529:28 */
  assign n5048 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1530:31 */
  assign n5050 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1530:21 */
  assign n5053 = n5050 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1530:21 */
  assign n5055 = n5050 ? 4'b1011 : n2059;
  /*# t80_mcode.vhd:1530:21 */
  assign n5058 = n5050 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1539:26 */
  assign n5059 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1540:21 */
  assign n5061 = n5059 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1540:28 */
  assign n5063 = n5059 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1540:28 */
  assign n5064 = n5061 | n5063;
  /*# t80_mcode.vhd:1542:21 */
  assign n5066 = n5059 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1548:21 */
  assign n5068 = n5059 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1539:21 */
  assign n5069 = {n5068, n5066, n5064};
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5069)
      3'b100: n5071 = n2056;
      3'b010: n5071 = 3'b100;
      3'b001: n5071 = n2056;
      default: n5071 = n2056;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5069)
      3'b100: n5074 = 1'b0;
      3'b010: n5074 = 1'b1;
      3'b001: n5074 = 1'b0;
      default: n5074 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5069)
      3'b100: n5076 = n2059;
      3'b010: n5076 = 4'b1011;
      3'b001: n5076 = n2059;
      default: n5076 = n2059;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5069)
      3'b100: n5079 = 1'b0;
      3'b010: n5079 = 1'b1;
      3'b001: n5079 = 1'b0;
      default: n5079 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5069)
      3'b100: n5083 = 3'b111;
      3'b010: n5083 = 3'b010;
      3'b001: n5083 = 3'b010;
      default: n5083 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5069)
      3'b100: n5086 = 1'b1;
      3'b010: n5086 = 1'b0;
      3'b001: n5086 = 1'b0;
      default: n5086 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1529:17 */
  assign n5089 = n5048 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1529:17 */
  assign n5090 = n5048 ? n2056 : n5071;
  /*# t80_mcode.vhd:1529:17 */
  assign n5091 = n5048 ? n5053 : n5074;
  /*# t80_mcode.vhd:1529:17 */
  assign n5092 = n5048 ? n5055 : n5076;
  /*# t80_mcode.vhd:1529:17 */
  assign n5093 = n5048 ? n5058 : n5079;
  /*# t80_mcode.vhd:1529:17 */
  assign n5095 = n5048 ? 3'b111 : n5083;
  /*# t80_mcode.vhd:1529:17 */
  assign n5097 = n5048 ? 1'b0 : n5086;
  /*# t80_mcode.vhd:1529:17 */
  assign n5100 = n5048 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1520:13 */
  assign n5102 = ir == 8'b10000000;
  /*# t80_mcode.vhd:1520:28 */
  assign n5104 = ir == 8'b10000001;
  /*# t80_mcode.vhd:1520:28 */
  assign n5105 = n5102 | n5104;
  /*# t80_mcode.vhd:1520:39 */
  assign n5107 = ir == 8'b10000010;
  /*# t80_mcode.vhd:1520:39 */
  assign n5108 = n5105 | n5107;
  /*# t80_mcode.vhd:1520:50 */
  assign n5110 = ir == 8'b10000011;
  /*# t80_mcode.vhd:1520:50 */
  assign n5111 = n5108 | n5110;
  /*# t80_mcode.vhd:1520:61 */
  assign n5113 = ir == 8'b10000100;
  /*# t80_mcode.vhd:1520:61 */
  assign n5114 = n5111 | n5113;
  /*# t80_mcode.vhd:1520:72 */
  assign n5116 = ir == 8'b10000101;
  /*# t80_mcode.vhd:1520:72 */
  assign n5117 = n5114 | n5116;
  /*# t80_mcode.vhd:1520:83 */
  assign n5119 = ir == 8'b10000111;
  /*# t80_mcode.vhd:1520:83 */
  assign n5120 = n5117 | n5119;
  /*# t80_mcode.vhd:1521:17 */
  assign n5122 = ir == 8'b10001000;
  /*# t80_mcode.vhd:1521:17 */
  assign n5123 = n5120 | n5122;
  /*# t80_mcode.vhd:1521:28 */
  assign n5125 = ir == 8'b10001001;
  /*# t80_mcode.vhd:1521:28 */
  assign n5126 = n5123 | n5125;
  /*# t80_mcode.vhd:1521:39 */
  assign n5128 = ir == 8'b10001010;
  /*# t80_mcode.vhd:1521:39 */
  assign n5129 = n5126 | n5128;
  /*# t80_mcode.vhd:1521:50 */
  assign n5131 = ir == 8'b10001011;
  /*# t80_mcode.vhd:1521:50 */
  assign n5132 = n5129 | n5131;
  /*# t80_mcode.vhd:1521:61 */
  assign n5134 = ir == 8'b10001100;
  /*# t80_mcode.vhd:1521:61 */
  assign n5135 = n5132 | n5134;
  /*# t80_mcode.vhd:1521:72 */
  assign n5137 = ir == 8'b10001101;
  /*# t80_mcode.vhd:1521:72 */
  assign n5138 = n5135 | n5137;
  /*# t80_mcode.vhd:1521:83 */
  assign n5140 = ir == 8'b10001111;
  /*# t80_mcode.vhd:1521:83 */
  assign n5141 = n5138 | n5140;
  /*# t80_mcode.vhd:1522:17 */
  assign n5143 = ir == 8'b10010000;
  /*# t80_mcode.vhd:1522:17 */
  assign n5144 = n5141 | n5143;
  /*# t80_mcode.vhd:1522:28 */
  assign n5146 = ir == 8'b10010001;
  /*# t80_mcode.vhd:1522:28 */
  assign n5147 = n5144 | n5146;
  /*# t80_mcode.vhd:1522:39 */
  assign n5149 = ir == 8'b10010010;
  /*# t80_mcode.vhd:1522:39 */
  assign n5150 = n5147 | n5149;
  /*# t80_mcode.vhd:1522:50 */
  assign n5152 = ir == 8'b10010011;
  /*# t80_mcode.vhd:1522:50 */
  assign n5153 = n5150 | n5152;
  /*# t80_mcode.vhd:1522:61 */
  assign n5155 = ir == 8'b10010100;
  /*# t80_mcode.vhd:1522:61 */
  assign n5156 = n5153 | n5155;
  /*# t80_mcode.vhd:1522:72 */
  assign n5158 = ir == 8'b10010101;
  /*# t80_mcode.vhd:1522:72 */
  assign n5159 = n5156 | n5158;
  /*# t80_mcode.vhd:1522:83 */
  assign n5161 = ir == 8'b10010111;
  /*# t80_mcode.vhd:1522:83 */
  assign n5162 = n5159 | n5161;
  /*# t80_mcode.vhd:1523:17 */
  assign n5164 = ir == 8'b10011000;
  /*# t80_mcode.vhd:1523:17 */
  assign n5165 = n5162 | n5164;
  /*# t80_mcode.vhd:1523:28 */
  assign n5167 = ir == 8'b10011001;
  /*# t80_mcode.vhd:1523:28 */
  assign n5168 = n5165 | n5167;
  /*# t80_mcode.vhd:1523:39 */
  assign n5170 = ir == 8'b10011010;
  /*# t80_mcode.vhd:1523:39 */
  assign n5171 = n5168 | n5170;
  /*# t80_mcode.vhd:1523:50 */
  assign n5173 = ir == 8'b10011011;
  /*# t80_mcode.vhd:1523:50 */
  assign n5174 = n5171 | n5173;
  /*# t80_mcode.vhd:1523:61 */
  assign n5176 = ir == 8'b10011100;
  /*# t80_mcode.vhd:1523:61 */
  assign n5177 = n5174 | n5176;
  /*# t80_mcode.vhd:1523:72 */
  assign n5179 = ir == 8'b10011101;
  /*# t80_mcode.vhd:1523:72 */
  assign n5180 = n5177 | n5179;
  /*# t80_mcode.vhd:1523:83 */
  assign n5182 = ir == 8'b10011111;
  /*# t80_mcode.vhd:1523:83 */
  assign n5183 = n5180 | n5182;
  /*# t80_mcode.vhd:1524:17 */
  assign n5185 = ir == 8'b10100000;
  /*# t80_mcode.vhd:1524:17 */
  assign n5186 = n5183 | n5185;
  /*# t80_mcode.vhd:1524:28 */
  assign n5188 = ir == 8'b10100001;
  /*# t80_mcode.vhd:1524:28 */
  assign n5189 = n5186 | n5188;
  /*# t80_mcode.vhd:1524:39 */
  assign n5191 = ir == 8'b10100010;
  /*# t80_mcode.vhd:1524:39 */
  assign n5192 = n5189 | n5191;
  /*# t80_mcode.vhd:1524:50 */
  assign n5194 = ir == 8'b10100011;
  /*# t80_mcode.vhd:1524:50 */
  assign n5195 = n5192 | n5194;
  /*# t80_mcode.vhd:1524:61 */
  assign n5197 = ir == 8'b10100100;
  /*# t80_mcode.vhd:1524:61 */
  assign n5198 = n5195 | n5197;
  /*# t80_mcode.vhd:1524:72 */
  assign n5200 = ir == 8'b10100101;
  /*# t80_mcode.vhd:1524:72 */
  assign n5201 = n5198 | n5200;
  /*# t80_mcode.vhd:1524:83 */
  assign n5203 = ir == 8'b10100111;
  /*# t80_mcode.vhd:1524:83 */
  assign n5204 = n5201 | n5203;
  /*# t80_mcode.vhd:1525:17 */
  assign n5206 = ir == 8'b10101000;
  /*# t80_mcode.vhd:1525:17 */
  assign n5207 = n5204 | n5206;
  /*# t80_mcode.vhd:1525:28 */
  assign n5209 = ir == 8'b10101001;
  /*# t80_mcode.vhd:1525:28 */
  assign n5210 = n5207 | n5209;
  /*# t80_mcode.vhd:1525:39 */
  assign n5212 = ir == 8'b10101010;
  /*# t80_mcode.vhd:1525:39 */
  assign n5213 = n5210 | n5212;
  /*# t80_mcode.vhd:1525:50 */
  assign n5215 = ir == 8'b10101011;
  /*# t80_mcode.vhd:1525:50 */
  assign n5216 = n5213 | n5215;
  /*# t80_mcode.vhd:1525:61 */
  assign n5218 = ir == 8'b10101100;
  /*# t80_mcode.vhd:1525:61 */
  assign n5219 = n5216 | n5218;
  /*# t80_mcode.vhd:1525:72 */
  assign n5221 = ir == 8'b10101101;
  /*# t80_mcode.vhd:1525:72 */
  assign n5222 = n5219 | n5221;
  /*# t80_mcode.vhd:1525:83 */
  assign n5224 = ir == 8'b10101111;
  /*# t80_mcode.vhd:1525:83 */
  assign n5225 = n5222 | n5224;
  /*# t80_mcode.vhd:1526:17 */
  assign n5227 = ir == 8'b10110000;
  /*# t80_mcode.vhd:1526:17 */
  assign n5228 = n5225 | n5227;
  /*# t80_mcode.vhd:1526:28 */
  assign n5230 = ir == 8'b10110001;
  /*# t80_mcode.vhd:1526:28 */
  assign n5231 = n5228 | n5230;
  /*# t80_mcode.vhd:1526:39 */
  assign n5233 = ir == 8'b10110010;
  /*# t80_mcode.vhd:1526:39 */
  assign n5234 = n5231 | n5233;
  /*# t80_mcode.vhd:1526:50 */
  assign n5236 = ir == 8'b10110011;
  /*# t80_mcode.vhd:1526:50 */
  assign n5237 = n5234 | n5236;
  /*# t80_mcode.vhd:1526:61 */
  assign n5239 = ir == 8'b10110100;
  /*# t80_mcode.vhd:1526:61 */
  assign n5240 = n5237 | n5239;
  /*# t80_mcode.vhd:1526:72 */
  assign n5242 = ir == 8'b10110101;
  /*# t80_mcode.vhd:1526:72 */
  assign n5243 = n5240 | n5242;
  /*# t80_mcode.vhd:1526:83 */
  assign n5245 = ir == 8'b10110111;
  /*# t80_mcode.vhd:1526:83 */
  assign n5246 = n5243 | n5245;
  /*# t80_mcode.vhd:1527:17 */
  assign n5248 = ir == 8'b10111000;
  /*# t80_mcode.vhd:1527:17 */
  assign n5249 = n5246 | n5248;
  /*# t80_mcode.vhd:1527:28 */
  assign n5251 = ir == 8'b10111001;
  /*# t80_mcode.vhd:1527:28 */
  assign n5252 = n5249 | n5251;
  /*# t80_mcode.vhd:1527:39 */
  assign n5254 = ir == 8'b10111010;
  /*# t80_mcode.vhd:1527:39 */
  assign n5255 = n5252 | n5254;
  /*# t80_mcode.vhd:1527:50 */
  assign n5257 = ir == 8'b10111011;
  /*# t80_mcode.vhd:1527:50 */
  assign n5258 = n5255 | n5257;
  /*# t80_mcode.vhd:1527:61 */
  assign n5260 = ir == 8'b10111100;
  /*# t80_mcode.vhd:1527:61 */
  assign n5261 = n5258 | n5260;
  /*# t80_mcode.vhd:1527:72 */
  assign n5263 = ir == 8'b10111101;
  /*# t80_mcode.vhd:1527:72 */
  assign n5264 = n5261 | n5263;
  /*# t80_mcode.vhd:1527:83 */
  assign n5266 = ir == 8'b10111111;
  /*# t80_mcode.vhd:1527:83 */
  assign n5267 = n5264 | n5266;
  /*# t80_mcode.vhd:1557:22 */
  assign n5268 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1558:17 */
  assign n5270 = n5268 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1558:24 */
  assign n5272 = n5268 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1558:24 */
  assign n5273 = n5270 | n5272;
  /*# t80_mcode.vhd:1560:17 */
  assign n5275 = n5268 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1566:17 */
  assign n5277 = n5268 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1557:17 */
  assign n5278 = {n5277, n5275, n5273};
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5278)
      3'b100: n5280 = n2056;
      3'b010: n5280 = 3'b100;
      3'b001: n5280 = n2056;
      default: n5280 = n2056;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5278)
      3'b100: n5283 = 1'b0;
      3'b010: n5283 = 1'b1;
      3'b001: n5283 = 1'b0;
      default: n5283 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5278)
      3'b100: n5285 = n2059;
      3'b010: n5285 = 4'b1011;
      3'b001: n5285 = n2059;
      default: n5285 = n2059;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5278)
      3'b100: n5288 = 1'b0;
      3'b010: n5288 = 1'b1;
      3'b001: n5288 = 1'b0;
      default: n5288 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5278)
      3'b100: n5292 = 3'b111;
      3'b010: n5292 = 3'b010;
      3'b001: n5292 = 3'b010;
      default: n5292 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5278)
      3'b100: n5295 = 1'b1;
      3'b010: n5295 = 1'b0;
      3'b001: n5295 = 1'b0;
      default: n5295 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1554:13 */
  assign n5297 = ir == 8'b10000110;
  /*# t80_mcode.vhd:1554:28 */
  assign n5299 = ir == 8'b10001110;
  /*# t80_mcode.vhd:1554:28 */
  assign n5300 = n5297 | n5299;
  /*# t80_mcode.vhd:1554:39 */
  assign n5302 = ir == 8'b10010110;
  /*# t80_mcode.vhd:1554:39 */
  assign n5303 = n5300 | n5302;
  /*# t80_mcode.vhd:1554:50 */
  assign n5305 = ir == 8'b10011110;
  /*# t80_mcode.vhd:1554:50 */
  assign n5306 = n5303 | n5305;
  /*# t80_mcode.vhd:1554:61 */
  assign n5308 = ir == 8'b10100110;
  /*# t80_mcode.vhd:1554:61 */
  assign n5309 = n5306 | n5308;
  /*# t80_mcode.vhd:1554:72 */
  assign n5311 = ir == 8'b10101110;
  /*# t80_mcode.vhd:1554:72 */
  assign n5312 = n5309 | n5311;
  /*# t80_mcode.vhd:1554:83 */
  assign n5314 = ir == 8'b10110110;
  /*# t80_mcode.vhd:1554:83 */
  assign n5315 = n5312 | n5314;
  /*# t80_mcode.vhd:1554:94 */
  assign n5317 = ir == 8'b10111110;
  /*# t80_mcode.vhd:1554:94 */
  assign n5318 = n5315 | n5317;
  /*# t80_mcode.vhd:1368:13 */
  assign n5319 = {n5318, n5267, n5046, n4995, n4774, n4735, n4533, n4482};
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5319)
      8'b10000000: n5325 = 3'b011;
      8'b01000000: n5325 = n5089;
      8'b00100000: n5325 = 3'b011;
      8'b00010000: n5325 = n4817;
      8'b00001000: n5325 = 3'b010;
      8'b00000100: n5325 = n4560;
      8'b00000010: n5325 = 3'b011;
      8'b00000001: n5325 = n4304;
      default: n5325 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5319)
      8'b10000000: n5327 = n5280;
      8'b01000000: n5327 = n5090;
      8'b00100000: n5327 = n5008;
      8'b00010000: n5327 = n4818;
      8'b00001000: n5327 = n4746;
      8'b00000100: n5327 = n4561;
      8'b00000010: n5327 = n4495;
      8'b00000001: n5327 = n4305;
      default: n5327 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5319)
      8'b10000000: n5330 = n5283;
      8'b01000000: n5330 = n5091;
      8'b00100000: n5330 = n5011;
      8'b00010000: n5330 = n4819;
      8'b00001000: n5330 = 1'b0;
      8'b00000100: n5330 = 1'b0;
      8'b00000010: n5330 = n4498;
      8'b00000001: n5330 = n4306;
      default: n5330 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5319)
      8'b10000000: n5332 = n4261;
      8'b01000000: n5332 = n4261;
      8'b00100000: n5332 = n4261;
      8'b00010000: n5332 = n4261;
      8'b00001000: n5332 = n4261;
      8'b00000100: n5332 = n4539;
      8'b00000010: n5332 = n4261;
      8'b00000001: n5332 = n4261;
      default: n5332 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5319)
      8'b10000000: n5334 = n5285;
      8'b01000000: n5334 = n5092;
      8'b00100000: n5334 = n5013;
      8'b00010000: n5334 = n4820;
      8'b00001000: n5334 = n4748;
      8'b00000100: n5334 = n4563;
      8'b00000010: n5334 = n4500;
      8'b00000001: n5334 = n4307;
      default: n5334 = 4'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5319)
      8'b10000000: n5337 = n5288;
      8'b01000000: n5337 = n5093;
      8'b00100000: n5337 = n5016;
      8'b00010000: n5337 = n4821;
      8'b00001000: n5337 = 1'b0;
      8'b00000100: n5337 = 1'b0;
      8'b00000010: n5337 = n4503;
      8'b00000001: n5337 = n4308;
      default: n5337 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5319)
      8'b10000000: n5339 = n5292;
      8'b01000000: n5339 = n5095;
      8'b00100000: n5339 = n5020;
      8'b00010000: n5339 = n4823;
      8'b00001000: n5339 = n4751;
      8'b00000100: n5339 = n4565;
      8'b00000010: n5339 = n4507;
      8'b00000001: n5339 = n4310;
      default: n5339 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5319)
      8'b10000000: n5342 = n5295;
      8'b01000000: n5342 = n5097;
      8'b00100000: n5342 = n5023;
      8'b00010000: n5342 = n4825;
      8'b00001000: n5342 = 1'b0;
      8'b00000100: n5342 = 1'b0;
      8'b00000010: n5342 = n4510;
      8'b00000001: n5342 = n4312;
      default: n5342 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5319)
      8'b10000000: n5345 = 1'b0;
      8'b01000000: n5345 = n5100;
      8'b00100000: n5345 = 1'b0;
      8'b00010000: n5345 = n4828;
      8'b00001000: n5345 = 1'b0;
      8'b00000100: n5345 = n4568;
      8'b00000010: n5345 = 1'b0;
      8'b00000001: n5345 = n4315;
      default: n5345 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1357:17 */
  assign n5347 = iset == 2'b01;
  /*# t80_mcode.vhd:1581:25 */
  assign n5349 = ir == 8'b00000000;
  /*# t80_mcode.vhd:1581:40 */
  assign n5351 = ir == 8'b00000001;
  /*# t80_mcode.vhd:1581:40 */
  assign n5352 = n5349 | n5351;
  /*# t80_mcode.vhd:1581:51 */
  assign n5354 = ir == 8'b00000010;
  /*# t80_mcode.vhd:1581:51 */
  assign n5355 = n5352 | n5354;
  /*# t80_mcode.vhd:1581:62 */
  assign n5357 = ir == 8'b00000011;
  /*# t80_mcode.vhd:1581:62 */
  assign n5358 = n5355 | n5357;
  /*# t80_mcode.vhd:1581:73 */
  assign n5360 = ir == 8'b00000100;
  /*# t80_mcode.vhd:1581:73 */
  assign n5361 = n5358 | n5360;
  /*# t80_mcode.vhd:1581:84 */
  assign n5363 = ir == 8'b00000101;
  /*# t80_mcode.vhd:1581:84 */
  assign n5364 = n5361 | n5363;
  /*# t80_mcode.vhd:1581:95 */
  assign n5366 = ir == 8'b00000110;
  /*# t80_mcode.vhd:1581:95 */
  assign n5367 = n5364 | n5366;
  /*# t80_mcode.vhd:1581:106 */
  assign n5369 = ir == 8'b00000111;
  /*# t80_mcode.vhd:1581:106 */
  assign n5370 = n5367 | n5369;
  /*# t80_mcode.vhd:1582:33 */
  assign n5372 = ir == 8'b00001000;
  /*# t80_mcode.vhd:1582:33 */
  assign n5373 = n5370 | n5372;
  /*# t80_mcode.vhd:1582:44 */
  assign n5375 = ir == 8'b00001001;
  /*# t80_mcode.vhd:1582:44 */
  assign n5376 = n5373 | n5375;
  /*# t80_mcode.vhd:1582:55 */
  assign n5378 = ir == 8'b00001010;
  /*# t80_mcode.vhd:1582:55 */
  assign n5379 = n5376 | n5378;
  /*# t80_mcode.vhd:1582:66 */
  assign n5381 = ir == 8'b00001011;
  /*# t80_mcode.vhd:1582:66 */
  assign n5382 = n5379 | n5381;
  /*# t80_mcode.vhd:1582:77 */
  assign n5384 = ir == 8'b00001100;
  /*# t80_mcode.vhd:1582:77 */
  assign n5385 = n5382 | n5384;
  /*# t80_mcode.vhd:1582:88 */
  assign n5387 = ir == 8'b00001101;
  /*# t80_mcode.vhd:1582:88 */
  assign n5388 = n5385 | n5387;
  /*# t80_mcode.vhd:1582:99 */
  assign n5390 = ir == 8'b00001110;
  /*# t80_mcode.vhd:1582:99 */
  assign n5391 = n5388 | n5390;
  /*# t80_mcode.vhd:1582:110 */
  assign n5393 = ir == 8'b00001111;
  /*# t80_mcode.vhd:1582:110 */
  assign n5394 = n5391 | n5393;
  /*# t80_mcode.vhd:1583:33 */
  assign n5396 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1583:33 */
  assign n5397 = n5394 | n5396;
  /*# t80_mcode.vhd:1583:44 */
  assign n5399 = ir == 8'b00010001;
  /*# t80_mcode.vhd:1583:44 */
  assign n5400 = n5397 | n5399;
  /*# t80_mcode.vhd:1583:55 */
  assign n5402 = ir == 8'b00010010;
  /*# t80_mcode.vhd:1583:55 */
  assign n5403 = n5400 | n5402;
  /*# t80_mcode.vhd:1583:66 */
  assign n5405 = ir == 8'b00010011;
  /*# t80_mcode.vhd:1583:66 */
  assign n5406 = n5403 | n5405;
  /*# t80_mcode.vhd:1583:77 */
  assign n5408 = ir == 8'b00010100;
  /*# t80_mcode.vhd:1583:77 */
  assign n5409 = n5406 | n5408;
  /*# t80_mcode.vhd:1583:88 */
  assign n5411 = ir == 8'b00010101;
  /*# t80_mcode.vhd:1583:88 */
  assign n5412 = n5409 | n5411;
  /*# t80_mcode.vhd:1583:99 */
  assign n5414 = ir == 8'b00010110;
  /*# t80_mcode.vhd:1583:99 */
  assign n5415 = n5412 | n5414;
  /*# t80_mcode.vhd:1583:110 */
  assign n5417 = ir == 8'b00010111;
  /*# t80_mcode.vhd:1583:110 */
  assign n5418 = n5415 | n5417;
  /*# t80_mcode.vhd:1584:33 */
  assign n5420 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1584:33 */
  assign n5421 = n5418 | n5420;
  /*# t80_mcode.vhd:1584:44 */
  assign n5423 = ir == 8'b00011001;
  /*# t80_mcode.vhd:1584:44 */
  assign n5424 = n5421 | n5423;
  /*# t80_mcode.vhd:1584:55 */
  assign n5426 = ir == 8'b00011010;
  /*# t80_mcode.vhd:1584:55 */
  assign n5427 = n5424 | n5426;
  /*# t80_mcode.vhd:1584:66 */
  assign n5429 = ir == 8'b00011011;
  /*# t80_mcode.vhd:1584:66 */
  assign n5430 = n5427 | n5429;
  /*# t80_mcode.vhd:1584:77 */
  assign n5432 = ir == 8'b00011100;
  /*# t80_mcode.vhd:1584:77 */
  assign n5433 = n5430 | n5432;
  /*# t80_mcode.vhd:1584:88 */
  assign n5435 = ir == 8'b00011101;
  /*# t80_mcode.vhd:1584:88 */
  assign n5436 = n5433 | n5435;
  /*# t80_mcode.vhd:1584:99 */
  assign n5438 = ir == 8'b00011110;
  /*# t80_mcode.vhd:1584:99 */
  assign n5439 = n5436 | n5438;
  /*# t80_mcode.vhd:1584:110 */
  assign n5441 = ir == 8'b00011111;
  /*# t80_mcode.vhd:1584:110 */
  assign n5442 = n5439 | n5441;
  /*# t80_mcode.vhd:1585:33 */
  assign n5444 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1585:33 */
  assign n5445 = n5442 | n5444;
  /*# t80_mcode.vhd:1585:44 */
  assign n5447 = ir == 8'b00100001;
  /*# t80_mcode.vhd:1585:44 */
  assign n5448 = n5445 | n5447;
  /*# t80_mcode.vhd:1585:55 */
  assign n5450 = ir == 8'b00100010;
  /*# t80_mcode.vhd:1585:55 */
  assign n5451 = n5448 | n5450;
  /*# t80_mcode.vhd:1585:66 */
  assign n5453 = ir == 8'b00100011;
  /*# t80_mcode.vhd:1585:66 */
  assign n5454 = n5451 | n5453;
  /*# t80_mcode.vhd:1585:77 */
  assign n5456 = ir == 8'b00100100;
  /*# t80_mcode.vhd:1585:77 */
  assign n5457 = n5454 | n5456;
  /*# t80_mcode.vhd:1585:88 */
  assign n5459 = ir == 8'b00100101;
  /*# t80_mcode.vhd:1585:88 */
  assign n5460 = n5457 | n5459;
  /*# t80_mcode.vhd:1585:99 */
  assign n5462 = ir == 8'b00100110;
  /*# t80_mcode.vhd:1585:99 */
  assign n5463 = n5460 | n5462;
  /*# t80_mcode.vhd:1585:110 */
  assign n5465 = ir == 8'b00100111;
  /*# t80_mcode.vhd:1585:110 */
  assign n5466 = n5463 | n5465;
  /*# t80_mcode.vhd:1586:33 */
  assign n5468 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1586:33 */
  assign n5469 = n5466 | n5468;
  /*# t80_mcode.vhd:1586:44 */
  assign n5471 = ir == 8'b00101001;
  /*# t80_mcode.vhd:1586:44 */
  assign n5472 = n5469 | n5471;
  /*# t80_mcode.vhd:1586:55 */
  assign n5474 = ir == 8'b00101010;
  /*# t80_mcode.vhd:1586:55 */
  assign n5475 = n5472 | n5474;
  /*# t80_mcode.vhd:1586:66 */
  assign n5477 = ir == 8'b00101011;
  /*# t80_mcode.vhd:1586:66 */
  assign n5478 = n5475 | n5477;
  /*# t80_mcode.vhd:1586:77 */
  assign n5480 = ir == 8'b00101100;
  /*# t80_mcode.vhd:1586:77 */
  assign n5481 = n5478 | n5480;
  /*# t80_mcode.vhd:1586:88 */
  assign n5483 = ir == 8'b00101101;
  /*# t80_mcode.vhd:1586:88 */
  assign n5484 = n5481 | n5483;
  /*# t80_mcode.vhd:1586:99 */
  assign n5486 = ir == 8'b00101110;
  /*# t80_mcode.vhd:1586:99 */
  assign n5487 = n5484 | n5486;
  /*# t80_mcode.vhd:1586:110 */
  assign n5489 = ir == 8'b00101111;
  /*# t80_mcode.vhd:1586:110 */
  assign n5490 = n5487 | n5489;
  /*# t80_mcode.vhd:1587:33 */
  assign n5492 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1587:33 */
  assign n5493 = n5490 | n5492;
  /*# t80_mcode.vhd:1587:44 */
  assign n5495 = ir == 8'b00110001;
  /*# t80_mcode.vhd:1587:44 */
  assign n5496 = n5493 | n5495;
  /*# t80_mcode.vhd:1587:55 */
  assign n5498 = ir == 8'b00110010;
  /*# t80_mcode.vhd:1587:55 */
  assign n5499 = n5496 | n5498;
  /*# t80_mcode.vhd:1587:66 */
  assign n5501 = ir == 8'b00110011;
  /*# t80_mcode.vhd:1587:66 */
  assign n5502 = n5499 | n5501;
  /*# t80_mcode.vhd:1587:77 */
  assign n5504 = ir == 8'b00110100;
  /*# t80_mcode.vhd:1587:77 */
  assign n5505 = n5502 | n5504;
  /*# t80_mcode.vhd:1587:88 */
  assign n5507 = ir == 8'b00110101;
  /*# t80_mcode.vhd:1587:88 */
  assign n5508 = n5505 | n5507;
  /*# t80_mcode.vhd:1587:99 */
  assign n5510 = ir == 8'b00110110;
  /*# t80_mcode.vhd:1587:99 */
  assign n5511 = n5508 | n5510;
  /*# t80_mcode.vhd:1587:110 */
  assign n5513 = ir == 8'b00110111;
  /*# t80_mcode.vhd:1587:110 */
  assign n5514 = n5511 | n5513;
  /*# t80_mcode.vhd:1588:33 */
  assign n5516 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1588:33 */
  assign n5517 = n5514 | n5516;
  /*# t80_mcode.vhd:1588:44 */
  assign n5519 = ir == 8'b00111001;
  /*# t80_mcode.vhd:1588:44 */
  assign n5520 = n5517 | n5519;
  /*# t80_mcode.vhd:1588:55 */
  assign n5522 = ir == 8'b00111010;
  /*# t80_mcode.vhd:1588:55 */
  assign n5523 = n5520 | n5522;
  /*# t80_mcode.vhd:1588:66 */
  assign n5525 = ir == 8'b00111011;
  /*# t80_mcode.vhd:1588:66 */
  assign n5526 = n5523 | n5525;
  /*# t80_mcode.vhd:1588:77 */
  assign n5528 = ir == 8'b00111100;
  /*# t80_mcode.vhd:1588:77 */
  assign n5529 = n5526 | n5528;
  /*# t80_mcode.vhd:1588:88 */
  assign n5531 = ir == 8'b00111101;
  /*# t80_mcode.vhd:1588:88 */
  assign n5532 = n5529 | n5531;
  /*# t80_mcode.vhd:1588:99 */
  assign n5534 = ir == 8'b00111110;
  /*# t80_mcode.vhd:1588:99 */
  assign n5535 = n5532 | n5534;
  /*# t80_mcode.vhd:1588:110 */
  assign n5537 = ir == 8'b00111111;
  /*# t80_mcode.vhd:1588:110 */
  assign n5538 = n5535 | n5537;
  /*# t80_mcode.vhd:1591:33 */
  assign n5540 = ir == 8'b10000000;
  /*# t80_mcode.vhd:1591:33 */
  assign n5541 = n5538 | n5540;
  /*# t80_mcode.vhd:1591:44 */
  assign n5543 = ir == 8'b10000001;
  /*# t80_mcode.vhd:1591:44 */
  assign n5544 = n5541 | n5543;
  /*# t80_mcode.vhd:1591:55 */
  assign n5546 = ir == 8'b10000010;
  /*# t80_mcode.vhd:1591:55 */
  assign n5547 = n5544 | n5546;
  /*# t80_mcode.vhd:1591:66 */
  assign n5549 = ir == 8'b10000011;
  /*# t80_mcode.vhd:1591:66 */
  assign n5550 = n5547 | n5549;
  /*# t80_mcode.vhd:1591:77 */
  assign n5552 = ir == 8'b10000100;
  /*# t80_mcode.vhd:1591:77 */
  assign n5553 = n5550 | n5552;
  /*# t80_mcode.vhd:1591:88 */
  assign n5555 = ir == 8'b10000101;
  /*# t80_mcode.vhd:1591:88 */
  assign n5556 = n5553 | n5555;
  /*# t80_mcode.vhd:1591:99 */
  assign n5558 = ir == 8'b10000110;
  /*# t80_mcode.vhd:1591:99 */
  assign n5559 = n5556 | n5558;
  /*# t80_mcode.vhd:1591:110 */
  assign n5561 = ir == 8'b10000111;
  /*# t80_mcode.vhd:1591:110 */
  assign n5562 = n5559 | n5561;
  /*# t80_mcode.vhd:1592:33 */
  assign n5564 = ir == 8'b10001000;
  /*# t80_mcode.vhd:1592:33 */
  assign n5565 = n5562 | n5564;
  /*# t80_mcode.vhd:1592:44 */
  assign n5567 = ir == 8'b10001001;
  /*# t80_mcode.vhd:1592:44 */
  assign n5568 = n5565 | n5567;
  /*# t80_mcode.vhd:1592:55 */
  assign n5570 = ir == 8'b10001010;
  /*# t80_mcode.vhd:1592:55 */
  assign n5571 = n5568 | n5570;
  /*# t80_mcode.vhd:1592:66 */
  assign n5573 = ir == 8'b10001011;
  /*# t80_mcode.vhd:1592:66 */
  assign n5574 = n5571 | n5573;
  /*# t80_mcode.vhd:1592:77 */
  assign n5576 = ir == 8'b10001100;
  /*# t80_mcode.vhd:1592:77 */
  assign n5577 = n5574 | n5576;
  /*# t80_mcode.vhd:1592:88 */
  assign n5579 = ir == 8'b10001101;
  /*# t80_mcode.vhd:1592:88 */
  assign n5580 = n5577 | n5579;
  /*# t80_mcode.vhd:1592:99 */
  assign n5582 = ir == 8'b10001110;
  /*# t80_mcode.vhd:1592:99 */
  assign n5583 = n5580 | n5582;
  /*# t80_mcode.vhd:1592:110 */
  assign n5585 = ir == 8'b10001111;
  /*# t80_mcode.vhd:1592:110 */
  assign n5586 = n5583 | n5585;
  /*# t80_mcode.vhd:1593:33 */
  assign n5588 = ir == 8'b10010000;
  /*# t80_mcode.vhd:1593:33 */
  assign n5589 = n5586 | n5588;
  /*# t80_mcode.vhd:1593:44 */
  assign n5591 = ir == 8'b10010001;
  /*# t80_mcode.vhd:1593:44 */
  assign n5592 = n5589 | n5591;
  /*# t80_mcode.vhd:1593:55 */
  assign n5594 = ir == 8'b10010010;
  /*# t80_mcode.vhd:1593:55 */
  assign n5595 = n5592 | n5594;
  /*# t80_mcode.vhd:1593:66 */
  assign n5597 = ir == 8'b10010011;
  /*# t80_mcode.vhd:1593:66 */
  assign n5598 = n5595 | n5597;
  /*# t80_mcode.vhd:1593:77 */
  assign n5600 = ir == 8'b10010100;
  /*# t80_mcode.vhd:1593:77 */
  assign n5601 = n5598 | n5600;
  /*# t80_mcode.vhd:1593:88 */
  assign n5603 = ir == 8'b10010101;
  /*# t80_mcode.vhd:1593:88 */
  assign n5604 = n5601 | n5603;
  /*# t80_mcode.vhd:1593:99 */
  assign n5606 = ir == 8'b10010110;
  /*# t80_mcode.vhd:1593:99 */
  assign n5607 = n5604 | n5606;
  /*# t80_mcode.vhd:1593:110 */
  assign n5609 = ir == 8'b10010111;
  /*# t80_mcode.vhd:1593:110 */
  assign n5610 = n5607 | n5609;
  /*# t80_mcode.vhd:1594:33 */
  assign n5612 = ir == 8'b10011000;
  /*# t80_mcode.vhd:1594:33 */
  assign n5613 = n5610 | n5612;
  /*# t80_mcode.vhd:1594:44 */
  assign n5615 = ir == 8'b10011001;
  /*# t80_mcode.vhd:1594:44 */
  assign n5616 = n5613 | n5615;
  /*# t80_mcode.vhd:1594:55 */
  assign n5618 = ir == 8'b10011010;
  /*# t80_mcode.vhd:1594:55 */
  assign n5619 = n5616 | n5618;
  /*# t80_mcode.vhd:1594:66 */
  assign n5621 = ir == 8'b10011011;
  /*# t80_mcode.vhd:1594:66 */
  assign n5622 = n5619 | n5621;
  /*# t80_mcode.vhd:1594:77 */
  assign n5624 = ir == 8'b10011100;
  /*# t80_mcode.vhd:1594:77 */
  assign n5625 = n5622 | n5624;
  /*# t80_mcode.vhd:1594:88 */
  assign n5627 = ir == 8'b10011101;
  /*# t80_mcode.vhd:1594:88 */
  assign n5628 = n5625 | n5627;
  /*# t80_mcode.vhd:1594:99 */
  assign n5630 = ir == 8'b10011110;
  /*# t80_mcode.vhd:1594:99 */
  assign n5631 = n5628 | n5630;
  /*# t80_mcode.vhd:1594:110 */
  assign n5633 = ir == 8'b10011111;
  /*# t80_mcode.vhd:1594:110 */
  assign n5634 = n5631 | n5633;
  /*# t80_mcode.vhd:1595:33 */
  assign n5636 = ir == 8'b10100100;
  /*# t80_mcode.vhd:1595:33 */
  assign n5637 = n5634 | n5636;
  /*# t80_mcode.vhd:1595:88 */
  assign n5639 = ir == 8'b10100101;
  /*# t80_mcode.vhd:1595:88 */
  assign n5640 = n5637 | n5639;
  /*# t80_mcode.vhd:1595:99 */
  assign n5642 = ir == 8'b10100110;
  /*# t80_mcode.vhd:1595:99 */
  assign n5643 = n5640 | n5642;
  /*# t80_mcode.vhd:1595:110 */
  assign n5645 = ir == 8'b10100111;
  /*# t80_mcode.vhd:1595:110 */
  assign n5646 = n5643 | n5645;
  /*# t80_mcode.vhd:1596:33 */
  assign n5648 = ir == 8'b10101100;
  /*# t80_mcode.vhd:1596:33 */
  assign n5649 = n5646 | n5648;
  /*# t80_mcode.vhd:1596:88 */
  assign n5651 = ir == 8'b10101101;
  /*# t80_mcode.vhd:1596:88 */
  assign n5652 = n5649 | n5651;
  /*# t80_mcode.vhd:1596:99 */
  assign n5654 = ir == 8'b10101110;
  /*# t80_mcode.vhd:1596:99 */
  assign n5655 = n5652 | n5654;
  /*# t80_mcode.vhd:1596:110 */
  assign n5657 = ir == 8'b10101111;
  /*# t80_mcode.vhd:1596:110 */
  assign n5658 = n5655 | n5657;
  /*# t80_mcode.vhd:1597:33 */
  assign n5660 = ir == 8'b10110100;
  /*# t80_mcode.vhd:1597:33 */
  assign n5661 = n5658 | n5660;
  /*# t80_mcode.vhd:1597:88 */
  assign n5663 = ir == 8'b10110101;
  /*# t80_mcode.vhd:1597:88 */
  assign n5664 = n5661 | n5663;
  /*# t80_mcode.vhd:1597:99 */
  assign n5666 = ir == 8'b10110110;
  /*# t80_mcode.vhd:1597:99 */
  assign n5667 = n5664 | n5666;
  /*# t80_mcode.vhd:1597:110 */
  assign n5669 = ir == 8'b10110111;
  /*# t80_mcode.vhd:1597:110 */
  assign n5670 = n5667 | n5669;
  /*# t80_mcode.vhd:1598:33 */
  assign n5672 = ir == 8'b10111100;
  /*# t80_mcode.vhd:1598:33 */
  assign n5673 = n5670 | n5672;
  /*# t80_mcode.vhd:1598:88 */
  assign n5675 = ir == 8'b10111101;
  /*# t80_mcode.vhd:1598:88 */
  assign n5676 = n5673 | n5675;
  /*# t80_mcode.vhd:1598:99 */
  assign n5678 = ir == 8'b10111110;
  /*# t80_mcode.vhd:1598:99 */
  assign n5679 = n5676 | n5678;
  /*# t80_mcode.vhd:1598:110 */
  assign n5681 = ir == 8'b10111111;
  /*# t80_mcode.vhd:1598:110 */
  assign n5682 = n5679 | n5681;
  /*# t80_mcode.vhd:1599:33 */
  assign n5684 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1599:33 */
  assign n5685 = n5682 | n5684;
  /*# t80_mcode.vhd:1599:44 */
  assign n5687 = ir == 8'b11000010;
  /*# t80_mcode.vhd:1599:44 */
  assign n5688 = n5685 | n5687;
  /*# t80_mcode.vhd:1599:66 */
  assign n5690 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1599:66 */
  assign n5691 = n5688 | n5690;
  /*# t80_mcode.vhd:1599:88 */
  assign n5693 = ir == 8'b11000101;
  /*# t80_mcode.vhd:1599:88 */
  assign n5694 = n5691 | n5693;
  /*# t80_mcode.vhd:1599:99 */
  assign n5696 = ir == 8'b11000110;
  /*# t80_mcode.vhd:1599:99 */
  assign n5697 = n5694 | n5696;
  /*# t80_mcode.vhd:1599:110 */
  assign n5699 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1599:110 */
  assign n5700 = n5697 | n5699;
  /*# t80_mcode.vhd:1600:33 */
  assign n5702 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1600:33 */
  assign n5703 = n5700 | n5702;
  /*# t80_mcode.vhd:1600:44 */
  assign n5705 = ir == 8'b11001010;
  /*# t80_mcode.vhd:1600:44 */
  assign n5706 = n5703 | n5705;
  /*# t80_mcode.vhd:1600:66 */
  assign n5708 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1600:66 */
  assign n5709 = n5706 | n5708;
  /*# t80_mcode.vhd:1600:77 */
  assign n5711 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1600:77 */
  assign n5712 = n5709 | n5711;
  /*# t80_mcode.vhd:1600:88 */
  assign n5714 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1600:88 */
  assign n5715 = n5712 | n5714;
  /*# t80_mcode.vhd:1600:99 */
  assign n5717 = ir == 8'b11001110;
  /*# t80_mcode.vhd:1600:99 */
  assign n5718 = n5715 | n5717;
  /*# t80_mcode.vhd:1600:110 */
  assign n5720 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1600:110 */
  assign n5721 = n5718 | n5720;
  /*# t80_mcode.vhd:1601:33 */
  assign n5723 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1601:33 */
  assign n5724 = n5721 | n5723;
  /*# t80_mcode.vhd:1601:44 */
  assign n5726 = ir == 8'b11010010;
  /*# t80_mcode.vhd:1601:44 */
  assign n5727 = n5724 | n5726;
  /*# t80_mcode.vhd:1601:66 */
  assign n5729 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1601:66 */
  assign n5730 = n5727 | n5729;
  /*# t80_mcode.vhd:1601:77 */
  assign n5732 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1601:77 */
  assign n5733 = n5730 | n5732;
  /*# t80_mcode.vhd:1601:88 */
  assign n5735 = ir == 8'b11010101;
  /*# t80_mcode.vhd:1601:88 */
  assign n5736 = n5733 | n5735;
  /*# t80_mcode.vhd:1601:99 */
  assign n5738 = ir == 8'b11010110;
  /*# t80_mcode.vhd:1601:99 */
  assign n5739 = n5736 | n5738;
  /*# t80_mcode.vhd:1601:110 */
  assign n5741 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1601:110 */
  assign n5742 = n5739 | n5741;
  /*# t80_mcode.vhd:1602:33 */
  assign n5744 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1602:33 */
  assign n5745 = n5742 | n5744;
  /*# t80_mcode.vhd:1602:44 */
  assign n5747 = ir == 8'b11011010;
  /*# t80_mcode.vhd:1602:44 */
  assign n5748 = n5745 | n5747;
  /*# t80_mcode.vhd:1602:66 */
  assign n5750 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1602:66 */
  assign n5751 = n5748 | n5750;
  /*# t80_mcode.vhd:1602:77 */
  assign n5753 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1602:77 */
  assign n5754 = n5751 | n5753;
  /*# t80_mcode.vhd:1602:88 */
  assign n5756 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1602:88 */
  assign n5757 = n5754 | n5756;
  /*# t80_mcode.vhd:1602:99 */
  assign n5759 = ir == 8'b11011110;
  /*# t80_mcode.vhd:1602:99 */
  assign n5760 = n5757 | n5759;
  /*# t80_mcode.vhd:1602:110 */
  assign n5762 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1602:110 */
  assign n5763 = n5760 | n5762;
  /*# t80_mcode.vhd:1603:33 */
  assign n5765 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1603:33 */
  assign n5766 = n5763 | n5765;
  /*# t80_mcode.vhd:1603:44 */
  assign n5768 = ir == 8'b11100001;
  /*# t80_mcode.vhd:1603:44 */
  assign n5769 = n5766 | n5768;
  /*# t80_mcode.vhd:1603:55 */
  assign n5771 = ir == 8'b11100010;
  /*# t80_mcode.vhd:1603:55 */
  assign n5772 = n5769 | n5771;
  /*# t80_mcode.vhd:1603:66 */
  assign n5774 = ir == 8'b11100011;
  /*# t80_mcode.vhd:1603:66 */
  assign n5775 = n5772 | n5774;
  /*# t80_mcode.vhd:1603:77 */
  assign n5777 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1603:77 */
  assign n5778 = n5775 | n5777;
  /*# t80_mcode.vhd:1603:88 */
  assign n5780 = ir == 8'b11100101;
  /*# t80_mcode.vhd:1603:88 */
  assign n5781 = n5778 | n5780;
  /*# t80_mcode.vhd:1603:99 */
  assign n5783 = ir == 8'b11100110;
  /*# t80_mcode.vhd:1603:99 */
  assign n5784 = n5781 | n5783;
  /*# t80_mcode.vhd:1603:110 */
  assign n5786 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1603:110 */
  assign n5787 = n5784 | n5786;
  /*# t80_mcode.vhd:1604:33 */
  assign n5789 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1604:33 */
  assign n5790 = n5787 | n5789;
  /*# t80_mcode.vhd:1604:44 */
  assign n5792 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1604:44 */
  assign n5793 = n5790 | n5792;
  /*# t80_mcode.vhd:1604:55 */
  assign n5795 = ir == 8'b11101010;
  /*# t80_mcode.vhd:1604:55 */
  assign n5796 = n5793 | n5795;
  /*# t80_mcode.vhd:1604:66 */
  assign n5798 = ir == 8'b11101011;
  /*# t80_mcode.vhd:1604:66 */
  assign n5799 = n5796 | n5798;
  /*# t80_mcode.vhd:1604:77 */
  assign n5801 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1604:77 */
  assign n5802 = n5799 | n5801;
  /*# t80_mcode.vhd:1604:88 */
  assign n5804 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1604:88 */
  assign n5805 = n5802 | n5804;
  /*# t80_mcode.vhd:1604:99 */
  assign n5807 = ir == 8'b11101110;
  /*# t80_mcode.vhd:1604:99 */
  assign n5808 = n5805 | n5807;
  /*# t80_mcode.vhd:1604:110 */
  assign n5810 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1604:110 */
  assign n5811 = n5808 | n5810;
  /*# t80_mcode.vhd:1605:33 */
  assign n5813 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1605:33 */
  assign n5814 = n5811 | n5813;
  /*# t80_mcode.vhd:1605:44 */
  assign n5816 = ir == 8'b11110001;
  /*# t80_mcode.vhd:1605:44 */
  assign n5817 = n5814 | n5816;
  /*# t80_mcode.vhd:1605:55 */
  assign n5819 = ir == 8'b11110010;
  /*# t80_mcode.vhd:1605:55 */
  assign n5820 = n5817 | n5819;
  /*# t80_mcode.vhd:1605:66 */
  assign n5822 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1605:66 */
  assign n5823 = n5820 | n5822;
  /*# t80_mcode.vhd:1605:88 */
  assign n5825 = ir == 8'b11110101;
  /*# t80_mcode.vhd:1605:88 */
  assign n5826 = n5823 | n5825;
  /*# t80_mcode.vhd:1605:99 */
  assign n5828 = ir == 8'b11110110;
  /*# t80_mcode.vhd:1605:99 */
  assign n5829 = n5826 | n5828;
  /*# t80_mcode.vhd:1605:110 */
  assign n5831 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1605:110 */
  assign n5832 = n5829 | n5831;
  /*# t80_mcode.vhd:1606:33 */
  assign n5834 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1606:33 */
  assign n5835 = n5832 | n5834;
  /*# t80_mcode.vhd:1606:44 */
  assign n5837 = ir == 8'b11111001;
  /*# t80_mcode.vhd:1606:44 */
  assign n5838 = n5835 | n5837;
  /*# t80_mcode.vhd:1606:55 */
  assign n5840 = ir == 8'b11111010;
  /*# t80_mcode.vhd:1606:55 */
  assign n5841 = n5838 | n5840;
  /*# t80_mcode.vhd:1606:66 */
  assign n5843 = ir == 8'b11111011;
  /*# t80_mcode.vhd:1606:66 */
  assign n5844 = n5841 | n5843;
  /*# t80_mcode.vhd:1606:77 */
  assign n5846 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1606:77 */
  assign n5847 = n5844 | n5846;
  /*# t80_mcode.vhd:1606:88 */
  assign n5849 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1606:88 */
  assign n5850 = n5847 | n5849;
  /*# t80_mcode.vhd:1606:99 */
  assign n5852 = ir == 8'b11111110;
  /*# t80_mcode.vhd:1606:99 */
  assign n5853 = n5850 | n5852;
  /*# t80_mcode.vhd:1606:110 */
  assign n5855 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1606:110 */
  assign n5856 = n5853 | n5855;
  /*# t80_mcode.vhd:1608:25 */
  assign n5858 = ir == 8'b01110111;
  /*# t80_mcode.vhd:1608:40 */
  assign n5860 = ir == 8'b01111111;
  /*# t80_mcode.vhd:1608:40 */
  assign n5861 = n5858 | n5860;
  /*# t80_mcode.vhd:1612:25 */
  assign n5863 = ir == 8'b01010111;
  /*# t80_mcode.vhd:1616:25 */
  assign n5865 = ir == 8'b01011111;
  /*# t80_mcode.vhd:1620:25 */
  assign n5867 = ir == 8'b01000111;
  /*# t80_mcode.vhd:1624:25 */
  assign n5869 = ir == 8'b01001111;
  /*# t80_mcode.vhd:1632:38 */
  assign n5870 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1633:33 */
  assign n5872 = n5870 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1636:33 */
  assign n5874 = n5870 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1642:46 */
  assign n5875 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1642:59 */
  assign n5877 = n5875 == 2'b11;
  /*# t80_mcode.vhd:1645:78 */
  assign n5878 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1642:41 */
  assign n5880 = {n5878, 1'b1};
  /*# t80_mcode.vhd:1642:41 */
  assign n5882 = n5877 ? 3'b000 : n5880;
  /*# t80_mcode.vhd:1642:41 */
  assign n5885 = n5877 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1640:33 */
  assign n5887 = n5870 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1652:46 */
  assign n5888 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1652:59 */
  assign n5890 = n5888 == 2'b11;
  /*# t80_mcode.vhd:1655:78 */
  assign n5891 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1652:41 */
  assign n5893 = {n5891, 1'b0};
  /*# t80_mcode.vhd:1652:41 */
  assign n5895 = n5890 ? 3'b001 : n5893;
  /*# t80_mcode.vhd:1652:41 */
  assign n5898 = n5890 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1650:33 */
  assign n5900 = n5870 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1632:33 */
  assign n5901 = {n5900, n5887, n5874, n5872};
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5901)
      4'b1000: n5905 = 1'b0;
      4'b0100: n5905 = 1'b0;
      4'b0010: n5905 = 1'b1;
      4'b0001: n5905 = 1'b1;
      default: n5905 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5901)
      4'b1000: n5908 = 1'b0;
      4'b0100: n5908 = 1'b1;
      4'b0010: n5908 = 1'b0;
      4'b0001: n5908 = 1'b0;
      default: n5908 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5901)
      4'b1000: n5912 = 1'b1;
      4'b0100: n5912 = 1'b1;
      4'b0010: n5912 = 1'b0;
      4'b0001: n5912 = 1'b0;
      default: n5912 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5901)
      4'b1000: n5914 = n5895;
      4'b0100: n5914 = n5882;
      4'b0010: n5914 = 3'b000;
      4'b0001: n5914 = 3'b000;
      default: n5914 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5901)
      4'b1000: n5916 = n5898;
      4'b0100: n5916 = n5885;
      4'b0010: n5916 = 1'b0;
      4'b0001: n5916 = 1'b0;
      default: n5916 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5901)
      4'b1000: n5920 = 3'b111;
      4'b0100: n5920 = 3'b110;
      4'b0010: n5920 = 3'b110;
      4'b0001: n5920 = 3'b111;
      default: n5920 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5901)
      4'b1000: n5923 = 1'b0;
      4'b0100: n5923 = 1'b0;
      4'b0010: n5923 = 1'b0;
      4'b0001: n5923 = 1'b1;
      default: n5923 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5901)
      4'b1000: n5926 = 1'b0;
      4'b0100: n5926 = 1'b0;
      4'b0010: n5926 = 1'b1;
      4'b0001: n5926 = 1'b0;
      default: n5926 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1629:25 */
  assign n5928 = ir == 8'b01001011;
  /*# t80_mcode.vhd:1629:40 */
  assign n5930 = ir == 8'b01011011;
  /*# t80_mcode.vhd:1629:40 */
  assign n5931 = n5928 | n5930;
  /*# t80_mcode.vhd:1629:51 */
  assign n5933 = ir == 8'b01101011;
  /*# t80_mcode.vhd:1629:51 */
  assign n5934 = n5931 | n5933;
  /*# t80_mcode.vhd:1629:62 */
  assign n5936 = ir == 8'b01111011;
  /*# t80_mcode.vhd:1629:62 */
  assign n5937 = n5934 | n5936;
  /*# t80_mcode.vhd:1663:38 */
  assign n5938 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1664:33 */
  assign n5940 = n5938 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1671:46 */
  assign n5941 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1671:59 */
  assign n5943 = n5941 == 2'b11;
  /*# t80_mcode.vhd:1674:78 */
  assign n5944 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1671:41 */
  assign n5947 = {1'b0, n5944, 1'b1};
  /*# t80_mcode.vhd:1671:41 */
  assign n5949 = n5943 ? 4'b1000 : n5947;
  /*# t80_mcode.vhd:1667:33 */
  assign n5951 = n5938 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1682:46 */
  assign n5952 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1682:59 */
  assign n5954 = n5952 == 2'b11;
  /*# t80_mcode.vhd:1685:78 */
  assign n5955 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1682:41 */
  assign n5958 = {1'b0, n5955, 1'b0};
  /*# t80_mcode.vhd:1682:41 */
  assign n5960 = n5954 ? 4'b1001 : n5958;
  /*# t80_mcode.vhd:1678:33 */
  assign n5962 = n5938 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1689:33 */
  assign n5964 = n5938 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1663:33 */
  assign n5965 = {n5964, n5962, n5951, n5940};
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5965)
      4'b1000: n5969 = 1'b0;
      4'b0100: n5969 = 1'b0;
      4'b0010: n5969 = 1'b1;
      4'b0001: n5969 = 1'b1;
      default: n5969 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5965)
      4'b1000: n5972 = 1'b0;
      4'b0100: n5972 = 1'b1;
      4'b0010: n5972 = 1'b0;
      4'b0001: n5972 = 1'b0;
      default: n5972 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5965)
      4'b1000: n5974 = 4'b0000;
      4'b0100: n5974 = n5960;
      4'b0010: n5974 = n5949;
      4'b0001: n5974 = 4'b0000;
      default: n5974 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5965)
      4'b1000: n5978 = 3'b111;
      4'b0100: n5978 = 3'b110;
      4'b0010: n5978 = 3'b110;
      4'b0001: n5978 = 3'b111;
      default: n5978 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5965)
      4'b1000: n5981 = 1'b0;
      4'b0100: n5981 = 1'b0;
      4'b0010: n5981 = 1'b0;
      4'b0001: n5981 = 1'b1;
      default: n5981 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5965)
      4'b1000: n5984 = 1'b0;
      4'b0100: n5984 = 1'b0;
      4'b0010: n5984 = 1'b1;
      4'b0001: n5984 = 1'b0;
      default: n5984 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5965)
      4'b1000: n5988 = 1'b1;
      4'b0100: n5988 = 1'b1;
      4'b0010: n5988 = 1'b0;
      4'b0001: n5988 = 1'b0;
      default: n5988 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1660:25 */
  assign n5990 = ir == 8'b01000011;
  /*# t80_mcode.vhd:1660:40 */
  assign n5992 = ir == 8'b01010011;
  /*# t80_mcode.vhd:1660:40 */
  assign n5993 = n5990 | n5992;
  /*# t80_mcode.vhd:1660:51 */
  assign n5995 = ir == 8'b01100011;
  /*# t80_mcode.vhd:1660:51 */
  assign n5996 = n5993 | n5995;
  /*# t80_mcode.vhd:1660:62 */
  assign n5998 = ir == 8'b01110011;
  /*# t80_mcode.vhd:1660:62 */
  assign n5999 = n5996 | n5998;
  /*# t80_mcode.vhd:1696:38 */
  assign n6000 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1697:33 */
  assign n6002 = n6000 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1705:46 */
  assign n6004 = ir[3]; // extract
  /*# t80_mcode.vhd:1705:50 */
  assign n6005 = ~n6004;
  /*# t80_mcode.vhd:1705:41 */
  assign n6008 = n6005 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1700:33 */
  assign n6010 = n6000 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1714:46 */
  assign n6011 = ir[3]; // extract
  /*# t80_mcode.vhd:1714:50 */
  assign n6012 = ~n6011;
  /*# t80_mcode.vhd:1714:41 */
  assign n6015 = n6012 ? 4'b0101 : 4'b1101;
  /*# t80_mcode.vhd:1710:33 */
  assign n6017 = n6000 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1719:33 */
  assign n6019 = n6000 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1696:33 */
  assign n6020 = {n6019, n6017, n6010, n6002};
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6020)
      4'b1000: n6023 = 3'b101;
      4'b0100: n6023 = 3'b101;
      4'b0010: n6023 = n2056;
      4'b0001: n6023 = n2056;
      default: n6023 = n2056;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6020)
      4'b1000: n6026 = 4'b0000;
      4'b0100: n6026 = n6015;
      4'b0010: n6026 = n6008;
      4'b0001: n6026 = 4'b1100;
      default: n6026 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6020)
      4'b1000: n6028 = 3'b000;
      4'b0100: n6028 = 3'b000;
      4'b0010: n6028 = 3'b111;
      4'b0001: n6028 = 3'b000;
      default: n6028 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6020)
      4'b1000: n6031 = 4'b0000;
      4'b0100: n6031 = 4'b0000;
      4'b0010: n6031 = 4'b0110;
      4'b0001: n6031 = 4'b0000;
      default: n6031 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6020)
      4'b1000: n6033 = n2059;
      4'b0100: n6033 = n2059;
      4'b0010: n6033 = 4'b0000;
      4'b0001: n6033 = n2059;
      default: n6033 = n2059;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6020)
      4'b1000: n6037 = 3'b111;
      4'b0100: n6037 = 3'b111;
      4'b0010: n6037 = 3'b001;
      4'b0001: n6037 = 3'b010;
      default: n6037 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6020)
      4'b1000: n6040 = 1'b0;
      4'b0100: n6040 = 1'b1;
      4'b0010: n6040 = 1'b0;
      4'b0001: n6040 = 1'b0;
      default: n6040 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6020)
      4'b1000: n6043 = 1'b1;
      4'b0100: n6043 = 1'b0;
      4'b0010: n6043 = 1'b0;
      4'b0001: n6043 = 1'b0;
      default: n6043 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n6020)
      4'b1000: n6046 = 1'b0;
      4'b0100: n6046 = 1'b1;
      4'b0010: n6046 = 1'b0;
      4'b0001: n6046 = 1'b0;
      default: n6046 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1693:25 */
  assign n6048 = ir == 8'b10100000;
  /*# t80_mcode.vhd:1693:41 */
  assign n6050 = ir == 8'b10101000;
  /*# t80_mcode.vhd:1693:41 */
  assign n6051 = n6048 | n6050;
  /*# t80_mcode.vhd:1693:54 */
  assign n6053 = ir == 8'b10110000;
  /*# t80_mcode.vhd:1693:54 */
  assign n6054 = n6051 | n6053;
  /*# t80_mcode.vhd:1693:67 */
  assign n6056 = ir == 8'b10111000;
  /*# t80_mcode.vhd:1693:67 */
  assign n6057 = n6054 | n6056;
  /*# t80_mcode.vhd:1727:38 */
  assign n6058 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1728:33 */
  assign n6060 = n6058 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1737:46 */
  assign n6062 = ir[3]; // extract
  /*# t80_mcode.vhd:1737:50 */
  assign n6063 = ~n6062;
  /*# t80_mcode.vhd:1737:41 */
  assign n6066 = n6063 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1731:33 */
  assign n6068 = n6058 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1742:33 */
  assign n6070 = n6058 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1746:33 */
  assign n6072 = n6058 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1727:33 */
  assign n6073 = {n6072, n6070, n6068, n6060};
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6073)
      4'b1000: n6076 = 3'b101;
      4'b0100: n6076 = 3'b101;
      4'b0010: n6076 = n2056;
      4'b0001: n6076 = n2056;
      default: n6076 = n2056;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6073)
      4'b1000: n6079 = 4'b0000;
      4'b0100: n6079 = 4'b0000;
      4'b0010: n6079 = n6066;
      4'b0001: n6079 = 4'b1100;
      default: n6079 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6073)
      4'b1000: n6081 = 3'b000;
      4'b0100: n6081 = 3'b000;
      4'b0010: n6081 = 3'b111;
      4'b0001: n6081 = 3'b000;
      default: n6081 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6073)
      4'b1000: n6084 = 4'b0000;
      4'b0100: n6084 = 4'b0000;
      4'b0010: n6084 = 4'b0110;
      4'b0001: n6084 = 4'b0000;
      default: n6084 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6073)
      4'b1000: n6086 = n2059;
      4'b0100: n6086 = n2059;
      4'b0010: n6086 = 4'b0111;
      4'b0001: n6086 = n2059;
      default: n6086 = n2059;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6073)
      4'b1000: n6089 = 1'b0;
      4'b0100: n6089 = 1'b0;
      4'b0010: n6089 = 1'b1;
      4'b0001: n6089 = 1'b0;
      default: n6089 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6073)
      4'b1000: n6092 = 1'b0;
      4'b0100: n6092 = 1'b0;
      4'b0010: n6092 = 1'b1;
      4'b0001: n6092 = 1'b0;
      default: n6092 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6073)
      4'b1000: n6095 = 3'b111;
      4'b0100: n6095 = 3'b111;
      4'b0010: n6095 = 3'b111;
      4'b0001: n6095 = 3'b010;
      default: n6095 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6073)
      4'b1000: n6098 = 1'b0;
      4'b0100: n6098 = 1'b1;
      4'b0010: n6098 = 1'b0;
      4'b0001: n6098 = 1'b0;
      default: n6098 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6073)
      4'b1000: n6102 = 1'b1;
      4'b0100: n6102 = 1'b1;
      4'b0010: n6102 = 1'b0;
      4'b0001: n6102 = 1'b0;
      default: n6102 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1724:25 */
  assign n6104 = ir == 8'b10100001;
  /*# t80_mcode.vhd:1724:41 */
  assign n6106 = ir == 8'b10101001;
  /*# t80_mcode.vhd:1724:41 */
  assign n6107 = n6104 | n6106;
  /*# t80_mcode.vhd:1724:54 */
  assign n6109 = ir == 8'b10110001;
  /*# t80_mcode.vhd:1724:54 */
  assign n6110 = n6107 | n6109;
  /*# t80_mcode.vhd:1724:67 */
  assign n6112 = ir == 8'b10111001;
  /*# t80_mcode.vhd:1724:67 */
  assign n6113 = n6110 | n6112;
  /*# t80_mcode.vhd:1751:25 */
  assign n6115 = ir == 8'b01000100;
  /*# t80_mcode.vhd:1751:40 */
  assign n6117 = ir == 8'b01001100;
  /*# t80_mcode.vhd:1751:40 */
  assign n6118 = n6115 | n6117;
  /*# t80_mcode.vhd:1751:51 */
  assign n6120 = ir == 8'b01010100;
  /*# t80_mcode.vhd:1751:51 */
  assign n6121 = n6118 | n6120;
  /*# t80_mcode.vhd:1751:62 */
  assign n6123 = ir == 8'b01011100;
  /*# t80_mcode.vhd:1751:62 */
  assign n6124 = n6121 | n6123;
  /*# t80_mcode.vhd:1751:73 */
  assign n6126 = ir == 8'b01100100;
  /*# t80_mcode.vhd:1751:73 */
  assign n6127 = n6124 | n6126;
  /*# t80_mcode.vhd:1751:84 */
  assign n6129 = ir == 8'b01101100;
  /*# t80_mcode.vhd:1751:84 */
  assign n6130 = n6127 | n6129;
  /*# t80_mcode.vhd:1751:95 */
  assign n6132 = ir == 8'b01110100;
  /*# t80_mcode.vhd:1751:95 */
  assign n6133 = n6130 | n6132;
  /*# t80_mcode.vhd:1751:106 */
  assign n6135 = ir == 8'b01111100;
  /*# t80_mcode.vhd:1751:106 */
  assign n6136 = n6133 | n6135;
  /*# t80_mcode.vhd:1758:25 */
  assign n6138 = ir == 8'b01000110;
  /*# t80_mcode.vhd:1758:40 */
  assign n6140 = ir == 8'b01001110;
  /*# t80_mcode.vhd:1758:40 */
  assign n6141 = n6138 | n6140;
  /*# t80_mcode.vhd:1758:51 */
  assign n6143 = ir == 8'b01100110;
  /*# t80_mcode.vhd:1758:51 */
  assign n6144 = n6141 | n6143;
  /*# t80_mcode.vhd:1758:62 */
  assign n6146 = ir == 8'b01101110;
  /*# t80_mcode.vhd:1758:62 */
  assign n6147 = n6144 | n6146;
  /*# t80_mcode.vhd:1761:25 */
  assign n6149 = ir == 8'b01010110;
  /*# t80_mcode.vhd:1761:40 */
  assign n6151 = ir == 8'b01110110;
  /*# t80_mcode.vhd:1761:40 */
  assign n6152 = n6149 | n6151;
  /*# t80_mcode.vhd:1764:25 */
  assign n6154 = ir == 8'b01011110;
  /*# t80_mcode.vhd:1764:40 */
  assign n6156 = ir == 8'b01111110;
  /*# t80_mcode.vhd:1764:40 */
  assign n6157 = n6154 | n6156;
  /*# t80_mcode.vhd:1771:38 */
  assign n6158 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1778:68 */
  assign n6160 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1778:46 */
  assign n6161 = {29'b0, n6160};  // uext
  /*# t80_mcode.vhd:1780:78 */
  assign n6162 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1779:41 */
  assign n6165 = n6161 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1779:47 */
  assign n6167 = n6161 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1779:47 */
  assign n6168 = n6165 | n6167;
  /*# t80_mcode.vhd:1779:49 */
  assign n6170 = n6161 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1779:49 */
  assign n6171 = n6168 | n6170;
  /*# t80_mcode.vhd:1778:41 */
  always @*
    case (n6171)
      1'b1: n6173 = 1'b1;
      default: n6173 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1778:41 */
  always @*
    case (n6171)
      1'b1: n6175 = n6162;
      default: n6175 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1778:41 */
  always @*
    case (n6171)
      1'b1: n6178 = 1'b0;
      default: n6178 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1772:33 */
  assign n6180 = n6158 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1793:68 */
  assign n6182 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1793:46 */
  assign n6183 = {29'b0, n6182};  // uext
  /*# t80_mcode.vhd:1795:78 */
  assign n6184 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1794:41 */
  assign n6187 = n6183 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1794:47 */
  assign n6189 = n6183 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1794:47 */
  assign n6190 = n6187 | n6189;
  /*# t80_mcode.vhd:1794:49 */
  assign n6192 = n6183 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1794:49 */
  assign n6193 = n6190 | n6192;
  /*# t80_mcode.vhd:1793:41 */
  always @*
    case (n6193)
      1'b1: n6195 = 1'b0;
      default: n6195 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1793:41 */
  always @*
    case (n6193)
      1'b1: n6197 = n6184;
      default: n6197 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1793:41 */
  always @*
    case (n6193)
      1'b1: n6200 = 1'b0;
      default: n6200 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1787:33 */
  assign n6202 = n6158 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1771:33 */
  assign n6203 = {n6202, n6180};
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6203)
      2'b10: n6205 = n2056;
      2'b01: n6205 = 3'b100;
      default: n6205 = n2056;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6203)
      2'b10: n6209 = 1'b1;
      2'b01: n6209 = 1'b1;
      default: n6209 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6203)
      2'b10: n6211 = 3'b100;
      2'b01: n6211 = 3'b101;
      default: n6211 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6203)
      2'b10: n6213 = n6195;
      2'b01: n6213 = n6173;
      default: n6213 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6203)
      2'b10: n6215 = n6197;
      2'b01: n6215 = n6175;
      default: n6215 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6203)
      2'b10: n6217 = n6200;
      2'b01: n6217 = n6178;
      default: n6217 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6203)
      2'b10: n6220 = 4'b0001;
      2'b01: n6220 = 4'b0001;
      default: n6220 = n2059;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6203)
      2'b10: n6224 = 1'b1;
      2'b01: n6224 = 1'b1;
      default: n6224 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6203)
      2'b10: n6227 = 2'b00;
      2'b01: n6227 = 2'b11;
      default: n6227 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6203)
      2'b10: n6231 = 1'b1;
      2'b01: n6231 = 1'b1;
      default: n6231 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1768:25 */
  assign n6233 = ir == 8'b01001010;
  /*# t80_mcode.vhd:1768:40 */
  assign n6235 = ir == 8'b01011010;
  /*# t80_mcode.vhd:1768:40 */
  assign n6236 = n6233 | n6235;
  /*# t80_mcode.vhd:1768:51 */
  assign n6238 = ir == 8'b01101010;
  /*# t80_mcode.vhd:1768:51 */
  assign n6239 = n6236 | n6238;
  /*# t80_mcode.vhd:1768:62 */
  assign n6241 = ir == 8'b01111010;
  /*# t80_mcode.vhd:1768:62 */
  assign n6242 = n6239 | n6241;
  /*# t80_mcode.vhd:1805:38 */
  assign n6243 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1812:68 */
  assign n6245 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1812:46 */
  assign n6246 = {29'b0, n6245};  // uext
  /*# t80_mcode.vhd:1814:78 */
  assign n6247 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1813:41 */
  assign n6250 = n6246 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1813:47 */
  assign n6252 = n6246 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1813:47 */
  assign n6253 = n6250 | n6252;
  /*# t80_mcode.vhd:1813:49 */
  assign n6255 = n6246 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1813:49 */
  assign n6256 = n6253 | n6255;
  /*# t80_mcode.vhd:1812:41 */
  always @*
    case (n6256)
      1'b1: n6258 = 1'b1;
      default: n6258 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1812:41 */
  always @*
    case (n6256)
      1'b1: n6260 = n6247;
      default: n6260 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1812:41 */
  always @*
    case (n6256)
      1'b1: n6263 = 1'b0;
      default: n6263 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1806:33 */
  assign n6265 = n6243 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1827:68 */
  assign n6267 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1827:46 */
  assign n6268 = {29'b0, n6267};  // uext
  /*# t80_mcode.vhd:1829:78 */
  assign n6269 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1828:41 */
  assign n6271 = n6268 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1828:47 */
  assign n6273 = n6268 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1828:47 */
  assign n6274 = n6271 | n6273;
  /*# t80_mcode.vhd:1828:49 */
  assign n6276 = n6268 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1828:49 */
  assign n6277 = n6274 | n6276;
  /*# t80_mcode.vhd:1827:41 */
  always @*
    case (n6277)
      1'b1: n6280 = 1'b0;
      default: n6280 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1827:41 */
  always @*
    case (n6277)
      1'b1: n6282 = n6269;
      default: n6282 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1827:41 */
  always @*
    case (n6277)
      1'b1: n6285 = 1'b0;
      default: n6285 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1821:33 */
  assign n6287 = n6243 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1805:33 */
  assign n6288 = {n6287, n6265};
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6288)
      2'b10: n6290 = n2056;
      2'b01: n6290 = 3'b100;
      default: n6290 = n2056;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6288)
      2'b10: n6294 = 1'b1;
      2'b01: n6294 = 1'b1;
      default: n6294 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6288)
      2'b10: n6296 = 3'b100;
      2'b01: n6296 = 3'b101;
      default: n6296 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6288)
      2'b10: n6298 = n6280;
      2'b01: n6298 = n6258;
      default: n6298 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6288)
      2'b10: n6300 = n6282;
      2'b01: n6300 = n6260;
      default: n6300 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6288)
      2'b10: n6302 = n6285;
      2'b01: n6302 = n6263;
      default: n6302 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6288)
      2'b10: n6305 = 4'b0011;
      2'b01: n6305 = 4'b0011;
      default: n6305 = n2059;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6288)
      2'b10: n6309 = 1'b1;
      2'b01: n6309 = 1'b1;
      default: n6309 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6288)
      2'b10: n6312 = 2'b00;
      2'b01: n6312 = 2'b11;
      default: n6312 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6288)
      2'b10: n6316 = 1'b1;
      2'b01: n6316 = 1'b1;
      default: n6316 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1802:25 */
  assign n6318 = ir == 8'b01000010;
  /*# t80_mcode.vhd:1802:40 */
  assign n6320 = ir == 8'b01010010;
  /*# t80_mcode.vhd:1802:40 */
  assign n6321 = n6318 | n6320;
  /*# t80_mcode.vhd:1802:51 */
  assign n6323 = ir == 8'b01100010;
  /*# t80_mcode.vhd:1802:51 */
  assign n6324 = n6321 | n6323;
  /*# t80_mcode.vhd:1802:62 */
  assign n6326 = ir == 8'b01110010;
  /*# t80_mcode.vhd:1802:62 */
  assign n6327 = n6324 | n6326;
  /*# t80_mcode.vhd:1838:38 */
  assign n6328 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1839:33 */
  assign n6330 = n6328 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1842:33 */
  assign n6334 = n6328 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1848:33 */
  assign n6336 = n6328 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1853:33 */
  assign n6338 = n6328 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1838:33 */
  assign n6339 = {n6338, n6336, n6334, n6330};
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6339)
      4'b1000: n6341 = n2056;
      4'b0100: n6341 = 3'b100;
      4'b0010: n6341 = n2056;
      4'b0001: n6341 = n2056;
      default: n6341 = n2056;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6339)
      4'b1000: n6344 = 1'b0;
      4'b0100: n6344 = 1'b0;
      4'b0010: n6344 = 1'b1;
      4'b0001: n6344 = 1'b0;
      default: n6344 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6339)
      4'b1000: n6346 = 3'b000;
      4'b0100: n6346 = 3'b000;
      4'b0010: n6346 = 3'b111;
      4'b0001: n6346 = 3'b000;
      default: n6346 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6339)
      4'b1000: n6348 = 3'b000;
      4'b0100: n6348 = 3'b000;
      4'b0010: n6348 = 3'b110;
      4'b0001: n6348 = 3'b000;
      default: n6348 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6339)
      4'b1000: n6350 = n2059;
      4'b0100: n6350 = n2059;
      4'b0010: n6350 = 4'b1101;
      4'b0001: n6350 = n2059;
      default: n6350 = n2059;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6339)
      4'b1000: n6353 = 1'b0;
      4'b0100: n6353 = 1'b0;
      4'b0010: n6353 = 1'b1;
      4'b0001: n6353 = 1'b0;
      default: n6353 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6339)
      4'b1000: n6357 = 3'b111;
      4'b0100: n6357 = 3'b010;
      4'b0010: n6357 = 3'b111;
      4'b0001: n6357 = 3'b010;
      default: n6357 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6339)
      4'b1000: n6360 = 1'b0;
      4'b0100: n6360 = 1'b1;
      4'b0010: n6360 = 1'b0;
      4'b0001: n6360 = 1'b0;
      default: n6360 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6339)
      4'b1000: n6363 = 2'b00;
      4'b0100: n6363 = 2'b00;
      4'b0010: n6363 = 2'b00;
      4'b0001: n6363 = 2'b01;
      default: n6363 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6339)
      4'b1000: n6366 = 1'b0;
      4'b0100: n6366 = 1'b1;
      4'b0010: n6366 = 1'b0;
      4'b0001: n6366 = 1'b0;
      default: n6366 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6339)
      4'b1000: n6369 = 1'b1;
      4'b0100: n6369 = 1'b0;
      4'b0010: n6369 = 1'b0;
      4'b0001: n6369 = 1'b0;
      default: n6369 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1835:25 */
  assign n6371 = ir == 8'b01101111;
  /*# t80_mcode.vhd:1860:38 */
  assign n6372 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1861:33 */
  assign n6374 = n6372 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1864:33 */
  assign n6378 = n6372 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1870:33 */
  assign n6380 = n6372 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1875:33 */
  assign n6382 = n6372 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1860:33 */
  assign n6383 = {n6382, n6380, n6378, n6374};
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6383)
      4'b1000: n6385 = n2056;
      4'b0100: n6385 = 3'b100;
      4'b0010: n6385 = n2056;
      4'b0001: n6385 = n2056;
      default: n6385 = n2056;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6383)
      4'b1000: n6388 = 1'b0;
      4'b0100: n6388 = 1'b0;
      4'b0010: n6388 = 1'b1;
      4'b0001: n6388 = 1'b0;
      default: n6388 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6383)
      4'b1000: n6390 = 3'b000;
      4'b0100: n6390 = 3'b000;
      4'b0010: n6390 = 3'b111;
      4'b0001: n6390 = 3'b000;
      default: n6390 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6383)
      4'b1000: n6392 = 3'b000;
      4'b0100: n6392 = 3'b000;
      4'b0010: n6392 = 3'b110;
      4'b0001: n6392 = 3'b000;
      default: n6392 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6383)
      4'b1000: n6394 = n2059;
      4'b0100: n6394 = n2059;
      4'b0010: n6394 = 4'b1110;
      4'b0001: n6394 = n2059;
      default: n6394 = n2059;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6383)
      4'b1000: n6397 = 1'b0;
      4'b0100: n6397 = 1'b0;
      4'b0010: n6397 = 1'b1;
      4'b0001: n6397 = 1'b0;
      default: n6397 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6383)
      4'b1000: n6401 = 3'b111;
      4'b0100: n6401 = 3'b010;
      4'b0010: n6401 = 3'b111;
      4'b0001: n6401 = 3'b010;
      default: n6401 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6383)
      4'b1000: n6404 = 1'b0;
      4'b0100: n6404 = 1'b1;
      4'b0010: n6404 = 1'b0;
      4'b0001: n6404 = 1'b0;
      default: n6404 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6383)
      4'b1000: n6407 = 2'b00;
      4'b0100: n6407 = 2'b00;
      4'b0010: n6407 = 2'b00;
      4'b0001: n6407 = 2'b01;
      default: n6407 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6383)
      4'b1000: n6410 = 1'b0;
      4'b0100: n6410 = 1'b1;
      4'b0010: n6410 = 1'b0;
      4'b0001: n6410 = 1'b0;
      default: n6410 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6383)
      4'b1000: n6413 = 1'b1;
      4'b0100: n6413 = 1'b0;
      4'b0010: n6413 = 1'b0;
      4'b0001: n6413 = 1'b0;
      default: n6413 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1857:25 */
  assign n6415 = ir == 8'b01100111;
  /*# t80_mcode.vhd:1882:38 */
  assign n6416 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1883:33 */
  assign n6418 = n6416 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1885:33 */
  assign n6420 = n6416 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1889:33 */
  assign n6422 = n6416 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1882:33 */
  assign n6423 = {n6422, n6420, n6418};
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6423)
      3'b100: n6427 = 4'b0111;
      3'b010: n6427 = 4'b0111;
      3'b001: n6427 = 4'b0000;
      default: n6427 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6423)
      3'b100: n6431 = 3'b111;
      3'b010: n6431 = 3'b101;
      3'b001: n6431 = 3'b101;
      default: n6431 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6423)
      3'b100: n6434 = 1'b1;
      3'b010: n6434 = 1'b0;
      3'b001: n6434 = 1'b0;
      default: n6434 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6423)
      3'b100: n6437 = 1'b0;
      3'b010: n6437 = 1'b1;
      3'b001: n6437 = 1'b0;
      default: n6437 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6423)
      3'b100: n6440 = 1'b1;
      3'b010: n6440 = 1'b0;
      3'b001: n6440 = 1'b0;
      default: n6440 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6423)
      3'b100: n6443 = 1'b1;
      3'b010: n6443 = 1'b0;
      3'b001: n6443 = 1'b0;
      default: n6443 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1879:25 */
  assign n6445 = ir == 8'b01000101;
  /*# t80_mcode.vhd:1879:40 */
  assign n6447 = ir == 8'b01001101;
  /*# t80_mcode.vhd:1879:40 */
  assign n6448 = n6445 | n6447;
  /*# t80_mcode.vhd:1879:51 */
  assign n6450 = ir == 8'b01010101;
  /*# t80_mcode.vhd:1879:51 */
  assign n6451 = n6448 | n6450;
  /*# t80_mcode.vhd:1879:62 */
  assign n6453 = ir == 8'b01011101;
  /*# t80_mcode.vhd:1879:62 */
  assign n6454 = n6451 | n6453;
  /*# t80_mcode.vhd:1879:73 */
  assign n6456 = ir == 8'b01100101;
  /*# t80_mcode.vhd:1879:73 */
  assign n6457 = n6454 | n6456;
  /*# t80_mcode.vhd:1879:84 */
  assign n6459 = ir == 8'b01101101;
  /*# t80_mcode.vhd:1879:84 */
  assign n6460 = n6457 | n6459;
  /*# t80_mcode.vhd:1879:95 */
  assign n6462 = ir == 8'b01110101;
  /*# t80_mcode.vhd:1879:95 */
  assign n6463 = n6460 | n6462;
  /*# t80_mcode.vhd:1879:106 */
  assign n6465 = ir == 8'b01111101;
  /*# t80_mcode.vhd:1879:106 */
  assign n6466 = n6463 | n6465;
  /*# t80_mcode.vhd:1899:38 */
  assign n6467 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1900:33 */
  assign n6469 = n6467 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1905:46 */
  assign n6470 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1905:59 */
  assign n6472 = n6470 != 3'b110;
  /*# t80_mcode.vhd:1907:78 */
  assign n6473 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1905:41 */
  assign n6476 = n6472 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1905:41 */
  assign n6478 = n6472 ? n6473 : 3'b000;
  /*# t80_mcode.vhd:1903:33 */
  assign n6480 = n6467 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1899:33 */
  assign n6481 = {n6480, n6469};
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6481)
      2'b10: n6483 = n6476;
      2'b01: n6483 = 1'b0;
      default: n6483 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6481)
      2'b10: n6485 = n6478;
      2'b01: n6485 = 3'b000;
      default: n6485 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6481)
      2'b10: n6488 = 3'b111;
      2'b01: n6488 = 3'b000;
      default: n6488 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6481)
      2'b10: n6491 = 1'b1;
      2'b01: n6491 = 1'b0;
      default: n6491 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6481)
      2'b10: n6494 = 1'b1;
      2'b01: n6494 = 1'b0;
      default: n6494 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6481)
      2'b10: n6497 = 2'b00;
      2'b01: n6497 = 2'b01;
      default: n6497 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1896:25 */
  assign n6499 = ir == 8'b01000000;
  /*# t80_mcode.vhd:1896:40 */
  assign n6501 = ir == 8'b01001000;
  /*# t80_mcode.vhd:1896:40 */
  assign n6502 = n6499 | n6501;
  /*# t80_mcode.vhd:1896:51 */
  assign n6504 = ir == 8'b01010000;
  /*# t80_mcode.vhd:1896:51 */
  assign n6505 = n6502 | n6504;
  /*# t80_mcode.vhd:1896:62 */
  assign n6507 = ir == 8'b01011000;
  /*# t80_mcode.vhd:1896:62 */
  assign n6508 = n6505 | n6507;
  /*# t80_mcode.vhd:1896:73 */
  assign n6510 = ir == 8'b01100000;
  /*# t80_mcode.vhd:1896:73 */
  assign n6511 = n6508 | n6510;
  /*# t80_mcode.vhd:1896:84 */
  assign n6513 = ir == 8'b01101000;
  /*# t80_mcode.vhd:1896:84 */
  assign n6514 = n6511 | n6513;
  /*# t80_mcode.vhd:1896:95 */
  assign n6516 = ir == 8'b01110000;
  /*# t80_mcode.vhd:1896:95 */
  assign n6517 = n6514 | n6516;
  /*# t80_mcode.vhd:1896:106 */
  assign n6519 = ir == 8'b01111000;
  /*# t80_mcode.vhd:1896:106 */
  assign n6520 = n6517 | n6519;
  /*# t80_mcode.vhd:1916:38 */
  assign n6521 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1920:70 */
  assign n6522 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1921:46 */
  assign n6523 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1921:59 */
  assign n6525 = n6523 == 3'b110;
  /*# t80_mcode.vhd:1921:41 */
  assign n6528 = n6525 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1917:33 */
  assign n6530 = n6521 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1924:33 */
  assign n6532 = n6521 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1916:33 */
  assign n6533 = {n6532, n6530};
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6533)
      2'b10: n6535 = 3'b000;
      2'b01: n6535 = n6522;
      default: n6535 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6533)
      2'b10: n6537 = 1'b0;
      2'b01: n6537 = n6528;
      default: n6537 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6533)
      2'b10: n6540 = 3'b111;
      2'b01: n6540 = 3'b000;
      default: n6540 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6533)
      2'b10: n6543 = 1'b1;
      2'b01: n6543 = 1'b0;
      default: n6543 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6533)
      2'b10: n6546 = 2'b00;
      2'b01: n6546 = 2'b01;
      default: n6546 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6533)
      2'b10: n6549 = 1'b1;
      2'b01: n6549 = 1'b0;
      default: n6549 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1912:25 */
  assign n6551 = ir == 8'b01000001;
  /*# t80_mcode.vhd:1912:40 */
  assign n6553 = ir == 8'b01001001;
  /*# t80_mcode.vhd:1912:40 */
  assign n6554 = n6551 | n6553;
  /*# t80_mcode.vhd:1912:51 */
  assign n6556 = ir == 8'b01010001;
  /*# t80_mcode.vhd:1912:51 */
  assign n6557 = n6554 | n6556;
  /*# t80_mcode.vhd:1912:62 */
  assign n6559 = ir == 8'b01011001;
  /*# t80_mcode.vhd:1912:62 */
  assign n6560 = n6557 | n6559;
  /*# t80_mcode.vhd:1912:73 */
  assign n6562 = ir == 8'b01100001;
  /*# t80_mcode.vhd:1912:73 */
  assign n6563 = n6560 | n6562;
  /*# t80_mcode.vhd:1912:84 */
  assign n6565 = ir == 8'b01101001;
  /*# t80_mcode.vhd:1912:84 */
  assign n6566 = n6563 | n6565;
  /*# t80_mcode.vhd:1912:95 */
  assign n6568 = ir == 8'b01110001;
  /*# t80_mcode.vhd:1912:95 */
  assign n6569 = n6566 | n6568;
  /*# t80_mcode.vhd:1912:106 */
  assign n6571 = ir == 8'b01111001;
  /*# t80_mcode.vhd:1912:106 */
  assign n6572 = n6569 | n6571;
  /*# t80_mcode.vhd:1932:38 */
  assign n6573 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1942:59 */
  assign n6574 = ir[3]; // extract
  /*# t80_mcode.vhd:1933:33 */
  assign n6576 = n6573 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1943:33 */
  assign n6578 = n6573 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1948:46 */
  assign n6579 = ir[3]; // extract
  /*# t80_mcode.vhd:1948:50 */
  assign n6580 = ~n6579;
  /*# t80_mcode.vhd:1948:41 */
  assign n6583 = n6580 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1947:33 */
  assign n6585 = n6573 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1955:33 */
  assign n6587 = n6573 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1932:33 */
  assign n6588 = {n6587, n6585, n6578, n6576};
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6588)
      4'b1000: n6591 = 3'b101;
      4'b0100: n6591 = n2056;
      4'b0010: n6591 = n2056;
      4'b0001: n6591 = 3'b101;
      default: n6591 = n2056;
    endcase
  /*# t80_mcode.vhd:1948:41 */
  assign n6592 = n6583[2:0]; // extract
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6588)
      4'b1000: n6594 = 3'b000;
      4'b0100: n6594 = n6592;
      4'b0010: n6594 = 3'b000;
      4'b0001: n6594 = 3'b000;
      default: n6594 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1948:41 */
  assign n6595 = n6583[3]; // extract
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6588)
      4'b1000: n6597 = 1'b0;
      4'b0100: n6597 = n6595;
      4'b0010: n6597 = 1'b0;
      4'b0001: n6597 = n6574;
      default: n6597 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6588)
      4'b1000: n6600 = 1'b0;
      4'b0100: n6600 = 1'b0;
      4'b0010: n6600 = 1'b0;
      4'b0001: n6600 = 1'b1;
      default: n6600 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6588)
      4'b1000: n6603 = 4'b0000;
      4'b0100: n6603 = 4'b0000;
      4'b0010: n6603 = 4'b0000;
      4'b0001: n6603 = 4'b0000;
      default: n6603 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6588)
      4'b1000: n6607 = 4'b0000;
      4'b0100: n6607 = 4'b0000;
      4'b0010: n6607 = 4'b0110;
      4'b0001: n6607 = 4'b1010;
      default: n6607 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6588)
      4'b1000: n6609 = n2059;
      4'b0100: n6609 = n2059;
      4'b0010: n6609 = n2059;
      4'b0001: n6609 = 4'b0010;
      default: n6609 = n2059;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6588)
      4'b1000: n6612 = 1'b0;
      4'b0100: n6612 = 1'b0;
      4'b0010: n6612 = 1'b0;
      4'b0001: n6612 = 1'b1;
      default: n6612 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6588)
      4'b1000: n6616 = 3'b111;
      4'b0100: n6616 = 3'b111;
      4'b0010: n6616 = 3'b010;
      4'b0001: n6616 = 3'b000;
      default: n6616 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6588)
      4'b1000: n6619 = 1'b0;
      4'b0100: n6619 = 1'b0;
      4'b0010: n6619 = 1'b1;
      4'b0001: n6619 = 1'b0;
      default: n6619 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6588)
      4'b1000: n6622 = 1'b0;
      4'b0100: n6622 = 1'b1;
      4'b0010: n6622 = 1'b0;
      4'b0001: n6622 = 1'b0;
      default: n6622 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6588)
      4'b1000: n6625 = 2'b00;
      4'b0100: n6625 = 2'b00;
      4'b0010: n6625 = 2'b00;
      4'b0001: n6625 = 2'b11;
      default: n6625 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6588)
      4'b1000: n6628 = 1'b1;
      4'b0100: n6628 = 1'b0;
      4'b0010: n6628 = 1'b0;
      4'b0001: n6628 = 1'b0;
      default: n6628 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6588)
      4'b1000: n6631 = 1'b0;
      4'b0100: n6631 = 1'b1;
      4'b0010: n6631 = 1'b0;
      4'b0001: n6631 = 1'b0;
      default: n6631 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1929:25 */
  assign n6633 = ir == 8'b10100010;
  /*# t80_mcode.vhd:1929:41 */
  assign n6635 = ir == 8'b10101010;
  /*# t80_mcode.vhd:1929:41 */
  assign n6636 = n6633 | n6635;
  /*# t80_mcode.vhd:1929:54 */
  assign n6638 = ir == 8'b10110010;
  /*# t80_mcode.vhd:1929:54 */
  assign n6639 = n6636 | n6638;
  /*# t80_mcode.vhd:1929:67 */
  assign n6641 = ir == 8'b10111010;
  /*# t80_mcode.vhd:1929:67 */
  assign n6642 = n6639 | n6641;
  /*# t80_mcode.vhd:1963:38 */
  assign n6643 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1964:33 */
  assign n6645 = n6643 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1976:59 */
  assign n6646 = ir[3]; // extract
  /*# t80_mcode.vhd:1972:33 */
  assign n6648 = n6643 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1978:46 */
  assign n6649 = ir[3]; // extract
  /*# t80_mcode.vhd:1978:50 */
  assign n6650 = ~n6649;
  /*# t80_mcode.vhd:1978:41 */
  assign n6653 = n6650 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1977:33 */
  assign n6655 = n6643 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1986:33 */
  assign n6657 = n6643 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1963:33 */
  assign n6658 = {n6657, n6655, n6648, n6645};
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6658)
      4'b1000: n6661 = 3'b101;
      4'b0100: n6661 = n2056;
      4'b0010: n6661 = n2056;
      4'b0001: n6661 = 3'b101;
      default: n6661 = n2056;
    endcase
  /*# t80_mcode.vhd:1978:41 */
  assign n6662 = n6653[2:0]; // extract
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6658)
      4'b1000: n6664 = 3'b000;
      4'b0100: n6664 = n6662;
      4'b0010: n6664 = 3'b000;
      4'b0001: n6664 = 3'b000;
      default: n6664 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1978:41 */
  assign n6665 = n6653[3]; // extract
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6658)
      4'b1000: n6667 = 1'b0;
      4'b0100: n6667 = n6665;
      4'b0010: n6667 = n6646;
      4'b0001: n6667 = 1'b0;
      default: n6667 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6658)
      4'b1000: n6670 = 1'b0;
      4'b0100: n6670 = 1'b0;
      4'b0010: n6670 = 1'b0;
      4'b0001: n6670 = 1'b1;
      default: n6670 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6658)
      4'b1000: n6673 = 4'b0000;
      4'b0100: n6673 = 4'b0000;
      4'b0010: n6673 = 4'b0000;
      4'b0001: n6673 = 4'b0000;
      default: n6673 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6658)
      4'b1000: n6677 = 4'b0000;
      4'b0100: n6677 = 4'b0000;
      4'b0010: n6677 = 4'b0110;
      4'b0001: n6677 = 4'b1010;
      default: n6677 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6658)
      4'b1000: n6679 = n2059;
      4'b0100: n6679 = n2059;
      4'b0010: n6679 = n2059;
      4'b0001: n6679 = 4'b0010;
      default: n6679 = n2059;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6658)
      4'b1000: n6682 = 1'b0;
      4'b0100: n6682 = 1'b0;
      4'b0010: n6682 = 1'b0;
      4'b0001: n6682 = 1'b1;
      default: n6682 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6658)
      4'b1000: n6686 = 3'b111;
      4'b0100: n6686 = 3'b111;
      4'b0010: n6686 = 3'b000;
      4'b0001: n6686 = 3'b010;
      default: n6686 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6658)
      4'b1000: n6689 = 1'b0;
      4'b0100: n6689 = 1'b1;
      4'b0010: n6689 = 1'b0;
      4'b0001: n6689 = 1'b0;
      default: n6689 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6658)
      4'b1000: n6692 = 1'b0;
      4'b0100: n6692 = 1'b1;
      4'b0010: n6692 = 1'b0;
      4'b0001: n6692 = 1'b0;
      default: n6692 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6658)
      4'b1000: n6695 = 2'b00;
      4'b0100: n6695 = 2'b00;
      4'b0010: n6695 = 2'b11;
      4'b0001: n6695 = 2'b00;
      default: n6695 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6658)
      4'b1000: n6698 = 1'b1;
      4'b0100: n6698 = 1'b0;
      4'b0010: n6698 = 1'b0;
      4'b0001: n6698 = 1'b0;
      default: n6698 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6658)
      4'b1000: n6701 = 1'b0;
      4'b0100: n6701 = 1'b1;
      4'b0010: n6701 = 1'b0;
      4'b0001: n6701 = 1'b0;
      default: n6701 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1960:25 */
  assign n6703 = ir == 8'b10100011;
  /*# t80_mcode.vhd:1960:41 */
  assign n6705 = ir == 8'b10101011;
  /*# t80_mcode.vhd:1960:41 */
  assign n6706 = n6703 | n6705;
  /*# t80_mcode.vhd:1960:54 */
  assign n6708 = ir == 8'b10110011;
  /*# t80_mcode.vhd:1960:54 */
  assign n6709 = n6706 | n6708;
  /*# t80_mcode.vhd:1960:67 */
  assign n6711 = ir == 8'b10111011;
  /*# t80_mcode.vhd:1960:67 */
  assign n6712 = n6709 | n6711;
  /*# t80_mcode.vhd:1991:25 */
  assign n6714 = ir == 8'b11000001;
  /*# t80_mcode.vhd:1991:40 */
  assign n6716 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1991:40 */
  assign n6717 = n6714 | n6716;
  /*# t80_mcode.vhd:1991:51 */
  assign n6719 = ir == 8'b11010001;
  /*# t80_mcode.vhd:1991:51 */
  assign n6720 = n6717 | n6719;
  /*# t80_mcode.vhd:1991:62 */
  assign n6722 = ir == 8'b11011001;
  /*# t80_mcode.vhd:1991:62 */
  assign n6723 = n6720 | n6722;
  /*# t80_mcode.vhd:2008:25 */
  assign n6725 = ir == 8'b11000011;
  /*# t80_mcode.vhd:2008:40 */
  assign n6727 = ir == 8'b11110011;
  /*# t80_mcode.vhd:2008:40 */
  assign n6728 = n6725 | n6727;
  /*# t80_mcode.vhd:1580:25 */
  assign n6729 = {n6728, n6723, n6712, n6642, n6572, n6520, n6466, n6415, n6371, n6327, n6242, n6157, n6152, n6147, n6136, n6113, n6057, n5999, n5937, n5869, n5867, n5865, n5863, n5861, n5856};
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6745 = 3'b001;
      25'b0100000000000000000000000: n6745 = 3'b001;
      25'b0010000000000000000000000: n6745 = 3'b100;
      25'b0001000000000000000000000: n6745 = 3'b100;
      25'b0000100000000000000000000: n6745 = 3'b010;
      25'b0000010000000000000000000: n6745 = 3'b010;
      25'b0000001000000000000000000: n6745 = 3'b011;
      25'b0000000100000000000000000: n6745 = 3'b100;
      25'b0000000010000000000000000: n6745 = 3'b100;
      25'b0000000001000000000000000: n6745 = 3'b011;
      25'b0000000000100000000000000: n6745 = 3'b011;
      25'b0000000000010000000000000: n6745 = 3'b001;
      25'b0000000000001000000000000: n6745 = 3'b001;
      25'b0000000000000100000000000: n6745 = 3'b001;
      25'b0000000000000010000000000: n6745 = 3'b001;
      25'b0000000000000001000000000: n6745 = 3'b100;
      25'b0000000000000000100000000: n6745 = 3'b100;
      25'b0000000000000000010000000: n6745 = 3'b101;
      25'b0000000000000000001000000: n6745 = 3'b101;
      25'b0000000000000000000100000: n6745 = 3'b001;
      25'b0000000000000000000010000: n6745 = 3'b001;
      25'b0000000000000000000001000: n6745 = 3'b001;
      25'b0000000000000000000000100: n6745 = 3'b001;
      25'b0000000000000000000000010: n6745 = 3'b001;
      25'b0000000000000000000000001: n6745 = 3'b001;
      default: n6745 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6751 = n2056;
      25'b0100000000000000000000000: n6751 = n2056;
      25'b0010000000000000000000000: n6751 = n6661;
      25'b0001000000000000000000000: n6751 = n6591;
      25'b0000100000000000000000000: n6751 = n2056;
      25'b0000010000000000000000000: n6751 = n2056;
      25'b0000001000000000000000000: n6751 = n2056;
      25'b0000000100000000000000000: n6751 = n6385;
      25'b0000000010000000000000000: n6751 = n6341;
      25'b0000000001000000000000000: n6751 = n6290;
      25'b0000000000100000000000000: n6751 = n6205;
      25'b0000000000010000000000000: n6751 = n2056;
      25'b0000000000001000000000000: n6751 = n2056;
      25'b0000000000000100000000000: n6751 = n2056;
      25'b0000000000000010000000000: n6751 = n2056;
      25'b0000000000000001000000000: n6751 = n6076;
      25'b0000000000000000100000000: n6751 = n6023;
      25'b0000000000000000010000000: n6751 = n2056;
      25'b0000000000000000001000000: n6751 = n2056;
      25'b0000000000000000000100000: n6751 = 3'b101;
      25'b0000000000000000000010000: n6751 = 3'b101;
      25'b0000000000000000000001000: n6751 = 3'b101;
      25'b0000000000000000000000100: n6751 = 3'b101;
      25'b0000000000000000000000010: n6751 = n2056;
      25'b0000000000000000000000001: n6751 = n2056;
      default: n6751 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6754 = 1'b0;
      25'b0100000000000000000000000: n6754 = 1'b0;
      25'b0010000000000000000000000: n6754 = 1'b0;
      25'b0001000000000000000000000: n6754 = 1'b0;
      25'b0000100000000000000000000: n6754 = 1'b0;
      25'b0000010000000000000000000: n6754 = 1'b0;
      25'b0000001000000000000000000: n6754 = 1'b0;
      25'b0000000100000000000000000: n6754 = 1'b0;
      25'b0000000010000000000000000: n6754 = 1'b0;
      25'b0000000001000000000000000: n6754 = 1'b0;
      25'b0000000000100000000000000: n6754 = 1'b0;
      25'b0000000000010000000000000: n6754 = 1'b0;
      25'b0000000000001000000000000: n6754 = 1'b0;
      25'b0000000000000100000000000: n6754 = 1'b0;
      25'b0000000000000010000000000: n6754 = 1'b0;
      25'b0000000000000001000000000: n6754 = 1'b0;
      25'b0000000000000000100000000: n6754 = 1'b0;
      25'b0000000000000000010000000: n6754 = n5969;
      25'b0000000000000000001000000: n6754 = n5905;
      25'b0000000000000000000100000: n6754 = 1'b0;
      25'b0000000000000000000010000: n6754 = 1'b0;
      25'b0000000000000000000001000: n6754 = 1'b0;
      25'b0000000000000000000000100: n6754 = 1'b0;
      25'b0000000000000000000000010: n6754 = 1'b0;
      25'b0000000000000000000000001: n6754 = 1'b0;
      default: n6754 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6757 = 1'b0;
      25'b0100000000000000000000000: n6757 = 1'b0;
      25'b0010000000000000000000000: n6757 = 1'b0;
      25'b0001000000000000000000000: n6757 = 1'b0;
      25'b0000100000000000000000000: n6757 = 1'b0;
      25'b0000010000000000000000000: n6757 = 1'b0;
      25'b0000001000000000000000000: n6757 = 1'b0;
      25'b0000000100000000000000000: n6757 = 1'b0;
      25'b0000000010000000000000000: n6757 = 1'b0;
      25'b0000000001000000000000000: n6757 = 1'b0;
      25'b0000000000100000000000000: n6757 = 1'b0;
      25'b0000000000010000000000000: n6757 = 1'b0;
      25'b0000000000001000000000000: n6757 = 1'b0;
      25'b0000000000000100000000000: n6757 = 1'b0;
      25'b0000000000000010000000000: n6757 = 1'b0;
      25'b0000000000000001000000000: n6757 = 1'b0;
      25'b0000000000000000100000000: n6757 = 1'b0;
      25'b0000000000000000010000000: n6757 = n5972;
      25'b0000000000000000001000000: n6757 = n5908;
      25'b0000000000000000000100000: n6757 = 1'b0;
      25'b0000000000000000000010000: n6757 = 1'b0;
      25'b0000000000000000000001000: n6757 = 1'b0;
      25'b0000000000000000000000100: n6757 = 1'b0;
      25'b0000000000000000000000010: n6757 = 1'b0;
      25'b0000000000000000000000001: n6757 = 1'b0;
      default: n6757 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  assign n6758 = n6026[2:0]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6759 = n6079[2:0]; // extract
  /*# t80_mcode.vhd:1882:33 */
  assign n6760 = n6427[2:0]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6763 = 3'b000;
      25'b0100000000000000000000000: n6763 = 3'b000;
      25'b0010000000000000000000000: n6763 = n6664;
      25'b0001000000000000000000000: n6763 = n6594;
      25'b0000100000000000000000000: n6763 = 3'b000;
      25'b0000010000000000000000000: n6763 = 3'b000;
      25'b0000001000000000000000000: n6763 = n6760;
      25'b0000000100000000000000000: n6763 = 3'b000;
      25'b0000000010000000000000000: n6763 = 3'b000;
      25'b0000000001000000000000000: n6763 = 3'b000;
      25'b0000000000100000000000000: n6763 = 3'b000;
      25'b0000000000010000000000000: n6763 = 3'b000;
      25'b0000000000001000000000000: n6763 = 3'b000;
      25'b0000000000000100000000000: n6763 = 3'b000;
      25'b0000000000000010000000000: n6763 = 3'b000;
      25'b0000000000000001000000000: n6763 = n6759;
      25'b0000000000000000100000000: n6763 = n6758;
      25'b0000000000000000010000000: n6763 = 3'b000;
      25'b0000000000000000001000000: n6763 = 3'b000;
      25'b0000000000000000000100000: n6763 = 3'b000;
      25'b0000000000000000000010000: n6763 = 3'b000;
      25'b0000000000000000000001000: n6763 = 3'b000;
      25'b0000000000000000000000100: n6763 = 3'b000;
      25'b0000000000000000000000010: n6763 = 3'b000;
      25'b0000000000000000000000001: n6763 = 3'b000;
      default: n6763 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  assign n6764 = n6026[3]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6765 = n6079[3]; // extract
  /*# t80_mcode.vhd:1882:33 */
  assign n6766 = n6427[3]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6769 = 1'b0;
      25'b0100000000000000000000000: n6769 = 1'b0;
      25'b0010000000000000000000000: n6769 = n6667;
      25'b0001000000000000000000000: n6769 = n6597;
      25'b0000100000000000000000000: n6769 = 1'b0;
      25'b0000010000000000000000000: n6769 = 1'b0;
      25'b0000001000000000000000000: n6769 = n6766;
      25'b0000000100000000000000000: n6769 = 1'b0;
      25'b0000000010000000000000000: n6769 = 1'b0;
      25'b0000000001000000000000000: n6769 = 1'b0;
      25'b0000000000100000000000000: n6769 = 1'b0;
      25'b0000000000010000000000000: n6769 = 1'b0;
      25'b0000000000001000000000000: n6769 = 1'b0;
      25'b0000000000000100000000000: n6769 = 1'b0;
      25'b0000000000000010000000000: n6769 = 1'b0;
      25'b0000000000000001000000000: n6769 = n6765;
      25'b0000000000000000100000000: n6769 = n6764;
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
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6772 = 1'b0;
      25'b0100000000000000000000000: n6772 = 1'b0;
      25'b0010000000000000000000000: n6772 = n6670;
      25'b0001000000000000000000000: n6772 = n6600;
      25'b0000100000000000000000000: n6772 = 1'b0;
      25'b0000010000000000000000000: n6772 = n6483;
      25'b0000001000000000000000000: n6772 = 1'b0;
      25'b0000000100000000000000000: n6772 = n6388;
      25'b0000000010000000000000000: n6772 = n6344;
      25'b0000000001000000000000000: n6772 = n6294;
      25'b0000000000100000000000000: n6772 = n6209;
      25'b0000000000010000000000000: n6772 = 1'b0;
      25'b0000000000001000000000000: n6772 = 1'b0;
      25'b0000000000000100000000000: n6772 = 1'b0;
      25'b0000000000000010000000000: n6772 = 1'b0;
      25'b0000000000000001000000000: n6772 = 1'b0;
      25'b0000000000000000100000000: n6772 = 1'b0;
      25'b0000000000000000010000000: n6772 = 1'b0;
      25'b0000000000000000001000000: n6772 = n5912;
      25'b0000000000000000000100000: n6772 = 1'b0;
      25'b0000000000000000000010000: n6772 = 1'b0;
      25'b0000000000000000000001000: n6772 = 1'b0;
      25'b0000000000000000000000100: n6772 = 1'b0;
      25'b0000000000000000000000010: n6772 = 1'b0;
      25'b0000000000000000000000001: n6772 = 1'b0;
      default: n6772 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6776 = 1'b0;
      25'b0100000000000000000000000: n6776 = 1'b0;
      25'b0010000000000000000000000: n6776 = 1'b0;
      25'b0001000000000000000000000: n6776 = 1'b0;
      25'b0000100000000000000000000: n6776 = 1'b0;
      25'b0000010000000000000000000: n6776 = 1'b0;
      25'b0000001000000000000000000: n6776 = 1'b0;
      25'b0000000100000000000000000: n6776 = 1'b0;
      25'b0000000010000000000000000: n6776 = 1'b0;
      25'b0000000001000000000000000: n6776 = 1'b0;
      25'b0000000000100000000000000: n6776 = 1'b0;
      25'b0000000000010000000000000: n6776 = 1'b0;
      25'b0000000000001000000000000: n6776 = 1'b0;
      25'b0000000000000100000000000: n6776 = 1'b0;
      25'b0000000000000010000000000: n6776 = 1'b1;
      25'b0000000000000001000000000: n6776 = 1'b0;
      25'b0000000000000000100000000: n6776 = 1'b0;
      25'b0000000000000000010000000: n6776 = 1'b0;
      25'b0000000000000000001000000: n6776 = 1'b0;
      25'b0000000000000000000100000: n6776 = 1'b0;
      25'b0000000000000000000010000: n6776 = 1'b0;
      25'b0000000000000000000001000: n6776 = 1'b0;
      25'b0000000000000000000000100: n6776 = 1'b0;
      25'b0000000000000000000000010: n6776 = 1'b0;
      25'b0000000000000000000000001: n6776 = 1'b0;
      default: n6776 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  assign n6778 = n6603[2:0]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6779 = n6673[2:0]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6782 = 3'b000;
      25'b0100000000000000000000000: n6782 = 3'b000;
      25'b0010000000000000000000000: n6782 = n6779;
      25'b0001000000000000000000000: n6782 = n6778;
      25'b0000100000000000000000000: n6782 = 3'b000;
      25'b0000010000000000000000000: n6782 = n6485;
      25'b0000001000000000000000000: n6782 = 3'b000;
      25'b0000000100000000000000000: n6782 = n6390;
      25'b0000000010000000000000000: n6782 = n6346;
      25'b0000000001000000000000000: n6782 = n6296;
      25'b0000000000100000000000000: n6782 = n6211;
      25'b0000000000010000000000000: n6782 = 3'b000;
      25'b0000000000001000000000000: n6782 = 3'b000;
      25'b0000000000000100000000000: n6782 = 3'b000;
      25'b0000000000000010000000000: n6782 = 3'b010;
      25'b0000000000000001000000000: n6782 = n6081;
      25'b0000000000000000100000000: n6782 = n6028;
      25'b0000000000000000010000000: n6782 = 3'b000;
      25'b0000000000000000001000000: n6782 = n5914;
      25'b0000000000000000000100000: n6782 = 3'b000;
      25'b0000000000000000000010000: n6782 = 3'b000;
      25'b0000000000000000000001000: n6782 = 3'b000;
      25'b0000000000000000000000100: n6782 = 3'b000;
      25'b0000000000000000000000010: n6782 = 3'b000;
      25'b0000000000000000000000001: n6782 = 3'b000;
      default: n6782 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  assign n6784 = n6603[3]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6785 = n6673[3]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6788 = 1'b0;
      25'b0100000000000000000000000: n6788 = 1'b0;
      25'b0010000000000000000000000: n6788 = n6785;
      25'b0001000000000000000000000: n6788 = n6784;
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
      25'b0000000000000010000000000: n6788 = 1'b1;
      25'b0000000000000001000000000: n6788 = 1'b0;
      25'b0000000000000000100000000: n6788 = 1'b0;
      25'b0000000000000000010000000: n6788 = 1'b0;
      25'b0000000000000000001000000: n6788 = n5916;
      25'b0000000000000000000100000: n6788 = 1'b0;
      25'b0000000000000000000010000: n6788 = 1'b0;
      25'b0000000000000000000001000: n6788 = 1'b0;
      25'b0000000000000000000000100: n6788 = 1'b0;
      25'b0000000000000000000000010: n6788 = 1'b0;
      25'b0000000000000000000000001: n6788 = 1'b0;
      default: n6788 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  assign n6789 = n5974[0]; // extract
  /*# t80_mcode.vhd:1696:33 */
  assign n6790 = n6031[0]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6791 = n6084[0]; // extract
  /*# t80_mcode.vhd:1838:33 */
  assign n6793 = n6348[0]; // extract
  /*# t80_mcode.vhd:1860:33 */
  assign n6794 = n6392[0]; // extract
  /*# t80_mcode.vhd:1916:33 */
  assign n6795 = n6535[0]; // extract
  /*# t80_mcode.vhd:1932:33 */
  assign n6796 = n6607[0]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6797 = n6677[0]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6800 = 1'b0;
      25'b0100000000000000000000000: n6800 = 1'b0;
      25'b0010000000000000000000000: n6800 = n6797;
      25'b0001000000000000000000000: n6800 = n6796;
      25'b0000100000000000000000000: n6800 = n6795;
      25'b0000010000000000000000000: n6800 = 1'b0;
      25'b0000001000000000000000000: n6800 = 1'b0;
      25'b0000000100000000000000000: n6800 = n6794;
      25'b0000000010000000000000000: n6800 = n6793;
      25'b0000000001000000000000000: n6800 = n6298;
      25'b0000000000100000000000000: n6800 = n6213;
      25'b0000000000010000000000000: n6800 = 1'b0;
      25'b0000000000001000000000000: n6800 = 1'b0;
      25'b0000000000000100000000000: n6800 = 1'b0;
      25'b0000000000000010000000000: n6800 = 1'b1;
      25'b0000000000000001000000000: n6800 = n6791;
      25'b0000000000000000100000000: n6800 = n6790;
      25'b0000000000000000010000000: n6800 = n6789;
      25'b0000000000000000001000000: n6800 = 1'b0;
      25'b0000000000000000000100000: n6800 = 1'b0;
      25'b0000000000000000000010000: n6800 = 1'b0;
      25'b0000000000000000000001000: n6800 = 1'b0;
      25'b0000000000000000000000100: n6800 = 1'b0;
      25'b0000000000000000000000010: n6800 = 1'b0;
      25'b0000000000000000000000001: n6800 = 1'b0;
      default: n6800 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  assign n6801 = n5974[2:1]; // extract
  /*# t80_mcode.vhd:1696:33 */
  assign n6802 = n6031[2:1]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6803 = n6084[2:1]; // extract
  /*# t80_mcode.vhd:1838:33 */
  assign n6805 = n6348[2:1]; // extract
  /*# t80_mcode.vhd:1860:33 */
  assign n6806 = n6392[2:1]; // extract
  /*# t80_mcode.vhd:1916:33 */
  assign n6807 = n6535[2:1]; // extract
  /*# t80_mcode.vhd:1932:33 */
  assign n6808 = n6607[2:1]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6809 = n6677[2:1]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6812 = 2'b00;
      25'b0100000000000000000000000: n6812 = 2'b00;
      25'b0010000000000000000000000: n6812 = n6809;
      25'b0001000000000000000000000: n6812 = n6808;
      25'b0000100000000000000000000: n6812 = n6807;
      25'b0000010000000000000000000: n6812 = 2'b00;
      25'b0000001000000000000000000: n6812 = 2'b00;
      25'b0000000100000000000000000: n6812 = n6806;
      25'b0000000010000000000000000: n6812 = n6805;
      25'b0000000001000000000000000: n6812 = n6300;
      25'b0000000000100000000000000: n6812 = n6215;
      25'b0000000000010000000000000: n6812 = 2'b00;
      25'b0000000000001000000000000: n6812 = 2'b00;
      25'b0000000000000100000000000: n6812 = 2'b00;
      25'b0000000000000010000000000: n6812 = 2'b11;
      25'b0000000000000001000000000: n6812 = n6803;
      25'b0000000000000000100000000: n6812 = n6802;
      25'b0000000000000000010000000: n6812 = n6801;
      25'b0000000000000000001000000: n6812 = 2'b00;
      25'b0000000000000000000100000: n6812 = 2'b00;
      25'b0000000000000000000010000: n6812 = 2'b00;
      25'b0000000000000000000001000: n6812 = 2'b00;
      25'b0000000000000000000000100: n6812 = 2'b00;
      25'b0000000000000000000000010: n6812 = 2'b00;
      25'b0000000000000000000000001: n6812 = 2'b00;
      default: n6812 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  assign n6813 = n5974[3]; // extract
  /*# t80_mcode.vhd:1696:33 */
  assign n6814 = n6031[3]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6815 = n6084[3]; // extract
  /*# t80_mcode.vhd:1932:33 */
  assign n6817 = n6607[3]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6818 = n6677[3]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6821 = 1'b0;
      25'b0100000000000000000000000: n6821 = 1'b0;
      25'b0010000000000000000000000: n6821 = n6818;
      25'b0001000000000000000000000: n6821 = n6817;
      25'b0000100000000000000000000: n6821 = n6537;
      25'b0000010000000000000000000: n6821 = 1'b0;
      25'b0000001000000000000000000: n6821 = 1'b0;
      25'b0000000100000000000000000: n6821 = 1'b0;
      25'b0000000010000000000000000: n6821 = 1'b0;
      25'b0000000001000000000000000: n6821 = n6302;
      25'b0000000000100000000000000: n6821 = n6217;
      25'b0000000000010000000000000: n6821 = 1'b0;
      25'b0000000000001000000000000: n6821 = 1'b0;
      25'b0000000000000100000000000: n6821 = 1'b0;
      25'b0000000000000010000000000: n6821 = 1'b0;
      25'b0000000000000001000000000: n6821 = n6815;
      25'b0000000000000000100000000: n6821 = n6814;
      25'b0000000000000000010000000: n6821 = n6813;
      25'b0000000000000000001000000: n6821 = 1'b0;
      25'b0000000000000000000100000: n6821 = 1'b0;
      25'b0000000000000000000010000: n6821 = 1'b0;
      25'b0000000000000000000001000: n6821 = 1'b0;
      25'b0000000000000000000000100: n6821 = 1'b0;
      25'b0000000000000000000000010: n6821 = 1'b0;
      25'b0000000000000000000000001: n6821 = 1'b0;
      default: n6821 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6824 = n2059;
      25'b0100000000000000000000000: n6824 = n2059;
      25'b0010000000000000000000000: n6824 = n6679;
      25'b0001000000000000000000000: n6824 = n6609;
      25'b0000100000000000000000000: n6824 = n2059;
      25'b0000010000000000000000000: n6824 = n2059;
      25'b0000001000000000000000000: n6824 = n2059;
      25'b0000000100000000000000000: n6824 = n6394;
      25'b0000000010000000000000000: n6824 = n6350;
      25'b0000000001000000000000000: n6824 = n6305;
      25'b0000000000100000000000000: n6824 = n6220;
      25'b0000000000010000000000000: n6824 = n2059;
      25'b0000000000001000000000000: n6824 = n2059;
      25'b0000000000000100000000000: n6824 = n2059;
      25'b0000000000000010000000000: n6824 = 4'b0010;
      25'b0000000000000001000000000: n6824 = n6086;
      25'b0000000000000000100000000: n6824 = n6033;
      25'b0000000000000000010000000: n6824 = n2059;
      25'b0000000000000000001000000: n6824 = n2059;
      25'b0000000000000000000100000: n6824 = n2059;
      25'b0000000000000000000010000: n6824 = n2059;
      25'b0000000000000000000001000: n6824 = n2059;
      25'b0000000000000000000000100: n6824 = n2059;
      25'b0000000000000000000000010: n6824 = n2059;
      25'b0000000000000000000000001: n6824 = n2059;
      default: n6824 = 4'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6828 = 1'b0;
      25'b0100000000000000000000000: n6828 = 1'b0;
      25'b0010000000000000000000000: n6828 = n6682;
      25'b0001000000000000000000000: n6828 = n6612;
      25'b0000100000000000000000000: n6828 = 1'b0;
      25'b0000010000000000000000000: n6828 = 1'b0;
      25'b0000001000000000000000000: n6828 = 1'b0;
      25'b0000000100000000000000000: n6828 = n6397;
      25'b0000000010000000000000000: n6828 = n6353;
      25'b0000000001000000000000000: n6828 = n6309;
      25'b0000000000100000000000000: n6828 = n6224;
      25'b0000000000010000000000000: n6828 = 1'b0;
      25'b0000000000001000000000000: n6828 = 1'b0;
      25'b0000000000000100000000000: n6828 = 1'b0;
      25'b0000000000000010000000000: n6828 = 1'b1;
      25'b0000000000000001000000000: n6828 = n6089;
      25'b0000000000000000100000000: n6828 = 1'b0;
      25'b0000000000000000010000000: n6828 = 1'b0;
      25'b0000000000000000001000000: n6828 = 1'b0;
      25'b0000000000000000000100000: n6828 = 1'b0;
      25'b0000000000000000000010000: n6828 = 1'b0;
      25'b0000000000000000000001000: n6828 = 1'b0;
      25'b0000000000000000000000100: n6828 = 1'b0;
      25'b0000000000000000000000010: n6828 = 1'b0;
      25'b0000000000000000000000001: n6828 = 1'b0;
      default: n6828 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6831 = 1'b0;
      25'b0100000000000000000000000: n6831 = 1'b0;
      25'b0010000000000000000000000: n6831 = 1'b0;
      25'b0001000000000000000000000: n6831 = 1'b0;
      25'b0000100000000000000000000: n6831 = 1'b0;
      25'b0000010000000000000000000: n6831 = 1'b0;
      25'b0000001000000000000000000: n6831 = 1'b0;
      25'b0000000100000000000000000: n6831 = 1'b0;
      25'b0000000010000000000000000: n6831 = 1'b0;
      25'b0000000001000000000000000: n6831 = 1'b0;
      25'b0000000000100000000000000: n6831 = 1'b0;
      25'b0000000000010000000000000: n6831 = 1'b0;
      25'b0000000000001000000000000: n6831 = 1'b0;
      25'b0000000000000100000000000: n6831 = 1'b0;
      25'b0000000000000010000000000: n6831 = 1'b0;
      25'b0000000000000001000000000: n6831 = n6092;
      25'b0000000000000000100000000: n6831 = 1'b0;
      25'b0000000000000000010000000: n6831 = 1'b0;
      25'b0000000000000000001000000: n6831 = 1'b0;
      25'b0000000000000000000100000: n6831 = 1'b0;
      25'b0000000000000000000010000: n6831 = 1'b0;
      25'b0000000000000000000001000: n6831 = 1'b0;
      25'b0000000000000000000000100: n6831 = 1'b0;
      25'b0000000000000000000000010: n6831 = 1'b0;
      25'b0000000000000000000000001: n6831 = 1'b0;
      default: n6831 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6834 = 3'b111;
      25'b0100000000000000000000000: n6834 = 3'b111;
      25'b0010000000000000000000000: n6834 = n6686;
      25'b0001000000000000000000000: n6834 = n6616;
      25'b0000100000000000000000000: n6834 = n6540;
      25'b0000010000000000000000000: n6834 = n6488;
      25'b0000001000000000000000000: n6834 = n6431;
      25'b0000000100000000000000000: n6834 = n6401;
      25'b0000000010000000000000000: n6834 = n6357;
      25'b0000000001000000000000000: n6834 = 3'b111;
      25'b0000000000100000000000000: n6834 = 3'b111;
      25'b0000000000010000000000000: n6834 = 3'b111;
      25'b0000000000001000000000000: n6834 = 3'b111;
      25'b0000000000000100000000000: n6834 = 3'b111;
      25'b0000000000000010000000000: n6834 = 3'b111;
      25'b0000000000000001000000000: n6834 = n6095;
      25'b0000000000000000100000000: n6834 = n6037;
      25'b0000000000000000010000000: n6834 = n5978;
      25'b0000000000000000001000000: n6834 = n5920;
      25'b0000000000000000000100000: n6834 = 3'b111;
      25'b0000000000000000000010000: n6834 = 3'b111;
      25'b0000000000000000000001000: n6834 = 3'b111;
      25'b0000000000000000000000100: n6834 = 3'b111;
      25'b0000000000000000000000010: n6834 = 3'b111;
      25'b0000000000000000000000001: n6834 = 3'b111;
      default: n6834 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6837 = 1'b0;
      25'b0100000000000000000000000: n6837 = 1'b0;
      25'b0010000000000000000000000: n6837 = n6689;
      25'b0001000000000000000000000: n6837 = n6619;
      25'b0000100000000000000000000: n6837 = n6543;
      25'b0000010000000000000000000: n6837 = n6491;
      25'b0000001000000000000000000: n6837 = 1'b0;
      25'b0000000100000000000000000: n6837 = 1'b0;
      25'b0000000010000000000000000: n6837 = 1'b0;
      25'b0000000001000000000000000: n6837 = 1'b0;
      25'b0000000000100000000000000: n6837 = 1'b0;
      25'b0000000000010000000000000: n6837 = 1'b0;
      25'b0000000000001000000000000: n6837 = 1'b0;
      25'b0000000000000100000000000: n6837 = 1'b0;
      25'b0000000000000010000000000: n6837 = 1'b0;
      25'b0000000000000001000000000: n6837 = 1'b0;
      25'b0000000000000000100000000: n6837 = 1'b0;
      25'b0000000000000000010000000: n6837 = 1'b0;
      25'b0000000000000000001000000: n6837 = 1'b0;
      25'b0000000000000000000100000: n6837 = 1'b0;
      25'b0000000000000000000010000: n6837 = 1'b0;
      25'b0000000000000000000001000: n6837 = 1'b0;
      25'b0000000000000000000000100: n6837 = 1'b0;
      25'b0000000000000000000000010: n6837 = 1'b0;
      25'b0000000000000000000000001: n6837 = 1'b0;
      default: n6837 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6840 = 1'b0;
      25'b0100000000000000000000000: n6840 = 1'b0;
      25'b0010000000000000000000000: n6840 = 1'b0;
      25'b0001000000000000000000000: n6840 = 1'b0;
      25'b0000100000000000000000000: n6840 = 1'b0;
      25'b0000010000000000000000000: n6840 = 1'b0;
      25'b0000001000000000000000000: n6840 = n6434;
      25'b0000000100000000000000000: n6840 = 1'b0;
      25'b0000000010000000000000000: n6840 = 1'b0;
      25'b0000000001000000000000000: n6840 = 1'b0;
      25'b0000000000100000000000000: n6840 = 1'b0;
      25'b0000000000010000000000000: n6840 = 1'b0;
      25'b0000000000001000000000000: n6840 = 1'b0;
      25'b0000000000000100000000000: n6840 = 1'b0;
      25'b0000000000000010000000000: n6840 = 1'b0;
      25'b0000000000000001000000000: n6840 = 1'b0;
      25'b0000000000000000100000000: n6840 = 1'b0;
      25'b0000000000000000010000000: n6840 = 1'b0;
      25'b0000000000000000001000000: n6840 = 1'b0;
      25'b0000000000000000000100000: n6840 = 1'b0;
      25'b0000000000000000000010000: n6840 = 1'b0;
      25'b0000000000000000000001000: n6840 = 1'b0;
      25'b0000000000000000000000100: n6840 = 1'b0;
      25'b0000000000000000000000010: n6840 = 1'b0;
      25'b0000000000000000000000001: n6840 = 1'b0;
      default: n6840 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6843 = 1'b0;
      25'b0100000000000000000000000: n6843 = 1'b0;
      25'b0010000000000000000000000: n6843 = 1'b0;
      25'b0001000000000000000000000: n6843 = 1'b0;
      25'b0000100000000000000000000: n6843 = 1'b0;
      25'b0000010000000000000000000: n6843 = 1'b0;
      25'b0000001000000000000000000: n6843 = n6437;
      25'b0000000100000000000000000: n6843 = 1'b0;
      25'b0000000010000000000000000: n6843 = 1'b0;
      25'b0000000001000000000000000: n6843 = 1'b0;
      25'b0000000000100000000000000: n6843 = 1'b0;
      25'b0000000000010000000000000: n6843 = 1'b0;
      25'b0000000000001000000000000: n6843 = 1'b0;
      25'b0000000000000100000000000: n6843 = 1'b0;
      25'b0000000000000010000000000: n6843 = 1'b0;
      25'b0000000000000001000000000: n6843 = 1'b0;
      25'b0000000000000000100000000: n6843 = 1'b0;
      25'b0000000000000000010000000: n6843 = n5981;
      25'b0000000000000000001000000: n6843 = n5923;
      25'b0000000000000000000100000: n6843 = 1'b0;
      25'b0000000000000000000010000: n6843 = 1'b0;
      25'b0000000000000000000001000: n6843 = 1'b0;
      25'b0000000000000000000000100: n6843 = 1'b0;
      25'b0000000000000000000000010: n6843 = 1'b0;
      25'b0000000000000000000000001: n6843 = 1'b0;
      default: n6843 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6846 = 1'b0;
      25'b0100000000000000000000000: n6846 = 1'b0;
      25'b0010000000000000000000000: n6846 = 1'b0;
      25'b0001000000000000000000000: n6846 = 1'b0;
      25'b0000100000000000000000000: n6846 = 1'b0;
      25'b0000010000000000000000000: n6846 = 1'b0;
      25'b0000001000000000000000000: n6846 = n6440;
      25'b0000000100000000000000000: n6846 = 1'b0;
      25'b0000000010000000000000000: n6846 = 1'b0;
      25'b0000000001000000000000000: n6846 = 1'b0;
      25'b0000000000100000000000000: n6846 = 1'b0;
      25'b0000000000010000000000000: n6846 = 1'b0;
      25'b0000000000001000000000000: n6846 = 1'b0;
      25'b0000000000000100000000000: n6846 = 1'b0;
      25'b0000000000000010000000000: n6846 = 1'b0;
      25'b0000000000000001000000000: n6846 = 1'b0;
      25'b0000000000000000100000000: n6846 = 1'b0;
      25'b0000000000000000010000000: n6846 = n5984;
      25'b0000000000000000001000000: n6846 = n5926;
      25'b0000000000000000000100000: n6846 = 1'b0;
      25'b0000000000000000000010000: n6846 = 1'b0;
      25'b0000000000000000000001000: n6846 = 1'b0;
      25'b0000000000000000000000100: n6846 = 1'b0;
      25'b0000000000000000000000010: n6846 = 1'b0;
      25'b0000000000000000000000001: n6846 = 1'b0;
      default: n6846 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6853 = 3'b000;
      25'b0100000000000000000000000: n6853 = 3'b000;
      25'b0010000000000000000000000: n6853 = 3'b000;
      25'b0001000000000000000000000: n6853 = 3'b000;
      25'b0000100000000000000000000: n6853 = 3'b000;
      25'b0000010000000000000000000: n6853 = 3'b000;
      25'b0000001000000000000000000: n6853 = 3'b000;
      25'b0000000100000000000000000: n6853 = 3'b000;
      25'b0000000010000000000000000: n6853 = 3'b000;
      25'b0000000001000000000000000: n6853 = 3'b000;
      25'b0000000000100000000000000: n6853 = 3'b000;
      25'b0000000000010000000000000: n6853 = 3'b000;
      25'b0000000000001000000000000: n6853 = 3'b000;
      25'b0000000000000100000000000: n6853 = 3'b000;
      25'b0000000000000010000000000: n6853 = 3'b000;
      25'b0000000000000001000000000: n6853 = 3'b000;
      25'b0000000000000000100000000: n6853 = 3'b000;
      25'b0000000000000000010000000: n6853 = 3'b000;
      25'b0000000000000000001000000: n6853 = 3'b000;
      25'b0000000000000000000100000: n6853 = 3'b111;
      25'b0000000000000000000010000: n6853 = 3'b110;
      25'b0000000000000000000001000: n6853 = 3'b101;
      25'b0000000000000000000000100: n6853 = 3'b100;
      25'b0000000000000000000000010: n6853 = 3'b000;
      25'b0000000000000000000000001: n6853 = 3'b000;
      default: n6853 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6856 = 1'b0;
      25'b0100000000000000000000000: n6856 = 1'b0;
      25'b0010000000000000000000000: n6856 = 1'b0;
      25'b0001000000000000000000000: n6856 = 1'b0;
      25'b0000100000000000000000000: n6856 = 1'b0;
      25'b0000010000000000000000000: n6856 = 1'b0;
      25'b0000001000000000000000000: n6856 = n6443;
      25'b0000000100000000000000000: n6856 = 1'b0;
      25'b0000000010000000000000000: n6856 = 1'b0;
      25'b0000000001000000000000000: n6856 = 1'b0;
      25'b0000000000100000000000000: n6856 = 1'b0;
      25'b0000000000010000000000000: n6856 = 1'b0;
      25'b0000000000001000000000000: n6856 = 1'b0;
      25'b0000000000000100000000000: n6856 = 1'b0;
      25'b0000000000000010000000000: n6856 = 1'b0;
      25'b0000000000000001000000000: n6856 = 1'b0;
      25'b0000000000000000100000000: n6856 = 1'b0;
      25'b0000000000000000010000000: n6856 = 1'b0;
      25'b0000000000000000001000000: n6856 = 1'b0;
      25'b0000000000000000000100000: n6856 = 1'b0;
      25'b0000000000000000000010000: n6856 = 1'b0;
      25'b0000000000000000000001000: n6856 = 1'b0;
      25'b0000000000000000000000100: n6856 = 1'b0;
      25'b0000000000000000000000010: n6856 = 1'b0;
      25'b0000000000000000000000001: n6856 = 1'b0;
      default: n6856 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6859 = 1'b0;
      25'b0100000000000000000000000: n6859 = 1'b0;
      25'b0010000000000000000000000: n6859 = 1'b0;
      25'b0001000000000000000000000: n6859 = 1'b0;
      25'b0000100000000000000000000: n6859 = 1'b0;
      25'b0000010000000000000000000: n6859 = 1'b0;
      25'b0000001000000000000000000: n6859 = 1'b0;
      25'b0000000100000000000000000: n6859 = 1'b0;
      25'b0000000010000000000000000: n6859 = 1'b0;
      25'b0000000001000000000000000: n6859 = 1'b0;
      25'b0000000000100000000000000: n6859 = 1'b0;
      25'b0000000000010000000000000: n6859 = 1'b0;
      25'b0000000000001000000000000: n6859 = 1'b0;
      25'b0000000000000100000000000: n6859 = 1'b0;
      25'b0000000000000010000000000: n6859 = 1'b0;
      25'b0000000000000001000000000: n6859 = 1'b0;
      25'b0000000000000000100000000: n6859 = n6040;
      25'b0000000000000000010000000: n6859 = 1'b0;
      25'b0000000000000000001000000: n6859 = 1'b0;
      25'b0000000000000000000100000: n6859 = 1'b0;
      25'b0000000000000000000010000: n6859 = 1'b0;
      25'b0000000000000000000001000: n6859 = 1'b0;
      25'b0000000000000000000000100: n6859 = 1'b0;
      25'b0000000000000000000000010: n6859 = 1'b0;
      25'b0000000000000000000000001: n6859 = 1'b0;
      default: n6859 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6862 = 1'b0;
      25'b0100000000000000000000000: n6862 = 1'b0;
      25'b0010000000000000000000000: n6862 = 1'b0;
      25'b0001000000000000000000000: n6862 = 1'b0;
      25'b0000100000000000000000000: n6862 = 1'b0;
      25'b0000010000000000000000000: n6862 = 1'b0;
      25'b0000001000000000000000000: n6862 = 1'b0;
      25'b0000000100000000000000000: n6862 = 1'b0;
      25'b0000000010000000000000000: n6862 = 1'b0;
      25'b0000000001000000000000000: n6862 = 1'b0;
      25'b0000000000100000000000000: n6862 = 1'b0;
      25'b0000000000010000000000000: n6862 = 1'b0;
      25'b0000000000001000000000000: n6862 = 1'b0;
      25'b0000000000000100000000000: n6862 = 1'b0;
      25'b0000000000000010000000000: n6862 = 1'b0;
      25'b0000000000000001000000000: n6862 = n6098;
      25'b0000000000000000100000000: n6862 = 1'b0;
      25'b0000000000000000010000000: n6862 = 1'b0;
      25'b0000000000000000001000000: n6862 = 1'b0;
      25'b0000000000000000000100000: n6862 = 1'b0;
      25'b0000000000000000000010000: n6862 = 1'b0;
      25'b0000000000000000000001000: n6862 = 1'b0;
      25'b0000000000000000000000100: n6862 = 1'b0;
      25'b0000000000000000000000010: n6862 = 1'b0;
      25'b0000000000000000000000001: n6862 = 1'b0;
      default: n6862 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6865 = 1'b0;
      25'b0100000000000000000000000: n6865 = 1'b0;
      25'b0010000000000000000000000: n6865 = n6692;
      25'b0001000000000000000000000: n6865 = n6622;
      25'b0000100000000000000000000: n6865 = 1'b0;
      25'b0000010000000000000000000: n6865 = 1'b0;
      25'b0000001000000000000000000: n6865 = 1'b0;
      25'b0000000100000000000000000: n6865 = 1'b0;
      25'b0000000010000000000000000: n6865 = 1'b0;
      25'b0000000001000000000000000: n6865 = 1'b0;
      25'b0000000000100000000000000: n6865 = 1'b0;
      25'b0000000000010000000000000: n6865 = 1'b0;
      25'b0000000000001000000000000: n6865 = 1'b0;
      25'b0000000000000100000000000: n6865 = 1'b0;
      25'b0000000000000010000000000: n6865 = 1'b0;
      25'b0000000000000001000000000: n6865 = 1'b0;
      25'b0000000000000000100000000: n6865 = 1'b0;
      25'b0000000000000000010000000: n6865 = 1'b0;
      25'b0000000000000000001000000: n6865 = 1'b0;
      25'b0000000000000000000100000: n6865 = 1'b0;
      25'b0000000000000000000010000: n6865 = 1'b0;
      25'b0000000000000000000001000: n6865 = 1'b0;
      25'b0000000000000000000000100: n6865 = 1'b0;
      25'b0000000000000000000000010: n6865 = 1'b0;
      25'b0000000000000000000000001: n6865 = 1'b0;
      default: n6865 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6868 = 1'b0;
      25'b0100000000000000000000000: n6868 = 1'b0;
      25'b0010000000000000000000000: n6868 = 1'b0;
      25'b0001000000000000000000000: n6868 = 1'b0;
      25'b0000100000000000000000000: n6868 = 1'b0;
      25'b0000010000000000000000000: n6868 = 1'b0;
      25'b0000001000000000000000000: n6868 = 1'b0;
      25'b0000000100000000000000000: n6868 = 1'b0;
      25'b0000000010000000000000000: n6868 = n6360;
      25'b0000000001000000000000000: n6868 = 1'b0;
      25'b0000000000100000000000000: n6868 = 1'b0;
      25'b0000000000010000000000000: n6868 = 1'b0;
      25'b0000000000001000000000000: n6868 = 1'b0;
      25'b0000000000000100000000000: n6868 = 1'b0;
      25'b0000000000000010000000000: n6868 = 1'b0;
      25'b0000000000000001000000000: n6868 = 1'b0;
      25'b0000000000000000100000000: n6868 = 1'b0;
      25'b0000000000000000010000000: n6868 = 1'b0;
      25'b0000000000000000001000000: n6868 = 1'b0;
      25'b0000000000000000000100000: n6868 = 1'b0;
      25'b0000000000000000000010000: n6868 = 1'b0;
      25'b0000000000000000000001000: n6868 = 1'b0;
      25'b0000000000000000000000100: n6868 = 1'b0;
      25'b0000000000000000000000010: n6868 = 1'b0;
      25'b0000000000000000000000001: n6868 = 1'b0;
      default: n6868 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6871 = 1'b0;
      25'b0100000000000000000000000: n6871 = 1'b0;
      25'b0010000000000000000000000: n6871 = 1'b0;
      25'b0001000000000000000000000: n6871 = 1'b0;
      25'b0000100000000000000000000: n6871 = 1'b0;
      25'b0000010000000000000000000: n6871 = 1'b0;
      25'b0000001000000000000000000: n6871 = 1'b0;
      25'b0000000100000000000000000: n6871 = n6404;
      25'b0000000010000000000000000: n6871 = 1'b0;
      25'b0000000001000000000000000: n6871 = 1'b0;
      25'b0000000000100000000000000: n6871 = 1'b0;
      25'b0000000000010000000000000: n6871 = 1'b0;
      25'b0000000000001000000000000: n6871 = 1'b0;
      25'b0000000000000100000000000: n6871 = 1'b0;
      25'b0000000000000010000000000: n6871 = 1'b0;
      25'b0000000000000001000000000: n6871 = 1'b0;
      25'b0000000000000000100000000: n6871 = 1'b0;
      25'b0000000000000000010000000: n6871 = 1'b0;
      25'b0000000000000000001000000: n6871 = 1'b0;
      25'b0000000000000000000100000: n6871 = 1'b0;
      25'b0000000000000000000010000: n6871 = 1'b0;
      25'b0000000000000000000001000: n6871 = 1'b0;
      25'b0000000000000000000000100: n6871 = 1'b0;
      25'b0000000000000000000000010: n6871 = 1'b0;
      25'b0000000000000000000000001: n6871 = 1'b0;
      default: n6871 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6874 = 1'b0;
      25'b0100000000000000000000000: n6874 = 1'b0;
      25'b0010000000000000000000000: n6874 = 1'b0;
      25'b0001000000000000000000000: n6874 = 1'b0;
      25'b0000100000000000000000000: n6874 = 1'b0;
      25'b0000010000000000000000000: n6874 = n6494;
      25'b0000001000000000000000000: n6874 = 1'b0;
      25'b0000000100000000000000000: n6874 = 1'b0;
      25'b0000000010000000000000000: n6874 = 1'b0;
      25'b0000000001000000000000000: n6874 = 1'b0;
      25'b0000000000100000000000000: n6874 = 1'b0;
      25'b0000000000010000000000000: n6874 = 1'b0;
      25'b0000000000001000000000000: n6874 = 1'b0;
      25'b0000000000000100000000000: n6874 = 1'b0;
      25'b0000000000000010000000000: n6874 = 1'b0;
      25'b0000000000000001000000000: n6874 = 1'b0;
      25'b0000000000000000100000000: n6874 = 1'b0;
      25'b0000000000000000010000000: n6874 = 1'b0;
      25'b0000000000000000001000000: n6874 = 1'b0;
      25'b0000000000000000000100000: n6874 = 1'b0;
      25'b0000000000000000000010000: n6874 = 1'b0;
      25'b0000000000000000000001000: n6874 = 1'b0;
      25'b0000000000000000000000100: n6874 = 1'b0;
      25'b0000000000000000000000010: n6874 = 1'b0;
      25'b0000000000000000000000001: n6874 = 1'b0;
      default: n6874 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6877 = 2'b00;
      25'b0100000000000000000000000: n6877 = 2'b00;
      25'b0010000000000000000000000: n6877 = n6695;
      25'b0001000000000000000000000: n6877 = n6625;
      25'b0000100000000000000000000: n6877 = n6546;
      25'b0000010000000000000000000: n6877 = n6497;
      25'b0000001000000000000000000: n6877 = 2'b00;
      25'b0000000100000000000000000: n6877 = n6407;
      25'b0000000010000000000000000: n6877 = n6363;
      25'b0000000001000000000000000: n6877 = n6312;
      25'b0000000000100000000000000: n6877 = n6227;
      25'b0000000000010000000000000: n6877 = 2'b00;
      25'b0000000000001000000000000: n6877 = 2'b00;
      25'b0000000000000100000000000: n6877 = 2'b00;
      25'b0000000000000010000000000: n6877 = 2'b00;
      25'b0000000000000001000000000: n6877 = 2'b00;
      25'b0000000000000000100000000: n6877 = 2'b00;
      25'b0000000000000000010000000: n6877 = 2'b00;
      25'b0000000000000000001000000: n6877 = 2'b00;
      25'b0000000000000000000100000: n6877 = 2'b00;
      25'b0000000000000000000010000: n6877 = 2'b00;
      25'b0000000000000000000001000: n6877 = 2'b00;
      25'b0000000000000000000000100: n6877 = 2'b00;
      25'b0000000000000000000000010: n6877 = 2'b00;
      25'b0000000000000000000000001: n6877 = 2'b00;
      default: n6877 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6883 = 2'b11;
      25'b0100000000000000000000000: n6883 = 2'b11;
      25'b0010000000000000000000000: n6883 = 2'b11;
      25'b0001000000000000000000000: n6883 = 2'b11;
      25'b0000100000000000000000000: n6883 = 2'b11;
      25'b0000010000000000000000000: n6883 = 2'b11;
      25'b0000001000000000000000000: n6883 = 2'b11;
      25'b0000000100000000000000000: n6883 = 2'b11;
      25'b0000000010000000000000000: n6883 = 2'b11;
      25'b0000000001000000000000000: n6883 = 2'b11;
      25'b0000000000100000000000000: n6883 = 2'b11;
      25'b0000000000010000000000000: n6883 = 2'b10;
      25'b0000000000001000000000000: n6883 = 2'b01;
      25'b0000000000000100000000000: n6883 = 2'b00;
      25'b0000000000000010000000000: n6883 = 2'b11;
      25'b0000000000000001000000000: n6883 = 2'b11;
      25'b0000000000000000100000000: n6883 = 2'b11;
      25'b0000000000000000010000000: n6883 = 2'b11;
      25'b0000000000000000001000000: n6883 = 2'b11;
      25'b0000000000000000000100000: n6883 = 2'b11;
      25'b0000000000000000000010000: n6883 = 2'b11;
      25'b0000000000000000000001000: n6883 = 2'b11;
      25'b0000000000000000000000100: n6883 = 2'b11;
      25'b0000000000000000000000010: n6883 = 2'b11;
      25'b0000000000000000000000001: n6883 = 2'b11;
      default: n6883 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6886 = 1'b0;
      25'b0100000000000000000000000: n6886 = 1'b0;
      25'b0010000000000000000000000: n6886 = n6698;
      25'b0001000000000000000000000: n6886 = n6628;
      25'b0000100000000000000000000: n6886 = 1'b0;
      25'b0000010000000000000000000: n6886 = 1'b0;
      25'b0000001000000000000000000: n6886 = 1'b0;
      25'b0000000100000000000000000: n6886 = n6410;
      25'b0000000010000000000000000: n6886 = n6366;
      25'b0000000001000000000000000: n6886 = n6316;
      25'b0000000000100000000000000: n6886 = n6231;
      25'b0000000000010000000000000: n6886 = 1'b0;
      25'b0000000000001000000000000: n6886 = 1'b0;
      25'b0000000000000100000000000: n6886 = 1'b0;
      25'b0000000000000010000000000: n6886 = 1'b0;
      25'b0000000000000001000000000: n6886 = n6102;
      25'b0000000000000000100000000: n6886 = n6043;
      25'b0000000000000000010000000: n6886 = 1'b0;
      25'b0000000000000000001000000: n6886 = 1'b0;
      25'b0000000000000000000100000: n6886 = 1'b0;
      25'b0000000000000000000010000: n6886 = 1'b0;
      25'b0000000000000000000001000: n6886 = 1'b0;
      25'b0000000000000000000000100: n6886 = 1'b0;
      25'b0000000000000000000000010: n6886 = 1'b0;
      25'b0000000000000000000000001: n6886 = 1'b0;
      default: n6886 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6729)
      25'b1000000000000000000000000: n6889 = 1'b0;
      25'b0100000000000000000000000: n6889 = 1'b0;
      25'b0010000000000000000000000: n6889 = n6701;
      25'b0001000000000000000000000: n6889 = n6631;
      25'b0000100000000000000000000: n6889 = n6549;
      25'b0000010000000000000000000: n6889 = 1'b0;
      25'b0000001000000000000000000: n6889 = 1'b0;
      25'b0000000100000000000000000: n6889 = n6413;
      25'b0000000010000000000000000: n6889 = n6369;
      25'b0000000001000000000000000: n6889 = 1'b0;
      25'b0000000000100000000000000: n6889 = 1'b0;
      25'b0000000000010000000000000: n6889 = 1'b0;
      25'b0000000000001000000000000: n6889 = 1'b0;
      25'b0000000000000100000000000: n6889 = 1'b0;
      25'b0000000000000010000000000: n6889 = 1'b0;
      25'b0000000000000001000000000: n6889 = 1'b0;
      25'b0000000000000000100000000: n6889 = n6046;
      25'b0000000000000000010000000: n6889 = n5988;
      25'b0000000000000000001000000: n6889 = 1'b0;
      25'b0000000000000000000100000: n6889 = 1'b0;
      25'b0000000000000000000010000: n6889 = 1'b0;
      25'b0000000000000000000001000: n6889 = 1'b0;
      25'b0000000000000000000000100: n6889 = 1'b0;
      25'b0000000000000000000000010: n6889 = 1'b0;
      25'b0000000000000000000000001: n6889 = 1'b0;
      default: n6889 = 1'bX;
    endcase
  /*# t80_mcode.vhd:262:17 */
  assign n6890 = {n5347, n4259};
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6891 = n5325;
      2'b01: n6891 = n4021;
      default: n6891 = n6745;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6893 = n5327;
      2'b01: n6893 = n4026;
      default: n6893 = n6751;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6895 = 2'b00;
      2'b01: n6895 = n4032;
      default: n6895 = 2'b00;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6898 = 1'b0;
      2'b01: n6898 = n4035;
      default: n6898 = n6754;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6901 = 1'b0;
      2'b01: n6901 = n4038;
      default: n6901 = n6757;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  assign n6903 = n6763[1:0]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6905 = 2'b00;
      2'b01: n6905 = n4050;
      default: n6905 = n6903;
    endcase
  /*# t80_mcode.vhd:271:17 */
  assign n6906 = n4062[0]; // extract
  /*# t80_mcode.vhd:1580:25 */
  assign n6907 = n6763[2]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6909 = 1'b0;
      2'b01: n6909 = n6906;
      default: n6909 = n6907;
    endcase
  /*# t80_mcode.vhd:271:17 */
  assign n6910 = n4062[1]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6912 = 1'b0;
      2'b01: n6912 = n6910;
      default: n6912 = n6769;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6916 = n5330;
      2'b01: n6916 = n4071;
      default: n6916 = n6772;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6919 = 1'b0;
      2'b01: n6919 = n4074;
      default: n6919 = n6776;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6921 = n4260;
      2'b01: n6921 = n4078;
      default: n6921 = n6782;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6923 = 1'b0;
      2'b01: n6923 = n4082;
      default: n6923 = n6788;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  assign n6926 = n5332[0]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6927 = n6926;
      2'b01: n6927 = n4107;
      default: n6927 = n6800;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  assign n6928 = n5332[2:1]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6929 = n6928;
      2'b01: n6929 = n4132;
      default: n6929 = n6812;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6931 = 1'b0;
      2'b01: n6931 = n4151;
      default: n6931 = n6821;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6935 = n5334;
      2'b01: n6935 = n4157;
      default: n6935 = n6824;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6936 = n5337;
      2'b01: n6936 = n4165;
      default: n6936 = n6828;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6939 = 1'b0;
      2'b01: n6939 = n4170;
      default: n6939 = n6831;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6942 = 1'b0;
      2'b01: n6942 = n4173;
      default: n6942 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6944 = n5339;
      2'b01: n6944 = n4176;
      default: n6944 = n6834;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6947 = 1'b0;
      2'b01: n6947 = n4179;
      default: n6947 = n6837;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6950 = 1'b0;
      2'b01: n6950 = n4182;
      default: n6950 = n6840;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6953 = 1'b0;
      2'b01: n6953 = n4185;
      default: n6953 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6956 = 1'b0;
      2'b01: n6956 = n4189;
      default: n6956 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6959 = 1'b0;
      2'b01: n6959 = n4192;
      default: n6959 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6962 = 1'b0;
      2'b01: n6962 = n4195;
      default: n6962 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6965 = 1'b0;
      2'b01: n6965 = n4198;
      default: n6965 = n6843;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6968 = 1'b0;
      2'b01: n6968 = n4201;
      default: n6968 = n6846;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6971 = 1'b0;
      2'b01: n6971 = n4205;
      default: n6971 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6974 = 3'b000;
      2'b01: n6974 = 3'b000;
      default: n6974 = n6853;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6977 = 1'b0;
      2'b01: n6977 = n4209;
      default: n6977 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6980 = 1'b0;
      2'b01: n6980 = n4213;
      default: n6980 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6983 = 1'b0;
      2'b01: n6983 = n4217;
      default: n6983 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6986 = 1'b0;
      2'b01: n6986 = n4221;
      default: n6986 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6989 = 1'b0;
      2'b01: n6989 = n4224;
      default: n6989 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6992 = 1'b0;
      2'b01: n6992 = n4228;
      default: n6992 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6995 = 1'b0;
      2'b01: n6995 = n4232;
      default: n6995 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n6998 = 1'b0;
      2'b01: n6998 = n4236;
      default: n6998 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7001 = 1'b0;
      2'b01: n7001 = 1'b0;
      default: n7001 = n6856;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7004 = 1'b0;
      2'b01: n7004 = 1'b0;
      default: n7004 = n6859;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7007 = 1'b0;
      2'b01: n7007 = 1'b0;
      default: n7007 = n6862;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7010 = 1'b0;
      2'b01: n7010 = 1'b0;
      default: n7010 = n6865;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7013 = 1'b0;
      2'b01: n7013 = 1'b0;
      default: n7013 = n6868;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7016 = 1'b0;
      2'b01: n7016 = 1'b0;
      default: n7016 = n6871;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7019 = 1'b0;
      2'b01: n7019 = 1'b0;
      default: n7019 = n6874;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7022 = 2'b00;
      2'b01: n7022 = n4239;
      default: n7022 = n6877;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7025 = 1'b0;
      2'b01: n7025 = n4243;
      default: n7025 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7028 = 1'b0;
      2'b01: n7028 = n4247;
      default: n7028 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7031 = 2'b11;
      2'b01: n7031 = 2'b11;
      default: n7031 = n6883;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7034 = 1'b0;
      2'b01: n7034 = n4251;
      default: n7034 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7037 = 1'b0;
      2'b01: n7037 = n4254;
      default: n7037 = n6886;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7039 = n5342;
      2'b01: n7039 = n4257;
      default: n7039 = n6889;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6890)
      2'b10: n7042 = n5345;
      2'b01: n7042 = 1'b0;
      default: n7042 = 1'b0;
    endcase
  /*# t80_mcode.vhd:2052:35 */
  assign n7045 = mcycle == 3'b110;
  /*# t80_mcode.vhd:2060:40 */
  assign n7047 = ir == 8'b00110110;
  /*# t80_mcode.vhd:2060:60 */
  assign n7049 = ir == 8'b11001011;
  /*# t80_mcode.vhd:2060:53 */
  assign n7050 = n7047 | n7049;
  /*# t80_mcode.vhd:2052:25 */
  assign n7052 = n7055 ? 3'b111 : n6944;
  /*# t80_mcode.vhd:2052:25 */
  assign n7054 = n7045 ? 1'b1 : n6898;
  /*# t80_mcode.vhd:2052:25 */
  assign n7055 = n7050 & n7045;
  /*# t80_mcode.vhd:2064:35 */
  assign n7057 = mcycle == 3'b111;
  /*# t80_mcode.vhd:2068:41 */
  assign n7059 = iset != 2'b01;
  /*# t80_mcode.vhd:2064:25 */
  assign n7061 = n7078 ? 3'b010 : n7052;
  /*# t80_mcode.vhd:2073:40 */
  assign n7064 = ir == 8'b00110110;
  /*# t80_mcode.vhd:2073:61 */
  assign n7066 = iset == 2'b01;
  /*# t80_mcode.vhd:2073:53 */
  assign n7067 = n7064 | n7066;
  /*# t80_mcode.vhd:2064:25 */
  assign n7069 = n7074 ? 1'b1 : n7054;
  /*# t80_mcode.vhd:2073:33 */
  assign n7071 = n7067 ? n7037 : 1'b1;
  /*# t80_mcode.vhd:2064:25 */
  assign n7073 = n7057 ? 3'b101 : n6893;
  /*# t80_mcode.vhd:2064:25 */
  assign n7074 = n7067 & n7057;
  /*# t80_mcode.vhd:2064:25 */
  assign n7075 = {1'b0, n2050};
  /*# t80_mcode.vhd:108:17 */
  assign n7076 = {n6931, n6929, n6927};
  /*# t80_mcode.vhd:2064:25 */
  assign n7077 = n7057 ? n7075 : n7076;
  /*# t80_mcode.vhd:2064:25 */
  assign n7078 = n7059 & n7057;
  /*# t80_mcode.vhd:2064:25 */
  assign n7079 = n7057 ? n7071 : n7037;
  /*# t80_mcode.vhd:104:17 */
  assign n7083 = {n6912, n6909, n6905};
  /*# t80_mcode.vhd:107:17 */
  assign n7084 = {n6923, n6921};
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
  wire ldair;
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
  wire n436;
  wire [15:0] n439;
  wire [15:0] n440;
  wire [15:0] n441;
  wire [15:0] n442;
  wire n443;
  wire n445;
  wire [15:0] n446;
  wire [15:0] n449;
  wire n451;
  wire n453;
  wire n455;
  wire [15:0] n458;
  wire [15:0] n459;
  wire n461;
  wire [7:0] n462;
  wire [7:0] n465;
  wire [15:0] n466;
  wire [15:0] n467;
  wire n469;
  wire n471;
  wire [15:0] n474;
  wire [15:0] n475;
  wire n477;
  wire [7:0] n478;
  wire [7:0] n481;
  wire [15:0] n482;
  wire [15:0] n483;
  wire n485;
  wire [15:0] n487;
  wire [7:0] n488;
  wire n490;
  wire [7:0] n491;
  wire [15:0] n492;
  wire [15:0] n495;
  wire [15:0] n496;
  wire n498;
  wire [7:0] n499;
  wire [7:0] n502;
  wire [15:0] n503;
  wire [15:0] n504;
  wire [15:0] n505;
  wire [15:0] n506;
  wire [15:0] n507;
  wire n509;
  wire [5:0] n510;
  wire [7:0] n511;
  wire [7:0] n512;
  wire [7:0] n513;
  wire [7:0] n514;
  wire [7:0] n515;
  wire [7:0] n516;
  reg [7:0] n517;
  wire [7:0] n518;
  wire [7:0] n519;
  wire [7:0] n520;
  wire [7:0] n521;
  wire [7:0] n522;
  wire [7:0] n523;
  reg [7:0] n524;
  reg [15:0] n525;
  wire [15:0] n526;
  wire [15:0] n527;
  wire [15:0] n528;
  wire [15:0] n529;
  wire [15:0] n530;
  wire [15:0] n531;
  wire [15:0] n533;
  wire [15:0] n535;
  wire [15:0] n536;
  wire [15:0] n537;
  wire [15:0] n538;
  wire [15:0] n539;
  wire [15:0] n540;
  wire [15:0] n541;
  wire [15:0] n542;
  wire [15:0] n543;
  wire [15:0] n544;
  wire [15:0] n545;
  wire [15:0] n546;
  wire [7:0] n547;
  wire [7:0] n548;
  wire [7:0] n549;
  wire [7:0] n550;
  wire [7:0] n551;
  wire n553;
  wire [15:0] n554;
  wire [15:0] n555;
  wire [7:0] n556;
  wire n557;
  wire n558;
  wire n560;
  wire n561;
  wire [7:0] n563;
  wire [2:0] n564;
  wire n565;
  wire n566;
  wire [2:0] n567;
  wire [2:0] n568;
  wire n569;
  wire n570;
  wire n571;
  wire n572;
  wire n573;
  wire n574;
  wire n575;
  wire n576;
  wire n577;
  wire [1:0] n579;
  wire [2:0] n580;
  wire n581;
  wire [1:0] n582;
  wire [1:0] n583;
  wire [2:0] n584;
  wire n586;
  wire n587;
  wire n588;
  wire n590;
  wire n591;
  wire n592;
  wire [1:0] n594;
  wire [2:0] n595;
  wire [1:0] n596;
  wire [2:0] n597;
  wire [15:0] n598;
  wire n599;
  wire [1:0] n600;
  wire [1:0] n601;
  wire [2:0] n602;
  wire [2:0] n603;
  wire [15:0] n604;
  wire [15:0] n605;
  wire n606;
  wire [3:0] n608;
  wire n610;
  wire [30:0] n611;
  wire n613;
  wire n614;
  wire n615;
  wire n616;
  wire [30:0] n617;
  wire n619;
  wire n620;
  wire n621;
  wire n622;
  wire n623;
  wire n624;
  wire [8:0] n626;
  wire [7:0] n627;
  wire [8:0] n629;
  wire [8:0] n630;
  wire n631;
  wire n632;
  wire n633;
  wire [8:0] n635;
  wire [8:0] n637;
  wire [8:0] n638;
  wire n639;
  wire n640;
  wire n641;
  wire n642;
  wire n643;
  wire n644;
  wire n645;
  wire n646;
  wire n647;
  wire n648;
  wire n649;
  wire n650;
  wire n651;
  wire n652;
  wire n653;
  wire n654;
  wire [2:0] n655;
  wire n656;
  wire [2:0] n657;
  wire [2:0] n658;
  wire n659;
  wire n660;
  wire n661;
  wire n662;
  wire [30:0] n664;
  wire n666;
  wire n667;
  wire n669;
  wire n671;
  wire n672;
  wire [7:0] n673;
  wire [15:0] n674;
  wire [15:0] n675;
  wire [15:0] n676;
  wire [15:0] n677;
  wire [15:0] n679;
  wire [15:0] n680;
  wire [15:0] n681;
  wire [15:0] n682;
  wire [15:0] n684;
  wire [15:0] n685;
  wire [2:0] n686;
  localparam [15:0] n687 = 16'b0000000000000000;
  wire [9:0] n688;
  wire [2:0] n689;
  wire [15:0] n690;
  wire [15:0] n691;
  wire [15:0] n692;
  wire [15:0] n693;
  wire n694;
  wire [30:0] n695;
  wire n697;
  wire n699;
  wire n700;
  wire [15:0] n701;
  wire [15:0] n702;
  wire [15:0] n703;
  wire n705;
  wire [30:0] n706;
  wire n708;
  wire n709;
  wire n710;
  wire n711;
  wire n712;
  wire [15:0] n715;
  wire [15:0] n716;
  wire n717;
  wire [30:0] n718;
  wire n720;
  wire n721;
  wire [30:0] n722;
  wire n724;
  wire n726;
  wire n727;
  wire n728;
  wire [2:0] n729;
  wire n731;
  wire n732;
  wire [15:0] n734;
  wire [15:0] n736;
  wire [15:0] n737;
  wire [15:0] n738;
  wire n739;
  wire [15:0] n740;
  wire [7:0] n741;
  wire [1:0] n742;
  wire [7:0] n743;
  wire [7:0] n744;
  wire [7:0] n745;
  wire [7:0] n746;
  wire n747;
  wire n748;
  wire [15:0] n749;
  wire [7:0] n750;
  wire [7:0] n751;
  wire [7:0] n752;
  wire [7:0] n753;
  wire n755;
  wire [15:0] n756;
  wire [15:0] n757;
  wire n758;
  wire [15:0] n759;
  wire [7:0] n760;
  wire [1:0] n761;
  wire n762;
  wire n763;
  wire n764;
  wire [3:0] n766;
  wire n769;
  wire [30:0] n772;
  wire n774;
  wire [7:0] n775;
  wire [7:0] n776;
  wire [7:0] n777;
  wire [7:0] n778;
  wire n779;
  wire [1:0] n780;
  wire n781;
  wire n783;
  wire n786;
  wire n787;
  wire n789;
  wire n792;
  wire n793;
  wire n795;
  wire n798;
  wire n799;
  wire n801;
  wire n804;
  wire n806;
  wire [2:0] n807;
  reg [7:0] n808;
  wire n809;
  reg n810;
  wire n811;
  reg n812;
  wire n813;
  reg n814;
  wire n815;
  reg n816;
  wire n817;
  reg n818;
  wire n819;
  reg n820;
  wire n821;
  reg n822;
  reg [7:0] n823;
  wire n824;
  wire [7:0] n825;
  reg [7:0] n826;
  wire [7:0] n827;
  wire [6:0] n828;
  wire [6:0] n829;
  wire [6:0] n830;
  wire [7:0] n831;
  wire n832;
  wire [7:0] n833;
  wire [7:0] n834;
  wire n835;
  wire n837;
  wire n838;
  wire n839;
  wire n840;
  wire [7:0] n841;
  wire [7:0] n842;
  wire [15:0] n843;
  wire [15:0] n844;
  wire [30:0] n845;
  wire n847;
  wire [1:0] n848;
  wire n850;
  wire n851;
  wire n853;
  wire [30:0] n854;
  wire n856;
  wire n857;
  wire n858;
  wire n860;
  wire n862;
  wire n863;
  wire n865;
  wire n867;
  wire n868;
  wire n869;
  wire [4:0] n870;
  wire n871;
  wire n873;
  wire n874;
  wire n875;
  wire n877;
  wire n878;
  wire [6:0] n879;
  wire n880;
  wire n881;
  wire n882;
  wire [7:0] n883;
  wire [7:0] n884;
  wire [7:0] n885;
  wire n886;
  wire n889;
  wire n890;
  wire n892;
  wire n895;
  wire n896;
  wire n897;
  wire n898;
  wire n899;
  wire n900;
  wire n901;
  wire n902;
  wire n903;
  wire n904;
  wire n905;
  wire n906;
  wire n907;
  wire n908;
  wire n909;
  wire n910;
  wire n911;
  wire n912;
  wire [6:0] n913;
  wire [6:0] n914;
  wire [6:0] n915;
  wire n916;
  wire [30:0] n917;
  wire n919;
  wire n920;
  wire n921;
  wire n922;
  wire n923;
  wire [7:0] n924;
  wire [3:0] n925;
  wire [3:0] n926;
  wire [7:0] n927;
  wire [7:0] n928;
  wire [3:0] n929;
  wire [3:0] n930;
  wire [7:0] n931;
  wire [7:0] n932;
  wire [7:0] n933;
  wire n934;
  wire [4:0] n937;
  wire [4:0] n938;
  wire [4:0] n939;
  wire [4:0] n941;
  wire [30:0] n943;
  wire n945;
  wire n946;
  wire n947;
  wire n948;
  wire [2:0] n951;
  wire n952;
  wire n953;
  wire [2:0] n954;
  wire [2:0] n955;
  wire [1:0] n957;
  wire n958;
  wire [30:0] n959;
  wire n961;
  wire n962;
  wire n963;
  wire [7:0] n965;
  wire [7:0] n966;
  wire n967;
  wire n968;
  wire n969;
  wire n970;
  wire n971;
  wire n972;
  wire n974;
  wire n976;
  wire n977;
  wire [30:0] n978;
  wire n980;
  wire n981;
  wire n982;
  wire n983;
  wire n984;
  wire n986;
  wire n987;
  wire n988;
  wire n990;
  wire n992;
  wire n994;
  wire n996;
  wire n998;
  wire [4:0] n999;
  reg [7:0] n1000;
  reg [7:0] n1001;
  wire [7:0] n1002;
  reg [7:0] n1003;
  wire [7:0] n1004;
  reg [7:0] n1005;
  wire [7:0] n1006;
  reg [7:0] n1007;
  wire [7:0] n1008;
  wire [7:0] n1009;
  wire [7:0] n1010;
  wire [7:0] n1011;
  wire [7:0] n1012;
  wire [15:0] n1013;
  wire [15:0] n1014;
  wire [15:0] n1015;
  wire [7:0] n1016;
  wire [7:0] n1017;
  wire [7:0] n1018;
  wire [7:0] n1019;
  wire [7:0] n1020;
  wire n1021;
  wire [7:0] n1022;
  wire [15:0] n1023;
  wire [15:0] n1024;
  wire n1025;
  wire [15:0] n1026;
  wire [7:0] n1027;
  wire [1:0] n1028;
  wire n1029;
  wire n1030;
  wire n1031;
  wire n1032;
  wire n1033;
  wire [4:0] n1034;
  wire n1035;
  wire n1036;
  wire [3:0] n1037;
  wire n1038;
  wire n1039;
  wire [2:0] n1040;
  wire n1041;
  wire [15:0] n1044;
  wire [7:0] n1045;
  wire [7:0] n1046;
  wire [7:0] n1047;
  wire [7:0] n1048;
  wire [7:0] n1049;
  wire [7:0] n1050;
  wire [7:0] n1051;
  wire [15:0] n1052;
  wire [15:0] n1053;
  wire n1054;
  wire [15:0] n1055;
  wire [7:0] n1056;
  wire [1:0] n1057;
  wire n1058;
  wire [1:0] n1059;
  wire [1:0] n1060;
  wire n1061;
  wire n1062;
  wire [4:0] n1063;
  wire n1064;
  wire n1065;
  wire [3:0] n1066;
  wire n1067;
  wire n1068;
  wire [2:0] n1069;
  wire n1070;
  wire [3:0] n1161;
  wire [19:0] n1162;
  wire [19:0] n1163;
  wire [19:0] n1164;
  wire [15:0] n1165;
  wire [19:0] n1167;
  wire [19:0] n1168;
  wire [11:0] n1169;
  wire n1174;
  wire [7:0] n1175;
  wire [7:0] n1176;
  wire [7:0] n1177;
  wire [31:0] n1179;
  wire [31:0] n1180;
  wire [31:0] n1181;
  wire [15:0] n1182;
  wire [15:0] n1183;
  wire [31:0] n1184;
  wire n1187;
  wire [1:0] n1194;
  wire [2:0] n1195;
  wire n1196;
  wire n1198;
  wire n1199;
  wire [1:0] n1200;
  wire n1202;
  wire n1203;
  wire n1204;
  wire [2:0] n1206;
  wire [2:0] n1207;
  wire [1:0] n1208;
  wire [2:0] n1209;
  wire n1210;
  wire n1212;
  wire n1213;
  wire [1:0] n1214;
  wire n1216;
  wire n1217;
  wire n1218;
  wire [2:0] n1220;
  wire [2:0] n1221;
  wire [1:0] n1222;
  wire [2:0] n1223;
  wire n1224;
  wire [2:0] n1226;
  wire [2:0] n1227;
  wire n1228;
  wire n1230;
  wire n1231;
  wire n1233;
  wire n1234;
  wire n1235;
  wire [2:0] n1237;
  wire [2:0] n1238;
  wire n1239;
  wire n1241;
  wire n1242;
  wire n1243;
  wire [30:0] n1244;
  wire n1246;
  wire [30:0] n1247;
  wire n1249;
  wire n1251;
  wire n1252;
  wire n1253;
  wire [2:0] n1254;
  wire n1256;
  wire n1257;
  wire [31:0] n1258;
  wire n1260;
  wire n1263;
  wire n1264;
  wire n1276;
  wire [2:0] n1278;
  wire [30:0] n1279;
  wire n1281;
  wire [30:0] n1282;
  wire n1284;
  wire n1286;
  wire n1287;
  wire n1288;
  wire n1289;
  wire n1290;
  wire n1292;
  wire n1293;
  wire [1:0] n1294;
  wire n1296;
  wire n1297;
  wire [2:0] n1298;
  wire [1:0] n1299;
  wire [2:0] n1300;
  wire [30:0] n1301;
  wire n1303;
  wire [30:0] n1304;
  wire n1306;
  wire n1308;
  wire n1309;
  wire n1310;
  wire n1311;
  wire n1312;
  wire [2:0] n1313;
  wire [2:0] n1315;
  wire [30:0] n1316;
  wire n1318;
  wire n1319;
  wire [2:0] n1320;
  wire [2:0] n1322;
  wire n1323;
  wire [30:0] n1324;
  wire n1326;
  wire n1327;
  wire [2:0] n1328;
  wire [2:0] n1330;
  wire [30:0] n1331;
  wire n1333;
  wire n1334;
  wire [2:0] n1335;
  wire [15:0] n1337;
  wire n1338;
  wire [15:0] n1339;
  wire [15:0] n1341;
  wire [30:0] n1344;
  wire n1346;
  wire n1347;
  wire n1348;
  wire n1349;
  wire n1350;
  wire n1352;
  wire n1353;
  wire n1354;
  wire n1355;
  wire n1356;
  wire n1357;
  wire n1359;
  wire n1361;
  wire n1362;
  wire n1364;
  wire n1365;
  wire n1367;
  wire n1368;
  wire n1370;
  wire n1371;
  wire n1373;
  wire n1374;
  reg n1376;
  reg n1378;
  wire n1380;
  wire n1383;
  wire [30:0] n1385;
  wire n1387;
  wire n1388;
  wire n1389;
  wire n1391;
  wire n1393;
  wire [30:0] n1394;
  wire n1396;
  wire [30:0] n1397;
  wire n1399;
  wire n1400;
  wire n1401;
  wire n1403;
  wire n1405;
  wire n1406;
  wire [30:0] n1407;
  wire n1409;
  wire n1410;
  wire n1412;
  wire n1413;
  wire [30:0] n1414;
  wire n1416;
  wire n1418;
  wire n1419;
  wire n1420;
  wire n1421;
  wire [1:0] n1422;
  wire n1424;
  wire n1426;
  wire n1427;
  wire n1429;
  wire n1430;
  reg n1432;
  reg n1434;
  wire n1435;
  wire n1436;
  wire [7:0] n1440;
  wire [7:0] n1441;
  wire [7:0] n1442;
  wire [7:0] n1443;
  wire [7:0] n1444;
  wire [7:0] n1445;
  wire [7:0] n1446;
  wire [7:0] n1447;
  wire [30:0] n1448;
  wire n1450;
  wire n1451;
  wire [7:0] n1452;
  wire [7:0] n1453;
  wire [7:0] n1454;
  wire [7:0] n1455;
  wire [30:0] n1456;
  wire n1458;
  wire n1459;
  wire [7:0] n1460;
  wire [7:0] n1461;
  wire [7:0] n1462;
  wire [7:0] n1463;
  wire n1464;
  wire [30:0] n1465;
  wire n1467;
  wire n1469;
  wire n1470;
  wire [30:0] n1471;
  wire n1473;
  wire n1475;
  wire n1476;
  wire n1477;
  wire n1478;
  wire [7:0] n1479;
  wire [7:0] n1480;
  wire [7:0] n1481;
  wire [7:0] n1482;
  wire [7:0] \regs.doah ;
  wire [7:0] \regs.doal ;
  wire [7:0] \regs.dobh ;
  wire [7:0] \regs.dobl ;
  wire [7:0] \regs.doch ;
  wire [7:0] \regs.docl ;
  wire [127:0] n1491;
  wire n1496;
  wire n1497;
  wire [7:0] n1498;
  wire [7:0] n1499;
  wire [7:0] n1500;
  wire n1502;
  wire n1504;
  wire n1505;
  wire n1507;
  wire n1508;
  wire n1510;
  wire n1511;
  wire n1513;
  wire n1514;
  wire n1516;
  wire n1517;
  wire n1519;
  wire [7:0] n1520;
  wire n1522;
  wire [7:0] n1523;
  wire n1525;
  wire n1527;
  wire n1529;
  wire [7:0] n1530;
  wire n1532;
  wire [7:0] n1533;
  wire n1535;
  wire n1537;
  wire n1538;
  wire [7:0] n1541;
  wire n1543;
  wire [9:0] n1544;
  reg [7:0] n1547;
  wire n1549;
  wire n1550;
  wire [7:0] n1551;
  wire [7:0] n1552;
  wire [7:0] n1553;
  wire n1555;
  wire n1557;
  wire n1558;
  wire n1560;
  wire n1561;
  wire n1563;
  wire n1564;
  wire n1566;
  wire n1567;
  wire n1569;
  wire n1570;
  wire n1572;
  wire [7:0] n1573;
  wire n1575;
  wire [7:0] n1576;
  wire n1578;
  wire n1580;
  wire [5:0] n1581;
  reg [7:0] n1584;
  wire [7:0] n1585;
  wire [7:0] n1586;
  wire n1594;
  wire n1596;
  wire n1597;
  wire n1599;
  wire [30:0] n1600;
  wire n1602;
  wire n1603;
  wire [30:0] n1604;
  wire n1606;
  wire n1607;
  wire n1608;
  wire n1611;
  wire n1617;
  wire n1618;
  wire n1619;
  reg n1620_oldnmi_n;
  wire n1623;
  wire n1625;
  wire n1626;
  wire n1627;
  wire n1628;
  wire n1630;
  wire n1631;
  wire n1632;
  wire n1634;
  wire n1636;
  wire n1637;
  wire n1638;
  wire n1639;
  wire n1640;
  wire n1641;
  wire n1642;
  wire n1643;
  wire n1644;
  wire n1645;
  wire n1646;
  wire n1647;
  wire n1648;
  wire n1649;
  wire n1650;
  wire n1651;
  wire n1652;
  wire n1653;
  wire n1654;
  wire n1655;
  wire n1656;
  wire n1657;
  wire [30:0] n1658;
  wire n1660;
  wire n1662;
  wire n1664;
  wire n1665;
  wire n1666;
  wire n1667;
  wire [30:0] n1668;
  wire n1670;
  wire n1672;
  wire n1674;
  wire n1675;
  wire n1676;
  wire n1677;
  wire n1679;
  wire n1681;
  wire [30:0] n1682;
  wire n1684;
  wire n1685;
  wire n1686;
  wire n1688;
  wire n1689;
  wire [30:0] n1690;
  wire n1692;
  wire n1693;
  wire n1694;
  wire n1696;
  wire n1698;
  wire n1700;
  wire [2:0] n1702;
  wire n1704;
  wire n1708;
  wire [2:0] n1710;
  wire n1711;
  wire n1712;
  wire n1714;
  wire n1715;
  wire n1716;
  wire n1717;
  wire n1719;
  wire n1720;
  wire n1721;
  wire n1722;
  wire n1724;
  wire n1725;
  wire n1726;
  wire n1727;
  wire n1729;
  wire n1731;
  wire n1734;
  wire n1736;
  wire n1737;
  wire n1739;
  wire n1741;
  wire n1745;
  wire [2:0] n1748;
  wire n1750;
  wire [2:0] n1752;
  wire n1753;
  wire n1754;
  wire n1755;
  wire n1756;
  wire n1757;
  wire n1758;
  wire [2:0] n1759;
  wire n1760;
  wire n1761;
  wire n1762;
  wire n1763;
  wire n1764;
  wire n1765;
  wire [2:0] n1767;
  wire n1768;
  wire n1769;
  wire n1770;
  wire [2:0] n1771;
  wire n1772;
  wire n1773;
  wire n1774;
  wire [2:0] n1776;
  wire [2:0] n1777;
  wire n1778;
  wire n1779;
  wire n1782;
  wire n1783;
  wire [2:0] n1784;
  wire n1785;
  wire n1786;
  wire n1787;
  wire n1788;
  wire n1790;
  wire n1791;
  wire n1792;
  wire n1793;
  wire n1794;
  wire [2:0] n1796;
  wire [2:0] n1797;
  wire n1798;
  wire [2:0] n1799;
  wire [2:0] n1800;
  wire n1801;
  wire n1802;
  wire n1803;
  wire n1805;
  wire n1806;
  wire [2:0] n1807;
  wire n1808;
  wire n1809;
  wire n1810;
  wire [2:0] n1811;
  wire [2:0] n1812;
  wire n1813;
  wire n1814;
  wire n1815;
  wire n1817;
  wire n1819;
  wire [2:0] n1820;
  wire n1821;
  wire n1822;
  wire n1823;
  wire [2:0] n1824;
  wire [2:0] n1825;
  wire n1826;
  wire n1827;
  wire n1828;
  wire n1829;
  wire n1830;
  wire [2:0] n1831;
  wire n1832;
  wire n1833;
  wire [30:0] n1834;
  wire n1836;
  wire n1838;
  wire n1839;
  wire [2:0] n1840;
  wire [2:0] n1841;
  wire n1842;
  wire n1843;
  wire n1844;
  wire n1845;
  wire n1846;
  wire n1847;
  wire [2:0] n1848;
  wire n1849;
  wire n1850;
  wire n1851;
  wire n1852;
  wire n1853;
  wire n1854;
  wire [2:0] n1855;
  wire [2:0] n1856;
  wire n1857;
  wire n1858;
  wire n1859;
  wire n1860;
  wire n1861;
  wire n1862;
  wire [2:0] n1863;
  wire n1864;
  wire n1865;
  wire n1866;
  wire n1867;
  wire n1868;
  wire n1869;
  wire n1920;
  wire n1921;
  wire n1922;
  wire [15:0] n1924;
  wire [15:0] n1925;
  wire [15:0] n1926;
  wire [31:0] n1927;
  reg n1928;
  wire n1929;
  reg n1930;
  reg [15:0] n1931;
  reg [7:0] n1932;
  reg [7:0] n1933;
  reg [7:0] n1934;
  reg [7:0] n1935;
  reg [7:0] n1936;
  reg [7:0] n1937;
  reg [7:0] n1938;
  reg [15:0] n1939;
  reg [15:0] n1940;
  wire [2:0] n1941;
  reg [2:0] n1942;
  wire [2:0] n1943;
  reg [2:0] n1944;
  wire [2:0] n1945;
  reg [2:0] n1946;
  reg n1947;
  reg [15:0] n1948;
  reg [7:0] n1949;
  reg [1:0] n1950;
  wire [15:0] n1951;
  reg [15:0] n1952;
  wire [31:0] n1953;
  reg [31:0] n1954;
  wire [15:0] n1955;
  reg [15:0] n1956;
  reg [2:0] n1957;
  reg [2:0] n1958;
  reg n1959;
  reg n1960;
  reg n1961;
  reg n1962;
  reg n1963;
  reg n1964;
  reg n1965;
  reg [1:0] n1966;
  reg [1:0] n1967;
  reg [2:0] n1968;
  reg n1969;
  reg n1970;
  reg n1971;
  reg n1972;
  reg n1973;
  wire n1974;
  reg n1975;
  wire [7:0] n1976;
  reg [7:0] n1977;
  wire [7:0] n1978;
  reg [7:0] n1979;
  reg [4:0] n1980;
  reg n1981;
  reg n1982;
  reg [3:0] n1983;
  reg n1984;
  reg n1985;
  reg [2:0] n1986;
  reg n1987;
  reg n1988;
  reg n1989;
  wire n1990;
  wire n1991;
  reg n1992;
  assign m1_n = n1928; //(module output)
  assign iorq = iorq_i; //(module output)
  assign rfsh_n = n1930; //(module output)
  assign halt_n = n1617; //(module output)
  assign busak_n = n1618; //(module output)
  assign a = n1931; //(module output)
  assign \do  = n1932; //(module output)
  assign mc = mcycle; //(module output)
  assign ts = tstate; //(module output)
  assign intcycle_n = n1619; //(module output)
  assign inte = inte_ff1; //(module output)
  assign stop = i_djnz; //(module output)
  assign \reg  = n201; //(module output)
  /*# t80.vhd:141:12 */
  assign acc = n1933; // (signal)
  /*# t80.vhd:141:17 */
  assign f = n1934; // (signal)
  /*# t80.vhd:142:12 */
  assign ap = n1935; // (signal)
  /*# t80.vhd:142:16 */
  assign fp = n1936; // (signal)
  /*# t80.vhd:143:12 */
  assign i = n1937; // (signal)
  /*# t80.vhd:144:12 */
  assign r = n1938; // (signal)
  /*# t80.vhd:145:12 */
  assign sp = n1939; // (signal)
  /*# t80.vhd:145:16 */
  assign pc = n1940; // (signal)
  /*# t80.vhd:146:12 */
  assign regdih = n1481; // (signal)
  /*# t80.vhd:147:12 */
  assign regdil = n1482; // (signal)
  /*# t80.vhd:148:12 */
  assign regbusa = n1924; // (signal)
  /*# t80.vhd:149:12 */
  assign regbusb = n1925; // (signal)
  /*# t80.vhd:150:12 */
  assign regbusc = n1926; // (signal)
  /*# t80.vhd:151:12 */
  assign regaddra_r = n1942; // (signal)
  /*# t80.vhd:152:12 */
  assign regaddra = n1298; // (signal)
  /*# t80.vhd:153:12 */
  assign regaddrb_r = n1944; // (signal)
  /*# t80.vhd:154:12 */
  assign regaddrb = n1335; // (signal)
  /*# t80.vhd:155:12 */
  assign regaddrc = n1946; // (signal)
  /*# t80.vhd:156:12 */
  assign regweh = n1435; // (signal)
  /*# t80.vhd:157:12 */
  assign regwel = n1436; // (signal)
  /*# t80.vhd:158:12 */
  assign alternate = n1947; // (signal)
  /*# t80.vhd:161:12 */
  assign wz = n1948; // (signal)
  /*# t80.vhd:162:12 */
  assign ir = n1949; // (signal)
  /*# t80.vhd:163:12 */
  assign iset = n1950; // (signal)
  /*# t80.vhd:164:12 */
  assign regbusa_r = n1952; // (signal)
  /*# t80.vhd:165:12 */
  assign mulu_prod32 = n1954; // (signal)
  /*# t80.vhd:166:12 */
  assign mulu_tmp = n1927; // (signal)
  /*# t80.vhd:167:12 */
  assign mulu_fakt1 = n1956; // (signal)
  /*# t80.vhd:169:12 */
  assign id16 = n1339; // (signal)
  /*# t80.vhd:170:12 */
  assign save_mux = n301; // (signal)
  /*# t80.vhd:172:12 */
  assign tstate = n1957; // (signal)
  /*# t80.vhd:173:12 */
  assign mcycle = n1958; // (signal)
  /*# t80.vhd:174:12 */
  assign inte_ff1 = n1959; // (signal)
  /*# t80.vhd:175:12 */
  assign inte_ff2 = n1960; // (signal)
  /*# t80.vhd:176:12 */
  assign ldair = n1961; // (signal)
  /*# t80.vhd:177:12 */
  assign halt_ff = n1962; // (signal)
  /*# t80.vhd:178:12 */
  assign busreq_s = n1963; // (signal)
  /*# t80.vhd:179:12 */
  assign busack = n1964; // (signal)
  /*# t80.vhd:180:12 */
  assign clken = n274; // (signal)
  /*# t80.vhd:181:12 */
  assign nmi_s = n1965; // (signal)
  /*# t80.vhd:182:12 */
  assign istatus = n1966; // (signal)
  /*# t80.vhd:184:12 */
  assign di_reg = di; // (signal)
  /*# t80.vhd:185:12 */
  assign t_res = n277; // (signal)
  /*# t80.vhd:186:12 */
  assign xy_state = n1967; // (signal)
  /*# t80.vhd:187:12 */
  assign pre_xy_f_m = n1968; // (signal)
  /*# t80.vhd:188:12 */
  assign nextis_xy_fetch = n299; // (signal)
  /*# t80.vhd:189:12 */
  assign xy_ind = n1969; // (signal)
  /*# t80.vhd:190:12 */
  assign no_btr = n1970; // (signal)
  /*# t80.vhd:191:12 */
  assign btr_r = n1971; // (signal)
  /*# t80.vhd:192:12 */
  assign auto_wait = n1922; // (signal)
  /*# t80.vhd:193:12 */
  assign auto_wait_t1 = n1972; // (signal)
  /*# t80.vhd:194:12 */
  assign auto_wait_t2 = n1973; // (signal)
  /*# t80.vhd:195:12 */
  assign incdecz = n1975; // (signal)
  /*# t80.vhd:198:12 */
  assign busb = n1977; // (signal)
  /*# t80.vhd:199:12 */
  assign busa = n1979; // (signal)
  /*# t80.vhd:204:12 */
  assign read_to_reg_r = n1980; // (signal)
  /*# t80.vhd:205:12 */
  assign arith16_r = n1981; // (signal)
  /*# t80.vhd:206:12 */
  assign z16_r = n1982; // (signal)
  /*# t80.vhd:207:12 */
  assign alu_op_r = n1983; // (signal)
  /*# t80.vhd:208:12 */
  assign save_alu_r = n1984; // (signal)
  /*# t80.vhd:209:12 */
  assign preservec_r = n1985; // (signal)
  /*# t80.vhd:210:12 */
  assign mcycles = n1986; // (signal)
  /*# t80.vhd:215:12 */
  assign intcycle = n1987; // (signal)
  /*# t80.vhd:216:12 */
  assign nmicycle = n1988; // (signal)
  /*# t80.vhd:254:12 */
  assign i_rxdd = n1989; // (signal)
  /*# t80.vhd:268:21 */
  assign n189 = {inte_ff2, inte_ff1};
  /*# t80.vhd:268:32 */
  assign n190 = {n189, istatus};
  /*# t80.vhd:268:42 */
  assign n191 = {n190, dor};
  /*# t80.vhd:268:48 */
  assign n192 = {n191, pc};
  /*# t80.vhd:268:71 */
  assign n193 = {n192, sp};
  /*# t80.vhd:268:94 */
  assign n194 = {n193, r};
  /*# t80.vhd:268:116 */
  assign n195 = {n194, i};
  /*# t80.vhd:268:120 */
  assign n196 = {n195, fp};
  /*# t80.vhd:268:125 */
  assign n197 = {n196, ap};
  /*# t80.vhd:268:130 */
  assign n198 = {n197, f};
  /*# t80.vhd:268:134 */
  assign n199 = {n198, acc};
  /*# t80.vhd:268:155 */
  assign n200 = ~alternate;
  /*# t80.vhd:268:140 */
  assign n201 = n200 ? n199 : n219;
  /*# t80.vhd:269:40 */
  assign n202 = {inte_ff2, inte_ff1};
  /*# t80.vhd:269:51 */
  assign n203 = {n202, istatus};
  /*# t80.vhd:269:66 */
  assign n204 = dor[127:112]; // extract
  /*# t80.vhd:269:61 */
  assign n205 = {n203, n204};
  /*# t80.vhd:269:88 */
  assign n206 = dor[47:0]; // extract
  /*# t80.vhd:269:83 */
  assign n207 = {n205, n206};
  /*# t80.vhd:269:107 */
  assign n208 = dor[63:48]; // extract
  /*# t80.vhd:269:102 */
  assign n209 = {n207, n208};
  /*# t80.vhd:269:127 */
  assign n210 = dor[111:64]; // extract
  /*# t80.vhd:269:122 */
  assign n211 = {n209, n210};
  /*# t80.vhd:269:143 */
  assign n212 = {n211, pc};
  /*# t80.vhd:270:70 */
  assign n213 = {n212, sp};
  /*# t80.vhd:270:93 */
  assign n214 = {n213, r};
  /*# t80.vhd:270:115 */
  assign n215 = {n214, i};
  /*# t80.vhd:270:119 */
  assign n216 = {n215, fp};
  /*# t80.vhd:270:124 */
  assign n217 = {n216, ap};
  /*# t80.vhd:270:129 */
  assign n218 = {n217, f};
  /*# t80.vhd:270:133 */
  assign n219 = {n218, acc};
  /*# t80.vhd:272:5 */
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
  /*# t80.vhd:344:9 */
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
  /*# t80.vhd:361:21 */
  assign n270 = ir[5:0]; // extract
  /*# t80.vhd:369:22 */
  assign n273 = ~busack;
  /*# t80.vhd:369:18 */
  assign n274 = cen & n273;
  /*# t80.vhd:371:30 */
  assign n276 = tstate == tstates;
  /*# t80.vhd:371:18 */
  assign n277 = n276 ? 1'b1 : 1'b0;
  /*# t80.vhd:373:42 */
  assign n281 = xy_state != 2'b00;
  /*# t80.vhd:373:61 */
  assign n282 = ~xy_ind;
  /*# t80.vhd:373:50 */
  assign n283 = n282 & n281;
  /*# t80.vhd:374:43 */
  assign n285 = set_addr_to == 3'b010;
  /*# t80.vhd:375:37 */
  assign n287 = mcycle == 3'b001;
  /*# t80.vhd:375:52 */
  assign n289 = ir == 8'b11001011;
  /*# t80.vhd:375:45 */
  assign n290 = n289 & n287;
  /*# t80.vhd:374:50 */
  assign n291 = n285 | n290;
  /*# t80.vhd:376:37 */
  assign n293 = mcycle == 3'b001;
  /*# t80.vhd:376:52 */
  assign n295 = ir == 8'b00110110;
  /*# t80.vhd:376:45 */
  assign n296 = n295 & n293;
  /*# t80.vhd:375:66 */
  assign n297 = n291 | n296;
  /*# t80.vhd:373:67 */
  assign n298 = n297 & n283;
  /*# t80.vhd:373:28 */
  assign n299 = n298 ? 1'b1 : 1'b0;
  /*# t80.vhd:378:22 */
  assign n301 = exchangerp ? busb : n303;
  /*# t80.vhd:379:32 */
  assign n302 = ~save_alu_r;
  /*# t80.vhd:378:44 */
  assign n303 = n302 ? di_reg : alu_q;
  /*# t80.vhd:386:20 */
  assign n308 = ~reset_n;
  /*# t80.vhd:420:26 */
  assign n310 = dir[7:0]; // extract
  /*# t80.vhd:421:26 */
  assign n311 = dir[15:8]; // extract
  /*# t80.vhd:422:26 */
  assign n312 = dir[23:16]; // extract
  /*# t80.vhd:423:26 */
  assign n313 = dir[31:24]; // extract
  /*# t80.vhd:424:26 */
  assign n314 = dir[39:32]; // extract
  /*# t80.vhd:425:35 */
  assign n315 = dir[47:40]; // extract
  /*# t80.vhd:426:35 */
  assign n316 = dir[63:48]; // extract
  /*# t80.vhd:427:35 */
  assign n317 = dir[79:64]; // extract
  /*# t80.vhd:428:26 */
  assign n318 = dir[79:64]; // extract
  /*# t80.vhd:429:30 */
  assign n319 = dir[209:208]; // extract
  /*# t80.vhd:438:22 */
  assign n321 = imode != 2'b11;
  /*# t80.vhd:431:12 */
  assign n322 = n1030 ? imode : istatus;
  /*# t80.vhd:444:21 */
  assign n324 = iset == 2'b10;
  /*# t80.vhd:444:38 */
  assign n325 = alu_op[2]; // extract
  /*# t80.vhd:444:42 */
  assign n326 = ~n325;
  /*# t80.vhd:444:28 */
  assign n327 = n326 & n324;
  /*# t80.vhd:444:58 */
  assign n328 = alu_op[0]; // extract
  /*# t80.vhd:444:48 */
  assign n329 = n328 & n327;
  /*# t80.vhd:444:79 */
  assign n331 = mcycle == 3'b011;
  /*# t80.vhd:444:68 */
  assign n332 = n331 & n329;
  /*# t80.vhd:444:13 */
  assign n335 = n332 ? 1'b1 : 1'b0;
  /*# t80.vhd:450:24 */
  assign n337 = mcycle == 3'b001;
  /*# t80.vhd:450:42 */
  assign n338 = tstate[2]; // extract
  /*# t80.vhd:450:46 */
  assign n339 = ~n338;
  /*# t80.vhd:450:32 */
  assign n340 = n339 & n337;
  /*# t80.vhd:453:27 */
  assign n341 = {28'b0, tstate};  // uext
  /*# t80.vhd:453:27 */
  assign n343 = n341 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:453:31 */
  assign n344 = wait_n & n343;
  /*# t80.vhd:457:43 */
  assign n345 = r[6:0]; // extract
  /*# t80.vhd:457:56 */
  assign n347 = n345 + 7'b0000001;
  /*# t80.vhd:460:29 */
  assign n348 = ~jump;
  /*# t80.vhd:460:44 */
  assign n349 = ~call;
  /*# t80.vhd:460:35 */
  assign n350 = n349 & n348;
  /*# t80.vhd:460:63 */
  assign n351 = ~nmicycle;
  /*# t80.vhd:460:50 */
  assign n352 = n351 & n350;
  /*# t80.vhd:460:82 */
  assign n353 = ~intcycle;
  /*# t80.vhd:460:69 */
  assign n354 = n353 & n352;
  /*# t80.vhd:460:111 */
  assign n355 = halt_ff | halt;
  /*# t80.vhd:460:92 */
  assign n356 = ~n355;
  /*# t80.vhd:460:88 */
  assign n357 = n356 & n354;
  /*# t80.vhd:461:34 */
  assign n359 = pc + 16'b0000000000000001;
  /*# t80.vhd:453:17 */
  assign n360 = n402 ? n359 : pc;
  /*# t80.vhd:464:51 */
  assign n362 = istatus == 2'b01;
  /*# t80.vhd:464:39 */
  assign n363 = n362 & intcycle;
  /*# t80.vhd:466:72 */
  assign n365 = istatus == 2'b10;
  /*# t80.vhd:466:60 */
  assign n366 = n365 & intcycle;
  /*# t80.vhd:466:41 */
  assign n367 = halt_ff | n366;
  /*# t80.vhd:466:80 */
  assign n368 = n367 | nmicycle;
  /*# t80.vhd:466:21 */
  assign n370 = n368 ? 8'b00000000 : dinst;
  /*# t80.vhd:464:21 */
  assign n372 = n363 ? 8'b11111111 : n370;
  /*# t80.vhd:473:31 */
  assign n374 = prefix != 2'b00;
  /*# t80.vhd:474:35 */
  assign n376 = prefix == 2'b11;
  /*# t80.vhd:475:34 */
  assign n377 = ir[5]; // extract
  /*# t80.vhd:475:29 */
  assign n380 = n377 ? 2'b10 : 2'b01;
  /*# t80.vhd:481:39 */
  assign n382 = prefix == 2'b10;
  /*# t80.vhd:481:29 */
  assign n384 = n382 ? 2'b00 : xy_state;
  /*# t80.vhd:481:29 */
  assign n386 = n382 ? 1'b0 : xy_ind;
  /*# t80.vhd:474:25 */
  assign n388 = n376 ? 2'b00 : prefix;
  /*# t80.vhd:474:25 */
  assign n389 = n376 ? n380 : n384;
  /*# t80.vhd:474:25 */
  assign n390 = n376 ? xy_ind : n386;
  /*# t80.vhd:473:21 */
  assign n392 = n374 ? n388 : 2'b00;
  /*# t80.vhd:473:21 */
  assign n395 = n374 ? n389 : 2'b00;
  /*# t80.vhd:473:21 */
  assign n397 = n374 ? n390 : 1'b0;
  /*# t80.vhd:453:17 */
  assign n398 = {i, r};
  /*# t80.vhd:453:17 */
  assign n399 = n344 ? n398 : n1931;
  /*# t80.vhd:144:12 */
  assign n400 = r[6:0]; // extract
  /*# t80.vhd:450:13 */
  assign n401 = n755 ? n347 : n400;
  /*# t80.vhd:453:17 */
  assign n402 = n357 & n344;
  /*# t80.vhd:453:17 */
  assign n403 = n344 ? n372 : ir;
  /*# t80.vhd:453:17 */
  assign n404 = n344 ? n392 : iset;
  /*# t80.vhd:431:12 */
  assign n405 = n1031 ? n395 : xy_state;
  /*# t80.vhd:453:17 */
  assign n406 = n344 ? n397 : xy_ind;
  /*# t80.vhd:496:27 */
  assign n408 = mcycle == 3'b110;
  /*# t80.vhd:498:31 */
  assign n410 = prefix == 2'b01;
  /*# t80.vhd:496:17 */
  assign n412 = n413 ? 2'b01 : iset;
  /*# t80.vhd:496:17 */
  assign n413 = n410 & n408;
  /*# t80.vhd:496:17 */
  assign n415 = n408 ? 1'b1 : xy_ind;
  /*# t80.vhd:504:36 */
  assign n416 = i_bt | i_bc;
  /*# t80.vhd:504:44 */
  assign n417 = n416 | i_btr;
  /*# t80.vhd:504:58 */
  assign n418 = ~no_btr;
  /*# t80.vhd:504:54 */
  assign n419 = n417 & n418;
  /*# t80.vhd:507:76 */
  assign n420 = wz[7:0]; // extract
  /*# t80.vhd:509:86 */
  assign n421 = wz[7:0]; // extract
  /*# t80.vhd:514:38 */
  assign n422 = call | rstp;
  /*# t80.vhd:517:34 */
  assign n423 = mcycle == mcycles;
  /*# t80.vhd:517:44 */
  assign n424 = nmicycle & n423;
  /*# t80.vhd:520:34 */
  assign n426 = mcycle == 3'b011;
  /*# t80.vhd:520:42 */
  assign n427 = intcycle & n426;
  /*# t80.vhd:520:73 */
  assign n429 = istatus == 2'b10;
  /*# t80.vhd:520:61 */
  assign n430 = n429 & n427;
  /*# t80.vhd:522:76 */
  assign n431 = wz[7:0]; // extract
  /*# t80.vhd:524:86 */
  assign n432 = wz[7:0]; // extract
  /*# t80.vhd:528:41 */
  assign n434 = xy_state == 2'b00;
  /*# t80.vhd:530:42 */
  assign n436 = setwz == 2'b01;
  /*# t80.vhd:531:51 */
  assign n439 = regbusc + 16'b0000000000000001;
  /*# t80.vhd:528:29 */
  assign n440 = n443 ? n439 : wz;
  /*# t80.vhd:534:33 */
  assign n441 = nextis_xy_fetch ? pc : wz;
  /*# t80.vhd:528:29 */
  assign n442 = n434 ? regbusc : n441;
  /*# t80.vhd:528:29 */
  assign n443 = n436 & n434;
  /*# t80.vhd:527:25 */
  assign n445 = set_addr_to == 3'b010;
  /*# t80.vhd:551:76 */
  assign n446 = {acc, di_reg};
  /*# t80.vhd:551:86 */
  assign n449 = n446 + 16'b0000000000000001;
  /*# t80.vhd:540:25 */
  assign n451 = set_addr_to == 3'b100;
  /*# t80.vhd:552:25 */
  assign n453 = set_addr_to == 3'b101;
  /*# t80.vhd:561:82 */
  assign n455 = setwz == 2'b01;
  /*# t80.vhd:562:95 */
  assign n458 = regbusc + 16'b0000000000000001;
  /*# t80.vhd:561:73 */
  assign n459 = n455 ? n458 : wz;
  /*# t80.vhd:564:82 */
  assign n461 = setwz == 2'b10;
  /*# t80.vhd:565:106 */
  assign n462 = regbusc[7:0]; // extract
  /*# t80.vhd:565:119 */
  assign n465 = n462 + 8'b00000001;
  /*# t80.vhd:564:73 */
  assign n466 = {acc, n465};
  /*# t80.vhd:564:73 */
  assign n467 = n461 ? n466 : n459;
  /*# t80.vhd:554:25 */
  assign n469 = set_addr_to == 3'b000;
  /*# t80.vhd:571:74 */
  assign n471 = setwz == 2'b01;
  /*# t80.vhd:572:87 */
  assign n474 = regbusc + 16'b0000000000000001;
  /*# t80.vhd:571:65 */
  assign n475 = n471 ? n474 : wz;
  /*# t80.vhd:574:74 */
  assign n477 = setwz == 2'b10;
  /*# t80.vhd:575:98 */
  assign n478 = regbusc[7:0]; // extract
  /*# t80.vhd:575:111 */
  assign n481 = n478 + 8'b00000001;
  /*# t80.vhd:574:65 */
  assign n482 = {acc, n481};
  /*# t80.vhd:574:65 */
  assign n483 = n477 ? n482 : n475;
  /*# t80.vhd:569:25 */
  assign n485 = set_addr_to == 3'b001;
  /*# t80.vhd:580:108 */
  assign n487 = wz + 16'b0000000000000001;
  /*# t80.vhd:583:92 */
  assign n488 = wz[7:0]; // extract
  /*# t80.vhd:584:82 */
  assign n490 = setwz == 2'b01;
  /*# t80.vhd:585:99 */
  assign n491 = wz[7:0]; // extract
  /*# t80.vhd:585:95 */
  assign n492 = {di_reg, n491};
  /*# t80.vhd:585:113 */
  assign n495 = n492 + 16'b0000000000000001;
  /*# t80.vhd:584:73 */
  assign n496 = n490 ? n495 : wz;
  /*# t80.vhd:587:82 */
  assign n498 = setwz == 2'b10;
  /*# t80.vhd:588:101 */
  assign n499 = wz[7:0]; // extract
  /*# t80.vhd:588:114 */
  assign n502 = n499 + 8'b00000001;
  /*# t80.vhd:587:73 */
  assign n503 = {acc, n502};
  /*# t80.vhd:587:73 */
  assign n504 = n498 ? n503 : n496;
  /*# t80.vhd:579:29 */
  assign n505 = {di_reg, n488};
  /*# t80.vhd:579:29 */
  assign n506 = inc_wz ? n487 : n505;
  /*# t80.vhd:579:29 */
  assign n507 = inc_wz ? wz : n504;
  /*# t80.vhd:578:25 */
  assign n509 = set_addr_to == 3'b110;
  /*# t80.vhd:526:25 */
  assign n510 = {n509, n485, n469, n453, n451, n445};
  /*# t80.vhd:528:29 */
  assign n511 = n442[7:0]; // extract
  /*# t80.vhd:145:12 */
  assign n512 = sp[7:0]; // extract
  /*# t80.vhd:150:12 */
  assign n513 = regbusc[7:0]; // extract
  /*# t80.vhd:150:12 */
  assign n514 = regbusc[7:0]; // extract
  /*# t80.vhd:579:29 */
  assign n515 = n506[7:0]; // extract
  /*# t80.vhd:145:16 */
  assign n516 = pc[7:0]; // extract
  /*# t80.vhd:526:25 */
  always @*
    case (n510)
      6'b100000: n517 = n515;
      6'b010000: n517 = n514;
      6'b001000: n517 = n513;
      6'b000100: n517 = n512;
      6'b000010: n517 = di_reg;
      6'b000001: n517 = n511;
      default: n517 = n516;
    endcase
  /*# t80.vhd:528:29 */
  assign n518 = n442[15:8]; // extract
  /*# t80.vhd:145:12 */
  assign n519 = sp[15:8]; // extract
  /*# t80.vhd:150:12 */
  assign n520 = regbusc[15:8]; // extract
  /*# t80.vhd:150:12 */
  assign n521 = regbusc[15:8]; // extract
  /*# t80.vhd:579:29 */
  assign n522 = n506[15:8]; // extract
  /*# t80.vhd:145:16 */
  assign n523 = pc[15:8]; // extract
  /*# t80.vhd:526:25 */
  always @*
    case (n510)
      6'b100000: n524 = n522;
      6'b010000: n524 = n521;
      6'b001000: n524 = n520;
      6'b000100: n524 = n519;
      6'b000010: n524 = acc;
      6'b000001: n524 = n518;
      default: n524 = n523;
    endcase
  /*# t80.vhd:526:25 */
  always @*
    case (n510)
      6'b100000: n525 = n507;
      6'b010000: n525 = n483;
      6'b001000: n525 = n467;
      6'b000100: n525 = wz;
      6'b000010: n525 = n449;
      6'b000001: n525 = n440;
      default: n525 = wz;
    endcase
  /*# t80.vhd:520:21 */
  assign n526 = {n524, n517};
  /*# t80.vhd:520:21 */
  assign n527 = {i, n431};
  /*# t80.vhd:520:21 */
  assign n528 = n430 ? n527 : n526;
  /*# t80.vhd:520:21 */
  assign n529 = {i, n432};
  /*# t80.vhd:520:21 */
  assign n530 = n430 ? n529 : pc;
  /*# t80.vhd:520:21 */
  assign n531 = n430 ? wz : n525;
  /*# t80.vhd:517:21 */
  assign n533 = n424 ? 16'b0000000001100110 : n528;
  /*# t80.vhd:517:21 */
  assign n535 = n424 ? 16'b0000000001100110 : n530;
  /*# t80.vhd:517:21 */
  assign n536 = n424 ? wz : n531;
  /*# t80.vhd:514:21 */
  assign n537 = n422 ? wz : n533;
  /*# t80.vhd:514:21 */
  assign n538 = n422 ? wz : n535;
  /*# t80.vhd:514:21 */
  assign n539 = n422 ? wz : n536;
  /*# t80.vhd:511:21 */
  assign n540 = jumpxy ? regbusc : n537;
  /*# t80.vhd:511:21 */
  assign n541 = jumpxy ? regbusc : n538;
  /*# t80.vhd:511:21 */
  assign n542 = jumpxy ? wz : n539;
  /*# t80.vhd:505:21 */
  assign n543 = {di_reg, n420};
  /*# t80.vhd:505:21 */
  assign n544 = jump ? n543 : n540;
  /*# t80.vhd:505:21 */
  assign n545 = {di_reg, n421};
  /*# t80.vhd:505:21 */
  assign n546 = jump ? n545 : n541;
  /*# t80.vhd:511:21 */
  assign n547 = n542[7:0]; // extract
  /*# t80.vhd:161:12 */
  assign n548 = wz[7:0]; // extract
  /*# t80.vhd:505:21 */
  assign n549 = jump ? n548 : n547;
  /*# t80.vhd:511:21 */
  assign n550 = n542[15:8]; // extract
  /*# t80.vhd:505:21 */
  assign n551 = jump ? di_reg : n550;
  /*# t80.vhd:597:58 */
  assign n553 = setwz == 2'b11;
  /*# t80.vhd:161:12 */
  assign n554 = {n551, n549};
  /*# t80.vhd:597:49 */
  assign n555 = n553 ? id16 : n554;
  /*# t80.vhd:606:32 */
  assign n556 = ~acc;
  /*# t80.vhd:607:45 */
  assign n557 = acc[5]; // extract
  /*# t80.vhd:607:38 */
  assign n558 = ~n557;
  /*# t80.vhd:609:45 */
  assign n560 = acc[3]; // extract
  /*# t80.vhd:609:38 */
  assign n561 = ~n560;
  /*# t80.vhd:503:17 */
  assign n563 = n599 ? n556 : acc;
  /*# t80.vhd:604:21 */
  assign n564 = {n558, 1'b1, n561};
  /*# t80.vhd:141:17 */
  assign n565 = f[1]; // extract
  /*# t80.vhd:604:21 */
  assign n566 = i_cpl ? 1'b1 : n565;
  /*# t80.vhd:141:17 */
  assign n567 = f[5:3]; // extract
  /*# t80.vhd:604:21 */
  assign n568 = i_cpl ? n564 : n567;
  /*# t80.vhd:614:43 */
  assign n569 = f[0]; // extract
  /*# t80.vhd:614:38 */
  assign n570 = ~n569;
  /*# t80.vhd:615:39 */
  assign n571 = f[5]; // extract
  /*# t80.vhd:615:54 */
  assign n572 = acc[5]; // extract
  /*# t80.vhd:615:48 */
  assign n573 = n571 | n572;
  /*# t80.vhd:616:39 */
  assign n574 = f[0]; // extract
  /*# t80.vhd:617:39 */
  assign n575 = f[3]; // extract
  /*# t80.vhd:617:54 */
  assign n576 = acc[3]; // extract
  /*# t80.vhd:617:48 */
  assign n577 = n575 | n576;
  /*# t80.vhd:612:21 */
  assign n579 = {1'b0, n570};
  /*# t80.vhd:612:21 */
  assign n580 = {n573, n574, n577};
  /*# t80.vhd:141:17 */
  assign n581 = f[0]; // extract
  /*# t80.vhd:141:17 */
  assign n582 = {n566, n581};
  /*# t80.vhd:612:21 */
  assign n583 = i_ccf ? n579 : n582;
  /*# t80.vhd:612:21 */
  assign n584 = i_ccf ? n580 : n568;
  /*# t80.vhd:623:39 */
  assign n586 = f[5]; // extract
  /*# t80.vhd:623:54 */
  assign n587 = acc[5]; // extract
  /*# t80.vhd:623:48 */
  assign n588 = n586 | n587;
  /*# t80.vhd:625:39 */
  assign n590 = f[3]; // extract
  /*# t80.vhd:625:54 */
  assign n591 = acc[3]; // extract
  /*# t80.vhd:625:48 */
  assign n592 = n590 | n591;
  /*# t80.vhd:620:21 */
  assign n594 = {1'b0, 1'b1};
  /*# t80.vhd:620:21 */
  assign n595 = {n588, 1'b0, n592};
  /*# t80.vhd:620:21 */
  assign n596 = i_scf ? n594 : n583;
  /*# t80.vhd:620:21 */
  assign n597 = i_scf ? n595 : n584;
  /*# t80.vhd:503:17 */
  assign n598 = t_res ? n544 : n1931;
  /*# t80.vhd:503:17 */
  assign n599 = i_cpl & t_res;
  /*# t80.vhd:141:17 */
  assign n600 = f[1:0]; // extract
  /*# t80.vhd:503:17 */
  assign n601 = t_res ? n596 : n600;
  /*# t80.vhd:141:17 */
  assign n602 = f[5:3]; // extract
  /*# t80.vhd:503:17 */
  assign n603 = t_res ? n597 : n602;
  /*# t80.vhd:503:17 */
  assign n604 = t_res ? n546 : pc;
  /*# t80.vhd:503:17 */
  assign n605 = t_res ? n555 : wz;
  /*# t80.vhd:503:17 */
  assign n606 = t_res ? n419 : btr_r;
  /*# t80.vhd:503:17 */
  assign n608 = t_res ? alu_op : 4'b0000;
  /*# t80.vhd:503:17 */
  assign n610 = t_res ? save_alu : 1'b0;
  /*# t80.vhd:630:52 */
  assign n611 = {28'b0, tstate};  // uext
  /*# t80.vhd:630:52 */
  assign n613 = n611 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:630:56 */
  assign n614 = i_btr & n613;
  /*# t80.vhd:630:78 */
  assign n615 = ir[0]; // extract
  /*# t80.vhd:630:72 */
  assign n616 = n615 & n614;
  /*# t80.vhd:630:100 */
  assign n617 = {28'b0, tstate};  // uext
  /*# t80.vhd:630:100 */
  assign n619 = n617 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:630:104 */
  assign n620 = i_btr & n619;
  /*# t80.vhd:630:126 */
  assign n621 = ir[0]; // extract
  /*# t80.vhd:630:130 */
  assign n622 = ~n621;
  /*# t80.vhd:630:120 */
  assign n623 = n622 & n620;
  /*# t80.vhd:630:89 */
  assign n624 = n616 | n623;
  /*# t80.vhd:631:61 */
  assign n626 = {1'b0, di_reg};
  /*# t80.vhd:631:101 */
  assign n627 = id16[7:0]; // extract
  /*# t80.vhd:631:78 */
  assign n629 = {1'b0, n627};
  /*# t80.vhd:631:71 */
  assign n630 = n626 + n629;
  /*# t80.vhd:632:68 */
  assign n631 = di_reg[7]; // extract
  /*# t80.vhd:633:65 */
  assign n632 = n630[8]; // extract
  /*# t80.vhd:634:65 */
  assign n633 = n630[8]; // extract
  /*# t80.vhd:635:61 */
  assign n635 = n630 & 9'b000000111;
  /*# t80.vhd:635:86 */
  assign n637 = {1'b0, busa};
  /*# t80.vhd:635:78 */
  assign n638 = n635 ^ n637;
  /*# t80.vhd:636:70 */
  assign n639 = n638[0]; // extract
  /*# t80.vhd:636:81 */
  assign n640 = n638[1]; // extract
  /*# t80.vhd:636:74 */
  assign n641 = n639 ^ n640;
  /*# t80.vhd:636:92 */
  assign n642 = n638[2]; // extract
  /*# t80.vhd:636:85 */
  assign n643 = n641 ^ n642;
  /*# t80.vhd:636:103 */
  assign n644 = n638[3]; // extract
  /*# t80.vhd:636:96 */
  assign n645 = n643 ^ n644;
  /*# t80.vhd:636:114 */
  assign n646 = n638[4]; // extract
  /*# t80.vhd:636:107 */
  assign n647 = n645 ^ n646;
  /*# t80.vhd:636:125 */
  assign n648 = n638[5]; // extract
  /*# t80.vhd:636:118 */
  assign n649 = n647 ^ n648;
  /*# t80.vhd:636:136 */
  assign n650 = n638[6]; // extract
  /*# t80.vhd:636:129 */
  assign n651 = n649 ^ n650;
  /*# t80.vhd:636:147 */
  assign n652 = n638[7]; // extract
  /*# t80.vhd:636:140 */
  assign n653 = n651 ^ n652;
  /*# t80.vhd:636:62 */
  assign n654 = ~n653;
  /*# t80.vhd:630:41 */
  assign n655 = {n654, n631, n632};
  /*# t80.vhd:141:17 */
  assign n656 = f[2]; // extract
  /*# t80.vhd:141:17 */
  assign n657 = {n656, n601};
  /*# t80.vhd:630:41 */
  assign n658 = n624 ? n655 : n657;
  /*# t80.vhd:141:17 */
  assign n659 = n603[1]; // extract
  /*# t80.vhd:630:41 */
  assign n660 = n624 ? n633 : n659;
  /*# t80.vhd:141:17 */
  assign n661 = n603[2]; // extract
  /*# t80.vhd:141:17 */
  assign n662 = n603[0]; // extract
  /*# t80.vhd:639:27 */
  assign n664 = {28'b0, tstate};  // uext
  /*# t80.vhd:639:27 */
  assign n666 = n664 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:639:31 */
  assign n667 = wait_n & n666;
  /*# t80.vhd:640:29 */
  assign n669 = iset == 2'b01;
  /*# t80.vhd:640:47 */
  assign n671 = mcycle == 3'b111;
  /*# t80.vhd:640:36 */
  assign n672 = n671 & n669;
  /*# t80.vhd:639:17 */
  assign n673 = n694 ? dinst : ir;
  /*# t80.vhd:644:51 */
  assign n674 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:644:51 */
  assign n675 = pc + n674;
  /*# t80.vhd:645:91 */
  assign n676 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:645:91 */
  assign n677 = pc + n676;
  /*# t80.vhd:647:34 */
  assign n679 = pc + 16'b0000000000000001;
  /*# t80.vhd:646:21 */
  assign n680 = inc_pc ? n679 : n604;
  /*# t80.vhd:643:21 */
  assign n681 = jumpe ? n675 : n680;
  /*# t80.vhd:643:21 */
  assign n682 = jumpe ? n677 : n605;
  /*# t80.vhd:650:34 */
  assign n684 = pc - 16'b0000000000000010;
  /*# t80.vhd:649:21 */
  assign n685 = btr_r ? n684 : n681;
  /*# t80.vhd:654:77 */
  assign n686 = ir[5:3]; // extract
  /*# t80.vhd:161:12 */
  assign n688 = n687[15:6]; // extract
  /*# t80.vhd:161:12 */
  assign n689 = n687[2:0]; // extract
  /*# t80.vhd:652:21 */
  assign n690 = {n688, n686, n689};
  /*# t80.vhd:652:21 */
  assign n691 = rstp ? n690 : n682;
  /*# t80.vhd:639:17 */
  assign n692 = n667 ? n685 : n604;
  /*# t80.vhd:639:17 */
  assign n693 = n667 ? n691 : n605;
  /*# t80.vhd:639:17 */
  assign n694 = n672 & n667;
  /*# t80.vhd:657:27 */
  assign n695 = {28'b0, tstate};  // uext
  /*# t80.vhd:657:27 */
  assign n697 = n695 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:657:42 */
  assign n699 = mcycle == 3'b110;
  /*# t80.vhd:657:31 */
  assign n700 = n699 & n697;
  /*# t80.vhd:658:88 */
  assign n701 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:658:88 */
  assign n702 = regbusc + n701;
  /*# t80.vhd:657:17 */
  assign n703 = n700 ? n702 : n693;
  /*# t80.vhd:661:51 */
  assign n705 = mcycle == 3'b011;
  /*# t80.vhd:661:70 */
  assign n706 = {28'b0, tstate};  // uext
  /*# t80.vhd:661:70 */
  assign n708 = n706 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:661:59 */
  assign n709 = n708 & n705;
  /*# t80.vhd:661:85 */
  assign n710 = ~no_btr;
  /*# t80.vhd:661:74 */
  assign n711 = n710 & n709;
  /*# t80.vhd:662:63 */
  assign n712 = i_bt | i_bc;
  /*# t80.vhd:663:83 */
  assign n715 = pc - 16'b0000000000000001;
  /*# t80.vhd:661:41 */
  assign n716 = n717 ? n715 : n703;
  /*# t80.vhd:661:41 */
  assign n717 = n712 & n711;
  /*# t80.vhd:667:28 */
  assign n718 = {28'b0, tstate};  // uext
  /*# t80.vhd:667:28 */
  assign n720 = n718 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:667:32 */
  assign n721 = wait_n & n720;
  /*# t80.vhd:667:61 */
  assign n722 = {28'b0, tstate};  // uext
  /*# t80.vhd:667:61 */
  assign n724 = n722 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:667:76 */
  assign n726 = mcycle == 3'b001;
  /*# t80.vhd:667:65 */
  assign n727 = n726 & n724;
  /*# t80.vhd:667:50 */
  assign n728 = n721 | n727;
  /*# t80.vhd:668:33 */
  assign n729 = incdec_16[2:0]; // extract
  /*# t80.vhd:668:46 */
  assign n731 = n729 == 3'b111;
  /*# t80.vhd:669:37 */
  assign n732 = incdec_16[3]; // extract
  /*# t80.vhd:670:38 */
  assign n734 = sp - 16'b0000000000000001;
  /*# t80.vhd:672:38 */
  assign n736 = sp + 16'b0000000000000001;
  /*# t80.vhd:669:25 */
  assign n737 = n732 ? n734 : n736;
  /*# t80.vhd:667:17 */
  assign n738 = n739 ? n737 : sp;
  /*# t80.vhd:667:17 */
  assign n739 = n731 & n728;
  /*# t80.vhd:677:17 */
  assign n740 = ldsphl ? regbusc : n738;
  /*# t80.vhd:680:17 */
  assign n741 = exchangeaf ? ap : n563;
  /*# t80.vhd:141:17 */
  assign n742 = f[7:6]; // extract
  /*# t80.vhd:141:17 */
  assign n743 = {n742, n661, n660, n662, n658};
  /*# t80.vhd:680:17 */
  assign n744 = exchangeaf ? fp : n743;
  /*# t80.vhd:680:17 */
  assign n745 = exchangeaf ? acc : ap;
  /*# t80.vhd:680:17 */
  assign n746 = exchangeaf ? f : fp;
  /*# t80.vhd:687:34 */
  assign n747 = ~alternate;
  /*# t80.vhd:686:17 */
  assign n748 = exchangers ? n747 : alternate;
  /*# t80.vhd:450:13 */
  assign n749 = n340 ? n399 : n598;
  /*# t80.vhd:450:13 */
  assign n750 = n340 ? acc : n741;
  /*# t80.vhd:450:13 */
  assign n751 = n340 ? f : n744;
  /*# t80.vhd:450:13 */
  assign n752 = n340 ? ap : n745;
  /*# t80.vhd:450:13 */
  assign n753 = n340 ? fp : n746;
  /*# t80.vhd:450:13 */
  assign n755 = n344 & n340;
  /*# t80.vhd:450:13 */
  assign n756 = n340 ? sp : n740;
  /*# t80.vhd:450:13 */
  assign n757 = n340 ? n360 : n692;
  /*# t80.vhd:450:13 */
  assign n758 = n340 ? alternate : n748;
  /*# t80.vhd:450:13 */
  assign n759 = n340 ? wz : n716;
  /*# t80.vhd:450:13 */
  assign n760 = n340 ? n403 : n673;
  /*# t80.vhd:450:13 */
  assign n761 = n340 ? n404 : n412;
  /*# t80.vhd:450:13 */
  assign n762 = n344 & n340;
  /*# t80.vhd:450:13 */
  assign n763 = n340 ? n406 : n415;
  /*# t80.vhd:450:13 */
  assign n764 = n340 ? btr_r : n606;
  /*# t80.vhd:450:13 */
  assign n766 = n340 ? 4'b0000 : n608;
  /*# t80.vhd:450:13 */
  assign n769 = n340 ? 1'b0 : n610;
  /*# t80.vhd:691:23 */
  assign n772 = {28'b0, tstate};  // uext
  /*# t80.vhd:691:23 */
  assign n774 = n772 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:161:12 */
  assign n775 = n759[7:0]; // extract
  /*# t80.vhd:692:17 */
  assign n776 = ldz ? di_reg : n775;
  /*# t80.vhd:161:12 */
  assign n777 = n759[15:8]; // extract
  /*# t80.vhd:695:17 */
  assign n778 = ldw ? di_reg : n777;
  /*# t80.vhd:699:30 */
  assign n779 = special_ld[2]; // extract
  /*# t80.vhd:700:36 */
  assign n780 = special_ld[1:0]; // extract
  /*# t80.vhd:704:71 */
  assign n781 = i[7]; // extract
  /*# t80.vhd:706:62 */
  assign n783 = i == 8'b00000000;
  /*# t80.vhd:706:57 */
  assign n786 = n783 ? 1'b1 : 1'b0;
  /*# t80.vhd:712:71 */
  assign n787 = i[5]; // extract
  /*# t80.vhd:714:71 */
  assign n789 = i[3]; // extract
  /*# t80.vhd:701:21 */
  assign n792 = n780 == 2'b00;
  /*# t80.vhd:721:71 */
  assign n793 = r[7]; // extract
  /*# t80.vhd:723:62 */
  assign n795 = r == 8'b00000000;
  /*# t80.vhd:723:57 */
  assign n798 = n795 ? 1'b1 : 1'b0;
  /*# t80.vhd:729:71 */
  assign n799 = r[5]; // extract
  /*# t80.vhd:731:71 */
  assign n801 = r[3]; // extract
  /*# t80.vhd:718:21 */
  assign n804 = n780 == 2'b01;
  /*# t80.vhd:734:21 */
  assign n806 = n780 == 2'b10;
  /*# t80.vhd:700:21 */
  assign n807 = {n806, n804, n792};
  /*# t80.vhd:700:21 */
  always @*
    case (n807)
      3'b100: n808 = n750;
      3'b010: n808 = r;
      3'b001: n808 = i;
      default: n808 = n750;
    endcase
  /*# t80.vhd:141:17 */
  assign n809 = n751[1]; // extract
  /*# t80.vhd:700:21 */
  always @*
    case (n807)
      3'b100: n810 = n809;
      3'b010: n810 = 1'b0;
      3'b001: n810 = 1'b0;
      default: n810 = n809;
    endcase
  /*# t80.vhd:141:17 */
  assign n811 = n751[2]; // extract
  /*# t80.vhd:700:21 */
  always @*
    case (n807)
      3'b100: n812 = n811;
      3'b010: n812 = inte_ff2;
      3'b001: n812 = inte_ff2;
      default: n812 = n811;
    endcase
  /*# t80.vhd:141:17 */
  assign n813 = n751[3]; // extract
  /*# t80.vhd:700:21 */
  always @*
    case (n807)
      3'b100: n814 = n813;
      3'b010: n814 = n801;
      3'b001: n814 = n789;
      default: n814 = n813;
    endcase
  /*# t80.vhd:141:17 */
  assign n815 = n751[4]; // extract
  /*# t80.vhd:700:21 */
  always @*
    case (n807)
      3'b100: n816 = n815;
      3'b010: n816 = 1'b0;
      3'b001: n816 = 1'b0;
      default: n816 = n815;
    endcase
  /*# t80.vhd:141:17 */
  assign n817 = n751[5]; // extract
  /*# t80.vhd:700:21 */
  always @*
    case (n807)
      3'b100: n818 = n817;
      3'b010: n818 = n799;
      3'b001: n818 = n787;
      default: n818 = n817;
    endcase
  /*# t80.vhd:141:17 */
  assign n819 = n751[6]; // extract
  /*# t80.vhd:700:21 */
  always @*
    case (n807)
      3'b100: n820 = n819;
      3'b010: n820 = n798;
      3'b001: n820 = n786;
      default: n820 = n819;
    endcase
  /*# t80.vhd:141:17 */
  assign n821 = n751[7]; // extract
  /*# t80.vhd:700:21 */
  always @*
    case (n807)
      3'b100: n822 = n821;
      3'b010: n822 = n793;
      3'b001: n822 = n781;
      default: n822 = n821;
    endcase
  /*# t80.vhd:700:21 */
  always @*
    case (n807)
      3'b100: n823 = acc;
      3'b010: n823 = i;
      3'b001: n823 = i;
      default: n823 = i;
    endcase
  /*# t80.vhd:144:12 */
  assign n824 = r[7]; // extract
  /*# t80.vhd:144:12 */
  assign n825 = {n824, n401};
  /*# t80.vhd:700:21 */
  always @*
    case (n807)
      3'b100: n826 = n825;
      3'b010: n826 = n825;
      3'b001: n826 = n825;
      default: n826 = acc;
    endcase
  /*# t80.vhd:691:13 */
  assign n827 = n835 ? n808 : n750;
  /*# t80.vhd:699:17 */
  assign n828 = {n822, n820, n818, n816, n814, n812, n810};
  /*# t80.vhd:141:17 */
  assign n829 = n751[7:1]; // extract
  /*# t80.vhd:691:13 */
  assign n830 = n837 ? n828 : n829;
  /*# t80.vhd:431:12 */
  assign n831 = n1021 ? n823 : i;
  /*# t80.vhd:144:12 */
  assign n832 = r[7]; // extract
  /*# t80.vhd:144:12 */
  assign n833 = {n832, n401};
  /*# t80.vhd:699:17 */
  assign n834 = n779 ? n826 : n833;
  /*# t80.vhd:691:13 */
  assign n835 = n779 & n774;
  /*# t80.vhd:691:13 */
  assign n837 = n779 & n774;
  /*# t80.vhd:141:17 */
  assign n838 = n751[0]; // extract
  /*# t80.vhd:691:13 */
  assign n839 = n779 & n774;
  /*# t80.vhd:144:12 */
  assign n840 = r[7]; // extract
  /*# t80.vhd:144:12 */
  assign n841 = {n840, n401};
  /*# t80.vhd:691:13 */
  assign n842 = n774 ? n834 : n841;
  /*# t80.vhd:691:13 */
  assign n843 = {n778, n776};
  /*# t80.vhd:691:13 */
  assign n844 = n774 ? n843 : n759;
  /*# t80.vhd:745:23 */
  assign n845 = {28'b0, tstate};  // uext
  /*# t80.vhd:745:23 */
  assign n847 = n845 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:745:41 */
  assign n848 = special_ld[2:1]; // extract
  /*# t80.vhd:745:54 */
  assign n850 = n848 == 2'b10;
  /*# t80.vhd:745:27 */
  assign n851 = n850 & n847;
  /*# t80.vhd:747:26 */
  assign n853 = mcycle == 3'b001;
  /*# t80.vhd:747:45 */
  assign n854 = {28'b0, tstate};  // uext
  /*# t80.vhd:747:45 */
  assign n856 = n854 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:747:34 */
  assign n857 = n856 & n853;
  /*# t80.vhd:748:35 */
  assign n858 = ldair & intcycle;
  /*# t80.vhd:748:51 */
  assign n860 = 1'b1 & n858;
  /*# t80.vhd:141:17 */
  assign n862 = n830[1]; // extract
  /*# t80.vhd:747:13 */
  assign n863 = n865 ? 1'b0 : n862;
  /*# t80.vhd:747:13 */
  assign n865 = n860 & n857;
  /*# t80.vhd:747:13 */
  assign n867 = n857 ? 1'b0 : ldair;
  /*# t80.vhd:141:17 */
  assign n868 = n830[1]; // extract
  /*# t80.vhd:745:13 */
  assign n869 = n851 ? n868 : n863;
  /*# t80.vhd:141:17 */
  assign n870 = n830[6:2]; // extract
  /*# t80.vhd:141:17 */
  assign n871 = n830[0]; // extract
  /*# t80.vhd:745:13 */
  assign n873 = n851 ? 1'b1 : n867;
  /*# t80.vhd:754:24 */
  assign n874 = ~i_djnz;
  /*# t80.vhd:754:30 */
  assign n875 = save_alu_r & n874;
  /*# t80.vhd:754:64 */
  assign n877 = alu_op_r == 4'b1001;
  /*# t80.vhd:754:52 */
  assign n878 = n875 | n877;
  /*# t80.vhd:763:43 */
  assign n879 = f_out[7:1]; // extract
  /*# t80.vhd:764:36 */
  assign n880 = ~preservec_r;
  /*# t80.vhd:765:43 */
  assign n881 = f_out[0]; // extract
  /*# t80.vhd:764:21 */
  assign n882 = n880 ? n881 : n838;
  /*# t80.vhd:754:13 */
  assign n883 = {n879, n882};
  /*# t80.vhd:141:17 */
  assign n884 = {n870, n869, n871, n838};
  /*# t80.vhd:754:13 */
  assign n885 = n878 ? n883 : n884;
  /*# t80.vhd:769:28 */
  assign n886 = i_inrc & t_res;
  /*# t80.vhd:772:60 */
  assign n889 = di_reg[3]; // extract
  /*# t80.vhd:773:60 */
  assign n890 = di_reg[5]; // extract
  /*# t80.vhd:774:39 */
  assign n892 = di_reg == 8'b00000000;
  /*# t80.vhd:774:17 */
  assign n895 = n892 ? 1'b1 : 1'b0;
  /*# t80.vhd:779:36 */
  assign n896 = di_reg[7]; // extract
  /*# t80.vhd:780:41 */
  assign n897 = di_reg[0]; // extract
  /*# t80.vhd:780:55 */
  assign n898 = di_reg[1]; // extract
  /*# t80.vhd:780:45 */
  assign n899 = n897 ^ n898;
  /*# t80.vhd:780:69 */
  assign n900 = di_reg[2]; // extract
  /*# t80.vhd:780:59 */
  assign n901 = n899 ^ n900;
  /*# t80.vhd:780:83 */
  assign n902 = di_reg[3]; // extract
  /*# t80.vhd:780:73 */
  assign n903 = n901 ^ n902;
  /*# t80.vhd:781:27 */
  assign n904 = di_reg[4]; // extract
  /*# t80.vhd:780:87 */
  assign n905 = n903 ^ n904;
  /*# t80.vhd:781:41 */
  assign n906 = di_reg[5]; // extract
  /*# t80.vhd:781:31 */
  assign n907 = n905 ^ n906;
  /*# t80.vhd:781:55 */
  assign n908 = di_reg[6]; // extract
  /*# t80.vhd:781:45 */
  assign n909 = n907 ^ n908;
  /*# t80.vhd:781:69 */
  assign n910 = di_reg[7]; // extract
  /*# t80.vhd:781:59 */
  assign n911 = n909 ^ n910;
  /*# t80.vhd:780:30 */
  assign n912 = ~n911;
  /*# t80.vhd:769:13 */
  assign n913 = {n896, n895, n890, 1'b0, n889, n912, 1'b0};
  /*# t80.vhd:141:17 */
  assign n914 = n885[7:1]; // extract
  /*# t80.vhd:769:13 */
  assign n915 = n886 ? n913 : n914;
  /*# t80.vhd:141:17 */
  assign n916 = n885[0]; // extract
  /*# t80.vhd:784:23 */
  assign n917 = {28'b0, tstate};  // uext
  /*# t80.vhd:784:23 */
  assign n919 = n917 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:784:44 */
  assign n920 = ~auto_wait_t1;
  /*# t80.vhd:784:27 */
  assign n921 = n920 & n919;
  /*# t80.vhd:786:57 */
  assign n922 = i_rld | i_rrd;
  /*# t80.vhd:787:50 */
  assign n923 = ~i_rxdd;
  /*# t80.vhd:787:41 */
  assign n924 = n923 ? busb : n1932;
  /*# t80.vhd:791:43 */
  assign n925 = busa[3:0]; // extract
  /*# t80.vhd:792:43 */
  assign n926 = busb[3:0]; // extract
  /*# t80.vhd:790:17 */
  assign n927 = {n926, n925};
  /*# t80.vhd:790:17 */
  assign n928 = i_rld ? n927 : n924;
  /*# t80.vhd:795:43 */
  assign n929 = busb[7:4]; // extract
  /*# t80.vhd:796:43 */
  assign n930 = busa[3:0]; // extract
  /*# t80.vhd:794:17 */
  assign n931 = {n930, n929};
  /*# t80.vhd:794:17 */
  assign n932 = i_rrd ? n931 : n928;
  /*# t80.vhd:784:13 */
  assign n933 = n921 ? n932 : n1932;
  /*# t80.vhd:431:12 */
  assign n934 = n1041 ? n922 : i_rxdd;
  /*# t80.vhd:803:17 */
  assign n937 = {1'b1, 4'b0111};
  /*# t80.vhd:204:12 */
  assign n938 = {read_to_reg, set_busa_to};
  /*# t80.vhd:803:17 */
  assign n939 = read_to_acc ? n937 : n938;
  /*# t80.vhd:800:13 */
  assign n941 = t_res ? n939 : 5'b00000;
  /*# t80.vhd:809:23 */
  assign n943 = {28'b0, tstate};  // uext
  /*# t80.vhd:809:23 */
  assign n945 = n943 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:809:27 */
  assign n946 = i_bt & n945;
  /*# t80.vhd:810:35 */
  assign n947 = alu_q[3]; // extract
  /*# t80.vhd:811:35 */
  assign n948 = alu_q[1]; // extract
  /*# t80.vhd:809:13 */
  assign n951 = {n948, 1'b0, n947};
  /*# t80.vhd:141:17 */
  assign n952 = n915[0]; // extract
  /*# t80.vhd:809:13 */
  assign n953 = n946 ? 1'b0 : n952;
  /*# t80.vhd:141:17 */
  assign n954 = n915[4:2]; // extract
  /*# t80.vhd:809:13 */
  assign n955 = n946 ? n951 : n954;
  /*# t80.vhd:141:17 */
  assign n957 = n915[6:5]; // extract
  /*# t80.vhd:141:17 */
  assign n958 = n915[1]; // extract
  /*# t80.vhd:815:43 */
  assign n959 = {28'b0, tstate};  // uext
  /*# t80.vhd:815:43 */
  assign n961 = n959 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:815:47 */
  assign n962 = i_bc & n961;
  /*# t80.vhd:816:72 */
  assign n963 = f_out[4]; // extract
  /*# t80.vhd:816:65 */
  assign n965 = {7'b0000000, n963};
  /*# t80.vhd:816:52 */
  assign n966 = alu_q - n965;
  /*# t80.vhd:817:55 */
  assign n967 = n966[3]; // extract
  /*# t80.vhd:818:55 */
  assign n968 = n966[1]; // extract
  /*# t80.vhd:141:17 */
  assign n969 = n955[0]; // extract
  /*# t80.vhd:815:33 */
  assign n970 = n962 ? n967 : n969;
  /*# t80.vhd:141:17 */
  assign n971 = n955[2]; // extract
  /*# t80.vhd:815:33 */
  assign n972 = n962 ? n968 : n971;
  /*# t80.vhd:141:17 */
  assign n974 = n955[1]; // extract
  /*# t80.vhd:820:27 */
  assign n976 = i_bc | i_bt;
  /*# t80.vhd:820:13 */
  assign n977 = n976 ? incdecz : n958;
  /*# t80.vhd:824:24 */
  assign n978 = {28'b0, tstate};  // uext
  /*# t80.vhd:824:24 */
  assign n980 = n978 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:824:43 */
  assign n981 = ~save_alu_r;
  /*# t80.vhd:824:28 */
  assign n982 = n981 & n980;
  /*# t80.vhd:824:66 */
  assign n983 = ~auto_wait_t1;
  /*# t80.vhd:824:49 */
  assign n984 = n983 & n982;
  /*# t80.vhd:825:48 */
  assign n986 = alu_op_r != 4'b0111;
  /*# t80.vhd:825:35 */
  assign n987 = n986 & save_alu_r;
  /*# t80.vhd:824:73 */
  assign n988 = n984 | n987;
  /*# t80.vhd:827:17 */
  assign n990 = read_to_reg_r == 5'b10111;
  /*# t80.vhd:829:17 */
  assign n992 = read_to_reg_r == 5'b10110;
  /*# t80.vhd:831:17 */
  assign n994 = read_to_reg_r == 5'b11000;
  /*# t80.vhd:833:17 */
  assign n996 = read_to_reg_r == 5'b11001;
  /*# t80.vhd:835:17 */
  assign n998 = read_to_reg_r == 5'b11011;
  /*# t80.vhd:826:17 */
  assign n999 = {n998, n996, n994, n992, n990};
  /*# t80.vhd:826:17 */
  always @*
    case (n999)
      5'b10000: n1000 = n933;
      5'b01000: n1000 = n933;
      5'b00100: n1000 = n933;
      5'b00010: n1000 = save_mux;
      5'b00001: n1000 = n933;
      default: n1000 = n933;
    endcase
  /*# t80.vhd:826:17 */
  always @*
    case (n999)
      5'b10000: n1001 = n827;
      5'b01000: n1001 = n827;
      5'b00100: n1001 = n827;
      5'b00010: n1001 = n827;
      5'b00001: n1001 = save_mux;
      default: n1001 = n827;
    endcase
  /*# t80.vhd:141:17 */
  assign n1002 = {n957, n972, n974, n970, n977, n953, n916};
  /*# t80.vhd:826:17 */
  always @*
    case (n999)
      5'b10000: n1003 = save_mux;
      5'b01000: n1003 = n1002;
      5'b00100: n1003 = n1002;
      5'b00010: n1003 = n1002;
      5'b00001: n1003 = n1002;
      default: n1003 = n1002;
    endcase
  /*# t80.vhd:145:12 */
  assign n1004 = n756[7:0]; // extract
  /*# t80.vhd:826:17 */
  always @*
    case (n999)
      5'b10000: n1005 = n1004;
      5'b01000: n1005 = n1004;
      5'b00100: n1005 = save_mux;
      5'b00010: n1005 = n1004;
      5'b00001: n1005 = n1004;
      default: n1005 = n1004;
    endcase
  /*# t80.vhd:145:12 */
  assign n1006 = n756[15:8]; // extract
  /*# t80.vhd:826:17 */
  always @*
    case (n999)
      5'b10000: n1007 = n1006;
      5'b01000: n1007 = save_mux;
      5'b00100: n1007 = n1006;
      5'b00010: n1007 = n1006;
      5'b00001: n1007 = n1006;
      default: n1007 = n1006;
    endcase
  /*# t80.vhd:839:17 */
  assign n1008 = xybit_undoc ? alu_q : n1000;
  /*# t80.vhd:824:13 */
  assign n1009 = n988 ? n1008 : n933;
  /*# t80.vhd:824:13 */
  assign n1010 = n988 ? n1001 : n827;
  /*# t80.vhd:141:17 */
  assign n1011 = {n957, n972, n974, n970, n977, n953, n916};
  /*# t80.vhd:824:13 */
  assign n1012 = n988 ? n1003 : n1011;
  /*# t80.vhd:824:13 */
  assign n1013 = {n1007, n1005};
  /*# t80.vhd:824:13 */
  assign n1014 = n988 ? n1013 : n756;
  /*# t80.vhd:431:12 */
  assign n1015 = clken ? n749 : n1931;
  /*# t80.vhd:431:12 */
  assign n1016 = clken ? n1009 : n1932;
  /*# t80.vhd:431:12 */
  assign n1017 = clken ? n1010 : acc;
  /*# t80.vhd:431:12 */
  assign n1018 = clken ? n1012 : f;
  /*# t80.vhd:431:12 */
  assign n1019 = clken ? n752 : ap;
  /*# t80.vhd:431:12 */
  assign n1020 = clken ? n753 : fp;
  /*# t80.vhd:431:12 */
  assign n1021 = n839 & clken;
  /*# t80.vhd:431:12 */
  assign n1022 = clken ? n842 : r;
  /*# t80.vhd:431:12 */
  assign n1023 = clken ? n1014 : sp;
  /*# t80.vhd:431:12 */
  assign n1024 = clken ? n757 : pc;
  /*# t80.vhd:431:12 */
  assign n1025 = clken ? n758 : alternate;
  /*# t80.vhd:431:12 */
  assign n1026 = clken ? n844 : wz;
  /*# t80.vhd:431:12 */
  assign n1027 = clken ? n760 : ir;
  /*# t80.vhd:431:12 */
  assign n1028 = clken ? n761 : iset;
  /*# t80.vhd:431:12 */
  assign n1029 = clken ? n873 : ldair;
  /*# t80.vhd:431:12 */
  assign n1030 = n321 & clken;
  /*# t80.vhd:431:12 */
  assign n1031 = n762 & clken;
  /*# t80.vhd:431:12 */
  assign n1032 = clken ? n763 : xy_ind;
  /*# t80.vhd:431:12 */
  assign n1033 = clken ? n764 : btr_r;
  /*# t80.vhd:431:12 */
  assign n1034 = clken ? n941 : read_to_reg_r;
  /*# t80.vhd:431:12 */
  assign n1035 = clken ? arith16 : arith16_r;
  /*# t80.vhd:431:12 */
  assign n1036 = clken ? n335 : z16_r;
  /*# t80.vhd:431:12 */
  assign n1037 = clken ? n766 : alu_op_r;
  /*# t80.vhd:431:12 */
  assign n1038 = clken ? n769 : save_alu_r;
  /*# t80.vhd:431:12 */
  assign n1039 = clken ? preservec : preservec_r;
  /*# t80.vhd:431:12 */
  assign n1040 = clken ? mcycles_d : mcycles;
  /*# t80.vhd:431:12 */
  assign n1041 = n921 & clken;
  /*# t80.vhd:419:12 */
  assign n1044 = dirset ? n318 : n1015;
  /*# t80.vhd:419:12 */
  assign n1045 = dirset ? n1932 : n1016;
  /*# t80.vhd:419:12 */
  assign n1046 = dirset ? n310 : n1017;
  /*# t80.vhd:419:12 */
  assign n1047 = dirset ? n311 : n1018;
  /*# t80.vhd:419:12 */
  assign n1048 = dirset ? n312 : n1019;
  /*# t80.vhd:419:12 */
  assign n1049 = dirset ? n313 : n1020;
  /*# t80.vhd:419:12 */
  assign n1050 = dirset ? n314 : n831;
  /*# t80.vhd:419:12 */
  assign n1051 = dirset ? n315 : n1022;
  /*# t80.vhd:419:12 */
  assign n1052 = dirset ? n316 : n1023;
  /*# t80.vhd:419:12 */
  assign n1053 = dirset ? n317 : n1024;
  /*# t80.vhd:419:12 */
  assign n1054 = dirset ? alternate : n1025;
  /*# t80.vhd:419:12 */
  assign n1055 = dirset ? wz : n1026;
  /*# t80.vhd:419:12 */
  assign n1056 = dirset ? ir : n1027;
  /*# t80.vhd:419:12 */
  assign n1057 = dirset ? iset : n1028;
  /*# t80.vhd:419:12 */
  assign n1058 = dirset ? ldair : n1029;
  /*# t80.vhd:419:12 */
  assign n1059 = dirset ? n319 : n322;
  /*# t80.vhd:419:12 */
  assign n1060 = dirset ? xy_state : n405;
  /*# t80.vhd:419:12 */
  assign n1061 = dirset ? xy_ind : n1032;
  /*# t80.vhd:419:12 */
  assign n1062 = dirset ? btr_r : n1033;
  /*# t80.vhd:419:12 */
  assign n1063 = dirset ? read_to_reg_r : n1034;
  /*# t80.vhd:419:12 */
  assign n1064 = dirset ? arith16_r : n1035;
  /*# t80.vhd:419:12 */
  assign n1065 = dirset ? z16_r : n1036;
  /*# t80.vhd:419:12 */
  assign n1066 = dirset ? alu_op_r : n1037;
  /*# t80.vhd:419:12 */
  assign n1067 = dirset ? save_alu_r : n1038;
  /*# t80.vhd:419:12 */
  assign n1068 = dirset ? preservec_r : n1039;
  /*# t80.vhd:419:12 */
  assign n1069 = dirset ? mcycles : n1040;
  /*# t80.vhd:419:12 */
  assign n1070 = dirset ? i_rxdd : n934;
  /*# t80.vhd:858:94 */
  assign n1161 = mulu_prod32[3:0]; // extract
  /*# t80.vhd:858:73 */
  assign n1162 = {4'b0, mulu_fakt1};  // uext
  /*# t80.vhd:858:73 */
  assign n1163 = {16'b0, n1161};  // uext
  /*# t80.vhd:858:73 */
  assign n1164 = n1162 * n1163; // umul
  /*# t80.vhd:858:136 */
  assign n1165 = mulu_prod32[31:16]; // extract
  /*# t80.vhd:858:124 */
  assign n1167 = {4'b0000, n1165};
  /*# t80.vhd:858:108 */
  assign n1168 = n1164 + n1167;
  /*# t80.vhd:859:45 */
  assign n1169 = mulu_prod32[15:4]; // extract
  /*# t80.vhd:869:39 */
  assign n1174 = set_busb_to[0]; // extract
  /*# t80.vhd:870:63 */
  assign n1175 = regbusb[7:0]; // extract
  /*# t80.vhd:872:63 */
  assign n1176 = regbusb[15:8]; // extract
  /*# t80.vhd:869:25 */
  assign n1177 = n1174 ? n1175 : n1176;
  /*# t80.vhd:864:21 */
  assign n1179 = {16'b0000000000000000, regbusa};
  /*# t80.vhd:864:21 */
  assign n1180 = {16'b0000000000000000, 8'bX, acc};
  /*# t80.vhd:864:21 */
  assign n1181 = i_mulub ? n1180 : n1179;
  /*# t80.vhd:864:21 */
  assign n1182 = {n1177, 8'b00000000};
  /*# t80.vhd:864:21 */
  assign n1183 = i_mulub ? n1182 : regbusb;
  /*# t80.vhd:863:17 */
  assign n1184 = t_res ? n1181 : mulu_tmp;
  /*# t80.vhd:862:13 */
  assign n1187 = t_res & clken;
  /*# t80.vhd:897:54 */
  assign n1194 = set_busa_to[2:1]; // extract
  /*# t80.vhd:897:41 */
  assign n1195 = {alternate, n1194};
  /*# t80.vhd:898:27 */
  assign n1196 = ~xy_ind;
  /*# t80.vhd:898:46 */
  assign n1198 = xy_state != 2'b00;
  /*# t80.vhd:898:33 */
  assign n1199 = n1198 & n1196;
  /*# t80.vhd:898:69 */
  assign n1200 = set_busa_to[2:1]; // extract
  /*# t80.vhd:898:82 */
  assign n1202 = n1200 == 2'b10;
  /*# t80.vhd:898:54 */
  assign n1203 = n1202 & n1199;
  /*# t80.vhd:899:43 */
  assign n1204 = xy_state[1]; // extract
  /*# t80.vhd:899:47 */
  assign n1206 = {n1204, 2'b11};
  /*# t80.vhd:898:17 */
  assign n1207 = n1203 ? n1206 : n1195;
  /*# t80.vhd:903:54 */
  assign n1208 = set_busb_to[2:1]; // extract
  /*# t80.vhd:903:41 */
  assign n1209 = {alternate, n1208};
  /*# t80.vhd:904:27 */
  assign n1210 = ~xy_ind;
  /*# t80.vhd:904:46 */
  assign n1212 = xy_state != 2'b00;
  /*# t80.vhd:904:33 */
  assign n1213 = n1212 & n1210;
  /*# t80.vhd:904:69 */
  assign n1214 = set_busb_to[2:1]; // extract
  /*# t80.vhd:904:82 */
  assign n1216 = n1214 == 2'b10;
  /*# t80.vhd:904:54 */
  assign n1217 = n1216 & n1213;
  /*# t80.vhd:905:43 */
  assign n1218 = xy_state[1]; // extract
  /*# t80.vhd:905:47 */
  assign n1220 = {n1218, 2'b11};
  /*# t80.vhd:904:17 */
  assign n1221 = n1217 ? n1220 : n1209;
  /*# t80.vhd:909:52 */
  assign n1222 = set_addr_to[1:0]; // extract
  /*# t80.vhd:909:39 */
  assign n1223 = {alternate, n1222};
  /*# t80.vhd:911:34 */
  assign n1224 = jumpxy | ldsphl;
  /*# t80.vhd:912:43 */
  assign n1226 = {alternate, 2'b10};
  /*# t80.vhd:911:17 */
  assign n1227 = n1224 ? n1226 : n1223;
  /*# t80.vhd:914:35 */
  assign n1228 = jumpxy | ldsphl;
  /*# t80.vhd:914:65 */
  assign n1230 = xy_state != 2'b00;
  /*# t80.vhd:914:52 */
  assign n1231 = n1230 & n1228;
  /*# t80.vhd:914:85 */
  assign n1233 = mcycle == 3'b110;
  /*# t80.vhd:914:74 */
  assign n1234 = n1231 | n1233;
  /*# t80.vhd:915:41 */
  assign n1235 = xy_state[1]; // extract
  /*# t80.vhd:915:45 */
  assign n1237 = {n1235, 2'b11};
  /*# t80.vhd:914:17 */
  assign n1238 = n1234 ? n1237 : n1227;
  /*# t80.vhd:918:33 */
  assign n1239 = save_alu_r & i_djnz;
  /*# t80.vhd:918:54 */
  assign n1241 = 1'b1 & n1239;
  /*# t80.vhd:919:37 */
  assign n1242 = f_out[6]; // extract
  /*# t80.vhd:918:17 */
  assign n1243 = n1241 ? n1242 : incdecz;
  /*# t80.vhd:921:28 */
  assign n1244 = {28'b0, tstate};  // uext
  /*# t80.vhd:921:28 */
  assign n1246 = n1244 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:921:43 */
  assign n1247 = {28'b0, tstate};  // uext
  /*# t80.vhd:921:43 */
  assign n1249 = n1247 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:921:58 */
  assign n1251 = mcycle == 3'b001;
  /*# t80.vhd:921:47 */
  assign n1252 = n1251 & n1249;
  /*# t80.vhd:921:32 */
  assign n1253 = n1246 | n1252;
  /*# t80.vhd:921:81 */
  assign n1254 = incdec_16[2:0]; // extract
  /*# t80.vhd:921:94 */
  assign n1256 = n1254 == 3'b100;
  /*# t80.vhd:921:68 */
  assign n1257 = n1256 & n1253;
  /*# t80.vhd:922:29 */
  assign n1258 = {{16{id16[15]}}, id16}; // sext
  /*# t80.vhd:922:29 */
  assign n1260 = n1258 == 32'b00000000000000000000000000000000;
  /*# t80.vhd:922:21 */
  assign n1263 = n1260 ? 1'b0 : 1'b1;
  /*# t80.vhd:921:17 */
  assign n1264 = n1257 ? n1263 : n1243;
  /*# t80.vhd:937:21 */
  assign n1276 = xy_state[1]; // extract
  /*# t80.vhd:937:25 */
  assign n1278 = {n1276, 2'b11};
  /*# t80.vhd:937:45 */
  assign n1279 = {28'b0, tstate};  // uext
  /*# t80.vhd:937:45 */
  assign n1281 = n1279 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:938:25 */
  assign n1282 = {28'b0, tstate};  // uext
  /*# t80.vhd:938:25 */
  assign n1284 = n1282 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:938:40 */
  assign n1286 = mcycle == 3'b001;
  /*# t80.vhd:938:29 */
  assign n1287 = n1286 & n1284;
  /*# t80.vhd:938:61 */
  assign n1288 = incdec_16[2]; // extract
  /*# t80.vhd:938:48 */
  assign n1289 = n1288 & n1287;
  /*# t80.vhd:937:49 */
  assign n1290 = n1281 | n1289;
  /*# t80.vhd:938:86 */
  assign n1292 = xy_state != 2'b00;
  /*# t80.vhd:938:73 */
  assign n1293 = n1292 & n1290;
  /*# t80.vhd:938:107 */
  assign n1294 = incdec_16[1:0]; // extract
  /*# t80.vhd:938:120 */
  assign n1296 = n1294 == 2'b10;
  /*# t80.vhd:938:94 */
  assign n1297 = n1296 & n1293;
  /*# t80.vhd:937:32 */
  assign n1298 = n1297 ? n1278 : n1313;
  /*# t80.vhd:939:34 */
  assign n1299 = incdec_16[1:0]; // extract
  /*# t80.vhd:939:23 */
  assign n1300 = {alternate, n1299};
  /*# t80.vhd:939:60 */
  assign n1301 = {28'b0, tstate};  // uext
  /*# t80.vhd:939:60 */
  assign n1303 = n1301 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:940:25 */
  assign n1304 = {28'b0, tstate};  // uext
  /*# t80.vhd:940:25 */
  assign n1306 = n1304 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:940:40 */
  assign n1308 = mcycle == 3'b001;
  /*# t80.vhd:940:29 */
  assign n1309 = n1308 & n1306;
  /*# t80.vhd:940:61 */
  assign n1310 = incdec_16[2]; // extract
  /*# t80.vhd:940:48 */
  assign n1311 = n1310 & n1309;
  /*# t80.vhd:939:64 */
  assign n1312 = n1303 | n1311;
  /*# t80.vhd:938:127 */
  assign n1313 = n1312 ? n1300 : n1320;
  /*# t80.vhd:942:23 */
  assign n1315 = {alternate, 2'b10};
  /*# t80.vhd:942:63 */
  assign n1316 = {28'b0, tstate};  // uext
  /*# t80.vhd:942:63 */
  assign n1318 = n1316 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:942:52 */
  assign n1319 = n1318 & exchangedh;
  /*# t80.vhd:940:73 */
  assign n1320 = n1319 ? n1315 : n1328;
  /*# t80.vhd:943:23 */
  assign n1322 = {alternate, 2'b01};
  /*# t80.vhd:943:53 */
  assign n1323 = exchangedh | i_mulu;
  /*# t80.vhd:943:81 */
  assign n1324 = {28'b0, tstate};  // uext
  /*# t80.vhd:943:81 */
  assign n1326 = n1324 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:943:70 */
  assign n1327 = n1326 & n1323;
  /*# t80.vhd:942:67 */
  assign n1328 = n1327 ? n1322 : regaddra_r;
  /*# t80.vhd:949:23 */
  assign n1330 = {alternate, 2'b01};
  /*# t80.vhd:949:63 */
  assign n1331 = {28'b0, tstate};  // uext
  /*# t80.vhd:949:63 */
  assign n1333 = n1331 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:949:52 */
  assign n1334 = n1333 & exchangedh;
  /*# t80.vhd:949:30 */
  assign n1335 = n1334 ? n1330 : regaddrb_r;
  /*# t80.vhd:953:29 */
  assign n1337 = regbusa - 16'b0000000000000001;
  /*# t80.vhd:953:47 */
  assign n1338 = incdec_16[3]; // extract
  /*# t80.vhd:953:33 */
  assign n1339 = n1338 ? n1337 : n1341;
  /*# t80.vhd:954:29 */
  assign n1341 = regbusa + 16'b0000000000000001;
  /*# t80.vhd:961:20 */
  assign n1344 = {28'b0, tstate};  // uext
  /*# t80.vhd:961:20 */
  assign n1346 = n1344 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:961:39 */
  assign n1347 = ~save_alu_r;
  /*# t80.vhd:961:24 */
  assign n1348 = n1347 & n1346;
  /*# t80.vhd:961:62 */
  assign n1349 = ~auto_wait_t1;
  /*# t80.vhd:961:45 */
  assign n1350 = n1349 & n1348;
  /*# t80.vhd:962:44 */
  assign n1352 = alu_op_r != 4'b0111;
  /*# t80.vhd:962:31 */
  assign n1353 = n1352 & save_alu_r;
  /*# t80.vhd:961:69 */
  assign n1354 = n1350 | n1353;
  /*# t80.vhd:965:44 */
  assign n1355 = read_to_reg_r[0]; // extract
  /*# t80.vhd:965:27 */
  assign n1356 = ~n1355;
  /*# t80.vhd:966:40 */
  assign n1357 = read_to_reg_r[0]; // extract
  /*# t80.vhd:964:13 */
  assign n1359 = read_to_reg_r == 5'b10000;
  /*# t80.vhd:964:26 */
  assign n1361 = read_to_reg_r == 5'b10001;
  /*# t80.vhd:964:26 */
  assign n1362 = n1359 | n1361;
  /*# t80.vhd:964:36 */
  assign n1364 = read_to_reg_r == 5'b10010;
  /*# t80.vhd:964:36 */
  assign n1365 = n1362 | n1364;
  /*# t80.vhd:964:46 */
  assign n1367 = read_to_reg_r == 5'b10011;
  /*# t80.vhd:964:46 */
  assign n1368 = n1365 | n1367;
  /*# t80.vhd:964:56 */
  assign n1370 = read_to_reg_r == 5'b10100;
  /*# t80.vhd:964:56 */
  assign n1371 = n1368 | n1370;
  /*# t80.vhd:964:66 */
  assign n1373 = read_to_reg_r == 5'b10101;
  /*# t80.vhd:964:66 */
  assign n1374 = n1371 | n1373;
  /*# t80.vhd:963:13 */
  always @*
    case (n1374)
      1'b1: n1376 = n1356;
      default: n1376 = 1'b0;
    endcase
  /*# t80.vhd:963:13 */
  always @*
    case (n1374)
      1'b1: n1378 = n1357;
      default: n1378 = 1'b0;
    endcase
  /*# t80.vhd:961:9 */
  assign n1380 = n1354 ? n1376 : 1'b0;
  /*# t80.vhd:961:9 */
  assign n1383 = n1354 ? n1378 : 1'b0;
  /*# t80.vhd:971:52 */
  assign n1385 = {28'b0, tstate};  // uext
  /*# t80.vhd:971:52 */
  assign n1387 = n1385 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:971:42 */
  assign n1388 = t_res | n1387;
  /*# t80.vhd:971:25 */
  assign n1389 = n1388 & i_mulu;
  /*# t80.vhd:971:9 */
  assign n1391 = n1389 ? 1'b1 : n1380;
  /*# t80.vhd:971:9 */
  assign n1393 = n1389 ? 1'b1 : n1383;
  /*# t80.vhd:975:41 */
  assign n1394 = {28'b0, tstate};  // uext
  /*# t80.vhd:975:41 */
  assign n1396 = n1394 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:975:55 */
  assign n1397 = {28'b0, tstate};  // uext
  /*# t80.vhd:975:55 */
  assign n1399 = n1397 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:975:45 */
  assign n1400 = n1396 | n1399;
  /*# t80.vhd:975:29 */
  assign n1401 = n1400 & exchangedh;
  /*# t80.vhd:975:9 */
  assign n1403 = n1401 ? 1'b1 : n1391;
  /*# t80.vhd:975:9 */
  assign n1405 = n1401 ? 1'b1 : n1393;
  /*# t80.vhd:980:21 */
  assign n1406 = incdec_16[2]; // extract
  /*# t80.vhd:980:44 */
  assign n1407 = {28'b0, tstate};  // uext
  /*# t80.vhd:980:44 */
  assign n1409 = n1407 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:980:48 */
  assign n1410 = wait_n & n1409;
  /*# t80.vhd:980:76 */
  assign n1412 = mcycle != 3'b001;
  /*# t80.vhd:980:65 */
  assign n1413 = n1412 & n1410;
  /*# t80.vhd:980:97 */
  assign n1414 = {28'b0, tstate};  // uext
  /*# t80.vhd:980:97 */
  assign n1416 = n1414 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:980:112 */
  assign n1418 = mcycle == 3'b001;
  /*# t80.vhd:980:101 */
  assign n1419 = n1418 & n1416;
  /*# t80.vhd:980:86 */
  assign n1420 = n1413 | n1419;
  /*# t80.vhd:980:31 */
  assign n1421 = n1420 & n1406;
  /*# t80.vhd:981:27 */
  assign n1422 = incdec_16[1:0]; // extract
  /*# t80.vhd:982:13 */
  assign n1424 = n1422 == 2'b00;
  /*# t80.vhd:982:23 */
  assign n1426 = n1422 == 2'b01;
  /*# t80.vhd:982:23 */
  assign n1427 = n1424 | n1426;
  /*# t80.vhd:982:30 */
  assign n1429 = n1422 == 2'b10;
  /*# t80.vhd:982:30 */
  assign n1430 = n1427 | n1429;
  /*# t80.vhd:981:13 */
  always @*
    case (n1430)
      1'b1: n1432 = 1'b1;
      default: n1432 = n1403;
    endcase
  /*# t80.vhd:981:13 */
  always @*
    case (n1430)
      1'b1: n1434 = 1'b1;
      default: n1434 = n1405;
    endcase
  /*# t80.vhd:980:9 */
  assign n1435 = n1421 ? n1432 : n1403;
  /*# t80.vhd:980:9 */
  assign n1436 = n1421 ? n1434 : n1405;
  /*# t80.vhd:998:38 */
  assign n1440 = mulu_prod32[31:24]; // extract
  /*# t80.vhd:999:38 */
  assign n1441 = mulu_prod32[23:16]; // extract
  /*# t80.vhd:1001:35 */
  assign n1442 = mulu_tmp[15:8]; // extract
  /*# t80.vhd:1002:35 */
  assign n1443 = mulu_tmp[7:0]; // extract
  /*# t80.vhd:997:13 */
  assign n1444 = t_res ? n1440 : n1442;
  /*# t80.vhd:997:13 */
  assign n1445 = t_res ? n1441 : n1443;
  /*# t80.vhd:996:9 */
  assign n1446 = i_mulu ? n1444 : save_mux;
  /*# t80.vhd:996:9 */
  assign n1447 = i_mulu ? n1445 : save_mux;
  /*# t80.vhd:1006:40 */
  assign n1448 = {28'b0, tstate};  // uext
  /*# t80.vhd:1006:40 */
  assign n1450 = n1448 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1006:29 */
  assign n1451 = n1450 & exchangedh;
  /*# t80.vhd:1007:30 */
  assign n1452 = regbusb[15:8]; // extract
  /*# t80.vhd:1008:30 */
  assign n1453 = regbusb[7:0]; // extract
  /*# t80.vhd:1006:9 */
  assign n1454 = n1451 ? n1452 : n1446;
  /*# t80.vhd:1006:9 */
  assign n1455 = n1451 ? n1453 : n1447;
  /*# t80.vhd:1010:40 */
  assign n1456 = {28'b0, tstate};  // uext
  /*# t80.vhd:1010:40 */
  assign n1458 = n1456 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:1010:29 */
  assign n1459 = n1458 & exchangedh;
  /*# t80.vhd:1011:32 */
  assign n1460 = regbusa_r[15:8]; // extract
  /*# t80.vhd:1012:32 */
  assign n1461 = regbusa_r[7:0]; // extract
  /*# t80.vhd:1010:9 */
  assign n1462 = n1459 ? n1460 : n1454;
  /*# t80.vhd:1010:9 */
  assign n1463 = n1459 ? n1461 : n1455;
  /*# t80.vhd:1015:21 */
  assign n1464 = incdec_16[2]; // extract
  /*# t80.vhd:1015:44 */
  assign n1465 = {28'b0, tstate};  // uext
  /*# t80.vhd:1015:44 */
  assign n1467 = n1465 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1015:59 */
  assign n1469 = mcycle != 3'b001;
  /*# t80.vhd:1015:48 */
  assign n1470 = n1469 & n1467;
  /*# t80.vhd:1015:80 */
  assign n1471 = {28'b0, tstate};  // uext
  /*# t80.vhd:1015:80 */
  assign n1473 = n1471 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1015:95 */
  assign n1475 = mcycle == 3'b001;
  /*# t80.vhd:1015:84 */
  assign n1476 = n1475 & n1473;
  /*# t80.vhd:1015:69 */
  assign n1477 = n1470 | n1476;
  /*# t80.vhd:1015:31 */
  assign n1478 = n1477 & n1464;
  /*# t80.vhd:1016:44 */
  assign n1479 = id16[15:8]; // extract
  /*# t80.vhd:1017:44 */
  assign n1480 = id16[7:0]; // extract
  /*# t80.vhd:1015:9 */
  assign n1481 = n1478 ? n1479 : n1462;
  /*# t80.vhd:1015:9 */
  assign n1482 = n1478 ? n1480 : n1463;
  /*# t80.vhd:1021:9 */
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
    .dir(n1491),
    .doah(\regs.doah ),
    .doal(\regs.doal ),
    .dobh(\regs.dobh ),
    .dobl(\regs.dobl ),
    .doch(\regs.doch ),
    .docl(\regs.docl ),
    .dor(dor));
  /*# t80.vhd:1040:36 */
  assign n1491 = dir[207:80]; // extract
  /*# t80.vhd:1052:13 */
  assign n1496 = set_busb_to == 4'b0111;
  /*# t80.vhd:1055:31 */
  assign n1497 = set_busb_to[0]; // extract
  /*# t80.vhd:1056:36 */
  assign n1498 = regbusb[7:0]; // extract
  /*# t80.vhd:1058:36 */
  assign n1499 = regbusb[15:8]; // extract
  /*# t80.vhd:1055:17 */
  assign n1500 = n1497 ? n1498 : n1499;
  /*# t80.vhd:1054:13 */
  assign n1502 = set_busb_to == 4'b0000;
  /*# t80.vhd:1054:25 */
  assign n1504 = set_busb_to == 4'b0001;
  /*# t80.vhd:1054:25 */
  assign n1505 = n1502 | n1504;
  /*# t80.vhd:1054:34 */
  assign n1507 = set_busb_to == 4'b0010;
  /*# t80.vhd:1054:34 */
  assign n1508 = n1505 | n1507;
  /*# t80.vhd:1054:43 */
  assign n1510 = set_busb_to == 4'b0011;
  /*# t80.vhd:1054:43 */
  assign n1511 = n1508 | n1510;
  /*# t80.vhd:1054:52 */
  assign n1513 = set_busb_to == 4'b0100;
  /*# t80.vhd:1054:52 */
  assign n1514 = n1511 | n1513;
  /*# t80.vhd:1054:61 */
  assign n1516 = set_busb_to == 4'b0101;
  /*# t80.vhd:1054:61 */
  assign n1517 = n1514 | n1516;
  /*# t80.vhd:1060:13 */
  assign n1519 = set_busb_to == 4'b0110;
  /*# t80.vhd:1063:44 */
  assign n1520 = sp[7:0]; // extract
  /*# t80.vhd:1062:13 */
  assign n1522 = set_busb_to == 4'b1000;
  /*# t80.vhd:1065:44 */
  assign n1523 = sp[15:8]; // extract
  /*# t80.vhd:1064:13 */
  assign n1525 = set_busb_to == 4'b1001;
  /*# t80.vhd:1066:13 */
  assign n1527 = set_busb_to == 4'b1010;
  /*# t80.vhd:1068:13 */
  assign n1529 = set_busb_to == 4'b1011;
  /*# t80.vhd:1071:44 */
  assign n1530 = pc[7:0]; // extract
  /*# t80.vhd:1070:13 */
  assign n1532 = set_busb_to == 4'b1100;
  /*# t80.vhd:1073:44 */
  assign n1533 = pc[15:8]; // extract
  /*# t80.vhd:1072:13 */
  assign n1535 = set_busb_to == 4'b1101;
  /*# t80.vhd:1075:47 */
  assign n1537 = ir == 8'b01110001;
  /*# t80.vhd:1075:55 */
  assign n1538 = out0 & n1537;
  /*# t80.vhd:1075:41 */
  assign n1541 = n1538 ? 8'b11111111 : 8'b00000000;
  /*# t80.vhd:1074:13 */
  assign n1543 = set_busb_to == 4'b1110;
  /*# t80.vhd:1051:13 */
  assign n1544 = {n1543, n1535, n1532, n1529, n1527, n1525, n1522, n1519, n1517, n1496};
  /*# t80.vhd:1051:13 */
  always @*
    case (n1544)
      10'b1000000000: n1547 = n1541;
      10'b0100000000: n1547 = n1533;
      10'b0010000000: n1547 = n1530;
      10'b0001000000: n1547 = f;
      10'b0000100000: n1547 = 8'b00000001;
      10'b0000010000: n1547 = n1523;
      10'b0000001000: n1547 = n1520;
      10'b0000000100: n1547 = di_reg;
      10'b0000000010: n1547 = n1500;
      10'b0000000001: n1547 = acc;
      default: n1547 = 8'bX;
    endcase
  /*# t80.vhd:1085:13 */
  assign n1549 = set_busa_to == 4'b0111;
  /*# t80.vhd:1088:31 */
  assign n1550 = set_busa_to[0]; // extract
  /*# t80.vhd:1089:36 */
  assign n1551 = regbusa[7:0]; // extract
  /*# t80.vhd:1091:36 */
  assign n1552 = regbusa[15:8]; // extract
  /*# t80.vhd:1088:17 */
  assign n1553 = n1550 ? n1551 : n1552;
  /*# t80.vhd:1087:13 */
  assign n1555 = set_busa_to == 4'b0000;
  /*# t80.vhd:1087:25 */
  assign n1557 = set_busa_to == 4'b0001;
  /*# t80.vhd:1087:25 */
  assign n1558 = n1555 | n1557;
  /*# t80.vhd:1087:34 */
  assign n1560 = set_busa_to == 4'b0010;
  /*# t80.vhd:1087:34 */
  assign n1561 = n1558 | n1560;
  /*# t80.vhd:1087:43 */
  assign n1563 = set_busa_to == 4'b0011;
  /*# t80.vhd:1087:43 */
  assign n1564 = n1561 | n1563;
  /*# t80.vhd:1087:52 */
  assign n1566 = set_busa_to == 4'b0100;
  /*# t80.vhd:1087:52 */
  assign n1567 = n1564 | n1566;
  /*# t80.vhd:1087:61 */
  assign n1569 = set_busa_to == 4'b0101;
  /*# t80.vhd:1087:61 */
  assign n1570 = n1567 | n1569;
  /*# t80.vhd:1093:13 */
  assign n1572 = set_busa_to == 4'b0110;
  /*# t80.vhd:1096:44 */
  assign n1573 = sp[7:0]; // extract
  /*# t80.vhd:1095:13 */
  assign n1575 = set_busa_to == 4'b1000;
  /*# t80.vhd:1098:44 */
  assign n1576 = sp[15:8]; // extract
  /*# t80.vhd:1097:13 */
  assign n1578 = set_busa_to == 4'b1001;
  /*# t80.vhd:1099:13 */
  assign n1580 = set_busa_to == 4'b1010;
  /*# t80.vhd:1084:13 */
  assign n1581 = {n1580, n1578, n1575, n1572, n1570, n1549};
  /*# t80.vhd:1084:13 */
  always @*
    case (n1581)
      6'b100000: n1584 = 8'b00000000;
      6'b010000: n1584 = n1576;
      6'b001000: n1584 = n1573;
      6'b000100: n1584 = di_reg;
      6'b000010: n1584 = n1553;
      6'b000001: n1584 = acc;
      default: n1584 = 8'bX;
    endcase
  /*# t80.vhd:1104:13 */
  assign n1585 = xybit_undoc ? di_reg : n1547;
  /*# t80.vhd:1104:13 */
  assign n1586 = xybit_undoc ? di_reg : n1584;
  /*# t80.vhd:1119:20 */
  assign n1594 = ~reset_n;
  /*# t80.vhd:1122:35 */
  assign n1596 = ~dirset;
  /*# t80.vhd:1122:41 */
  assign n1597 = cen & n1596;
  /*# t80.vhd:1123:23 */
  assign n1599 = mcycle == 3'b001;
  /*# t80.vhd:1123:44 */
  assign n1600 = {28'b0, tstate};  // uext
  /*# t80.vhd:1123:44 */
  assign n1602 = n1600 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1123:49 */
  assign n1603 = wait_n & n1602;
  /*# t80.vhd:1123:77 */
  assign n1604 = {28'b0, tstate};  // uext
  /*# t80.vhd:1123:77 */
  assign n1606 = n1604 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1123:67 */
  assign n1607 = n1603 | n1606;
  /*# t80.vhd:1123:31 */
  assign n1608 = n1607 & n1599;
  /*# t80.vhd:1123:13 */
  assign n1611 = n1608 ? 1'b0 : 1'b1;
  /*# t80.vhd:1135:15 */
  assign n1617 = ~halt_ff;
  /*# t80.vhd:1136:16 */
  assign n1618 = ~busack;
  /*# t80.vhd:1137:19 */
  assign n1619 = ~intcycle;
  /*# t80.vhd:1148:26 */
  always @*
    n1620_oldnmi_n = n1992; // (isignal)
  initial
    n1620_oldnmi_n = 1'bX;
  /*# t80.vhd:1150:20 */
  assign n1623 = ~reset_n;
  /*# t80.vhd:1169:48 */
  assign n1625 = dir[211]; // extract
  /*# t80.vhd:1170:48 */
  assign n1626 = dir[210]; // extract
  /*# t80.vhd:1172:42 */
  assign n1627 = ~nmi_n;
  /*# t80.vhd:1172:48 */
  assign n1628 = n1620_oldnmi_n & n1627;
  /*# t80.vhd:1172:33 */
  assign n1630 = n1628 ? 1'b1 : nmi_s;
  /*# t80.vhd:1178:53 */
  assign n1631 = ~busrq_n;
  /*# t80.vhd:1184:43 */
  assign n1632 = auto_wait | iorq_i;
  /*# t80.vhd:1180:13 */
  assign n1634 = t_res ? 1'b0 : n1632;
  /*# t80.vhd:1180:13 */
  assign n1636 = t_res ? 1'b0 : auto_wait_t1;
  /*# t80.vhd:1186:40 */
  assign n1637 = ir[4]; // extract
  /*# t80.vhd:1186:34 */
  assign n1638 = ~n1637;
  /*# t80.vhd:1186:52 */
  assign n1639 = f[2]; // extract
  /*# t80.vhd:1186:47 */
  assign n1640 = ~n1639;
  /*# t80.vhd:1186:44 */
  assign n1641 = n1638 | n1640;
  /*# t80.vhd:1186:29 */
  assign n1642 = i_bt & n1641;
  /*# t80.vhd:1187:38 */
  assign n1643 = ir[4]; // extract
  /*# t80.vhd:1187:32 */
  assign n1644 = ~n1643;
  /*# t80.vhd:1187:46 */
  assign n1645 = f[6]; // extract
  /*# t80.vhd:1187:42 */
  assign n1646 = n1644 | n1645;
  /*# t80.vhd:1187:63 */
  assign n1647 = f[2]; // extract
  /*# t80.vhd:1187:58 */
  assign n1648 = ~n1647;
  /*# t80.vhd:1187:55 */
  assign n1649 = n1646 | n1648;
  /*# t80.vhd:1187:27 */
  assign n1650 = i_bc & n1649;
  /*# t80.vhd:1186:63 */
  assign n1651 = n1642 | n1650;
  /*# t80.vhd:1188:39 */
  assign n1652 = ir[4]; // extract
  /*# t80.vhd:1188:33 */
  assign n1653 = ~n1652;
  /*# t80.vhd:1188:47 */
  assign n1654 = f[6]; // extract
  /*# t80.vhd:1188:43 */
  assign n1655 = n1653 | n1654;
  /*# t80.vhd:1188:28 */
  assign n1656 = i_btr & n1655;
  /*# t80.vhd:1187:74 */
  assign n1657 = n1651 | n1656;
  /*# t80.vhd:1189:23 */
  assign n1658 = {28'b0, tstate};  // uext
  /*# t80.vhd:1189:23 */
  assign n1660 = n1658 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1190:17 */
  assign n1662 = setei ? 1'b1 : inte_ff1;
  /*# t80.vhd:1189:13 */
  assign n1664 = n1667 ? 1'b1 : inte_ff2;
  /*# t80.vhd:1194:17 */
  assign n1665 = i_retn ? inte_ff2 : n1662;
  /*# t80.vhd:1189:13 */
  assign n1666 = n1660 ? n1665 : inte_ff1;
  /*# t80.vhd:1189:13 */
  assign n1667 = setei & n1660;
  /*# t80.vhd:1198:23 */
  assign n1668 = {28'b0, tstate};  // uext
  /*# t80.vhd:1198:23 */
  assign n1670 = n1668 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1198:13 */
  assign n1672 = n1675 ? 1'b0 : n1666;
  /*# t80.vhd:1198:13 */
  assign n1674 = n1676 ? 1'b0 : n1664;
  /*# t80.vhd:1198:13 */
  assign n1675 = setdi & n1670;
  /*# t80.vhd:1198:13 */
  assign n1676 = setdi & n1670;
  /*# t80.vhd:1204:31 */
  assign n1677 = intcycle | nmicycle;
  /*# t80.vhd:1204:13 */
  assign n1679 = n1677 ? 1'b0 : halt_ff;
  /*# t80.vhd:1207:23 */
  assign n1681 = mcycle == 3'b001;
  /*# t80.vhd:1207:42 */
  assign n1682 = {28'b0, tstate};  // uext
  /*# t80.vhd:1207:42 */
  assign n1684 = n1682 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1207:31 */
  assign n1685 = n1684 & n1681;
  /*# t80.vhd:1207:46 */
  assign n1686 = wait_n & n1685;
  /*# t80.vhd:1207:13 */
  assign n1688 = n1686 ? 1'b1 : n1928;
  /*# t80.vhd:1210:31 */
  assign n1689 = busack & busreq_s;
  /*# t80.vhd:1213:27 */
  assign n1690 = {28'b0, tstate};  // uext
  /*# t80.vhd:1213:27 */
  assign n1692 = n1690 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1213:42 */
  assign n1693 = ~wait_n;
  /*# t80.vhd:1213:31 */
  assign n1694 = n1693 & n1692;
  /*# t80.vhd:1214:17 */
  assign n1696 = n1803 ? 1'b1 : n1679;
  /*# t80.vhd:1225:35 */
  assign n1698 = ir == 8'b00110110;
  /*# t80.vhd:1225:48 */
  assign n1700 = 1'b1 & n1698;
  /*# t80.vhd:1225:29 */
  assign n1702 = n1700 ? 3'b010 : mcycle;
  /*# t80.vhd:1228:79 */
  assign n1704 = mcycle == 3'b111;
  /*# t80.vhd:1228:88 */
  assign n1708 = n1704 | 1'b0;
  /*# t80.vhd:1229:77 */
  assign n1710 = pre_xy_f_m + 3'b001;
  /*# t80.vhd:1230:79 */
  assign n1711 = mcycle == mcycles;
  /*# t80.vhd:1230:90 */
  assign n1712 = n1711 | no_btr;
  /*# t80.vhd:1230:117 */
  assign n1714 = mcycle == 3'b010;
  /*# t80.vhd:1230:125 */
  assign n1715 = i_djnz & n1714;
  /*# t80.vhd:1230:142 */
  assign n1716 = incdecz & n1715;
  /*# t80.vhd:1230:106 */
  assign n1717 = n1712 | n1716;
  /*# t80.vhd:1235:55 */
  assign n1719 = prefix == 2'b00;
  /*# t80.vhd:1235:44 */
  assign n1720 = n1719 & nmi_s;
  /*# t80.vhd:1239:103 */
  assign n1721 = ~int_n;
  /*# t80.vhd:1239:94 */
  assign n1722 = n1721 & inte_ff1;
  /*# t80.vhd:1239:119 */
  assign n1724 = prefix == 2'b00;
  /*# t80.vhd:1239:108 */
  assign n1725 = n1724 & n1722;
  /*# t80.vhd:1239:136 */
  assign n1726 = ~setei;
  /*# t80.vhd:1239:126 */
  assign n1727 = n1726 & n1725;
  /*# t80.vhd:1239:73 */
  assign n1729 = n1727 ? 1'b0 : n1672;
  /*# t80.vhd:1239:73 */
  assign n1731 = n1727 ? 1'b0 : n1674;
  /*# t80.vhd:1239:73 */
  assign n1734 = n1727 ? 1'b1 : 1'b0;
  /*# t80.vhd:1235:29 */
  assign n1736 = n1720 ? 1'b0 : n1729;
  /*# t80.vhd:1235:29 */
  assign n1737 = n1720 ? n1674 : n1731;
  /*# t80.vhd:1230:65 */
  assign n1739 = n1755 ? 1'b0 : n1630;
  /*# t80.vhd:1235:29 */
  assign n1741 = n1720 ? 1'b0 : n1734;
  /*# t80.vhd:1235:29 */
  assign n1745 = n1720 ? 1'b1 : 1'b0;
  /*# t80.vhd:1245:73 */
  assign n1748 = mcycle + 3'b001;
  /*# t80.vhd:1230:65 */
  assign n1750 = n1717 ? 1'b0 : n1688;
  /*# t80.vhd:1230:65 */
  assign n1752 = n1717 ? 3'b001 : n1748;
  /*# t80.vhd:1230:65 */
  assign n1753 = n1717 ? n1736 : n1672;
  /*# t80.vhd:1230:65 */
  assign n1754 = n1717 ? n1737 : n1674;
  /*# t80.vhd:1230:65 */
  assign n1755 = n1720 & n1717;
  /*# t80.vhd:1230:65 */
  assign n1756 = n1717 ? n1741 : intcycle;
  /*# t80.vhd:1230:65 */
  assign n1757 = n1717 ? n1745 : nmicycle;
  /*# t80.vhd:1228:65 */
  assign n1758 = n1708 ? n1688 : n1750;
  /*# t80.vhd:1228:65 */
  assign n1759 = n1708 ? n1710 : n1752;
  /*# t80.vhd:1228:65 */
  assign n1760 = n1708 ? n1672 : n1753;
  /*# t80.vhd:1228:65 */
  assign n1761 = n1708 ? n1674 : n1754;
  /*# t80.vhd:1228:65 */
  assign n1762 = n1708 ? n1630 : n1739;
  /*# t80.vhd:1228:65 */
  assign n1763 = n1708 ? intcycle : n1756;
  /*# t80.vhd:1228:65 */
  assign n1764 = n1708 ? nmicycle : n1757;
  /*# t80.vhd:1222:25 */
  assign n1765 = nextis_xy_fetch ? n1688 : n1758;
  /*# t80.vhd:1222:25 */
  assign n1767 = nextis_xy_fetch ? 3'b110 : n1759;
  /*# t80.vhd:1222:25 */
  assign n1768 = nextis_xy_fetch ? n1672 : n1760;
  /*# t80.vhd:1222:25 */
  assign n1769 = nextis_xy_fetch ? n1674 : n1761;
  /*# t80.vhd:1222:25 */
  assign n1770 = nextis_xy_fetch ? n1630 : n1762;
  /*# t80.vhd:1222:25 */
  assign n1771 = nextis_xy_fetch ? n1702 : pre_xy_f_m;
  /*# t80.vhd:1222:25 */
  assign n1772 = nextis_xy_fetch ? intcycle : n1763;
  /*# t80.vhd:1222:25 */
  assign n1773 = nextis_xy_fetch ? nmicycle : n1764;
  /*# t80.vhd:1218:21 */
  assign n1774 = busreq_s ? n1688 : n1765;
  /*# t80.vhd:1218:21 */
  assign n1776 = busreq_s ? tstate : 3'b001;
  /*# t80.vhd:1218:21 */
  assign n1777 = busreq_s ? mcycle : n1767;
  /*# t80.vhd:1218:21 */
  assign n1778 = busreq_s ? n1672 : n1768;
  /*# t80.vhd:1218:21 */
  assign n1779 = busreq_s ? n1674 : n1769;
  /*# t80.vhd:1218:21 */
  assign n1782 = busreq_s ? 1'b1 : 1'b0;
  /*# t80.vhd:1218:21 */
  assign n1783 = busreq_s ? n1630 : n1770;
  /*# t80.vhd:1218:21 */
  assign n1784 = busreq_s ? pre_xy_f_m : n1771;
  /*# t80.vhd:1218:21 */
  assign n1785 = busreq_s ? intcycle : n1772;
  /*# t80.vhd:1218:21 */
  assign n1786 = busreq_s ? nmicycle : n1773;
  /*# t80.vhd:1249:58 */
  assign n1787 = ~auto_wait_t2;
  /*# t80.vhd:1249:41 */
  assign n1788 = n1787 & auto_wait;
  /*# t80.vhd:1250:37 */
  assign n1790 = iorq_i & 1'b1;
  /*# t80.vhd:1250:71 */
  assign n1791 = ~auto_wait_t1;
  /*# t80.vhd:1250:54 */
  assign n1792 = n1791 & n1790;
  /*# t80.vhd:1249:65 */
  assign n1793 = n1788 | n1792;
  /*# t80.vhd:1249:65 */
  assign n1794 = ~n1793;
  /*# t80.vhd:1251:42 */
  assign n1796 = tstate + 3'b001;
  /*# t80.vhd:1249:21 */
  assign n1797 = n1794 ? n1796 : tstate;
  /*# t80.vhd:1214:17 */
  assign n1798 = t_res ? n1774 : n1688;
  /*# t80.vhd:1214:17 */
  assign n1799 = t_res ? n1776 : n1797;
  /*# t80.vhd:1214:17 */
  assign n1800 = t_res ? n1777 : mcycle;
  /*# t80.vhd:1214:17 */
  assign n1801 = t_res ? n1778 : n1672;
  /*# t80.vhd:1214:17 */
  assign n1802 = t_res ? n1779 : n1674;
  /*# t80.vhd:1214:17 */
  assign n1803 = halt & t_res;
  /*# t80.vhd:1214:17 */
  assign n1805 = t_res ? n1782 : 1'b0;
  /*# t80.vhd:1214:17 */
  assign n1806 = t_res ? n1783 : n1630;
  /*# t80.vhd:1214:17 */
  assign n1807 = t_res ? n1784 : pre_xy_f_m;
  /*# t80.vhd:1214:17 */
  assign n1808 = t_res ? n1785 : intcycle;
  /*# t80.vhd:1214:17 */
  assign n1809 = t_res ? n1786 : nmicycle;
  /*# t80.vhd:1213:17 */
  assign n1810 = n1694 ? n1688 : n1798;
  /*# t80.vhd:1213:17 */
  assign n1811 = n1694 ? tstate : n1799;
  /*# t80.vhd:1213:17 */
  assign n1812 = n1694 ? mcycle : n1800;
  /*# t80.vhd:1213:17 */
  assign n1813 = n1694 ? n1672 : n1801;
  /*# t80.vhd:1213:17 */
  assign n1814 = n1694 ? n1674 : n1802;
  /*# t80.vhd:1213:17 */
  assign n1815 = n1694 ? n1679 : n1696;
  /*# t80.vhd:1213:17 */
  assign n1817 = n1694 ? 1'b0 : n1805;
  /*# t80.vhd:1213:17 */
  assign n1819 = n1694 ? n1630 : n1806;
  /*# t80.vhd:1213:17 */
  assign n1820 = n1694 ? pre_xy_f_m : n1807;
  /*# t80.vhd:1213:17 */
  assign n1821 = n1694 ? intcycle : n1808;
  /*# t80.vhd:1213:17 */
  assign n1822 = n1694 ? nmicycle : n1809;
  /*# t80.vhd:1210:13 */
  assign n1823 = n1689 ? n1688 : n1810;
  /*# t80.vhd:1210:13 */
  assign n1824 = n1689 ? tstate : n1811;
  /*# t80.vhd:1210:13 */
  assign n1825 = n1689 ? mcycle : n1812;
  /*# t80.vhd:1210:13 */
  assign n1826 = n1689 ? n1672 : n1813;
  /*# t80.vhd:1210:13 */
  assign n1827 = n1689 ? n1674 : n1814;
  /*# t80.vhd:1210:13 */
  assign n1828 = n1689 ? n1679 : n1815;
  /*# t80.vhd:1210:13 */
  assign n1829 = n1689 ? busack : n1817;
  /*# t80.vhd:1210:13 */
  assign n1830 = n1689 ? n1630 : n1819;
  /*# t80.vhd:1210:13 */
  assign n1831 = n1689 ? pre_xy_f_m : n1820;
  /*# t80.vhd:1210:13 */
  assign n1832 = n1689 ? intcycle : n1821;
  /*# t80.vhd:1210:13 */
  assign n1833 = n1689 ? nmicycle : n1822;
  /*# t80.vhd:1255:23 */
  assign n1834 = {28'b0, tstate};  // uext
  /*# t80.vhd:1255:23 */
  assign n1836 = n1834 == 31'b0000000000000000000000000000000;
  /*# t80.vhd:1255:13 */
  assign n1838 = n1836 ? 1'b0 : n1823;
  /*# t80.vhd:1177:13 */
  assign n1839 = cen ? n1838 : n1928;
  /*# t80.vhd:1177:13 */
  assign n1840 = cen ? n1824 : tstate;
  /*# t80.vhd:1177:13 */
  assign n1841 = cen ? n1825 : mcycle;
  /*# t80.vhd:1177:13 */
  assign n1842 = cen ? n1826 : inte_ff1;
  /*# t80.vhd:1177:13 */
  assign n1843 = cen ? n1827 : inte_ff2;
  /*# t80.vhd:1177:13 */
  assign n1844 = cen ? n1828 : halt_ff;
  /*# t80.vhd:1177:13 */
  assign n1845 = cen ? n1631 : busreq_s;
  /*# t80.vhd:1177:13 */
  assign n1846 = cen ? n1829 : busack;
  /*# t80.vhd:1177:13 */
  assign n1847 = cen ? n1830 : n1630;
  /*# t80.vhd:1177:13 */
  assign n1848 = cen ? n1831 : pre_xy_f_m;
  /*# t80.vhd:1177:13 */
  assign n1849 = cen ? n1657 : no_btr;
  /*# t80.vhd:1177:13 */
  assign n1850 = cen ? n1634 : auto_wait_t1;
  /*# t80.vhd:1177:13 */
  assign n1851 = cen ? n1636 : auto_wait_t2;
  /*# t80.vhd:1177:13 */
  assign n1852 = cen ? n1832 : intcycle;
  /*# t80.vhd:1177:13 */
  assign n1853 = cen ? n1833 : nmicycle;
  /*# t80.vhd:1168:25 */
  assign n1854 = dirset ? n1928 : n1839;
  /*# t80.vhd:1168:25 */
  assign n1855 = dirset ? tstate : n1840;
  /*# t80.vhd:1168:25 */
  assign n1856 = dirset ? mcycle : n1841;
  /*# t80.vhd:1168:25 */
  assign n1857 = dirset ? n1626 : n1842;
  /*# t80.vhd:1168:25 */
  assign n1858 = dirset ? n1625 : n1843;
  /*# t80.vhd:1168:25 */
  assign n1859 = dirset ? halt_ff : n1844;
  /*# t80.vhd:1168:25 */
  assign n1860 = dirset ? busreq_s : n1845;
  /*# t80.vhd:1168:25 */
  assign n1861 = dirset ? busack : n1846;
  /*# t80.vhd:1168:25 */
  assign n1862 = dirset ? nmi_s : n1847;
  /*# t80.vhd:1168:25 */
  assign n1863 = dirset ? pre_xy_f_m : n1848;
  /*# t80.vhd:1168:25 */
  assign n1864 = dirset ? no_btr : n1849;
  /*# t80.vhd:1168:25 */
  assign n1865 = dirset ? auto_wait_t1 : n1850;
  /*# t80.vhd:1168:25 */
  assign n1866 = dirset ? auto_wait_t2 : n1851;
  /*# t80.vhd:1168:25 */
  assign n1867 = dirset ? intcycle : n1852;
  /*# t80.vhd:1168:25 */
  assign n1868 = dirset ? nmicycle : n1853;
  /*# t80.vhd:1168:25 */
  assign n1869 = dirset ? n1620_oldnmi_n : nmi_n;
  /*# t80.vhd:1263:57 */
  assign n1920 = mcycle == 3'b001;
  /*# t80.vhd:1263:46 */
  assign n1921 = n1920 & intcycle;
  /*# t80.vhd:1263:26 */
  assign n1922 = n1921 ? 1'b1 : 1'b0;
  /*# t80.vhd:148:12 */
  assign n1924 = {\regs.doah , \regs.doal };
  /*# t80.vhd:149:12 */
  assign n1925 = {\regs.dobh , \regs.dobl };
  /*# t80.vhd:150:12 */
  assign n1926 = {\regs.doch , \regs.docl };
  /*# t80.vhd:166:12 */
  assign n1927 = {n1168, n1169};
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1928 <= 1'b1;
    else
      n1928 <= n1854;
  /*# t80.vhd:1121:17 */
  assign n1929 = n1597 ? n1611 : n1930;
  /*# t80.vhd:1121:17 */
  always @(posedge clk_n or posedge n1594)
    if (n1594)
      n1930 <= 1'b1;
    else
      n1930 <= n1929;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1931 <= 16'b0000000000000000;
    else
      n1931 <= n1044;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1932 <= 8'b00000000;
    else
      n1932 <= n1045;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1933 <= 8'b11111111;
    else
      n1933 <= n1046;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1934 <= 8'b11111111;
    else
      n1934 <= n1047;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1935 <= 8'b11111111;
    else
      n1935 <= n1048;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1936 <= 8'b11111111;
    else
      n1936 <= n1049;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1937 <= 8'b00000000;
    else
      n1937 <= n1050;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1938 <= 8'b00000000;
    else
      n1938 <= n1051;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1939 <= 16'b1111111111111111;
    else
      n1939 <= n1052;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1940 <= 16'b0000000000000000;
    else
      n1940 <= n1053;
  /*# t80.vhd:894:17 */
  assign n1941 = clken ? n1207 : regaddra_r;
  /*# t80.vhd:894:17 */
  always @(posedge clk_n)
    n1942 <= n1941;
  /*# t80.vhd:894:17 */
  assign n1943 = clken ? n1221 : regaddrb_r;
  /*# t80.vhd:894:17 */
  always @(posedge clk_n)
    n1944 <= n1943;
  /*# t80.vhd:894:17 */
  assign n1945 = clken ? n1238 : regaddrc;
  /*# t80.vhd:894:17 */
  always @(posedge clk_n)
    n1946 <= n1945;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1947 <= 1'b0;
    else
      n1947 <= n1054;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1948 <= 16'b0000000000000000;
    else
      n1948 <= n1055;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1949 <= 8'b00000000;
    else
      n1949 <= n1056;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1950 <= 2'b00;
    else
      n1950 <= n1057;
  /*# t80.vhd:894:17 */
  assign n1951 = clken ? regbusa : regbusa_r;
  /*# t80.vhd:894:17 */
  always @(posedge clk_n)
    n1952 <= n1951;
  /*# t80.vhd:861:9 */
  assign n1953 = clken ? n1184 : mulu_prod32;
  /*# t80.vhd:861:9 */
  always @(posedge clk_n)
    n1954 <= n1953;
  /*# t80.vhd:861:9 */
  assign n1955 = n1187 ? n1183 : mulu_fakt1;
  /*# t80.vhd:861:9 */
  always @(posedge clk_n)
    n1956 <= n1955;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1957 <= 3'b000;
    else
      n1957 <= n1855;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1958 <= 3'b001;
    else
      n1958 <= n1856;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1959 <= 1'b0;
    else
      n1959 <= n1857;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1960 <= 1'b0;
    else
      n1960 <= n1858;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1961 <= 1'b0;
    else
      n1961 <= n1058;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1962 <= 1'b0;
    else
      n1962 <= n1859;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1963 <= 1'b0;
    else
      n1963 <= n1860;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1964 <= 1'b0;
    else
      n1964 <= n1861;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1965 <= 1'b0;
    else
      n1965 <= n1862;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1966 <= 2'b00;
    else
      n1966 <= n1059;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1967 <= 2'b00;
    else
      n1967 <= n1060;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1968 <= 3'b000;
    else
      n1968 <= n1863;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1969 <= 1'b0;
    else
      n1969 <= n1061;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1970 <= 1'b0;
    else
      n1970 <= n1864;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1971 <= 1'b0;
    else
      n1971 <= n1062;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1972 <= 1'b0;
    else
      n1972 <= n1865;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1973 <= 1'b0;
    else
      n1973 <= n1866;
  /*# t80.vhd:894:17 */
  assign n1974 = clken ? n1264 : incdecz;
  /*# t80.vhd:894:17 */
  always @(posedge clk_n)
    n1975 <= n1974;
  /*# t80.vhd:1049:17 */
  assign n1976 = clken ? n1585 : busb;
  /*# t80.vhd:1049:17 */
  always @(posedge clk_n)
    n1977 <= n1976;
  /*# t80.vhd:1049:17 */
  assign n1978 = clken ? n1586 : busa;
  /*# t80.vhd:1049:17 */
  always @(posedge clk_n)
    n1979 <= n1978;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1980 <= 5'b00000;
    else
      n1980 <= n1063;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1981 <= 1'b0;
    else
      n1981 <= n1064;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1982 <= 1'b0;
    else
      n1982 <= n1065;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1983 <= 4'b0000;
    else
      n1983 <= n1066;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1984 <= 1'b0;
    else
      n1984 <= n1067;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1985 <= 1'b0;
    else
      n1985 <= n1068;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1986 <= 3'b000;
    else
      n1986 <= n1069;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1987 <= 1'b0;
    else
      n1987 <= n1867;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n or posedge n1623)
    if (n1623)
      n1988 <= 1'b0;
    else
      n1988 <= n1868;
  /*# t80.vhd:417:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1989 <= 1'b0;
    else
      n1989 <= n1070;
  /*# t80.vhd:1148:26 */
  assign n1990 = ~n1623;
  /*# t80.vhd:1166:17 */
  assign n1991 = n1990 ? n1869 : n1620_oldnmi_n;
  /*# t80.vhd:1166:17 */
  always @(posedge clk_n)
    n1992 <= n1991;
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
  wire [7:0] n7857;
  wire [211:0] n7858;
  assign MREQ_n = n166; //(module output)
  assign IORQ_n = n167; //(module output)
  assign RD_n = n168; //(module output)
  assign WR_n = n169; //(module output)
  assign BUSAK_n = busak; //(module output)
  assign A = n13; //(module output)
  assign DO = n7857; //(module output)
  assign REG = n7858; //(module output)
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
    .\do (n7857),
    .mc(mcycle),
    .ts(tstate),
    .intcycle_n(intcycle_n),
    .inte(),
    .stop(),
    .\reg (n7858));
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

