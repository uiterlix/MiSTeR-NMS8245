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
  wire [7:0] n7646;
  wire [7:0] n7647;
  wire [7:0] n7648;
  wire [7:0] n7649;
  wire [7:0] n7650;
  wire [7:0] n7651;
  wire [7:0] n7652;
  wire [7:0] n7653;
  wire [7:0] n7654;
  wire [7:0] n7655;
  wire [7:0] n7656;
  wire [7:0] n7657;
  wire [7:0] n7658;
  wire [7:0] n7659;
  wire [7:0] n7660;
  wire [7:0] n7661;
  wire [2:0] n7664;
  wire [63:0] n7667;
  wire [2:0] n7670;
  wire [63:0] n7673;
  wire n7674;
  wire n7675;
  wire [63:0] n7676;
  wire [63:0] n7677;
  wire [63:0] n7678;
  wire [63:0] n7679;
  wire [2:0] n7685;
  wire [2:0] n7690;
  wire [2:0] n7695;
  wire [2:0] n7700;
  wire [2:0] n7705;
  wire [2:0] n7710;
  wire [7:0] n7713;
  wire [7:0] n7714;
  wire [15:0] n7715;
  wire [7:0] n7716;
  wire [23:0] n7717;
  wire [7:0] n7718;
  wire [31:0] n7719;
  wire [7:0] n7720;
  wire [39:0] n7721;
  wire [7:0] n7722;
  wire [47:0] n7723;
  wire [7:0] n7724;
  wire [55:0] n7725;
  wire [7:0] n7726;
  wire [63:0] n7727;
  wire [7:0] n7728;
  wire [71:0] n7729;
  wire [7:0] n7730;
  wire [79:0] n7731;
  wire [7:0] n7732;
  wire [87:0] n7733;
  wire [7:0] n7734;
  wire [95:0] n7735;
  wire [7:0] n7736;
  wire [103:0] n7737;
  wire [7:0] n7738;
  wire [111:0] n7739;
  wire [7:0] n7740;
  wire [119:0] n7741;
  wire [7:0] n7742;
  wire [127:0] n7743;
  reg [63:0] n7744;
  reg [63:0] n7745;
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
  wire n7763;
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
  wire [7:0] n7779;
  wire [63:0] n7780;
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
  wire [7:0] n7816;
  wire [7:0] n7817;
  wire [7:0] n7818;
  wire [7:0] n7819;
  wire [7:0] n7820;
  wire [7:0] n7821;
  assign doah = n7816; //(module output)
  assign doal = n7817; //(module output)
  assign dobh = n7818; //(module output)
  assign dobl = n7819; //(module output)
  assign doch = n7820; //(module output)
  assign docl = n7821; //(module output)
  assign dor = n7743; //(module output)
  /*# t80_reg.vhd:101:13 */
  assign regsh = n7744; // (signal)
  /*# t80_reg.vhd:102:13 */
  assign regsl = n7745; // (signal)
  /*# t80_reg.vhd:110:48 */
  assign n7646 = dir[7:0]; // extract
  /*# t80_reg.vhd:111:48 */
  assign n7647 = dir[15:8]; // extract
  /*# t80_reg.vhd:113:48 */
  assign n7648 = dir[23:16]; // extract
  /*# t80_reg.vhd:114:48 */
  assign n7649 = dir[31:24]; // extract
  /*# t80_reg.vhd:116:48 */
  assign n7650 = dir[39:32]; // extract
  /*# t80_reg.vhd:117:48 */
  assign n7651 = dir[47:40]; // extract
  /*# t80_reg.vhd:119:48 */
  assign n7652 = dir[55:48]; // extract
  /*# t80_reg.vhd:120:48 */
  assign n7653 = dir[63:56]; // extract
  /*# t80_reg.vhd:122:48 */
  assign n7654 = dir[71:64]; // extract
  /*# t80_reg.vhd:123:48 */
  assign n7655 = dir[79:72]; // extract
  /*# t80_reg.vhd:125:48 */
  assign n7656 = dir[87:80]; // extract
  /*# t80_reg.vhd:126:48 */
  assign n7657 = dir[95:88]; // extract
  /*# t80_reg.vhd:128:48 */
  assign n7658 = dir[103:96]; // extract
  /*# t80_reg.vhd:129:48 */
  assign n7659 = dir[111:104]; // extract
  /*# t80_reg.vhd:131:48 */
  assign n7660 = dir[119:112]; // extract
  /*# t80_reg.vhd:132:48 */
  assign n7661 = dir[127:120]; // extract
  /*# t80_reg.vhd:135:27 */
  assign n7664 = 3'b111 - addra;
  /*# t80_reg.vhd:133:25 */
  assign n7667 = n7674 ? n7780 : regsh;
  /*# t80_reg.vhd:138:27 */
  assign n7670 = 3'b111 - addra;
  /*# t80_reg.vhd:133:25 */
  assign n7673 = n7675 ? n7815 : regsl;
  /*# t80_reg.vhd:133:25 */
  assign n7674 = weh & cen;
  /*# t80_reg.vhd:133:25 */
  assign n7675 = wel & cen;
  /*# t80_reg.vhd:109:25 */
  assign n7676 = {n7647, n7649, n7651, n7653, n7655, n7657, n7659, n7661};
  /*# t80_reg.vhd:109:25 */
  assign n7677 = dirset ? n7676 : n7667;
  /*# t80_reg.vhd:109:25 */
  assign n7678 = {n7646, n7648, n7650, n7652, n7654, n7656, n7658, n7660};
  /*# t80_reg.vhd:109:25 */
  assign n7679 = dirset ? n7678 : n7673;
  /*# t80_reg.vhd:144:19 */
  assign n7685 = 3'b111 - addra;
  /*# t80_reg.vhd:145:19 */
  assign n7690 = 3'b111 - addra;
  /*# t80_reg.vhd:146:19 */
  assign n7695 = 3'b111 - addrb;
  /*# t80_reg.vhd:147:19 */
  assign n7700 = 3'b111 - addrb;
  /*# t80_reg.vhd:148:19 */
  assign n7705 = 3'b111 - addrc;
  /*# t80_reg.vhd:149:19 */
  assign n7710 = 3'b111 - addrc;
  /*# t80_reg.vhd:150:22 */
  assign n7713 = regsh[7:0]; // extract
  /*# t80_reg.vhd:150:33 */
  assign n7714 = regsl[7:0]; // extract
  /*# t80_reg.vhd:150:26 */
  assign n7715 = {n7713, n7714};
  /*# t80_reg.vhd:150:44 */
  assign n7716 = regsh[15:8]; // extract
  /*# t80_reg.vhd:150:37 */
  assign n7717 = {n7715, n7716};
  /*# t80_reg.vhd:150:55 */
  assign n7718 = regsl[15:8]; // extract
  /*# t80_reg.vhd:150:48 */
  assign n7719 = {n7717, n7718};
  /*# t80_reg.vhd:150:66 */
  assign n7720 = regsh[23:16]; // extract
  /*# t80_reg.vhd:150:59 */
  assign n7721 = {n7719, n7720};
  /*# t80_reg.vhd:150:77 */
  assign n7722 = regsl[23:16]; // extract
  /*# t80_reg.vhd:150:70 */
  assign n7723 = {n7721, n7722};
  /*# t80_reg.vhd:150:88 */
  assign n7724 = regsh[31:24]; // extract
  /*# t80_reg.vhd:150:81 */
  assign n7725 = {n7723, n7724};
  /*# t80_reg.vhd:150:99 */
  assign n7726 = regsl[31:24]; // extract
  /*# t80_reg.vhd:150:92 */
  assign n7727 = {n7725, n7726};
  /*# t80_reg.vhd:150:110 */
  assign n7728 = regsh[39:32]; // extract
  /*# t80_reg.vhd:150:103 */
  assign n7729 = {n7727, n7728};
  /*# t80_reg.vhd:150:121 */
  assign n7730 = regsl[39:32]; // extract
  /*# t80_reg.vhd:150:114 */
  assign n7731 = {n7729, n7730};
  /*# t80_reg.vhd:150:132 */
  assign n7732 = regsh[47:40]; // extract
  /*# t80_reg.vhd:150:125 */
  assign n7733 = {n7731, n7732};
  /*# t80_reg.vhd:150:143 */
  assign n7734 = regsl[47:40]; // extract
  /*# t80_reg.vhd:150:136 */
  assign n7735 = {n7733, n7734};
  /*# t80_reg.vhd:150:154 */
  assign n7736 = regsh[55:48]; // extract
  /*# t80_reg.vhd:150:147 */
  assign n7737 = {n7735, n7736};
  /*# t80_reg.vhd:150:165 */
  assign n7738 = regsl[55:48]; // extract
  /*# t80_reg.vhd:150:158 */
  assign n7739 = {n7737, n7738};
  /*# t80_reg.vhd:150:176 */
  assign n7740 = regsh[63:56]; // extract
  /*# t80_reg.vhd:150:169 */
  assign n7741 = {n7739, n7740};
  /*# t80_reg.vhd:150:187 */
  assign n7742 = regsl[63:56]; // extract
  /*# t80_reg.vhd:150:180 */
  assign n7743 = {n7741, n7742};
  /*# t80_reg.vhd:108:17 */
  always @(posedge clk)
    n7744 <= n7677;
  /*# t80_reg.vhd:108:17 */
  always @(posedge clk)
    n7745 <= n7679;
  /*# t80_reg.vhd:135:21 */
  assign n7746 = n7664[2]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7747 = ~n7746;
  /*# t80_reg.vhd:135:21 */
  assign n7748 = n7664[1]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7749 = ~n7748;
  /*# t80_reg.vhd:135:21 */
  assign n7750 = n7747 & n7749;
  /*# t80_reg.vhd:135:21 */
  assign n7751 = n7747 & n7748;
  /*# t80_reg.vhd:135:21 */
  assign n7752 = n7746 & n7749;
  /*# t80_reg.vhd:135:21 */
  assign n7753 = n7746 & n7748;
  /*# t80_reg.vhd:135:21 */
  assign n7754 = n7664[0]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7755 = ~n7754;
  /*# t80_reg.vhd:135:21 */
  assign n7756 = n7750 & n7755;
  /*# t80_reg.vhd:135:21 */
  assign n7757 = n7750 & n7754;
  /*# t80_reg.vhd:135:21 */
  assign n7758 = n7751 & n7755;
  /*# t80_reg.vhd:135:21 */
  assign n7759 = n7751 & n7754;
  /*# t80_reg.vhd:135:21 */
  assign n7760 = n7752 & n7755;
  /*# t80_reg.vhd:135:21 */
  assign n7761 = n7752 & n7754;
  /*# t80_reg.vhd:135:21 */
  assign n7762 = n7753 & n7755;
  /*# t80_reg.vhd:135:21 */
  assign n7763 = n7753 & n7754;
  /*# t80_reg.vhd:135:21 */
  assign n7764 = regsh[7:0]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7765 = n7756 ? dih : n7764;
  /*# t80_reg.vhd:135:21 */
  assign n7766 = regsh[15:8]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7767 = n7757 ? dih : n7766;
  /*# t80_reg.vhd:135:21 */
  assign n7768 = regsh[23:16]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7769 = n7758 ? dih : n7768;
  /*# t80_reg.vhd:135:21 */
  assign n7770 = regsh[31:24]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7771 = n7759 ? dih : n7770;
  /*# t80_reg.vhd:135:21 */
  assign n7772 = regsh[39:32]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7773 = n7760 ? dih : n7772;
  /*# t80_reg.vhd:135:21 */
  assign n7774 = regsh[47:40]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7775 = n7761 ? dih : n7774;
  /*# t80_reg.vhd:135:21 */
  assign n7776 = regsh[55:48]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7777 = n7762 ? dih : n7776;
  /*# t80_reg.vhd:135:21 */
  assign n7778 = regsh[63:56]; // extract
  /*# t80_reg.vhd:135:21 */
  assign n7779 = n7763 ? dih : n7778;
  /*# t80_reg.vhd:135:21 */
  assign n7780 = {n7779, n7777, n7775, n7773, n7771, n7769, n7767, n7765};
  /*# t80_reg.vhd:138:21 */
  assign n7781 = n7670[2]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7782 = ~n7781;
  /*# t80_reg.vhd:138:21 */
  assign n7783 = n7670[1]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7784 = ~n7783;
  /*# t80_reg.vhd:138:21 */
  assign n7785 = n7782 & n7784;
  /*# t80_reg.vhd:138:21 */
  assign n7786 = n7782 & n7783;
  /*# t80_reg.vhd:138:21 */
  assign n7787 = n7781 & n7784;
  /*# t80_reg.vhd:138:21 */
  assign n7788 = n7781 & n7783;
  /*# t80_reg.vhd:138:21 */
  assign n7789 = n7670[0]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7790 = ~n7789;
  /*# t80_reg.vhd:138:21 */
  assign n7791 = n7785 & n7790;
  /*# t80_reg.vhd:138:21 */
  assign n7792 = n7785 & n7789;
  /*# t80_reg.vhd:138:21 */
  assign n7793 = n7786 & n7790;
  /*# t80_reg.vhd:138:21 */
  assign n7794 = n7786 & n7789;
  /*# t80_reg.vhd:138:21 */
  assign n7795 = n7787 & n7790;
  /*# t80_reg.vhd:138:21 */
  assign n7796 = n7787 & n7789;
  /*# t80_reg.vhd:138:21 */
  assign n7797 = n7788 & n7790;
  /*# t80_reg.vhd:138:21 */
  assign n7798 = n7788 & n7789;
  /*# t80_reg.vhd:138:21 */
  assign n7799 = regsl[7:0]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7800 = n7791 ? dil : n7799;
  /*# t80_reg.vhd:138:21 */
  assign n7801 = regsl[15:8]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7802 = n7792 ? dil : n7801;
  /*# t80_reg.vhd:138:21 */
  assign n7803 = regsl[23:16]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7804 = n7793 ? dil : n7803;
  /*# t80_reg.vhd:138:21 */
  assign n7805 = regsl[31:24]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7806 = n7794 ? dil : n7805;
  /*# t80_reg.vhd:138:21 */
  assign n7807 = regsl[39:32]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7808 = n7795 ? dil : n7807;
  /*# t80_reg.vhd:138:21 */
  assign n7809 = regsl[47:40]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7810 = n7796 ? dil : n7809;
  /*# t80_reg.vhd:138:21 */
  assign n7811 = regsl[55:48]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7812 = n7797 ? dil : n7811;
  /*# t80_reg.vhd:138:21 */
  assign n7813 = regsl[63:56]; // extract
  /*# t80_reg.vhd:138:21 */
  assign n7814 = n7798 ? dil : n7813;
  /*# t80_reg.vhd:138:21 */
  assign n7815 = {n7814, n7812, n7810, n7808, n7806, n7804, n7802, n7800};
  /*# t80_reg.vhd:144:19 */
  assign n7816 = regsh[n7685 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:145:19 */
  assign n7817 = regsl[n7690 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:146:19 */
  assign n7818 = regsh[n7695 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:147:19 */
  assign n7819 = regsl[n7700 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:148:19 */
  assign n7820 = regsh[n7705 * 8 +: 8]; //(Bmux)
  /*# t80_reg.vhd:149:19 */
  assign n7821 = regsl[n7710 * 8 +: 8]; //(Bmux)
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
  wire [2:0] n7052;
  wire n7055;
  wire n7058;
  wire n7061;
  wire n7064;
  wire n7067;
  wire n7070;
  wire n7073;
  wire [6:0] n7075;
  reg [7:0] n7076;
  wire n7077;
  wire n7078;
  wire n7079;
  wire n7080;
  wire [3:0] n7082;
  wire [3:0] n7083;
  wire n7084;
  wire n7085;
  wire n7086;
  wire n7087;
  wire n7088;
  wire [3:0] n7093;
  wire [3:0] n7094;
  wire [4:0] n7097;
  wire [5:0] n7098;
  wire [4:0] n7100;
  wire [5:0] n7102;
  wire [5:0] n7103;
  wire n7105;
  wire [3:0] n7106;
  wire [2:0] n7108;
  wire [2:0] n7109;
  wire n7110;
  wire [2:0] n7115;
  wire [2:0] n7116;
  wire [3:0] n7119;
  wire [4:0] n7120;
  wire [3:0] n7122;
  wire [4:0] n7124;
  wire [4:0] n7125;
  wire n7127;
  wire [2:0] n7128;
  wire n7130;
  wire n7131;
  wire n7132;
  wire n7137;
  wire n7138;
  wire [1:0] n7141;
  wire [2:0] n7142;
  wire [1:0] n7144;
  wire [2:0] n7146;
  wire [2:0] n7147;
  wire n7149;
  wire n7150;
  wire n7153;
  wire [2:0] n7161;
  wire n7163;
  wire n7165;
  wire n7166;
  wire n7168;
  wire n7169;
  wire n7171;
  wire n7173;
  wire n7174;
  wire n7176;
  wire n7177;
  wire [7:0] n7178;
  wire n7181;
  wire [7:0] n7182;
  wire n7185;
  wire [7:0] n7186;
  wire [3:0] n7188;
  reg n7189;
  reg n7190;
  wire n7191;
  reg n7192;
  reg n7193;
  reg [7:0] n7194;
  wire [2:0] n7195;
  wire n7197;
  wire n7198;
  wire n7199;
  wire n7200;
  wire n7201;
  wire n7202;
  wire n7203;
  wire n7205;
  wire n7207;
  wire n7208;
  wire n7210;
  wire n7211;
  wire [2:0] n7212;
  wire n7214;
  wire n7216;
  wire n7217;
  wire n7219;
  wire n7220;
  wire n7222;
  wire n7223;
  wire n7225;
  wire n7226;
  wire n7227;
  wire n7228;
  wire n7229;
  wire n7230;
  wire n7231;
  wire n7232;
  wire n7233;
  wire n7234;
  wire n7235;
  wire n7236;
  wire n7237;
  wire n7238;
  wire n7239;
  wire n7240;
  wire n7241;
  wire n7242;
  reg n7243;
  wire n7244;
  wire n7245;
  wire n7246;
  wire [1:0] n7247;
  wire n7248;
  wire [1:0] n7249;
  wire [1:0] n7250;
  wire n7252;
  wire n7254;
  wire n7255;
  wire n7257;
  wire n7258;
  wire n7260;
  wire n7261;
  wire n7263;
  wire n7264;
  wire n7266;
  wire n7267;
  wire n7269;
  wire n7270;
  wire n7272;
  wire n7273;
  wire n7274;
  wire n7277;
  wire n7278;
  wire [8:0] n7279;
  wire [3:0] n7280;
  wire [30:0] n7281;
  wire n7283;
  wire n7284;
  wire n7285;
  wire [8:0] n7286;
  wire [3:0] n7287;
  wire [30:0] n7288;
  wire n7290;
  wire n7293;
  wire [8:0] n7294;
  wire [8:0] n7296;
  wire n7297;
  wire [8:0] n7298;
  wire [8:0] n7299;
  wire [4:0] n7300;
  wire [30:0] n7301;
  wire n7303;
  wire n7304;
  wire n7305;
  wire [8:0] n7307;
  wire [8:0] n7308;
  wire [8:0] n7309;
  wire [3:0] n7310;
  wire [30:0] n7311;
  wire n7313;
  wire n7314;
  wire n7315;
  wire [8:0] n7316;
  wire [3:0] n7317;
  wire [30:0] n7318;
  wire n7320;
  wire n7322;
  wire [8:0] n7323;
  wire [7:0] n7324;
  wire [7:0] n7326;
  wire n7327;
  wire [7:0] n7328;
  wire [30:0] n7329;
  wire n7331;
  wire n7332;
  wire n7333;
  wire [8:0] n7334;
  wire [8:0] n7336;
  wire [8:0] n7337;
  wire [8:0] n7338;
  wire n7339;
  wire [8:0] n7340;
  wire n7341;
  wire n7342;
  wire n7343;
  wire n7344;
  wire n7345;
  wire [7:0] n7346;
  wire [7:0] n7347;
  wire n7349;
  wire n7352;
  wire n7353;
  wire n7354;
  wire n7355;
  wire n7356;
  wire n7357;
  wire n7358;
  wire n7359;
  wire n7360;
  wire n7361;
  wire n7362;
  wire n7363;
  wire n7364;
  wire n7365;
  wire n7366;
  wire n7367;
  wire n7368;
  wire n7369;
  wire n7371;
  wire [3:0] n7372;
  wire n7373;
  wire [3:0] n7374;
  wire [3:0] n7375;
  wire [3:0] n7376;
  wire [7:0] n7379;
  wire n7380;
  wire [7:0] n7381;
  wire n7382;
  wire [7:0] n7384;
  wire n7385;
  wire n7388;
  wire [7:0] n7389;
  wire n7390;
  wire [7:0] n7391;
  wire n7392;
  wire [7:0] n7393;
  wire n7394;
  wire n7395;
  wire [7:0] n7396;
  wire n7397;
  wire n7398;
  wire [7:0] n7399;
  wire n7400;
  wire n7401;
  wire [7:0] n7402;
  wire n7403;
  wire n7404;
  wire [7:0] n7405;
  wire n7406;
  wire n7407;
  wire [7:0] n7408;
  wire n7409;
  wire n7410;
  wire [7:0] n7411;
  wire n7412;
  wire n7413;
  wire n7414;
  wire n7416;
  wire n7418;
  wire n7419;
  wire [7:0] n7420;
  wire n7421;
  wire n7423;
  wire n7428;
  wire n7429;
  wire [2:0] n7432;
  wire n7434;
  wire n7436;
  wire n7437;
  wire n7438;
  wire n7439;
  wire n7440;
  wire n7441;
  wire n7442;
  wire n7443;
  wire n7445;
  wire [7:0] n7446;
  wire n7448;
  wire [7:0] n7449;
  wire [7:0] n7450;
  wire n7452;
  wire [2:0] n7453;
  wire [6:0] n7454;
  wire n7455;
  wire n7456;
  wire n7458;
  wire [6:0] n7459;
  wire n7460;
  wire n7461;
  wire n7463;
  wire [6:0] n7464;
  wire n7465;
  wire n7466;
  wire n7468;
  wire [6:0] n7469;
  wire n7470;
  wire n7471;
  wire n7473;
  wire [6:0] n7474;
  wire n7476;
  wire n7478;
  wire [6:0] n7479;
  wire n7481;
  wire n7483;
  wire [6:0] n7484;
  wire n7485;
  wire n7486;
  wire n7488;
  wire [6:0] n7489;
  wire n7491;
  wire [6:0] n7492;
  reg n7493;
  wire n7494;
  wire n7495;
  wire n7496;
  wire n7497;
  reg n7498;
  wire [5:0] n7499;
  wire [5:0] n7500;
  wire [5:0] n7501;
  wire [5:0] n7502;
  wire [5:0] n7503;
  wire [5:0] n7504;
  wire [5:0] n7505;
  wire [5:0] n7506;
  reg [5:0] n7507;
  wire n7508;
  wire n7509;
  wire n7510;
  wire n7511;
  reg n7512;
  wire [7:0] n7515;
  wire n7516;
  wire [7:0] n7517;
  wire n7518;
  wire [7:0] n7519;
  wire n7520;
  wire [7:0] n7522;
  wire n7523;
  wire n7526;
  wire [7:0] n7527;
  wire n7528;
  wire [7:0] n7529;
  wire n7530;
  wire n7531;
  wire [7:0] n7532;
  wire n7533;
  wire n7534;
  wire [7:0] n7535;
  wire n7536;
  wire n7537;
  wire [7:0] n7538;
  wire n7539;
  wire n7540;
  wire [7:0] n7541;
  wire n7542;
  wire n7543;
  wire [7:0] n7544;
  wire n7545;
  wire n7546;
  wire [7:0] n7547;
  wire n7548;
  wire n7549;
  wire n7550;
  wire n7552;
  wire n7553;
  wire n7554;
  wire n7555;
  wire [1:0] n7556;
  wire n7557;
  wire [1:0] n7558;
  wire [1:0] n7559;
  wire n7561;
  wire [6:0] n7562;
  wire n7563;
  reg n7564;
  wire n7565;
  reg n7566;
  wire n7567;
  reg n7568;
  wire n7569;
  reg n7570;
  wire n7571;
  reg n7572;
  wire n7573;
  reg n7574;
  wire n7575;
  wire n7576;
  wire n7577;
  reg n7578;
  wire n7579;
  wire n7580;
  wire n7581;
  reg n7582;
  wire n7590;
  wire n7591;
  wire n7592;
  wire n7593;
  wire n7594;
  wire n7595;
  reg n7597;
  wire [2:0] n7598;
  wire [2:0] n7599;
  wire [2:0] n7600;
  wire [2:0] n7601;
  wire [2:0] n7602;
  wire [2:0] n7603;
  wire [2:0] n7604;
  reg [2:0] n7606;
  wire [2:0] n7607;
  wire [2:0] n7608;
  wire [2:0] n7609;
  wire [2:0] n7610;
  wire [2:0] n7611;
  wire [2:0] n7612;
  wire [2:0] n7613;
  reg [2:0] n7615;
  wire n7616;
  wire n7617;
  wire n7618;
  wire n7619;
  wire n7620;
  wire n7621;
  reg n7623;
  wire [7:0] n7631;
  wire [7:0] n7634;
  wire [7:0] n7635;
  assign q = n7631; //(module output)
  assign f_out = n7635; //(module output)
  /*# t80_alu.vhd:124:13 */
  assign usecarry = n7080; // (signal)
  /*# t80_alu.vhd:125:13 */
  assign carry7_v = n7127; // (signal)
  /*# t80_alu.vhd:126:13 */
  assign overflow_v = n7153; // (signal)
  /*# t80_alu.vhd:127:13 */
  assign halfcarry_v = n7105; // (signal)
  /*# t80_alu.vhd:128:13 */
  assign carry_v = n7149; // (signal)
  /*# t80_alu.vhd:129:13 */
  assign q_v = n7634; // (signal)
  /*# t80_alu.vhd:131:13 */
  assign bitmask = n7076; // (signal)
  /*# t80_alu.vhd:135:12 */
  assign n7052 = ir[5:3]; // extract
  /*# t80_alu.vhd:135:54 */
  assign n7055 = n7052 == 3'b000;
  /*# t80_alu.vhd:136:48 */
  assign n7058 = n7052 == 3'b001;
  /*# t80_alu.vhd:137:48 */
  assign n7061 = n7052 == 3'b010;
  /*# t80_alu.vhd:138:48 */
  assign n7064 = n7052 == 3'b011;
  /*# t80_alu.vhd:139:48 */
  assign n7067 = n7052 == 3'b100;
  /*# t80_alu.vhd:140:48 */
  assign n7070 = n7052 == 3'b101;
  /*# t80_alu.vhd:141:48 */
  assign n7073 = n7052 == 3'b110;
  /*# t80_alu.vhd:135:5 */
  assign n7075 = {n7073, n7070, n7067, n7064, n7061, n7058, n7055};
  /*# t80_alu.vhd:135:5 */
  always @*
    case (n7075)
      7'b1000000: n7076 = 8'b01000000;
      7'b0100000: n7076 = 8'b00100000;
      7'b0010000: n7076 = 8'b00010000;
      7'b0001000: n7076 = 8'b00001000;
      7'b0000100: n7076 = 8'b00000100;
      7'b0000010: n7076 = 8'b00000010;
      7'b0000001: n7076 = 8'b00000001;
      default: n7076 = 8'b10000000;
    endcase
  /*# t80_alu.vhd:144:27 */
  assign n7077 = alu_op[2]; // extract
  /*# t80_alu.vhd:144:17 */
  assign n7078 = ~n7077;
  /*# t80_alu.vhd:144:41 */
  assign n7079 = alu_op[0]; // extract
  /*# t80_alu.vhd:144:31 */
  assign n7080 = n7078 & n7079;
  /*# t80_alu.vhd:145:16 */
  assign n7082 = busa[3:0]; // extract
  /*# t80_alu.vhd:145:34 */
  assign n7083 = busb[3:0]; // extract
  /*# t80_alu.vhd:145:54 */
  assign n7084 = alu_op[1]; // extract
  /*# t80_alu.vhd:145:65 */
  assign n7085 = alu_op[1]; // extract
  /*# t80_alu.vhd:145:91 */
  assign n7086 = f_in[0]; // extract
  /*# t80_alu.vhd:145:83 */
  assign n7087 = usecarry & n7086;
  /*# t80_alu.vhd:145:69 */
  assign n7088 = n7085 ^ n7087;
  /*# t80_alu.vhd:114:20 */
  assign n7093 = ~n7083;
  /*# t80_alu.vhd:113:9 */
  assign n7094 = n7084 ? n7093 : n7083;
  /*# t80_alu.vhd:118:31 */
  assign n7097 = {1'b0, n7082};
  /*# t80_alu.vhd:118:35 */
  assign n7098 = {n7097, n7088};
  /*# t80_alu.vhd:118:62 */
  assign n7100 = {1'b0, n7094};
  /*# t80_alu.vhd:118:68 */
  assign n7102 = {n7100, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7103 = n7098 + n7102;
  /*# t80_alu.vhd:119:23 */
  assign n7105 = n7103[5]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7106 = n7103[4:1]; // extract
  /*# t80_alu.vhd:146:16 */
  assign n7108 = busa[6:4]; // extract
  /*# t80_alu.vhd:146:34 */
  assign n7109 = busb[6:4]; // extract
  /*# t80_alu.vhd:146:54 */
  assign n7110 = alu_op[1]; // extract
  /*# t80_alu.vhd:114:20 */
  assign n7115 = ~n7109;
  /*# t80_alu.vhd:113:9 */
  assign n7116 = n7110 ? n7115 : n7109;
  /*# t80_alu.vhd:118:31 */
  assign n7119 = {1'b0, n7108};
  /*# t80_alu.vhd:118:35 */
  assign n7120 = {n7119, halfcarry_v};
  /*# t80_alu.vhd:118:62 */
  assign n7122 = {1'b0, n7116};
  /*# t80_alu.vhd:118:68 */
  assign n7124 = {n7122, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7125 = n7120 + n7124;
  /*# t80_alu.vhd:119:23 */
  assign n7127 = n7125[4]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7128 = n7125[3:1]; // extract
  /*# t80_alu.vhd:147:16 */
  assign n7130 = busa[7]; // extract
  /*# t80_alu.vhd:147:34 */
  assign n7131 = busb[7]; // extract
  /*# t80_alu.vhd:147:54 */
  assign n7132 = alu_op[1]; // extract
  /*# t80_alu.vhd:114:20 */
  assign n7137 = ~n7131;
  /*# t80_alu.vhd:113:9 */
  assign n7138 = n7132 ? n7137 : n7131;
  /*# t80_alu.vhd:118:31 */
  assign n7141 = {1'b0, n7130};
  /*# t80_alu.vhd:118:35 */
  assign n7142 = {n7141, carry7_v};
  /*# t80_alu.vhd:118:62 */
  assign n7144 = {1'b0, n7138};
  /*# t80_alu.vhd:118:68 */
  assign n7146 = {n7144, 1'b1};
  /*# t80_alu.vhd:118:47 */
  assign n7147 = n7142 + n7146;
  /*# t80_alu.vhd:119:23 */
  assign n7149 = n7147[2]; // extract
  /*# t80_alu.vhd:120:38 */
  assign n7150 = n7147[1]; // extract
  /*# t80_alu.vhd:155:47 */
  assign n7153 = carry_v ^ carry7_v;
  /*# t80_alu.vhd:170:24 */
  assign n7161 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:171:13 */
  assign n7163 = n7161 == 3'b000;
  /*# t80_alu.vhd:171:24 */
  assign n7165 = n7161 == 3'b001;
  /*# t80_alu.vhd:171:24 */
  assign n7166 = n7163 | n7165;
  /*# t80_alu.vhd:179:34 */
  assign n7168 = ~carry_v;
  /*# t80_alu.vhd:180:34 */
  assign n7169 = ~halfcarry_v;
  /*# t80_alu.vhd:176:13 */
  assign n7171 = n7161 == 3'b010;
  /*# t80_alu.vhd:176:24 */
  assign n7173 = n7161 == 3'b011;
  /*# t80_alu.vhd:176:24 */
  assign n7174 = n7171 | n7173;
  /*# t80_alu.vhd:176:32 */
  assign n7176 = n7161 == 3'b111;
  /*# t80_alu.vhd:176:32 */
  assign n7177 = n7174 | n7176;
  /*# t80_alu.vhd:183:41 */
  assign n7178 = busa & busb;
  /*# t80_alu.vhd:182:13 */
  assign n7181 = n7161 == 3'b100;
  /*# t80_alu.vhd:186:41 */
  assign n7182 = busa ^ busb;
  /*# t80_alu.vhd:185:13 */
  assign n7185 = n7161 == 3'b101;
  /*# t80_alu.vhd:189:41 */
  assign n7186 = busa | busb;
  /*# t80_alu.vhd:170:13 */
  assign n7188 = {n7185, n7181, n7177, n7166};
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7188)
      4'b1000: n7189 = 1'b0;
      4'b0100: n7189 = 1'b0;
      4'b0010: n7189 = n7168;
      4'b0001: n7189 = carry_v;
      default: n7189 = 1'b0;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7188)
      4'b1000: n7190 = 1'b0;
      4'b0100: n7190 = 1'b0;
      4'b0010: n7190 = 1'b1;
      4'b0001: n7190 = 1'b0;
      default: n7190 = 1'b0;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7191 = f_in[2]; // extract
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7188)
      4'b1000: n7192 = n7191;
      4'b0100: n7192 = n7191;
      4'b0010: n7192 = overflow_v;
      4'b0001: n7192 = overflow_v;
      default: n7192 = n7191;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7188)
      4'b1000: n7193 = 1'b0;
      4'b0100: n7193 = 1'b1;
      4'b0010: n7193 = n7169;
      4'b0001: n7193 = halfcarry_v;
      default: n7193 = 1'b0;
    endcase
  /*# t80_alu.vhd:170:13 */
  always @*
    case (n7188)
      4'b1000: n7194 = n7182;
      4'b0100: n7194 = n7178;
      4'b0010: n7194 = q_v;
      4'b0001: n7194 = q_v;
      default: n7194 = n7186;
    endcase
  /*# t80_alu.vhd:192:22 */
  assign n7195 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:192:35 */
  assign n7197 = n7195 == 3'b111;
  /*# t80_alu.vhd:193:42 */
  assign n7198 = busb[3]; // extract
  /*# t80_alu.vhd:194:42 */
  assign n7199 = busb[5]; // extract
  /*# t80_alu.vhd:196:37 */
  assign n7200 = n7194[3]; // extract
  /*# t80_alu.vhd:197:37 */
  assign n7201 = n7194[5]; // extract
  /*# t80_alu.vhd:192:13 */
  assign n7202 = n7197 ? n7198 : n7200;
  /*# t80_alu.vhd:192:13 */
  assign n7203 = n7197 ? n7199 : n7201;
  /*# t80_alu.vhd:199:32 */
  assign n7205 = n7194 == 8'b00000000;
  /*# t80_alu.vhd:202:42 */
  assign n7207 = f_in[6]; // extract
  /*# t80_alu.vhd:201:17 */
  assign n7208 = z16 ? n7207 : 1'b1;
  /*# t80_alu.vhd:199:13 */
  assign n7210 = n7205 ? n7208 : 1'b0;
  /*# t80_alu.vhd:207:33 */
  assign n7211 = n7194[7]; // extract
  /*# t80_alu.vhd:208:24 */
  assign n7212 = alu_op[2:0]; // extract
  /*# t80_alu.vhd:209:13 */
  assign n7214 = n7212 == 3'b000;
  /*# t80_alu.vhd:209:24 */
  assign n7216 = n7212 == 3'b001;
  /*# t80_alu.vhd:209:24 */
  assign n7217 = n7214 | n7216;
  /*# t80_alu.vhd:209:32 */
  assign n7219 = n7212 == 3'b010;
  /*# t80_alu.vhd:209:32 */
  assign n7220 = n7217 | n7219;
  /*# t80_alu.vhd:209:40 */
  assign n7222 = n7212 == 3'b011;
  /*# t80_alu.vhd:209:40 */
  assign n7223 = n7220 | n7222;
  /*# t80_alu.vhd:209:48 */
  assign n7225 = n7212 == 3'b111;
  /*# t80_alu.vhd:209:48 */
  assign n7226 = n7223 | n7225;
  /*# t80_alu.vhd:211:42 */
  assign n7227 = n7194[0]; // extract
  /*# t80_alu.vhd:211:53 */
  assign n7228 = n7194[1]; // extract
  /*# t80_alu.vhd:211:46 */
  assign n7229 = n7227 ^ n7228;
  /*# t80_alu.vhd:211:64 */
  assign n7230 = n7194[2]; // extract
  /*# t80_alu.vhd:211:57 */
  assign n7231 = n7229 ^ n7230;
  /*# t80_alu.vhd:211:75 */
  assign n7232 = n7194[3]; // extract
  /*# t80_alu.vhd:211:68 */
  assign n7233 = n7231 ^ n7232;
  /*# t80_alu.vhd:212:24 */
  assign n7234 = n7194[4]; // extract
  /*# t80_alu.vhd:211:79 */
  assign n7235 = n7233 ^ n7234;
  /*# t80_alu.vhd:212:35 */
  assign n7236 = n7194[5]; // extract
  /*# t80_alu.vhd:212:28 */
  assign n7237 = n7235 ^ n7236;
  /*# t80_alu.vhd:212:46 */
  assign n7238 = n7194[6]; // extract
  /*# t80_alu.vhd:212:39 */
  assign n7239 = n7237 ^ n7238;
  /*# t80_alu.vhd:212:57 */
  assign n7240 = n7194[7]; // extract
  /*# t80_alu.vhd:212:50 */
  assign n7241 = n7239 ^ n7240;
  /*# t80_alu.vhd:211:34 */
  assign n7242 = ~n7241;
  /*# t80_alu.vhd:208:13 */
  always @*
    case (n7226)
      1'b1: n7243 = n7192;
      default: n7243 = n7242;
    endcase
  /*# t80_alu.vhd:215:38 */
  assign n7244 = f_in[7]; // extract
  /*# t80_alu.vhd:216:38 */
  assign n7245 = f_in[6]; // extract
  /*# t80_alu.vhd:217:38 */
  assign n7246 = f_in[2]; // extract
  /*# t80_alu.vhd:214:13 */
  assign n7247 = {n7244, n7245};
  /*# t80_alu.vhd:214:13 */
  assign n7248 = arith16 ? n7246 : n7243;
  /*# t80_alu.vhd:98:9 */
  assign n7249 = {n7211, n7210};
  /*# t80_alu.vhd:214:13 */
  assign n7250 = arith16 ? n7247 : n7249;
  /*# t80_alu.vhd:167:9 */
  assign n7252 = alu_op == 4'b0000;
  /*# t80_alu.vhd:167:21 */
  assign n7254 = alu_op == 4'b0001;
  /*# t80_alu.vhd:167:21 */
  assign n7255 = n7252 | n7254;
  /*# t80_alu.vhd:167:30 */
  assign n7257 = alu_op == 4'b0010;
  /*# t80_alu.vhd:167:30 */
  assign n7258 = n7255 | n7257;
  /*# t80_alu.vhd:167:40 */
  assign n7260 = alu_op == 4'b0011;
  /*# t80_alu.vhd:167:40 */
  assign n7261 = n7258 | n7260;
  /*# t80_alu.vhd:167:49 */
  assign n7263 = alu_op == 4'b0100;
  /*# t80_alu.vhd:167:49 */
  assign n7264 = n7261 | n7263;
  /*# t80_alu.vhd:167:58 */
  assign n7266 = alu_op == 4'b0101;
  /*# t80_alu.vhd:167:58 */
  assign n7267 = n7264 | n7266;
  /*# t80_alu.vhd:167:67 */
  assign n7269 = alu_op == 4'b0110;
  /*# t80_alu.vhd:167:67 */
  assign n7270 = n7267 | n7269;
  /*# t80_alu.vhd:167:76 */
  assign n7272 = alu_op == 4'b0111;
  /*# t80_alu.vhd:167:76 */
  assign n7273 = n7270 | n7272;
  /*# t80_alu.vhd:221:34 */
  assign n7274 = f_in[4]; // extract
  /*# t80_alu.vhd:225:20 */
  assign n7277 = f_in[1]; // extract
  /*# t80_alu.vhd:225:29 */
  assign n7278 = ~n7277;
  /*# t80_alu.vhd:161:18 */
  assign n7279 = {1'b0, busa};
  /*# t80_alu.vhd:228:25 */
  assign n7280 = n7279[3:0]; // extract
  /*# t80_alu.vhd:228:38 */
  assign n7281 = {27'b0, n7280};  // uext
  /*# t80_alu.vhd:228:38 */
  assign n7283 = $unsigned(n7281) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:228:49 */
  assign n7284 = f_in[4]; // extract
  /*# t80_alu.vhd:228:42 */
  assign n7285 = n7283 | n7284;
  /*# t80_alu.vhd:161:18 */
  assign n7286 = {1'b0, busa};
  /*# t80_alu.vhd:229:30 */
  assign n7287 = n7286[3:0]; // extract
  /*# t80_alu.vhd:229:43 */
  assign n7288 = {27'b0, n7287};  // uext
  /*# t80_alu.vhd:229:43 */
  assign n7290 = $unsigned(n7288) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:229:21 */
  assign n7293 = n7290 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:161:18 */
  assign n7294 = {1'b0, busa};
  /*# t80_alu.vhd:234:36 */
  assign n7296 = n7294 + 9'b000000110;
  /*# t80_alu.vhd:228:17 */
  assign n7297 = n7285 ? n7293 : n7274;
  /*# t80_alu.vhd:161:18 */
  assign n7298 = {1'b0, busa};
  /*# t80_alu.vhd:228:17 */
  assign n7299 = n7285 ? n7296 : n7298;
  /*# t80_alu.vhd:237:25 */
  assign n7300 = n7299[8:4]; // extract
  /*# t80_alu.vhd:237:38 */
  assign n7301 = {26'b0, n7300};  // uext
  /*# t80_alu.vhd:237:38 */
  assign n7303 = $unsigned(n7301) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:237:49 */
  assign n7304 = f_in[0]; // extract
  /*# t80_alu.vhd:237:42 */
  assign n7305 = n7303 | n7304;
  /*# t80_alu.vhd:238:36 */
  assign n7307 = n7299 + 9'b001100000;
  /*# t80_alu.vhd:237:17 */
  assign n7308 = n7305 ? n7307 : n7299;
  /*# t80_alu.vhd:161:18 */
  assign n7309 = {1'b0, busa};
  /*# t80_alu.vhd:242:25 */
  assign n7310 = n7309[3:0]; // extract
  /*# t80_alu.vhd:242:38 */
  assign n7311 = {27'b0, n7310};  // uext
  /*# t80_alu.vhd:242:38 */
  assign n7313 = $unsigned(n7311) > $unsigned(31'b0000000000000000000000000001001);
  /*# t80_alu.vhd:242:49 */
  assign n7314 = f_in[4]; // extract
  /*# t80_alu.vhd:242:42 */
  assign n7315 = n7313 | n7314;
  /*# t80_alu.vhd:161:18 */
  assign n7316 = {1'b0, busa};
  /*# t80_alu.vhd:243:29 */
  assign n7317 = n7316[3:0]; // extract
  /*# t80_alu.vhd:243:42 */
  assign n7318 = {27'b0, n7317};  // uext
  /*# t80_alu.vhd:243:42 */
  assign n7320 = $unsigned(n7318) > $unsigned(31'b0000000000000000000000000000101);
  /*# t80_alu.vhd:242:17 */
  assign n7322 = n7327 ? 1'b0 : n7274;
  /*# t80_alu.vhd:161:18 */
  assign n7323 = {1'b0, busa};
  /*# t80_alu.vhd:246:47 */
  assign n7324 = n7323[7:0]; // extract
  /*# t80_alu.vhd:246:60 */
  assign n7326 = n7324 - 8'b00000110;
  /*# t80_alu.vhd:242:17 */
  assign n7327 = n7320 & n7315;
  /*# t80_alu.vhd:242:17 */
  assign n7328 = n7315 ? n7326 : busa;
  /*# t80_alu.vhd:248:35 */
  assign n7329 = {23'b0, busa};  // uext
  /*# t80_alu.vhd:248:35 */
  assign n7331 = $unsigned(n7329) > $unsigned(31'b0000000000000000000000010011001);
  /*# t80_alu.vhd:248:48 */
  assign n7332 = f_in[0]; // extract
  /*# t80_alu.vhd:248:41 */
  assign n7333 = n7331 | n7332;
  /*# t80_alu.vhd:161:18 */
  assign n7334 = {1'b0, n7328};
  /*# t80_alu.vhd:249:36 */
  assign n7336 = n7334 - 9'b101100000;
  /*# t80_alu.vhd:161:18 */
  assign n7337 = {1'b0, n7328};
  /*# t80_alu.vhd:248:17 */
  assign n7338 = n7333 ? n7336 : n7337;
  /*# t80_alu.vhd:225:13 */
  assign n7339 = n7278 ? n7297 : n7322;
  /*# t80_alu.vhd:225:13 */
  assign n7340 = n7278 ? n7308 : n7338;
  /*# t80_alu.vhd:252:35 */
  assign n7341 = n7340[3]; // extract
  /*# t80_alu.vhd:253:35 */
  assign n7342 = n7340[5]; // extract
  /*# t80_alu.vhd:254:34 */
  assign n7343 = f_in[0]; // extract
  /*# t80_alu.vhd:254:51 */
  assign n7344 = n7340[8]; // extract
  /*# t80_alu.vhd:254:43 */
  assign n7345 = n7343 | n7344;
  /*# t80_alu.vhd:255:42 */
  assign n7346 = n7340[7:0]; // extract
  /*# t80_alu.vhd:256:21 */
  assign n7347 = n7340[7:0]; // extract
  /*# t80_alu.vhd:256:34 */
  assign n7349 = n7347 == 8'b00000000;
  /*# t80_alu.vhd:256:13 */
  assign n7352 = n7349 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:261:35 */
  assign n7353 = n7340[7]; // extract
  /*# t80_alu.vhd:262:40 */
  assign n7354 = n7340[0]; // extract
  /*# t80_alu.vhd:262:53 */
  assign n7355 = n7340[1]; // extract
  /*# t80_alu.vhd:262:44 */
  assign n7356 = n7354 ^ n7355;
  /*# t80_alu.vhd:262:66 */
  assign n7357 = n7340[2]; // extract
  /*# t80_alu.vhd:262:57 */
  assign n7358 = n7356 ^ n7357;
  /*# t80_alu.vhd:262:79 */
  assign n7359 = n7340[3]; // extract
  /*# t80_alu.vhd:262:70 */
  assign n7360 = n7358 ^ n7359;
  /*# t80_alu.vhd:263:22 */
  assign n7361 = n7340[4]; // extract
  /*# t80_alu.vhd:262:83 */
  assign n7362 = n7360 ^ n7361;
  /*# t80_alu.vhd:263:35 */
  assign n7363 = n7340[5]; // extract
  /*# t80_alu.vhd:263:26 */
  assign n7364 = n7362 ^ n7363;
  /*# t80_alu.vhd:263:48 */
  assign n7365 = n7340[6]; // extract
  /*# t80_alu.vhd:263:39 */
  assign n7366 = n7364 ^ n7365;
  /*# t80_alu.vhd:263:61 */
  assign n7367 = n7340[7]; // extract
  /*# t80_alu.vhd:263:52 */
  assign n7368 = n7366 ^ n7367;
  /*# t80_alu.vhd:262:30 */
  assign n7369 = ~n7368;
  /*# t80_alu.vhd:219:9 */
  assign n7371 = alu_op == 4'b1100;
  /*# t80_alu.vhd:266:36 */
  assign n7372 = busa[7:4]; // extract
  /*# t80_alu.vhd:267:22 */
  assign n7373 = alu_op[0]; // extract
  /*# t80_alu.vhd:268:40 */
  assign n7374 = busb[7:4]; // extract
  /*# t80_alu.vhd:270:40 */
  assign n7375 = busb[3:0]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7376 = n7373 ? n7374 : n7375;
  /*# t80_alu.vhd:160:18 */
  assign n7379 = {n7372, n7376};
  /*# t80_alu.vhd:274:33 */
  assign n7380 = n7379[3]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7381 = {n7372, n7376};
  /*# t80_alu.vhd:275:33 */
  assign n7382 = n7381[5]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7384 = {n7372, n7376};
  /*# t80_alu.vhd:276:32 */
  assign n7385 = n7384 == 8'b00000000;
  /*# t80_alu.vhd:276:13 */
  assign n7388 = n7385 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:160:18 */
  assign n7389 = {n7372, n7376};
  /*# t80_alu.vhd:281:33 */
  assign n7390 = n7389[7]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7391 = {n7372, n7376};
  /*# t80_alu.vhd:282:38 */
  assign n7392 = n7391[0]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7393 = {n7372, n7376};
  /*# t80_alu.vhd:282:49 */
  assign n7394 = n7393[1]; // extract
  /*# t80_alu.vhd:282:42 */
  assign n7395 = n7392 ^ n7394;
  /*# t80_alu.vhd:160:18 */
  assign n7396 = {n7372, n7376};
  /*# t80_alu.vhd:282:60 */
  assign n7397 = n7396[2]; // extract
  /*# t80_alu.vhd:282:53 */
  assign n7398 = n7395 ^ n7397;
  /*# t80_alu.vhd:160:18 */
  assign n7399 = {n7372, n7376};
  /*# t80_alu.vhd:282:71 */
  assign n7400 = n7399[3]; // extract
  /*# t80_alu.vhd:282:64 */
  assign n7401 = n7398 ^ n7400;
  /*# t80_alu.vhd:160:18 */
  assign n7402 = {n7372, n7376};
  /*# t80_alu.vhd:283:20 */
  assign n7403 = n7402[4]; // extract
  /*# t80_alu.vhd:282:75 */
  assign n7404 = n7401 ^ n7403;
  /*# t80_alu.vhd:160:18 */
  assign n7405 = {n7372, n7376};
  /*# t80_alu.vhd:283:31 */
  assign n7406 = n7405[5]; // extract
  /*# t80_alu.vhd:283:24 */
  assign n7407 = n7404 ^ n7406;
  /*# t80_alu.vhd:160:18 */
  assign n7408 = {n7372, n7376};
  /*# t80_alu.vhd:283:42 */
  assign n7409 = n7408[6]; // extract
  /*# t80_alu.vhd:283:35 */
  assign n7410 = n7407 ^ n7409;
  /*# t80_alu.vhd:160:18 */
  assign n7411 = {n7372, n7376};
  /*# t80_alu.vhd:283:53 */
  assign n7412 = n7411[7]; // extract
  /*# t80_alu.vhd:283:46 */
  assign n7413 = n7410 ^ n7412;
  /*# t80_alu.vhd:282:30 */
  assign n7414 = ~n7413;
  /*# t80_alu.vhd:264:9 */
  assign n7416 = alu_op == 4'b1101;
  /*# t80_alu.vhd:264:21 */
  assign n7418 = alu_op == 4'b1110;
  /*# t80_alu.vhd:264:21 */
  assign n7419 = n7416 | n7418;
  /*# t80_alu.vhd:286:37 */
  assign n7420 = busb & bitmask;
  /*# t80_alu.vhd:287:33 */
  assign n7421 = n7420[7]; // extract
  /*# t80_alu.vhd:288:32 */
  assign n7423 = n7420 == 8'b00000000;
  /*# t80_alu.vhd:288:13 */
  assign n7428 = n7423 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:288:13 */
  assign n7429 = n7423 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:297:30 */
  assign n7432 = ir[2:0]; // extract
  /*# t80_alu.vhd:297:43 */
  assign n7434 = n7432 == 3'b110;
  /*# t80_alu.vhd:297:63 */
  assign n7436 = xy_state != 2'b00;
  /*# t80_alu.vhd:297:51 */
  assign n7437 = n7434 | n7436;
  /*# t80_alu.vhd:298:52 */
  assign n7438 = wz[11]; // extract
  /*# t80_alu.vhd:299:52 */
  assign n7439 = wz[13]; // extract
  /*# t80_alu.vhd:301:38 */
  assign n7440 = busb[3]; // extract
  /*# t80_alu.vhd:302:38 */
  assign n7441 = busb[5]; // extract
  /*# t80_alu.vhd:297:25 */
  assign n7442 = n7437 ? n7438 : n7440;
  /*# t80_alu.vhd:297:25 */
  assign n7443 = n7437 ? n7439 : n7441;
  /*# t80_alu.vhd:284:9 */
  assign n7445 = alu_op == 4'b1001;
  /*# t80_alu.vhd:306:37 */
  assign n7446 = busb | bitmask;
  /*# t80_alu.vhd:304:9 */
  assign n7448 = alu_op == 4'b1010;
  /*# t80_alu.vhd:309:41 */
  assign n7449 = ~bitmask;
  /*# t80_alu.vhd:309:37 */
  assign n7450 = busb & n7449;
  /*# t80_alu.vhd:307:9 */
  assign n7452 = alu_op == 4'b1011;
  /*# t80_alu.vhd:312:20 */
  assign n7453 = ir[5:3]; // extract
  /*# t80_alu.vhd:314:40 */
  assign n7454 = busa[6:0]; // extract
  /*# t80_alu.vhd:315:31 */
  assign n7455 = busa[7]; // extract
  /*# t80_alu.vhd:316:38 */
  assign n7456 = busa[7]; // extract
  /*# t80_alu.vhd:313:13 */
  assign n7458 = n7453 == 3'b000;
  /*# t80_alu.vhd:318:40 */
  assign n7459 = busa[6:0]; // extract
  /*# t80_alu.vhd:319:31 */
  assign n7460 = f_in[0]; // extract
  /*# t80_alu.vhd:320:38 */
  assign n7461 = busa[7]; // extract
  /*# t80_alu.vhd:317:13 */
  assign n7463 = n7453 == 3'b010;
  /*# t80_alu.vhd:322:40 */
  assign n7464 = busa[7:1]; // extract
  /*# t80_alu.vhd:323:31 */
  assign n7465 = busa[0]; // extract
  /*# t80_alu.vhd:324:38 */
  assign n7466 = busa[0]; // extract
  /*# t80_alu.vhd:321:13 */
  assign n7468 = n7453 == 3'b001;
  /*# t80_alu.vhd:326:40 */
  assign n7469 = busa[7:1]; // extract
  /*# t80_alu.vhd:327:31 */
  assign n7470 = f_in[0]; // extract
  /*# t80_alu.vhd:328:38 */
  assign n7471 = busa[0]; // extract
  /*# t80_alu.vhd:325:13 */
  assign n7473 = n7453 == 3'b011;
  /*# t80_alu.vhd:330:40 */
  assign n7474 = busa[6:0]; // extract
  /*# t80_alu.vhd:332:38 */
  assign n7476 = busa[7]; // extract
  /*# t80_alu.vhd:329:13 */
  assign n7478 = n7453 == 3'b100;
  /*# t80_alu.vhd:339:44 */
  assign n7479 = busa[6:0]; // extract
  /*# t80_alu.vhd:341:42 */
  assign n7481 = busa[7]; // extract
  /*# t80_alu.vhd:333:13 */
  assign n7483 = n7453 == 3'b110;
  /*# t80_alu.vhd:344:40 */
  assign n7484 = busa[7:1]; // extract
  /*# t80_alu.vhd:345:31 */
  assign n7485 = busa[7]; // extract
  /*# t80_alu.vhd:346:38 */
  assign n7486 = busa[0]; // extract
  /*# t80_alu.vhd:343:13 */
  assign n7488 = n7453 == 3'b101;
  /*# t80_alu.vhd:348:40 */
  assign n7489 = busa[7:1]; // extract
  /*# t80_alu.vhd:350:38 */
  assign n7491 = busa[0]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7492 = {n7488, n7483, n7478, n7473, n7468, n7463, n7458};
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7492)
      7'b1000000: n7493 = n7486;
      7'b0100000: n7493 = n7481;
      7'b0010000: n7493 = n7476;
      7'b0001000: n7493 = n7471;
      7'b0000100: n7493 = n7466;
      7'b0000010: n7493 = n7461;
      7'b0000001: n7493 = n7456;
      default: n7493 = n7491;
    endcase
  /*# t80_alu.vhd:322:40 */
  assign n7494 = n7464[0]; // extract
  /*# t80_alu.vhd:326:40 */
  assign n7495 = n7469[0]; // extract
  /*# t80_alu.vhd:344:40 */
  assign n7496 = n7484[0]; // extract
  /*# t80_alu.vhd:348:40 */
  assign n7497 = n7489[0]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7492)
      7'b1000000: n7498 = n7496;
      7'b0100000: n7498 = 1'b1;
      7'b0010000: n7498 = 1'b0;
      7'b0001000: n7498 = n7495;
      7'b0000100: n7498 = n7494;
      7'b0000010: n7498 = n7460;
      7'b0000001: n7498 = n7455;
      default: n7498 = n7497;
    endcase
  /*# t80_alu.vhd:314:40 */
  assign n7499 = n7454[5:0]; // extract
  /*# t80_alu.vhd:318:40 */
  assign n7500 = n7459[5:0]; // extract
  /*# t80_alu.vhd:322:40 */
  assign n7501 = n7464[6:1]; // extract
  /*# t80_alu.vhd:326:40 */
  assign n7502 = n7469[6:1]; // extract
  /*# t80_alu.vhd:330:40 */
  assign n7503 = n7474[5:0]; // extract
  /*# t80_alu.vhd:339:44 */
  assign n7504 = n7479[5:0]; // extract
  /*# t80_alu.vhd:344:40 */
  assign n7505 = n7484[6:1]; // extract
  /*# t80_alu.vhd:348:40 */
  assign n7506 = n7489[6:1]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7492)
      7'b1000000: n7507 = n7505;
      7'b0100000: n7507 = n7504;
      7'b0010000: n7507 = n7503;
      7'b0001000: n7507 = n7502;
      7'b0000100: n7507 = n7501;
      7'b0000010: n7507 = n7500;
      7'b0000001: n7507 = n7499;
      default: n7507 = n7506;
    endcase
  /*# t80_alu.vhd:314:40 */
  assign n7508 = n7454[6]; // extract
  /*# t80_alu.vhd:318:40 */
  assign n7509 = n7459[6]; // extract
  /*# t80_alu.vhd:330:40 */
  assign n7510 = n7474[6]; // extract
  /*# t80_alu.vhd:339:44 */
  assign n7511 = n7479[6]; // extract
  /*# t80_alu.vhd:312:13 */
  always @*
    case (n7492)
      7'b1000000: n7512 = n7485;
      7'b0100000: n7512 = n7511;
      7'b0010000: n7512 = n7510;
      7'b0001000: n7512 = n7470;
      7'b0000100: n7512 = n7465;
      7'b0000010: n7512 = n7509;
      7'b0000001: n7512 = n7508;
      default: n7512 = 1'b0;
    endcase
  /*# t80_alu.vhd:160:18 */
  assign n7515 = {n7512, n7507, n7498};
  /*# t80_alu.vhd:354:33 */
  assign n7516 = n7515[3]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7517 = {n7512, n7507, n7498};
  /*# t80_alu.vhd:355:33 */
  assign n7518 = n7517[5]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7519 = {n7512, n7507, n7498};
  /*# t80_alu.vhd:356:33 */
  assign n7520 = n7519[7]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7522 = {n7512, n7507, n7498};
  /*# t80_alu.vhd:357:32 */
  assign n7523 = n7522 == 8'b00000000;
  /*# t80_alu.vhd:357:13 */
  assign n7526 = n7523 ? 1'b1 : 1'b0;
  /*# t80_alu.vhd:160:18 */
  assign n7527 = {n7512, n7507, n7498};
  /*# t80_alu.vhd:362:38 */
  assign n7528 = n7527[0]; // extract
  /*# t80_alu.vhd:160:18 */
  assign n7529 = {n7512, n7507, n7498};
  /*# t80_alu.vhd:362:49 */
  assign n7530 = n7529[1]; // extract
  /*# t80_alu.vhd:362:42 */
  assign n7531 = n7528 ^ n7530;
  /*# t80_alu.vhd:160:18 */
  assign n7532 = {n7512, n7507, n7498};
  /*# t80_alu.vhd:362:60 */
  assign n7533 = n7532[2]; // extract
  /*# t80_alu.vhd:362:53 */
  assign n7534 = n7531 ^ n7533;
  /*# t80_alu.vhd:160:18 */
  assign n7535 = {n7512, n7507, n7498};
  /*# t80_alu.vhd:362:71 */
  assign n7536 = n7535[3]; // extract
  /*# t80_alu.vhd:362:64 */
  assign n7537 = n7534 ^ n7536;
  /*# t80_alu.vhd:160:18 */
  assign n7538 = {n7512, n7507, n7498};
  /*# t80_alu.vhd:363:20 */
  assign n7539 = n7538[4]; // extract
  /*# t80_alu.vhd:362:75 */
  assign n7540 = n7537 ^ n7539;
  /*# t80_alu.vhd:160:18 */
  assign n7541 = {n7512, n7507, n7498};
  /*# t80_alu.vhd:363:31 */
  assign n7542 = n7541[5]; // extract
  /*# t80_alu.vhd:363:24 */
  assign n7543 = n7540 ^ n7542;
  /*# t80_alu.vhd:160:18 */
  assign n7544 = {n7512, n7507, n7498};
  /*# t80_alu.vhd:363:42 */
  assign n7545 = n7544[6]; // extract
  /*# t80_alu.vhd:363:35 */
  assign n7546 = n7543 ^ n7545;
  /*# t80_alu.vhd:160:18 */
  assign n7547 = {n7512, n7507, n7498};
  /*# t80_alu.vhd:363:53 */
  assign n7548 = n7547[7]; // extract
  /*# t80_alu.vhd:363:46 */
  assign n7549 = n7546 ^ n7548;
  /*# t80_alu.vhd:362:30 */
  assign n7550 = ~n7549;
  /*# t80_alu.vhd:364:21 */
  assign n7552 = iset == 2'b00;
  /*# t80_alu.vhd:365:38 */
  assign n7553 = f_in[2]; // extract
  /*# t80_alu.vhd:366:38 */
  assign n7554 = f_in[7]; // extract
  /*# t80_alu.vhd:367:38 */
  assign n7555 = f_in[6]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7556 = {n7554, n7555};
  /*# t80_alu.vhd:364:13 */
  assign n7557 = n7552 ? n7553 : n7550;
  /*# t80_alu.vhd:98:9 */
  assign n7558 = {n7520, n7526};
  /*# t80_alu.vhd:364:13 */
  assign n7559 = n7552 ? n7556 : n7558;
  /*# t80_alu.vhd:310:9 */
  assign n7561 = alu_op == 4'b1000;
  /*# t80_alu.vhd:166:9 */
  assign n7562 = {n7561, n7452, n7448, n7445, n7419, n7371, n7273};
  /*# t80_alu.vhd:98:9 */
  assign n7563 = f_in[0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7562)
      7'b1000000: n7564 = n7493;
      7'b0100000: n7564 = n7563;
      7'b0010000: n7564 = n7563;
      7'b0001000: n7564 = n7563;
      7'b0000100: n7564 = n7563;
      7'b0000010: n7564 = n7345;
      7'b0000001: n7564 = n7189;
      default: n7564 = n7563;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7565 = f_in[1]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7562)
      7'b1000000: n7566 = 1'b0;
      7'b0100000: n7566 = n7565;
      7'b0010000: n7566 = n7565;
      7'b0001000: n7566 = 1'b0;
      7'b0000100: n7566 = 1'b0;
      7'b0000010: n7566 = n7565;
      7'b0000001: n7566 = n7190;
      default: n7566 = n7565;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7567 = f_in[2]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7562)
      7'b1000000: n7568 = n7557;
      7'b0100000: n7568 = n7567;
      7'b0010000: n7568 = n7567;
      7'b0001000: n7568 = n7428;
      7'b0000100: n7568 = n7414;
      7'b0000010: n7568 = n7369;
      7'b0000001: n7568 = n7248;
      default: n7568 = n7567;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7569 = f_in[3]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7562)
      7'b1000000: n7570 = n7516;
      7'b0100000: n7570 = n7569;
      7'b0010000: n7570 = n7569;
      7'b0001000: n7570 = n7442;
      7'b0000100: n7570 = n7380;
      7'b0000010: n7570 = n7341;
      7'b0000001: n7570 = n7202;
      default: n7570 = n7569;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7571 = f_in[4]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7562)
      7'b1000000: n7572 = 1'b0;
      7'b0100000: n7572 = n7571;
      7'b0010000: n7572 = n7571;
      7'b0001000: n7572 = 1'b1;
      7'b0000100: n7572 = 1'b0;
      7'b0000010: n7572 = n7339;
      7'b0000001: n7572 = n7193;
      default: n7572 = n7571;
    endcase
  /*# t80_alu.vhd:98:9 */
  assign n7573 = f_in[5]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7562)
      7'b1000000: n7574 = n7518;
      7'b0100000: n7574 = n7573;
      7'b0010000: n7574 = n7573;
      7'b0001000: n7574 = n7443;
      7'b0000100: n7574 = n7382;
      7'b0000010: n7574 = n7342;
      7'b0000001: n7574 = n7203;
      default: n7574 = n7573;
    endcase
  /*# t80_alu.vhd:214:13 */
  assign n7575 = n7250[0]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7576 = n7559[0]; // extract
  /*# t80_alu.vhd:98:9 */
  assign n7577 = f_in[6]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7562)
      7'b1000000: n7578 = n7576;
      7'b0100000: n7578 = n7577;
      7'b0010000: n7578 = n7577;
      7'b0001000: n7578 = n7429;
      7'b0000100: n7578 = n7388;
      7'b0000010: n7578 = n7352;
      7'b0000001: n7578 = n7575;
      default: n7578 = n7577;
    endcase
  /*# t80_alu.vhd:214:13 */
  assign n7579 = n7250[1]; // extract
  /*# t80_alu.vhd:364:13 */
  assign n7580 = n7559[1]; // extract
  /*# t80_alu.vhd:98:9 */
  assign n7581 = f_in[7]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7562)
      7'b1000000: n7582 = n7580;
      7'b0100000: n7582 = n7581;
      7'b0010000: n7582 = n7581;
      7'b0001000: n7582 = n7421;
      7'b0000100: n7582 = n7390;
      7'b0000010: n7582 = n7353;
      7'b0000001: n7582 = n7579;
      default: n7582 = n7581;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7590 = n7194[0]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7591 = n7346[0]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7592 = n7376[0]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7593 = n7420[0]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7594 = n7446[0]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7595 = n7450[0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7562)
      7'b1000000: n7597 = n7498;
      7'b0100000: n7597 = n7595;
      7'b0010000: n7597 = n7594;
      7'b0001000: n7597 = n7593;
      7'b0000100: n7597 = n7592;
      7'b0000010: n7597 = n7591;
      7'b0000001: n7597 = n7590;
      default: n7597 = 1'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7598 = n7194[3:1]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7599 = n7346[3:1]; // extract
  /*# t80_alu.vhd:267:13 */
  assign n7600 = n7376[3:1]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7601 = n7420[3:1]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7602 = n7446[3:1]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7603 = n7450[3:1]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7604 = n7507[2:0]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7562)
      7'b1000000: n7606 = n7604;
      7'b0100000: n7606 = n7603;
      7'b0010000: n7606 = n7602;
      7'b0001000: n7606 = n7601;
      7'b0000100: n7606 = n7600;
      7'b0000010: n7606 = n7599;
      7'b0000001: n7606 = n7598;
      default: n7606 = 3'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7607 = n7194[6:4]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7608 = n7346[6:4]; // extract
  /*# t80_alu.vhd:266:36 */
  assign n7609 = n7372[2:0]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7610 = n7420[6:4]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7611 = n7446[6:4]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7612 = n7450[6:4]; // extract
  /*# t80_alu.vhd:312:13 */
  assign n7613 = n7507[5:3]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7562)
      7'b1000000: n7615 = n7613;
      7'b0100000: n7615 = n7612;
      7'b0010000: n7615 = n7611;
      7'b0001000: n7615 = n7610;
      7'b0000100: n7615 = n7609;
      7'b0000010: n7615 = n7608;
      7'b0000001: n7615 = n7607;
      default: n7615 = 3'bX;
    endcase
  /*# t80_alu.vhd:170:13 */
  assign n7616 = n7194[7]; // extract
  /*# t80_alu.vhd:255:42 */
  assign n7617 = n7346[7]; // extract
  /*# t80_alu.vhd:266:36 */
  assign n7618 = n7372[3]; // extract
  /*# t80_alu.vhd:286:37 */
  assign n7619 = n7420[7]; // extract
  /*# t80_alu.vhd:306:37 */
  assign n7620 = n7446[7]; // extract
  /*# t80_alu.vhd:309:37 */
  assign n7621 = n7450[7]; // extract
  /*# t80_alu.vhd:166:9 */
  always @*
    case (n7562)
      7'b1000000: n7623 = n7512;
      7'b0100000: n7623 = n7621;
      7'b0010000: n7623 = n7620;
      7'b0001000: n7623 = n7619;
      7'b0000100: n7623 = n7618;
      7'b0000010: n7623 = n7617;
      7'b0000001: n7623 = n7616;
      default: n7623 = 1'bX;
    endcase
  /*# t80_alu.vhd:160:18 */
  assign n7631 = {n7623, n7615, n7606, n7597};
  /*# t80_alu.vhd:129:13 */
  assign n7634 = {n7150, n7128, n7106};
  /*# t80_alu.vhd:98:9 */
  assign n7635 = {n7582, n7578, n7574, n7572, n7570, n7568, n7566, n7564};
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
  wire [2:0] n2014;
  wire [2:0] n2015;
  wire [1:0] n2016;
  wire n2018;
  wire [2:0] n2021;
  wire [2:0] n2022;
  wire [3:0] n2024;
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
  wire n2169;
  wire n2170;
  wire [30:0] n2171;
  wire n2173;
  reg n2176;
  reg n2179;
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
  wire n2204;
  wire n2206;
  wire [1:0] n2207;
  reg n2210;
  reg [2:0] n2212;
  reg [2:0] n2215;
  wire n2217;
  wire n2219;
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
  wire [30:0] n2236;
  wire n2239;
  wire n2241;
  wire [1:0] n2242;
  reg [2:0] n2244;
  reg n2246;
  reg [2:0] n2249;
  reg n2252;
  wire n2254;
  wire n2256;
  wire n2257;
  wire n2259;
  wire n2260;
  wire n2262;
  wire n2263;
  wire n2265;
  wire n2266;
  wire n2268;
  wire n2269;
  wire n2271;
  wire n2272;
  wire [30:0] n2273;
  wire n2276;
  wire n2278;
  wire [1:0] n2279;
  reg n2282;
  reg [2:0] n2284;
  reg n2286;
  reg [2:0] n2289;
  reg n2292;
  wire n2294;
  wire [30:0] n2295;
  wire n2297;
  wire n2299;
  wire [1:0] n2300;
  reg n2303;
  reg [2:0] n2306;
  reg [1:0] n2309;
  wire n2311;
  wire [30:0] n2312;
  wire n2314;
  wire n2316;
  wire [1:0] n2317;
  reg n2320;
  reg [2:0] n2323;
  reg [1:0] n2326;
  wire n2328;
  wire [30:0] n2329;
  wire n2331;
  wire n2333;
  wire n2335;
  wire [2:0] n2336;
  reg n2340;
  reg n2343;
  reg [2:0] n2346;
  reg n2349;
  reg [1:0] n2352;
  wire n2354;
  wire [30:0] n2355;
  wire n2357;
  wire n2359;
  wire [1:0] n2360;
  reg [3:0] n2363;
  reg [2:0] n2366;
  reg [1:0] n2369;
  reg n2372;
  wire n2374;
  wire [30:0] n2375;
  wire n2377;
  wire n2379;
  wire [1:0] n2380;
  reg [3:0] n2383;
  reg [2:0] n2386;
  reg [1:0] n2389;
  reg n2392;
  wire n2394;
  wire [30:0] n2395;
  wire n2397;
  wire n2399;
  wire n2401;
  wire [2:0] n2402;
  reg n2406;
  reg [3:0] n2409;
  reg [2:0] n2412;
  reg n2415;
  reg [1:0] n2418;
  reg n2421;
  wire n2423;
  wire [30:0] n2424;
  wire n2426;
  wire [2:0] n2428;
  wire [2:0] n2430;
  wire n2433;
  wire n2435;
  wire n2437;
  wire [2:0] n2439;
  wire [2:0] n2441;
  wire n2444;
  wire n2446;
  wire [1:0] n2447;
  reg n2451;
  reg n2455;
  reg [2:0] n2457;
  reg n2459;
  wire n2461;
  wire n2463;
  wire n2464;
  wire n2466;
  wire n2467;
  wire n2469;
  wire n2470;
  wire [30:0] n2471;
  wire n2473;
  wire n2475;
  wire n2478;
  wire n2481;
  wire [3:0] n2482;
  reg n2486;
  reg n2489;
  reg n2493;
  reg [2:0] n2495;
  reg [2:0] n2499;
  reg n2502;
  reg n2505;
  wire n2507;
  wire [30:0] n2508;
  wire n2510;
  wire n2512;
  wire n2514;
  wire n2516;
  wire [3:0] n2517;
  reg n2521;
  reg n2524;
  reg [3:0] n2528;
  reg [2:0] n2532;
  reg n2535;
  reg n2538;
  reg n2542;
  wire n2544;
  wire n2546;
  wire [30:0] n2547;
  wire n2549;
  wire [3:0] n2552;
  wire [3:0] n2554;
  wire n2556;
  wire n2558;
  wire [3:0] n2561;
  wire [3:0] n2563;
  wire n2565;
  wire n2567;
  wire [2:0] n2568;
  reg [2:0] n2570;
  reg [3:0] n2574;
  reg [3:0] n2576;
  reg [2:0] n2580;
  reg n2584;
  wire n2586;
  wire n2588;
  wire n2589;
  wire n2591;
  wire n2592;
  wire n2594;
  wire n2595;
  wire [30:0] n2596;
  wire n2598;
  wire n2600;
  wire [2:0] n2602;
  wire [2:0] n2604;
  wire n2607;
  wire n2609;
  wire n2611;
  wire [2:0] n2613;
  wire [2:0] n2615;
  wire n2618;
  wire n2620;
  wire [2:0] n2621;
  reg [3:0] n2625;
  reg n2629;
  reg [2:0] n2631;
  reg n2633;
  reg [2:0] n2637;
  wire n2639;
  wire n2641;
  wire n2642;
  wire n2644;
  wire n2645;
  wire n2647;
  wire n2648;
  wire n2650;
  wire n2652;
  wire n2654;
  wire [30:0] n2655;
  wire n2657;
  wire n2659;
  wire n2661;
  wire n2663;
  wire n2665;
  wire [4:0] n2666;
  reg [2:0] n2669;
  reg [3:0] n2673;
  reg n2677;
  reg [3:0] n2681;
  reg [3:0] n2685;
  reg [2:0] n2691;
  reg n2694;
  reg n2697;
  reg n2701;
  wire n2703;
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
  wire n2843;
  wire n2844;
  wire n2846;
  wire n2847;
  wire n2849;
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
  wire [30:0] n2872;
  wire n2874;
  wire n2877;
  wire [1:0] n2878;
  reg n2881;
  reg [2:0] n2883;
  reg [2:0] n2885;
  reg n2888;
  reg [2:0] n2891;
  wire n2893;
  wire n2895;
  wire n2896;
  wire n2898;
  wire n2899;
  wire n2901;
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
  wire n2920;
  wire n2923;
  wire [2:0] n2925;
  wire [2:0] n2927;
  wire n2930;
  wire n2932;
  wire n2934;
  wire n2935;
  wire n2937;
  wire n2938;
  wire n2940;
  wire n2941;
  wire n2943;
  wire n2944;
  wire n2946;
  wire n2947;
  wire n2949;
  wire n2950;
  wire n2952;
  wire n2953;
  wire n2955;
  wire n2957;
  wire n2958;
  wire n2960;
  wire n2961;
  wire n2963;
  wire n2964;
  wire n2966;
  wire n2967;
  wire n2969;
  wire n2970;
  wire n2972;
  wire n2973;
  wire [30:0] n2974;
  wire n2976;
  wire n2978;
  wire n2980;
  wire [2:0] n2981;
  reg [2:0] n2983;
  reg n2986;
  reg [2:0] n2988;
  reg [3:0] n2991;
  reg [3:0] n2993;
  reg n2996;
  reg n2999;
  reg [2:0] n3003;
  reg n3006;
  wire n3008;
  wire n3010;
  wire n3012;
  wire n3013;
  wire n3015;
  wire n3016;
  wire n3018;
  wire n3019;
  wire n3021;
  wire n3022;
  wire n3024;
  wire n3025;
  wire n3027;
  wire n3028;
  wire [30:0] n3029;
  wire n3031;
  wire n3033;
  wire n3035;
  wire [2:0] n3036;
  reg [2:0] n3038;
  reg n3041;
  reg [2:0] n3043;
  reg [3:0] n3046;
  reg [3:0] n3048;
  reg n3051;
  reg n3054;
  reg [2:0] n3058;
  reg n3061;
  wire n3063;
  wire n3066;
  wire n3068;
  wire n3070;
  wire n3072;
  wire [30:0] n3073;
  wire n3075;
  wire n3077;
  wire n3079;
  wire [2:0] n3080;
  reg [2:0] n3082;
  reg [3:0] n3086;
  reg [3:0] n3090;
  reg [2:0] n3094;
  reg n3098;
  wire [30:0] n3099;
  wire n3101;
  wire n3103;
  wire n3105;
  wire n3107;
  wire n3109;
  wire [4:0] n3110;
  reg [2:0] n3112;
  reg n3115;
  reg [3:0] n3119;
  reg [3:0] n3123;
  reg [2:0] n3127;
  reg n3130;
  reg n3134;
  reg n3138;
  wire [2:0] n3141;
  wire [2:0] n3142;
  wire n3144;
  wire [3:0] n3146;
  wire [3:0] n3148;
  wire [2:0] n3150;
  wire n3152;
  wire n3154;
  wire n3156;
  wire [2:0] n3158;
  wire [2:0] n3159;
  wire n3161;
  wire [3:0] n3162;
  wire [3:0] n3163;
  wire [2:0] n3164;
  wire n3166;
  wire n3168;
  wire n3169;
  wire n3171;
  wire n3173;
  wire n3175;
  wire n3177;
  wire [30:0] n3178;
  wire [1:0] n3180;
  wire [30:0] n3181;
  wire [1:0] n3182;
  wire n3185;
  wire n3187;
  wire n3188;
  wire n3190;
  wire n3191;
  reg n3193;
  reg [1:0] n3195;
  reg n3198;
  wire n3200;
  wire [1:0] n3202;
  wire [30:0] n3203;
  wire [1:0] n3204;
  wire n3206;
  wire n3208;
  wire n3209;
  wire n3211;
  wire n3212;
  reg n3215;
  reg [1:0] n3217;
  reg n3220;
  wire n3222;
  wire [1:0] n3223;
  reg [2:0] n3225;
  reg n3229;
  reg [2:0] n3231;
  reg n3233;
  reg [1:0] n3235;
  reg n3237;
  reg [3:0] n3240;
  reg n3244;
  reg n3248;
  reg [1:0] n3251;
  reg n3255;
  wire n3257;
  wire n3259;
  wire n3260;
  wire n3262;
  wire n3263;
  wire n3265;
  wire n3266;
  wire n3269;
  wire n3271;
  wire n3272;
  wire n3274;
  wire n3275;
  wire n3277;
  wire n3278;
  wire n3281;
  wire n3283;
  wire n3284;
  wire n3286;
  wire n3287;
  wire n3289;
  wire n3290;
  wire n3293;
  wire n3295;
  wire n3296;
  wire n3298;
  wire n3299;
  wire n3301;
  wire n3302;
  wire [30:0] n3303;
  wire n3305;
  wire n3307;
  wire [1:0] n3308;
  reg n3312;
  reg n3315;
  reg n3318;
  reg n3321;
  wire n3323;
  wire [30:0] n3325;
  wire n3327;
  wire [2:0] n3329;
  wire n3334;
  wire n3335;
  wire n3337;
  wire n3338;
  wire n3340;
  wire n3341;
  wire n3342;
  wire n3344;
  wire n3345;
  wire n3347;
  wire n3348;
  wire n3349;
  wire n3351;
  wire n3352;
  wire n3354;
  wire n3355;
  wire n3356;
  wire n3358;
  wire n3359;
  wire n3361;
  wire [7:0] n3362;
  reg n3364;
  wire n3367;
  wire n3369;
  wire [1:0] n3370;
  reg n3374;
  reg n3376;
  reg n3379;
  reg n3382;
  wire n3384;
  wire n3386;
  wire n3387;
  wire n3389;
  wire n3390;
  wire n3392;
  wire n3393;
  wire n3395;
  wire n3396;
  wire n3398;
  wire n3399;
  wire n3401;
  wire n3402;
  wire n3404;
  wire n3405;
  wire [30:0] n3406;
  wire n3408;
  wire n3410;
  wire [1:0] n3411;
  reg [2:0] n3413;
  reg n3416;
  reg n3419;
  reg n3422;
  wire n3424;
  wire [30:0] n3425;
  wire n3426;
  wire n3427;
  wire [2:0] n3430;
  wire n3432;
  wire n3434;
  wire [1:0] n3435;
  reg [2:0] n3437;
  reg [2:0] n3440;
  reg n3443;
  reg n3446;
  reg n3449;
  wire n3451;
  wire [30:0] n3452;
  wire n3453;
  wire [2:0] n3456;
  wire n3458;
  wire n3460;
  wire [1:0] n3461;
  reg [2:0] n3463;
  reg [2:0] n3466;
  reg n3469;
  reg n3472;
  reg n3475;
  wire n3477;
  wire [30:0] n3478;
  wire n3479;
  wire n3480;
  wire [2:0] n3483;
  wire n3485;
  wire n3487;
  wire [1:0] n3488;
  reg [2:0] n3490;
  reg [2:0] n3493;
  reg n3496;
  reg n3499;
  reg n3502;
  wire n3504;
  wire [30:0] n3505;
  wire n3506;
  wire [2:0] n3509;
  wire n3511;
  wire n3513;
  wire [1:0] n3514;
  reg [2:0] n3516;
  reg [2:0] n3519;
  reg n3522;
  reg n3525;
  reg n3528;
  wire n3530;
  wire n3532;
  wire [30:0] n3533;
  wire n3536;
  wire n3538;
  wire n3540;
  wire [2:0] n3541;
  reg [2:0] n3544;
  reg n3547;
  reg n3550;
  reg [2:0] n3552;
  reg [3:0] n3555;
  reg [3:0] n3557;
  reg n3560;
  reg n3563;
  reg n3567;
  reg n3570;
  wire n3572;
  wire [30:0] n3573;
  wire n3575;
  wire n3577;
  wire n3579;
  wire n3581;
  wire [3:0] n3582;
  reg [2:0] n3584;
  reg n3588;
  reg [3:0] n3592;
  reg [3:0] n3596;
  reg [2:0] n3600;
  reg n3603;
  reg n3606;
  reg n3609;
  reg n3613;
  wire n3615;
  wire [30:0] n3618;
  wire n3620;
  wire [2:0] n3622;
  wire n3627;
  wire n3628;
  wire n3630;
  wire n3631;
  wire n3633;
  wire n3634;
  wire n3635;
  wire n3637;
  wire n3638;
  wire n3640;
  wire n3641;
  wire n3642;
  wire n3644;
  wire n3645;
  wire n3647;
  wire n3648;
  wire n3649;
  wire n3651;
  wire n3652;
  wire n3654;
  wire [7:0] n3655;
  reg n3657;
  wire [2:0] n3660;
  wire [2:0] n3662;
  wire [3:0] n3665;
  wire [3:0] n3668;
  wire [2:0] n3671;
  wire n3673;
  wire n3675;
  wire n3677;
  wire [3:0] n3678;
  reg [2:0] n3680;
  reg [2:0] n3682;
  reg n3686;
  reg [3:0] n3689;
  reg [3:0] n3692;
  reg [2:0] n3695;
  reg n3698;
  reg n3701;
  reg n3704;
  reg n3708;
  wire n3710;
  wire n3712;
  wire n3713;
  wire n3715;
  wire n3716;
  wire n3718;
  wire n3719;
  wire n3721;
  wire n3722;
  wire n3724;
  wire n3725;
  wire n3727;
  wire n3728;
  wire n3730;
  wire n3731;
  wire [30:0] n3732;
  wire n3734;
  wire n3736;
  wire n3738;
  wire [2:0] n3739;
  reg [3:0] n3743;
  reg [2:0] n3747;
  reg n3750;
  reg n3753;
  wire n3755;
  wire [30:0] n3757;
  wire [2:0] n3759;
  wire n3764;
  wire n3765;
  wire n3767;
  wire n3768;
  wire n3770;
  wire n3771;
  wire n3772;
  wire n3774;
  wire n3775;
  wire n3777;
  wire n3778;
  wire n3779;
  wire n3781;
  wire n3782;
  wire n3784;
  wire n3785;
  wire n3786;
  wire n3788;
  wire n3789;
  wire n3791;
  wire [7:0] n3792;
  reg n3794;
  wire [2:0] n3797;
  wire [2:0] n3800;
  wire n3802;
  wire n3804;
  wire n3806;
  wire [2:0] n3807;
  reg [2:0] n3809;
  reg [2:0] n3812;
  reg [3:0] n3816;
  reg [2:0] n3819;
  reg n3822;
  reg n3825;
  wire n3827;
  wire n3829;
  wire n3830;
  wire n3832;
  wire n3833;
  wire n3835;
  wire n3836;
  wire n3838;
  wire n3839;
  wire n3841;
  wire n3842;
  wire n3844;
  wire n3845;
  wire n3847;
  wire n3848;
  wire [30:0] n3849;
  wire n3851;
  wire n3853;
  wire n3855;
  wire [2:0] n3856;
  reg [2:0] n3858;
  reg [3:0] n3862;
  reg [3:0] n3866;
  reg [2:0] n3870;
  reg n3873;
  reg n3877;
  wire n3879;
  wire n3881;
  wire n3882;
  wire n3884;
  wire n3885;
  wire n3887;
  wire n3888;
  wire n3890;
  wire n3891;
  wire n3893;
  wire n3894;
  wire n3896;
  wire n3897;
  wire n3899;
  wire n3900;
  wire [30:0] n3901;
  wire n3903;
  wire n3905;
  wire [1:0] n3906;
  reg n3909;
  reg n3912;
  reg [2:0] n3915;
  reg n3918;
  wire n3920;
  wire [30:0] n3921;
  wire n3923;
  wire n3925;
  wire [1:0] n3926;
  reg n3929;
  reg [3:0] n3932;
  reg [2:0] n3935;
  reg n3938;
  reg n3941;
  wire n3943;
  wire n3945;
  wire n3947;
  wire n3949;
  wire n3951;
  wire n3952;
  wire [58:0] n3953;
  reg [2:0] n3986;
  reg [2:0] n3991;
  reg [1:0] n3997;
  reg n4000;
  reg n4003;
  wire [1:0] n4004;
  wire [1:0] n4005;
  wire [1:0] n4006;
  wire [1:0] n4007;
  wire [1:0] n4008;
  wire [1:0] n4009;
  wire [1:0] n4010;
  wire [1:0] n4011;
  wire [1:0] n4012;
  reg [1:0] n4015;
  wire [1:0] n4016;
  wire [1:0] n4017;
  wire [1:0] n4018;
  wire [1:0] n4019;
  wire [1:0] n4020;
  wire [1:0] n4021;
  wire [1:0] n4022;
  wire [1:0] n4023;
  wire [1:0] n4024;
  reg [1:0] n4027;
  reg n4036;
  reg n4039;
  wire [2:0] n4040;
  reg [2:0] n4043;
  wire n4044;
  reg n4047;
  wire n4048;
  wire n4049;
  wire n4050;
  wire n4051;
  wire n4052;
  wire n4053;
  wire n4054;
  wire n4055;
  wire n4056;
  wire n4057;
  wire n4058;
  wire n4059;
  wire n4061;
  wire n4063;
  wire n4064;
  wire n4065;
  wire n4066;
  wire n4067;
  wire n4068;
  wire n4069;
  reg n4072;
  wire [1:0] n4073;
  wire [1:0] n4074;
  wire [1:0] n4075;
  wire [1:0] n4076;
  wire [1:0] n4077;
  wire [1:0] n4078;
  wire [1:0] n4079;
  wire [1:0] n4080;
  wire [1:0] n4081;
  wire [1:0] n4082;
  wire [1:0] n4083;
  wire [1:0] n4084;
  wire [1:0] n4086;
  wire [1:0] n4088;
  wire [1:0] n4089;
  wire [1:0] n4090;
  wire [1:0] n4091;
  wire [1:0] n4092;
  wire [1:0] n4093;
  wire [1:0] n4094;
  reg [1:0] n4097;
  wire n4098;
  wire n4099;
  wire n4100;
  wire n4101;
  wire n4102;
  wire n4103;
  wire n4105;
  wire n4107;
  wire n4108;
  wire n4109;
  wire n4110;
  wire n4111;
  wire n4112;
  wire n4113;
  reg n4116;
  reg [3:0] n4122;
  reg n4130;
  reg n4135;
  reg n4138;
  reg [2:0] n4141;
  reg n4144;
  reg n4147;
  reg n4150;
  reg n4154;
  reg n4157;
  reg n4160;
  reg n4163;
  reg n4166;
  reg n4170;
  reg n4174;
  reg n4178;
  reg n4182;
  reg n4186;
  reg n4189;
  reg n4193;
  reg n4197;
  reg n4201;
  reg [1:0] n4204;
  reg n4208;
  reg n4212;
  reg n4216;
  reg n4219;
  reg n4222;
  wire n4224;
  wire [2:0] n4225;
  wire [2:0] n4226;
  wire n4228;
  wire n4230;
  wire n4233;
  wire [3:0] n4235;
  wire n4238;
  wire [30:0] n4239;
  wire n4241;
  wire n4243;
  wire n4244;
  wire n4246;
  wire n4248;
  wire [2:0] n4249;
  reg [2:0] n4251;
  reg n4254;
  reg [3:0] n4256;
  reg n4259;
  reg [2:0] n4263;
  reg n4266;
  wire [2:0] n4269;
  wire [2:0] n4270;
  wire n4271;
  wire [3:0] n4272;
  wire n4273;
  wire [2:0] n4275;
  wire n4277;
  wire n4280;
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
  wire n4419;
  wire n4420;
  wire n4422;
  wire n4423;
  wire n4425;
  wire n4426;
  wire n4428;
  wire n4429;
  wire n4431;
  wire n4432;
  wire n4434;
  wire n4435;
  wire n4437;
  wire n4438;
  wire n4440;
  wire n4441;
  wire n4443;
  wire n4444;
  wire n4446;
  wire n4447;
  wire [30:0] n4448;
  wire n4450;
  wire n4452;
  wire n4453;
  wire n4455;
  wire n4457;
  wire [2:0] n4458;
  reg [2:0] n4460;
  reg n4463;
  reg [3:0] n4465;
  reg n4468;
  reg [2:0] n4472;
  reg n4475;
  wire n4477;
  wire n4479;
  wire n4480;
  wire n4482;
  wire n4483;
  wire n4485;
  wire n4486;
  wire n4488;
  wire n4489;
  wire n4491;
  wire n4492;
  wire n4494;
  wire n4495;
  wire n4497;
  wire n4498;
  wire n4500;
  wire n4502;
  wire [2:0] n4503;
  wire [2:0] n4504;
  wire [3:0] n4506;
  wire [30:0] n4507;
  wire n4509;
  wire n4511;
  wire n4512;
  wire n4514;
  wire [1:0] n4515;
  reg [2:0] n4517;
  reg [3:0] n4519;
  reg [2:0] n4522;
  wire [2:0] n4525;
  wire [2:0] n4526;
  wire n4527;
  wire [3:0] n4528;
  wire [2:0] n4530;
  wire n4533;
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
  wire n4672;
  wire n4673;
  wire n4675;
  wire n4676;
  wire n4678;
  wire n4679;
  wire n4681;
  wire n4682;
  wire n4684;
  wire n4685;
  wire n4687;
  wire n4688;
  wire n4690;
  wire n4691;
  wire n4693;
  wire n4694;
  wire n4696;
  wire n4697;
  wire n4699;
  wire n4700;
  wire [30:0] n4701;
  wire n4703;
  wire n4705;
  wire n4706;
  wire n4708;
  wire [1:0] n4709;
  reg [2:0] n4711;
  reg [3:0] n4713;
  reg [2:0] n4716;
  wire n4718;
  wire n4720;
  wire n4721;
  wire n4723;
  wire n4724;
  wire n4726;
  wire n4727;
  wire n4729;
  wire n4730;
  wire n4732;
  wire n4733;
  wire n4735;
  wire n4736;
  wire n4738;
  wire n4739;
  wire n4741;
  wire n4743;
  wire n4746;
  wire [3:0] n4748;
  wire n4751;
  wire [30:0] n4752;
  wire n4754;
  wire n4756;
  wire n4757;
  wire n4759;
  wire n4761;
  wire [2:0] n4762;
  reg [2:0] n4764;
  reg n4767;
  reg [3:0] n4769;
  reg n4772;
  reg [2:0] n4776;
  reg n4779;
  wire [2:0] n4782;
  wire [2:0] n4783;
  wire n4784;
  wire [3:0] n4785;
  wire n4786;
  wire [2:0] n4788;
  wire n4790;
  wire n4793;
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
  wire n4932;
  wire n4933;
  wire n4935;
  wire n4936;
  wire n4938;
  wire n4939;
  wire n4941;
  wire n4942;
  wire n4944;
  wire n4945;
  wire n4947;
  wire n4948;
  wire n4950;
  wire n4951;
  wire n4953;
  wire n4954;
  wire n4956;
  wire n4957;
  wire n4959;
  wire n4960;
  wire [30:0] n4961;
  wire n4963;
  wire n4965;
  wire n4966;
  wire n4968;
  wire n4970;
  wire [2:0] n4971;
  reg [2:0] n4973;
  reg n4976;
  reg [3:0] n4978;
  reg n4981;
  reg [2:0] n4985;
  reg n4988;
  wire n4990;
  wire n4992;
  wire n4993;
  wire n4995;
  wire n4996;
  wire n4998;
  wire n4999;
  wire n5001;
  wire n5002;
  wire n5004;
  wire n5005;
  wire n5007;
  wire n5008;
  wire n5010;
  wire n5011;
  wire n5013;
  wire n5015;
  wire n5018;
  wire [3:0] n5020;
  wire n5023;
  wire [30:0] n5024;
  wire n5026;
  wire n5028;
  wire n5029;
  wire n5031;
  wire n5033;
  wire [2:0] n5034;
  reg [2:0] n5036;
  reg n5039;
  reg [3:0] n5041;
  reg n5044;
  reg [2:0] n5048;
  reg n5051;
  wire [2:0] n5054;
  wire [2:0] n5055;
  wire n5056;
  wire [3:0] n5057;
  wire n5058;
  wire [2:0] n5060;
  wire n5062;
  wire n5065;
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
  wire n5204;
  wire n5205;
  wire n5207;
  wire n5208;
  wire n5210;
  wire n5211;
  wire n5213;
  wire n5214;
  wire n5216;
  wire n5217;
  wire n5219;
  wire n5220;
  wire n5222;
  wire n5223;
  wire n5225;
  wire n5226;
  wire n5228;
  wire n5229;
  wire n5231;
  wire n5232;
  wire [30:0] n5233;
  wire n5235;
  wire n5237;
  wire n5238;
  wire n5240;
  wire n5242;
  wire [2:0] n5243;
  reg [2:0] n5245;
  reg n5248;
  reg [3:0] n5250;
  reg n5253;
  reg [2:0] n5257;
  reg n5260;
  wire n5262;
  wire n5264;
  wire n5265;
  wire n5267;
  wire n5268;
  wire n5270;
  wire n5271;
  wire n5273;
  wire n5274;
  wire n5276;
  wire n5277;
  wire n5279;
  wire n5280;
  wire n5282;
  wire n5283;
  wire [7:0] n5284;
  reg [2:0] n5290;
  reg [2:0] n5292;
  reg n5295;
  reg [2:0] n5297;
  reg [3:0] n5299;
  reg n5302;
  reg [2:0] n5304;
  reg n5307;
  reg n5310;
  wire n5312;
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
  wire n5794;
  wire n5796;
  wire n5797;
  wire n5799;
  wire n5800;
  wire n5802;
  wire n5803;
  wire n5805;
  wire n5806;
  wire n5808;
  wire n5809;
  wire n5811;
  wire n5812;
  wire n5814;
  wire n5815;
  wire n5817;
  wire n5818;
  wire n5820;
  wire n5821;
  wire n5823;
  wire n5825;
  wire n5826;
  wire n5828;
  wire n5830;
  wire n5832;
  wire n5834;
  wire [30:0] n5835;
  wire n5837;
  wire n5839;
  wire [1:0] n5840;
  wire n5842;
  wire [1:0] n5843;
  wire [2:0] n5845;
  wire [2:0] n5847;
  wire n5850;
  wire n5852;
  wire [1:0] n5853;
  wire n5855;
  wire [1:0] n5856;
  wire [2:0] n5858;
  wire [2:0] n5860;
  wire n5863;
  wire n5865;
  wire [3:0] n5866;
  reg n5870;
  reg n5873;
  reg n5877;
  reg [2:0] n5879;
  reg n5881;
  reg [2:0] n5885;
  reg n5888;
  reg n5891;
  wire n5893;
  wire n5895;
  wire n5896;
  wire n5898;
  wire n5899;
  wire n5901;
  wire n5902;
  wire [30:0] n5903;
  wire n5905;
  wire [1:0] n5906;
  wire n5908;
  wire [1:0] n5909;
  wire [3:0] n5912;
  wire [3:0] n5914;
  wire n5916;
  wire [1:0] n5917;
  wire n5919;
  wire [1:0] n5920;
  wire [3:0] n5923;
  wire [3:0] n5925;
  wire n5927;
  wire n5929;
  wire [3:0] n5930;
  reg n5934;
  reg n5937;
  reg [3:0] n5939;
  reg [2:0] n5943;
  reg n5946;
  reg n5949;
  reg n5953;
  wire n5955;
  wire n5957;
  wire n5958;
  wire n5960;
  wire n5961;
  wire n5963;
  wire n5964;
  wire [30:0] n5965;
  wire n5967;
  wire n5969;
  wire n5970;
  wire [3:0] n5973;
  wire n5975;
  wire n5976;
  wire n5977;
  wire [3:0] n5980;
  wire n5982;
  wire n5984;
  wire [3:0] n5985;
  reg [2:0] n5988;
  reg [3:0] n5991;
  reg [2:0] n5993;
  reg [3:0] n5996;
  reg [3:0] n5998;
  reg [2:0] n6002;
  reg n6005;
  reg n6008;
  reg n6011;
  wire n6013;
  wire n6015;
  wire n6016;
  wire n6018;
  wire n6019;
  wire n6021;
  wire n6022;
  wire [30:0] n6023;
  wire n6025;
  wire n6027;
  wire n6028;
  wire [3:0] n6031;
  wire n6033;
  wire n6035;
  wire n6037;
  wire [3:0] n6038;
  reg [2:0] n6041;
  reg [3:0] n6044;
  reg [2:0] n6046;
  reg [3:0] n6049;
  reg [3:0] n6051;
  reg n6054;
  reg n6057;
  reg [2:0] n6060;
  reg n6063;
  reg n6067;
  wire n6069;
  wire n6071;
  wire n6072;
  wire n6074;
  wire n6075;
  wire n6077;
  wire n6078;
  wire n6080;
  wire n6082;
  wire n6083;
  wire n6085;
  wire n6086;
  wire n6088;
  wire n6089;
  wire n6091;
  wire n6092;
  wire n6094;
  wire n6095;
  wire n6097;
  wire n6098;
  wire n6100;
  wire n6101;
  wire n6103;
  wire n6105;
  wire n6106;
  wire n6108;
  wire n6109;
  wire n6111;
  wire n6112;
  wire n6114;
  wire n6116;
  wire n6117;
  wire n6119;
  wire n6121;
  wire n6122;
  wire [30:0] n6123;
  wire [1:0] n6125;
  wire [30:0] n6126;
  wire [1:0] n6127;
  wire n6130;
  wire n6132;
  wire n6133;
  wire n6135;
  wire n6136;
  reg n6138;
  reg [1:0] n6140;
  reg n6143;
  wire n6145;
  wire [1:0] n6147;
  wire [30:0] n6148;
  wire [1:0] n6149;
  wire n6152;
  wire n6154;
  wire n6155;
  wire n6157;
  wire n6158;
  reg n6160;
  reg [1:0] n6162;
  reg n6165;
  wire n6167;
  wire [1:0] n6168;
  reg [2:0] n6170;
  reg n6174;
  reg [2:0] n6176;
  reg n6178;
  reg [1:0] n6180;
  reg n6182;
  reg [3:0] n6185;
  reg n6189;
  reg [1:0] n6192;
  reg n6196;
  wire n6198;
  wire n6200;
  wire n6201;
  wire n6203;
  wire n6204;
  wire n6206;
  wire n6207;
  wire [30:0] n6208;
  wire [1:0] n6210;
  wire [30:0] n6211;
  wire [1:0] n6212;
  wire n6215;
  wire n6217;
  wire n6218;
  wire n6220;
  wire n6221;
  reg n6223;
  reg [1:0] n6225;
  reg n6228;
  wire n6230;
  wire [1:0] n6232;
  wire [30:0] n6233;
  wire [1:0] n6234;
  wire n6236;
  wire n6238;
  wire n6239;
  wire n6241;
  wire n6242;
  reg n6245;
  reg [1:0] n6247;
  reg n6250;
  wire n6252;
  wire [1:0] n6253;
  reg [2:0] n6255;
  reg n6259;
  reg [2:0] n6261;
  reg n6263;
  reg [1:0] n6265;
  reg n6267;
  reg [3:0] n6270;
  reg n6274;
  reg [1:0] n6277;
  reg n6281;
  wire n6283;
  wire n6285;
  wire n6286;
  wire n6288;
  wire n6289;
  wire n6291;
  wire n6292;
  wire [30:0] n6293;
  wire n6295;
  wire n6299;
  wire n6301;
  wire n6303;
  wire [3:0] n6304;
  reg [2:0] n6306;
  reg n6309;
  reg [2:0] n6311;
  reg [2:0] n6313;
  reg [3:0] n6315;
  reg n6318;
  reg [2:0] n6322;
  reg n6325;
  reg [1:0] n6328;
  reg n6331;
  reg n6334;
  wire n6336;
  wire [30:0] n6337;
  wire n6339;
  wire n6343;
  wire n6345;
  wire n6347;
  wire [3:0] n6348;
  reg [2:0] n6350;
  reg n6353;
  reg [2:0] n6355;
  reg [2:0] n6357;
  reg [3:0] n6359;
  reg n6362;
  reg [2:0] n6366;
  reg n6369;
  reg [1:0] n6372;
  reg n6375;
  reg n6378;
  wire n6380;
  wire [30:0] n6381;
  wire n6383;
  wire n6385;
  wire n6387;
  wire [2:0] n6388;
  reg [3:0] n6392;
  reg [2:0] n6396;
  reg n6399;
  reg n6402;
  reg n6405;
  reg n6408;
  wire n6410;
  wire n6412;
  wire n6413;
  wire n6415;
  wire n6416;
  wire n6418;
  wire n6419;
  wire n6421;
  wire n6422;
  wire n6424;
  wire n6425;
  wire n6427;
  wire n6428;
  wire n6430;
  wire n6431;
  wire [30:0] n6432;
  wire n6434;
  wire [2:0] n6435;
  wire n6437;
  wire [2:0] n6438;
  wire n6441;
  wire [2:0] n6443;
  wire n6445;
  wire [1:0] n6446;
  reg n6448;
  reg [2:0] n6450;
  reg [2:0] n6453;
  reg n6456;
  reg n6459;
  reg [1:0] n6462;
  wire n6464;
  wire n6466;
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
  wire [30:0] n6486;
  wire [2:0] n6487;
  wire [2:0] n6488;
  wire n6490;
  wire n6493;
  wire n6495;
  wire n6497;
  wire [1:0] n6498;
  reg [2:0] n6500;
  reg n6502;
  reg [2:0] n6505;
  reg n6508;
  reg [1:0] n6511;
  reg n6514;
  wire n6516;
  wire n6518;
  wire n6519;
  wire n6521;
  wire n6522;
  wire n6524;
  wire n6525;
  wire n6527;
  wire n6528;
  wire n6530;
  wire n6531;
  wire n6533;
  wire n6534;
  wire n6536;
  wire n6537;
  wire [30:0] n6538;
  wire n6539;
  wire n6541;
  wire n6543;
  wire n6544;
  wire n6545;
  wire [3:0] n6548;
  wire n6550;
  wire n6552;
  wire [3:0] n6553;
  reg [2:0] n6556;
  wire [2:0] n6557;
  reg [2:0] n6559;
  wire n6560;
  reg n6562;
  reg n6565;
  reg [3:0] n6568;
  reg [3:0] n6572;
  reg [3:0] n6574;
  reg n6577;
  reg [2:0] n6581;
  reg n6584;
  reg n6587;
  reg [1:0] n6590;
  reg n6593;
  reg n6596;
  wire n6598;
  wire n6600;
  wire n6601;
  wire n6603;
  wire n6604;
  wire n6606;
  wire n6607;
  wire [30:0] n6608;
  wire n6610;
  wire n6611;
  wire n6613;
  wire n6614;
  wire n6615;
  wire [3:0] n6618;
  wire n6620;
  wire n6622;
  wire [3:0] n6623;
  reg [2:0] n6626;
  wire [2:0] n6627;
  reg [2:0] n6629;
  wire n6630;
  reg n6632;
  reg n6635;
  reg [3:0] n6638;
  reg [3:0] n6642;
  reg [3:0] n6644;
  reg n6647;
  reg [2:0] n6651;
  reg n6654;
  reg n6657;
  reg [1:0] n6660;
  reg n6663;
  reg n6666;
  wire n6668;
  wire n6670;
  wire n6671;
  wire n6673;
  wire n6674;
  wire n6676;
  wire n6677;
  wire n6679;
  wire n6681;
  wire n6682;
  wire n6684;
  wire n6685;
  wire n6687;
  wire n6688;
  wire n6690;
  wire n6692;
  wire n6693;
  wire [24:0] n6694;
  reg [2:0] n6710;
  reg [2:0] n6716;
  reg n6719;
  reg n6722;
  wire [2:0] n6723;
  wire [2:0] n6724;
  wire [2:0] n6725;
  reg [2:0] n6728;
  wire n6729;
  wire n6730;
  wire n6731;
  reg n6734;
  reg n6737;
  reg n6741;
  wire [2:0] n6743;
  wire [2:0] n6744;
  reg [2:0] n6747;
  wire n6749;
  wire n6750;
  reg n6753;
  wire n6754;
  wire n6755;
  wire n6756;
  wire n6758;
  wire n6759;
  wire n6760;
  wire n6761;
  wire n6762;
  reg n6765;
  wire [1:0] n6766;
  wire [1:0] n6767;
  wire [1:0] n6768;
  wire [1:0] n6770;
  wire [1:0] n6771;
  wire [1:0] n6772;
  wire [1:0] n6773;
  wire [1:0] n6774;
  reg [1:0] n6777;
  wire n6778;
  wire n6779;
  wire n6780;
  wire n6782;
  wire n6783;
  reg n6786;
  reg [3:0] n6789;
  reg n6793;
  reg n6796;
  reg [2:0] n6799;
  reg n6802;
  reg n6805;
  reg n6808;
  reg n6811;
  reg [2:0] n6818;
  reg n6821;
  reg n6824;
  reg n6827;
  reg n6830;
  reg n6833;
  reg n6836;
  reg n6839;
  reg [1:0] n6842;
  reg [1:0] n6848;
  reg n6851;
  reg n6854;
  wire [1:0] n6855;
  reg [2:0] n6856;
  reg [2:0] n6858;
  reg [1:0] n6860;
  reg n6863;
  reg n6866;
  wire [1:0] n6868;
  reg [1:0] n6870;
  wire n6871;
  wire n6872;
  reg n6874;
  wire n6875;
  reg n6877;
  reg n6881;
  reg n6884;
  reg [2:0] n6886;
  reg n6888;
  wire n6891;
  reg n6892;
  wire [1:0] n6893;
  reg [1:0] n6894;
  reg n6896;
  reg [3:0] n6900;
  reg n6901;
  reg n6904;
  reg n6907;
  reg [2:0] n6909;
  reg n6912;
  reg n6915;
  reg n6918;
  reg n6921;
  reg n6924;
  reg n6927;
  reg n6930;
  reg n6933;
  reg n6936;
  reg [2:0] n6939;
  reg n6942;
  reg n6945;
  reg n6948;
  reg n6951;
  reg n6954;
  reg n6957;
  reg n6960;
  reg n6963;
  reg n6966;
  reg n6969;
  reg n6972;
  reg n6975;
  reg n6978;
  reg n6981;
  reg n6984;
  reg [1:0] n6987;
  reg n6990;
  reg n6993;
  reg [1:0] n6996;
  reg n6999;
  reg n7002;
  reg n7004;
  reg n7007;
  wire n7010;
  wire n7012;
  wire n7014;
  wire n7015;
  wire [2:0] n7017;
  wire n7019;
  wire n7020;
  wire n7022;
  wire n7024;
  wire [2:0] n7026;
  wire n7029;
  wire n7031;
  wire n7032;
  wire n7034;
  wire n7036;
  wire [2:0] n7038;
  wire n7039;
  wire [3:0] n7040;
  wire [3:0] n7041;
  wire [3:0] n7042;
  wire n7043;
  wire n7044;
  localparam n7046 = 1'b0;
  localparam n7047 = 1'b0;
  wire [3:0] n7048;
  wire [3:0] n7049;
  assign mcycles = n6856; //(module output)
  assign tstates = n7038; //(module output)
  assign prefix = n6860; //(module output)
  assign inc_pc = n7034; //(module output)
  assign inc_wz = n6866; //(module output)
  assign incdec_16 = n7048; //(module output)
  assign read_to_reg = n6881; //(module output)
  assign read_to_acc = n6884; //(module output)
  assign set_busa_to = n7049; //(module output)
  assign set_busb_to = n7042; //(module output)
  assign alu_op = n6900; //(module output)
  assign save_alu = n6901; //(module output)
  assign preservec = n6904; //(module output)
  assign arith16 = n6907; //(module output)
  assign set_addr_to = n7026; //(module output)
  assign iorq = n6912; //(module output)
  assign jump = n6915; //(module output)
  assign jumpe = n6918; //(module output)
  assign jumpxy = n6921; //(module output)
  assign call = n6924; //(module output)
  assign rstp = n6927; //(module output)
  assign ldz = n6930; //(module output)
  assign ldw = n6933; //(module output)
  assign ldsphl = n6936; //(module output)
  assign special_ld = n6939; //(module output)
  assign exchangedh = n6942; //(module output)
  assign exchangerp = n6945; //(module output)
  assign exchangeaf = n6948; //(module output)
  assign exchangers = n6951; //(module output)
  assign i_djnz = n6954; //(module output)
  assign i_cpl = n6957; //(module output)
  assign i_ccf = n6960; //(module output)
  assign i_scf = n6963; //(module output)
  assign i_retn = n6966; //(module output)
  assign i_bt = n6969; //(module output)
  assign i_bc = n6972; //(module output)
  assign i_btr = n6975; //(module output)
  assign i_rld = n6978; //(module output)
  assign i_rrd = n6981; //(module output)
  assign i_inrc = n6984; //(module output)
  assign i_mulub = n7046; //(module output)
  assign i_mulu = n7047; //(module output)
  assign setwz = n6987; //(module output)
  assign setdi = n6990; //(module output)
  assign setei = n6993; //(module output)
  assign imode = n6996; //(module output)
  assign halt = n6999; //(module output)
  assign noread = n7044; //(module output)
  assign write = n7004; //(module output)
  assign xybit_undoc = n7007; //(module output)
  /*# t80_mcode.vhd:202:26 */
  assign n2014 = ir[5:3]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n2015 = ir[2:0]; // extract
  /*# t80_mcode.vhd:204:28 */
  assign n2016 = ir[5:4]; // extract
  /*# t80_mcode.vhd:208:27 */
  assign n2018 = mcycle == 3'b001;
  /*# t80_mcode.vhd:208:17 */
  assign n2021 = n2018 ? 3'b100 : 3'b011;
  /*# t80_mcode.vhd:221:35 */
  assign n2022 = ir[5:3]; // extract
  /*# t80_mcode.vhd:221:31 */
  assign n2024 = {1'b0, n2022};
  /*# t80_mcode.vhd:273:17 */
  assign n2026 = ir == 8'b01000000;
  /*# t80_mcode.vhd:273:32 */
  assign n2028 = ir == 8'b01000001;
  /*# t80_mcode.vhd:273:32 */
  assign n2029 = n2026 | n2028;
  /*# t80_mcode.vhd:273:43 */
  assign n2031 = ir == 8'b01000010;
  /*# t80_mcode.vhd:273:43 */
  assign n2032 = n2029 | n2031;
  /*# t80_mcode.vhd:273:54 */
  assign n2034 = ir == 8'b01000011;
  /*# t80_mcode.vhd:273:54 */
  assign n2035 = n2032 | n2034;
  /*# t80_mcode.vhd:273:65 */
  assign n2037 = ir == 8'b01000100;
  /*# t80_mcode.vhd:273:65 */
  assign n2038 = n2035 | n2037;
  /*# t80_mcode.vhd:273:76 */
  assign n2040 = ir == 8'b01000101;
  /*# t80_mcode.vhd:273:76 */
  assign n2041 = n2038 | n2040;
  /*# t80_mcode.vhd:273:87 */
  assign n2043 = ir == 8'b01000111;
  /*# t80_mcode.vhd:273:87 */
  assign n2044 = n2041 | n2043;
  /*# t80_mcode.vhd:274:25 */
  assign n2046 = ir == 8'b01001000;
  /*# t80_mcode.vhd:274:25 */
  assign n2047 = n2044 | n2046;
  /*# t80_mcode.vhd:274:36 */
  assign n2049 = ir == 8'b01001001;
  /*# t80_mcode.vhd:274:36 */
  assign n2050 = n2047 | n2049;
  /*# t80_mcode.vhd:274:47 */
  assign n2052 = ir == 8'b01001010;
  /*# t80_mcode.vhd:274:47 */
  assign n2053 = n2050 | n2052;
  /*# t80_mcode.vhd:274:58 */
  assign n2055 = ir == 8'b01001011;
  /*# t80_mcode.vhd:274:58 */
  assign n2056 = n2053 | n2055;
  /*# t80_mcode.vhd:274:69 */
  assign n2058 = ir == 8'b01001100;
  /*# t80_mcode.vhd:274:69 */
  assign n2059 = n2056 | n2058;
  /*# t80_mcode.vhd:274:80 */
  assign n2061 = ir == 8'b01001101;
  /*# t80_mcode.vhd:274:80 */
  assign n2062 = n2059 | n2061;
  /*# t80_mcode.vhd:274:91 */
  assign n2064 = ir == 8'b01001111;
  /*# t80_mcode.vhd:274:91 */
  assign n2065 = n2062 | n2064;
  /*# t80_mcode.vhd:275:25 */
  assign n2067 = ir == 8'b01010000;
  /*# t80_mcode.vhd:275:25 */
  assign n2068 = n2065 | n2067;
  /*# t80_mcode.vhd:275:36 */
  assign n2070 = ir == 8'b01010001;
  /*# t80_mcode.vhd:275:36 */
  assign n2071 = n2068 | n2070;
  /*# t80_mcode.vhd:275:47 */
  assign n2073 = ir == 8'b01010010;
  /*# t80_mcode.vhd:275:47 */
  assign n2074 = n2071 | n2073;
  /*# t80_mcode.vhd:275:58 */
  assign n2076 = ir == 8'b01010011;
  /*# t80_mcode.vhd:275:58 */
  assign n2077 = n2074 | n2076;
  /*# t80_mcode.vhd:275:69 */
  assign n2079 = ir == 8'b01010100;
  /*# t80_mcode.vhd:275:69 */
  assign n2080 = n2077 | n2079;
  /*# t80_mcode.vhd:275:80 */
  assign n2082 = ir == 8'b01010101;
  /*# t80_mcode.vhd:275:80 */
  assign n2083 = n2080 | n2082;
  /*# t80_mcode.vhd:275:91 */
  assign n2085 = ir == 8'b01010111;
  /*# t80_mcode.vhd:275:91 */
  assign n2086 = n2083 | n2085;
  /*# t80_mcode.vhd:276:25 */
  assign n2088 = ir == 8'b01011000;
  /*# t80_mcode.vhd:276:25 */
  assign n2089 = n2086 | n2088;
  /*# t80_mcode.vhd:276:36 */
  assign n2091 = ir == 8'b01011001;
  /*# t80_mcode.vhd:276:36 */
  assign n2092 = n2089 | n2091;
  /*# t80_mcode.vhd:276:47 */
  assign n2094 = ir == 8'b01011010;
  /*# t80_mcode.vhd:276:47 */
  assign n2095 = n2092 | n2094;
  /*# t80_mcode.vhd:276:58 */
  assign n2097 = ir == 8'b01011011;
  /*# t80_mcode.vhd:276:58 */
  assign n2098 = n2095 | n2097;
  /*# t80_mcode.vhd:276:69 */
  assign n2100 = ir == 8'b01011100;
  /*# t80_mcode.vhd:276:69 */
  assign n2101 = n2098 | n2100;
  /*# t80_mcode.vhd:276:80 */
  assign n2103 = ir == 8'b01011101;
  /*# t80_mcode.vhd:276:80 */
  assign n2104 = n2101 | n2103;
  /*# t80_mcode.vhd:276:91 */
  assign n2106 = ir == 8'b01011111;
  /*# t80_mcode.vhd:276:91 */
  assign n2107 = n2104 | n2106;
  /*# t80_mcode.vhd:277:25 */
  assign n2109 = ir == 8'b01100000;
  /*# t80_mcode.vhd:277:25 */
  assign n2110 = n2107 | n2109;
  /*# t80_mcode.vhd:277:36 */
  assign n2112 = ir == 8'b01100001;
  /*# t80_mcode.vhd:277:36 */
  assign n2113 = n2110 | n2112;
  /*# t80_mcode.vhd:277:47 */
  assign n2115 = ir == 8'b01100010;
  /*# t80_mcode.vhd:277:47 */
  assign n2116 = n2113 | n2115;
  /*# t80_mcode.vhd:277:58 */
  assign n2118 = ir == 8'b01100011;
  /*# t80_mcode.vhd:277:58 */
  assign n2119 = n2116 | n2118;
  /*# t80_mcode.vhd:277:69 */
  assign n2121 = ir == 8'b01100100;
  /*# t80_mcode.vhd:277:69 */
  assign n2122 = n2119 | n2121;
  /*# t80_mcode.vhd:277:80 */
  assign n2124 = ir == 8'b01100101;
  /*# t80_mcode.vhd:277:80 */
  assign n2125 = n2122 | n2124;
  /*# t80_mcode.vhd:277:91 */
  assign n2127 = ir == 8'b01100111;
  /*# t80_mcode.vhd:277:91 */
  assign n2128 = n2125 | n2127;
  /*# t80_mcode.vhd:278:25 */
  assign n2130 = ir == 8'b01101000;
  /*# t80_mcode.vhd:278:25 */
  assign n2131 = n2128 | n2130;
  /*# t80_mcode.vhd:278:36 */
  assign n2133 = ir == 8'b01101001;
  /*# t80_mcode.vhd:278:36 */
  assign n2134 = n2131 | n2133;
  /*# t80_mcode.vhd:278:47 */
  assign n2136 = ir == 8'b01101010;
  /*# t80_mcode.vhd:278:47 */
  assign n2137 = n2134 | n2136;
  /*# t80_mcode.vhd:278:58 */
  assign n2139 = ir == 8'b01101011;
  /*# t80_mcode.vhd:278:58 */
  assign n2140 = n2137 | n2139;
  /*# t80_mcode.vhd:278:69 */
  assign n2142 = ir == 8'b01101100;
  /*# t80_mcode.vhd:278:69 */
  assign n2143 = n2140 | n2142;
  /*# t80_mcode.vhd:278:80 */
  assign n2145 = ir == 8'b01101101;
  /*# t80_mcode.vhd:278:80 */
  assign n2146 = n2143 | n2145;
  /*# t80_mcode.vhd:278:91 */
  assign n2148 = ir == 8'b01101111;
  /*# t80_mcode.vhd:278:91 */
  assign n2149 = n2146 | n2148;
  /*# t80_mcode.vhd:279:25 */
  assign n2151 = ir == 8'b01111000;
  /*# t80_mcode.vhd:279:25 */
  assign n2152 = n2149 | n2151;
  /*# t80_mcode.vhd:279:36 */
  assign n2154 = ir == 8'b01111001;
  /*# t80_mcode.vhd:279:36 */
  assign n2155 = n2152 | n2154;
  /*# t80_mcode.vhd:279:47 */
  assign n2157 = ir == 8'b01111010;
  /*# t80_mcode.vhd:279:47 */
  assign n2158 = n2155 | n2157;
  /*# t80_mcode.vhd:279:58 */
  assign n2160 = ir == 8'b01111011;
  /*# t80_mcode.vhd:279:58 */
  assign n2161 = n2158 | n2160;
  /*# t80_mcode.vhd:279:69 */
  assign n2163 = ir == 8'b01111100;
  /*# t80_mcode.vhd:279:69 */
  assign n2164 = n2161 | n2163;
  /*# t80_mcode.vhd:279:80 */
  assign n2166 = ir == 8'b01111101;
  /*# t80_mcode.vhd:279:80 */
  assign n2167 = n2164 | n2166;
  /*# t80_mcode.vhd:279:91 */
  assign n2169 = ir == 8'b01111111;
  /*# t80_mcode.vhd:279:91 */
  assign n2170 = n2167 | n2169;
  /*# t80_mcode.vhd:288:30 */
  assign n2171 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:289:25 */
  assign n2173 = n2171 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2173)
      1'b1: n2176 = 1'b1;
      default: n2176 = 1'b0;
    endcase
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2173)
      1'b1: n2179 = 1'b1;
      default: n2179 = 1'b0;
    endcase
  /*# t80_mcode.vhd:288:25 */
  always @*
    case (n2173)
      1'b1: n2181 = n2014;
      default: n2181 = 3'b000;
    endcase
  /*# t80_mcode.vhd:285:17 */
  assign n2183 = ir == 8'b00000110;
  /*# t80_mcode.vhd:285:32 */
  assign n2185 = ir == 8'b00001110;
  /*# t80_mcode.vhd:285:32 */
  assign n2186 = n2183 | n2185;
  /*# t80_mcode.vhd:285:43 */
  assign n2188 = ir == 8'b00010110;
  /*# t80_mcode.vhd:285:43 */
  assign n2189 = n2186 | n2188;
  /*# t80_mcode.vhd:285:54 */
  assign n2191 = ir == 8'b00011110;
  /*# t80_mcode.vhd:285:54 */
  assign n2192 = n2189 | n2191;
  /*# t80_mcode.vhd:285:65 */
  assign n2194 = ir == 8'b00100110;
  /*# t80_mcode.vhd:285:65 */
  assign n2195 = n2192 | n2194;
  /*# t80_mcode.vhd:285:76 */
  assign n2197 = ir == 8'b00101110;
  /*# t80_mcode.vhd:285:76 */
  assign n2198 = n2195 | n2197;
  /*# t80_mcode.vhd:285:87 */
  assign n2200 = ir == 8'b00111110;
  /*# t80_mcode.vhd:285:87 */
  assign n2201 = n2198 | n2200;
  /*# t80_mcode.vhd:298:30 */
  assign n2202 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:299:25 */
  assign n2204 = n2202 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:301:25 */
  assign n2206 = n2202 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:298:25 */
  assign n2207 = {n2206, n2204};
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2207)
      2'b10: n2210 = 1'b1;
      2'b01: n2210 = 1'b0;
      default: n2210 = 1'b0;
    endcase
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2207)
      2'b10: n2212 = n2014;
      2'b01: n2212 = 3'b000;
      default: n2212 = 3'b000;
    endcase
  /*# t80_mcode.vhd:298:25 */
  always @*
    case (n2207)
      2'b10: n2215 = 3'b111;
      2'b01: n2215 = 3'b010;
      default: n2215 = 3'b111;
    endcase
  /*# t80_mcode.vhd:295:17 */
  assign n2217 = ir == 8'b01000110;
  /*# t80_mcode.vhd:295:32 */
  assign n2219 = ir == 8'b01001110;
  /*# t80_mcode.vhd:295:32 */
  assign n2220 = n2217 | n2219;
  /*# t80_mcode.vhd:295:43 */
  assign n2222 = ir == 8'b01010110;
  /*# t80_mcode.vhd:295:43 */
  assign n2223 = n2220 | n2222;
  /*# t80_mcode.vhd:295:54 */
  assign n2225 = ir == 8'b01011110;
  /*# t80_mcode.vhd:295:54 */
  assign n2226 = n2223 | n2225;
  /*# t80_mcode.vhd:295:65 */
  assign n2228 = ir == 8'b01100110;
  /*# t80_mcode.vhd:295:65 */
  assign n2229 = n2226 | n2228;
  /*# t80_mcode.vhd:295:76 */
  assign n2231 = ir == 8'b01101110;
  /*# t80_mcode.vhd:295:76 */
  assign n2232 = n2229 | n2231;
  /*# t80_mcode.vhd:295:87 */
  assign n2234 = ir == 8'b01111110;
  /*# t80_mcode.vhd:295:87 */
  assign n2235 = n2232 | n2234;
  /*# t80_mcode.vhd:309:30 */
  assign n2236 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:310:25 */
  assign n2239 = n2236 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:314:25 */
  assign n2241 = n2236 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:309:25 */
  assign n2242 = {n2241, n2239};
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2242)
      2'b10: n2244 = 3'b000;
      2'b01: n2244 = n2015;
      default: n2244 = 3'b000;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2242)
      2'b10: n2246 = 1'b0;
      2'b01: n2246 = 1'b0;
      default: n2246 = 1'b0;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2242)
      2'b10: n2249 = 3'b111;
      2'b01: n2249 = 3'b010;
      default: n2249 = 3'b111;
    endcase
  /*# t80_mcode.vhd:309:25 */
  always @*
    case (n2242)
      2'b10: n2252 = 1'b1;
      2'b01: n2252 = 1'b0;
      default: n2252 = 1'b0;
    endcase
  /*# t80_mcode.vhd:306:17 */
  assign n2254 = ir == 8'b01110000;
  /*# t80_mcode.vhd:306:32 */
  assign n2256 = ir == 8'b01110001;
  /*# t80_mcode.vhd:306:32 */
  assign n2257 = n2254 | n2256;
  /*# t80_mcode.vhd:306:43 */
  assign n2259 = ir == 8'b01110010;
  /*# t80_mcode.vhd:306:43 */
  assign n2260 = n2257 | n2259;
  /*# t80_mcode.vhd:306:54 */
  assign n2262 = ir == 8'b01110011;
  /*# t80_mcode.vhd:306:54 */
  assign n2263 = n2260 | n2262;
  /*# t80_mcode.vhd:306:65 */
  assign n2265 = ir == 8'b01110100;
  /*# t80_mcode.vhd:306:65 */
  assign n2266 = n2263 | n2265;
  /*# t80_mcode.vhd:306:76 */
  assign n2268 = ir == 8'b01110101;
  /*# t80_mcode.vhd:306:76 */
  assign n2269 = n2266 | n2268;
  /*# t80_mcode.vhd:306:87 */
  assign n2271 = ir == 8'b01110111;
  /*# t80_mcode.vhd:306:87 */
  assign n2272 = n2269 | n2271;
  /*# t80_mcode.vhd:321:30 */
  assign n2273 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:322:25 */
  assign n2276 = n2273 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:327:25 */
  assign n2278 = n2273 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:321:25 */
  assign n2279 = {n2278, n2276};
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2279)
      2'b10: n2282 = 1'b0;
      2'b01: n2282 = 1'b1;
      default: n2282 = 1'b0;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2279)
      2'b10: n2284 = 3'b000;
      2'b01: n2284 = n2015;
      default: n2284 = 3'b000;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2279)
      2'b10: n2286 = 1'b0;
      2'b01: n2286 = 1'b0;
      default: n2286 = 1'b0;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2279)
      2'b10: n2289 = 3'b111;
      2'b01: n2289 = 3'b010;
      default: n2289 = 3'b111;
    endcase
  /*# t80_mcode.vhd:321:25 */
  always @*
    case (n2279)
      2'b10: n2292 = 1'b1;
      2'b01: n2292 = 1'b0;
      default: n2292 = 1'b0;
    endcase
  /*# t80_mcode.vhd:318:17 */
  assign n2294 = ir == 8'b00110110;
  /*# t80_mcode.vhd:334:30 */
  assign n2295 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:335:25 */
  assign n2297 = n2295 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:338:25 */
  assign n2299 = n2295 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:334:25 */
  assign n2300 = {n2299, n2297};
  /*# t80_mcode.vhd:334:25 */
  always @*
    case (n2300)
      2'b10: n2303 = 1'b1;
      2'b01: n2303 = 1'b0;
      default: n2303 = 1'b0;
    endcase
  /*# t80_mcode.vhd:334:25 */
  always @*
    case (n2300)
      2'b10: n2306 = 3'b111;
      2'b01: n2306 = 3'b000;
      default: n2306 = 3'b111;
    endcase
  /*# t80_mcode.vhd:334:25 */
  always @*
    case (n2300)
      2'b10: n2309 = 2'b00;
      2'b01: n2309 = 2'b01;
      default: n2309 = 2'b00;
    endcase
  /*# t80_mcode.vhd:331:17 */
  assign n2311 = ir == 8'b00001010;
  /*# t80_mcode.vhd:345:30 */
  assign n2312 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:346:25 */
  assign n2314 = n2312 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:349:25 */
  assign n2316 = n2312 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:345:25 */
  assign n2317 = {n2316, n2314};
  /*# t80_mcode.vhd:345:25 */
  always @*
    case (n2317)
      2'b10: n2320 = 1'b1;
      2'b01: n2320 = 1'b0;
      default: n2320 = 1'b0;
    endcase
  /*# t80_mcode.vhd:345:25 */
  always @*
    case (n2317)
      2'b10: n2323 = 3'b111;
      2'b01: n2323 = 3'b001;
      default: n2323 = 3'b111;
    endcase
  /*# t80_mcode.vhd:345:25 */
  always @*
    case (n2317)
      2'b10: n2326 = 2'b00;
      2'b01: n2326 = 2'b01;
      default: n2326 = 2'b00;
    endcase
  /*# t80_mcode.vhd:342:17 */
  assign n2328 = ir == 8'b00011010;
  /*# t80_mcode.vhd:368:38 */
  assign n2329 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:369:33 */
  assign n2331 = n2329 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:372:33 */
  assign n2333 = n2329 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:376:33 */
  assign n2335 = n2329 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:368:33 */
  assign n2336 = {n2335, n2333, n2331};
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2336)
      3'b100: n2340 = 1'b0;
      3'b010: n2340 = 1'b1;
      3'b001: n2340 = 1'b1;
      default: n2340 = 1'b0;
    endcase
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2336)
      3'b100: n2343 = 1'b1;
      3'b010: n2343 = 1'b0;
      3'b001: n2343 = 1'b0;
      default: n2343 = 1'b0;
    endcase
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2336)
      3'b100: n2346 = 3'b111;
      3'b010: n2346 = 3'b110;
      3'b001: n2346 = 3'b111;
      default: n2346 = 3'b111;
    endcase
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2336)
      3'b100: n2349 = 1'b0;
      3'b010: n2349 = 1'b0;
      3'b001: n2349 = 1'b1;
      default: n2349 = 1'b0;
    endcase
  /*# t80_mcode.vhd:368:33 */
  always @*
    case (n2336)
      3'b100: n2352 = 2'b00;
      3'b010: n2352 = 2'b01;
      3'b001: n2352 = 2'b00;
      default: n2352 = 2'b00;
    endcase
  /*# t80_mcode.vhd:353:17 */
  assign n2354 = ir == 8'b00111010;
  /*# t80_mcode.vhd:384:30 */
  assign n2355 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:385:25 */
  assign n2357 = n2355 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:389:25 */
  assign n2359 = n2355 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:384:25 */
  assign n2360 = {n2359, n2357};
  /*# t80_mcode.vhd:384:25 */
  always @*
    case (n2360)
      2'b10: n2363 = 4'b0000;
      2'b01: n2363 = 4'b0111;
      default: n2363 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:384:25 */
  always @*
    case (n2360)
      2'b10: n2366 = 3'b111;
      2'b01: n2366 = 3'b000;
      default: n2366 = 3'b111;
    endcase
  /*# t80_mcode.vhd:384:25 */
  always @*
    case (n2360)
      2'b10: n2369 = 2'b00;
      2'b01: n2369 = 2'b10;
      default: n2369 = 2'b00;
    endcase
  /*# t80_mcode.vhd:384:25 */
  always @*
    case (n2360)
      2'b10: n2372 = 1'b1;
      2'b01: n2372 = 1'b0;
      default: n2372 = 1'b0;
    endcase
  /*# t80_mcode.vhd:381:17 */
  assign n2374 = ir == 8'b00000010;
  /*# t80_mcode.vhd:396:30 */
  assign n2375 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:397:25 */
  assign n2377 = n2375 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:401:25 */
  assign n2379 = n2375 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:396:25 */
  assign n2380 = {n2379, n2377};
  /*# t80_mcode.vhd:396:25 */
  always @*
    case (n2380)
      2'b10: n2383 = 4'b0000;
      2'b01: n2383 = 4'b0111;
      default: n2383 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:396:25 */
  always @*
    case (n2380)
      2'b10: n2386 = 3'b111;
      2'b01: n2386 = 3'b001;
      default: n2386 = 3'b111;
    endcase
  /*# t80_mcode.vhd:396:25 */
  always @*
    case (n2380)
      2'b10: n2389 = 2'b00;
      2'b01: n2389 = 2'b10;
      default: n2389 = 2'b00;
    endcase
  /*# t80_mcode.vhd:396:25 */
  always @*
    case (n2380)
      2'b10: n2392 = 1'b1;
      2'b01: n2392 = 1'b0;
      default: n2392 = 1'b0;
    endcase
  /*# t80_mcode.vhd:393:17 */
  assign n2394 = ir == 8'b00010010;
  /*# t80_mcode.vhd:421:38 */
  assign n2395 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:422:33 */
  assign n2397 = n2395 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:425:33 */
  assign n2399 = n2395 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:430:33 */
  assign n2401 = n2395 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:421:33 */
  assign n2402 = {n2401, n2399, n2397};
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2402)
      3'b100: n2406 = 1'b0;
      3'b010: n2406 = 1'b1;
      3'b001: n2406 = 1'b1;
      default: n2406 = 1'b0;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2402)
      3'b100: n2409 = 4'b0000;
      3'b010: n2409 = 4'b0111;
      3'b001: n2409 = 4'b0000;
      default: n2409 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2402)
      3'b100: n2412 = 3'b111;
      3'b010: n2412 = 3'b110;
      3'b001: n2412 = 3'b111;
      default: n2412 = 3'b111;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2402)
      3'b100: n2415 = 1'b0;
      3'b010: n2415 = 1'b0;
      3'b001: n2415 = 1'b1;
      default: n2415 = 1'b0;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2402)
      3'b100: n2418 = 2'b00;
      3'b010: n2418 = 2'b10;
      3'b001: n2418 = 2'b00;
      default: n2418 = 2'b00;
    endcase
  /*# t80_mcode.vhd:421:33 */
  always @*
    case (n2402)
      3'b100: n2421 = 1'b1;
      3'b010: n2421 = 1'b0;
      3'b001: n2421 = 1'b0;
      default: n2421 = 1'b0;
    endcase
  /*# t80_mcode.vhd:405:17 */
  assign n2423 = ir == 8'b00110010;
  /*# t80_mcode.vhd:440:30 */
  assign n2424 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:444:42 */
  assign n2426 = n2016 == 2'b11;
  /*# t80_mcode.vhd:444:33 */
  assign n2428 = {n2016, 1'b1};
  /*# t80_mcode.vhd:444:33 */
  assign n2430 = n2426 ? 3'b000 : n2428;
  /*# t80_mcode.vhd:444:33 */
  assign n2433 = n2426 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:441:25 */
  assign n2435 = n2424 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:453:42 */
  assign n2437 = n2016 == 2'b11;
  /*# t80_mcode.vhd:453:33 */
  assign n2439 = {n2016, 1'b0};
  /*# t80_mcode.vhd:453:33 */
  assign n2441 = n2437 ? 3'b001 : n2439;
  /*# t80_mcode.vhd:453:33 */
  assign n2444 = n2437 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:450:25 */
  assign n2446 = n2424 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:440:25 */
  assign n2447 = {n2446, n2435};
  /*# t80_mcode.vhd:440:25 */
  always @*
    case (n2447)
      2'b10: n2451 = 1'b1;
      2'b01: n2451 = 1'b1;
      default: n2451 = 1'b0;
    endcase
  /*# t80_mcode.vhd:440:25 */
  always @*
    case (n2447)
      2'b10: n2455 = 1'b1;
      2'b01: n2455 = 1'b1;
      default: n2455 = 1'b0;
    endcase
  /*# t80_mcode.vhd:440:25 */
  always @*
    case (n2447)
      2'b10: n2457 = n2441;
      2'b01: n2457 = n2430;
      default: n2457 = 3'b000;
    endcase
  /*# t80_mcode.vhd:440:25 */
  always @*
    case (n2447)
      2'b10: n2459 = n2444;
      2'b01: n2459 = n2433;
      default: n2459 = 1'b0;
    endcase
  /*# t80_mcode.vhd:437:17 */
  assign n2461 = ir == 8'b00000001;
  /*# t80_mcode.vhd:437:32 */
  assign n2463 = ir == 8'b00010001;
  /*# t80_mcode.vhd:437:32 */
  assign n2464 = n2461 | n2463;
  /*# t80_mcode.vhd:437:43 */
  assign n2466 = ir == 8'b00100001;
  /*# t80_mcode.vhd:437:43 */
  assign n2467 = n2464 | n2466;
  /*# t80_mcode.vhd:437:54 */
  assign n2469 = ir == 8'b00110001;
  /*# t80_mcode.vhd:437:54 */
  assign n2470 = n2467 | n2469;
  /*# t80_mcode.vhd:476:38 */
  assign n2471 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:477:33 */
  assign n2473 = n2471 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:480:33 */
  assign n2475 = n2471 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:484:33 */
  assign n2478 = n2471 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:489:33 */
  assign n2481 = n2471 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:476:33 */
  assign n2482 = {n2481, n2478, n2475, n2473};
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2482)
      4'b1000: n2486 = 1'b0;
      4'b0100: n2486 = 1'b0;
      4'b0010: n2486 = 1'b1;
      4'b0001: n2486 = 1'b1;
      default: n2486 = 1'b0;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2482)
      4'b1000: n2489 = 1'b0;
      4'b0100: n2489 = 1'b1;
      4'b0010: n2489 = 1'b0;
      4'b0001: n2489 = 1'b0;
      default: n2489 = 1'b0;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2482)
      4'b1000: n2493 = 1'b1;
      4'b0100: n2493 = 1'b1;
      4'b0010: n2493 = 1'b0;
      4'b0001: n2493 = 1'b0;
      default: n2493 = 1'b0;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2482)
      4'b1000: n2495 = 3'b100;
      4'b0100: n2495 = 3'b101;
      4'b0010: n2495 = 3'b000;
      4'b0001: n2495 = 3'b000;
      default: n2495 = 3'b000;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2482)
      4'b1000: n2499 = 3'b111;
      4'b0100: n2499 = 3'b110;
      4'b0010: n2499 = 3'b110;
      4'b0001: n2499 = 3'b111;
      default: n2499 = 3'b111;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2482)
      4'b1000: n2502 = 1'b0;
      4'b0100: n2502 = 1'b0;
      4'b0010: n2502 = 1'b0;
      4'b0001: n2502 = 1'b1;
      default: n2502 = 1'b0;
    endcase
  /*# t80_mcode.vhd:476:33 */
  always @*
    case (n2482)
      4'b1000: n2505 = 1'b0;
      4'b0100: n2505 = 1'b0;
      4'b0010: n2505 = 1'b1;
      4'b0001: n2505 = 1'b0;
      default: n2505 = 1'b0;
    endcase
  /*# t80_mcode.vhd:461:17 */
  assign n2507 = ir == 8'b00101010;
  /*# t80_mcode.vhd:511:38 */
  assign n2508 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:512:33 */
  assign n2510 = n2508 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:515:33 */
  assign n2512 = n2508 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:520:33 */
  assign n2514 = n2508 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:525:33 */
  assign n2516 = n2508 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:511:33 */
  assign n2517 = {n2516, n2514, n2512, n2510};
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2517)
      4'b1000: n2521 = 1'b0;
      4'b0100: n2521 = 1'b0;
      4'b0010: n2521 = 1'b1;
      4'b0001: n2521 = 1'b1;
      default: n2521 = 1'b0;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2517)
      4'b1000: n2524 = 1'b0;
      4'b0100: n2524 = 1'b1;
      4'b0010: n2524 = 1'b0;
      4'b0001: n2524 = 1'b0;
      default: n2524 = 1'b0;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2517)
      4'b1000: n2528 = 4'b0000;
      4'b0100: n2528 = 4'b0100;
      4'b0010: n2528 = 4'b0101;
      4'b0001: n2528 = 4'b0000;
      default: n2528 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2517)
      4'b1000: n2532 = 3'b111;
      4'b0100: n2532 = 3'b110;
      4'b0010: n2532 = 3'b110;
      4'b0001: n2532 = 3'b111;
      default: n2532 = 3'b111;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2517)
      4'b1000: n2535 = 1'b0;
      4'b0100: n2535 = 1'b0;
      4'b0010: n2535 = 1'b0;
      4'b0001: n2535 = 1'b1;
      default: n2535 = 1'b0;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2517)
      4'b1000: n2538 = 1'b0;
      4'b0100: n2538 = 1'b0;
      4'b0010: n2538 = 1'b1;
      4'b0001: n2538 = 1'b0;
      default: n2538 = 1'b0;
    endcase
  /*# t80_mcode.vhd:511:33 */
  always @*
    case (n2517)
      4'b1000: n2542 = 1'b1;
      4'b0100: n2542 = 1'b1;
      4'b0010: n2542 = 1'b0;
      4'b0001: n2542 = 1'b0;
      default: n2542 = 1'b0;
    endcase
  /*# t80_mcode.vhd:495:17 */
  assign n2544 = ir == 8'b00100010;
  /*# t80_mcode.vhd:530:17 */
  assign n2546 = ir == 8'b11111001;
  /*# t80_mcode.vhd:537:30 */
  assign n2547 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:542:42 */
  assign n2549 = n2016 == 2'b11;
  /*# t80_mcode.vhd:542:33 */
  assign n2552 = {1'b0, n2016, 1'b0};
  /*# t80_mcode.vhd:542:33 */
  assign n2554 = n2549 ? 4'b0111 : n2552;
  /*# t80_mcode.vhd:538:25 */
  assign n2556 = n2547 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:552:42 */
  assign n2558 = n2016 == 2'b11;
  /*# t80_mcode.vhd:552:33 */
  assign n2561 = {1'b0, n2016, 1'b1};
  /*# t80_mcode.vhd:552:33 */
  assign n2563 = n2558 ? 4'b1011 : n2561;
  /*# t80_mcode.vhd:549:25 */
  assign n2565 = n2547 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:560:25 */
  assign n2567 = n2547 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:537:25 */
  assign n2568 = {n2567, n2565, n2556};
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2568)
      3'b100: n2570 = n2021;
      3'b010: n2570 = n2021;
      3'b001: n2570 = 3'b101;
      default: n2570 = n2021;
    endcase
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2568)
      3'b100: n2574 = 4'b0000;
      3'b010: n2574 = 4'b1111;
      3'b001: n2574 = 4'b1111;
      default: n2574 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2568)
      3'b100: n2576 = 4'b0000;
      3'b010: n2576 = n2563;
      3'b001: n2576 = n2554;
      default: n2576 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2568)
      3'b100: n2580 = 3'b111;
      3'b010: n2580 = 3'b101;
      3'b001: n2580 = 3'b101;
      default: n2580 = 3'b111;
    endcase
  /*# t80_mcode.vhd:537:25 */
  always @*
    case (n2568)
      3'b100: n2584 = 1'b1;
      3'b010: n2584 = 1'b1;
      3'b001: n2584 = 1'b0;
      default: n2584 = 1'b0;
    endcase
  /*# t80_mcode.vhd:534:17 */
  assign n2586 = ir == 8'b11000101;
  /*# t80_mcode.vhd:534:32 */
  assign n2588 = ir == 8'b11010101;
  /*# t80_mcode.vhd:534:32 */
  assign n2589 = n2586 | n2588;
  /*# t80_mcode.vhd:534:43 */
  assign n2591 = ir == 8'b11100101;
  /*# t80_mcode.vhd:534:43 */
  assign n2592 = n2589 | n2591;
  /*# t80_mcode.vhd:534:54 */
  assign n2594 = ir == 8'b11110101;
  /*# t80_mcode.vhd:534:54 */
  assign n2595 = n2592 | n2594;
  /*# t80_mcode.vhd:567:30 */
  assign n2596 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:568:25 */
  assign n2598 = n2596 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:574:42 */
  assign n2600 = n2016 == 2'b11;
  /*# t80_mcode.vhd:574:33 */
  assign n2602 = {n2016, 1'b1};
  /*# t80_mcode.vhd:574:33 */
  assign n2604 = n2600 ? 3'b011 : n2602;
  /*# t80_mcode.vhd:574:33 */
  assign n2607 = n2600 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:570:25 */
  assign n2609 = n2596 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:583:42 */
  assign n2611 = n2016 == 2'b11;
  /*# t80_mcode.vhd:583:33 */
  assign n2613 = {n2016, 1'b0};
  /*# t80_mcode.vhd:583:33 */
  assign n2615 = n2611 ? 3'b111 : n2613;
  /*# t80_mcode.vhd:583:33 */
  assign n2618 = n2611 ? 1'b0 : 1'b0;
  /*# t80_mcode.vhd:580:25 */
  assign n2620 = n2596 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:567:25 */
  assign n2621 = {n2620, n2609, n2598};
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2621)
      3'b100: n2625 = 4'b0111;
      3'b010: n2625 = 4'b0111;
      3'b001: n2625 = 4'b0000;
      default: n2625 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2621)
      3'b100: n2629 = 1'b1;
      3'b010: n2629 = 1'b1;
      3'b001: n2629 = 1'b0;
      default: n2629 = 1'b0;
    endcase
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2621)
      3'b100: n2631 = n2615;
      3'b010: n2631 = n2604;
      3'b001: n2631 = 3'b000;
      default: n2631 = 3'b000;
    endcase
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2621)
      3'b100: n2633 = n2618;
      3'b010: n2633 = n2607;
      3'b001: n2633 = 1'b0;
      default: n2633 = 1'b0;
    endcase
  /*# t80_mcode.vhd:567:25 */
  always @*
    case (n2621)
      3'b100: n2637 = 3'b111;
      3'b010: n2637 = 3'b101;
      3'b001: n2637 = 3'b101;
      default: n2637 = 3'b111;
    endcase
  /*# t80_mcode.vhd:564:17 */
  assign n2639 = ir == 8'b11000001;
  /*# t80_mcode.vhd:564:32 */
  assign n2641 = ir == 8'b11010001;
  /*# t80_mcode.vhd:564:32 */
  assign n2642 = n2639 | n2641;
  /*# t80_mcode.vhd:564:43 */
  assign n2644 = ir == 8'b11100001;
  /*# t80_mcode.vhd:564:43 */
  assign n2645 = n2642 | n2644;
  /*# t80_mcode.vhd:564:54 */
  assign n2647 = ir == 8'b11110001;
  /*# t80_mcode.vhd:564:54 */
  assign n2648 = n2645 | n2647;
  /*# t80_mcode.vhd:593:17 */
  assign n2650 = ir == 8'b11101011;
  /*# t80_mcode.vhd:598:17 */
  assign n2652 = ir == 8'b00001000;
  /*# t80_mcode.vhd:624:17 */
  assign n2654 = ir == 8'b11011001;
  /*# t80_mcode.vhd:650:38 */
  assign n2655 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:651:33 */
  assign n2657 = n2655 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:653:33 */
  assign n2659 = n2655 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:659:33 */
  assign n2661 = n2655 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:664:33 */
  assign n2663 = n2655 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:670:33 */
  assign n2665 = n2655 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:650:33 */
  assign n2666 = {n2665, n2663, n2661, n2659, n2657};
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2666)
      5'b10000: n2669 = 3'b101;
      5'b01000: n2669 = n2021;
      5'b00100: n2669 = 3'b100;
      5'b00010: n2669 = n2021;
      5'b00001: n2669 = n2021;
      default: n2669 = n2021;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2666)
      5'b10000: n2673 = 4'b1111;
      5'b01000: n2673 = 4'b0000;
      5'b00100: n2673 = 4'b0111;
      5'b00010: n2673 = 4'b0000;
      5'b00001: n2673 = 4'b0000;
      default: n2673 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2666)
      5'b10000: n2677 = 1'b0;
      5'b01000: n2677 = 1'b1;
      5'b00100: n2677 = 1'b0;
      5'b00010: n2677 = 1'b1;
      5'b00001: n2677 = 1'b0;
      default: n2677 = 1'b0;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2666)
      5'b10000: n2681 = 4'b0000;
      5'b01000: n2681 = 4'b0100;
      5'b00100: n2681 = 4'b0000;
      5'b00010: n2681 = 4'b0101;
      5'b00001: n2681 = 4'b0000;
      default: n2681 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2666)
      5'b10000: n2685 = 4'b0000;
      5'b01000: n2685 = 4'b0100;
      5'b00100: n2685 = 4'b0000;
      5'b00010: n2685 = 4'b0101;
      5'b00001: n2685 = 4'b0000;
      default: n2685 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2666)
      5'b10000: n2691 = 3'b111;
      5'b01000: n2691 = 3'b101;
      5'b00100: n2691 = 3'b101;
      5'b00010: n2691 = 3'b101;
      5'b00001: n2691 = 3'b101;
      default: n2691 = 3'b111;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2666)
      5'b10000: n2694 = 1'b0;
      5'b01000: n2694 = 1'b0;
      5'b00100: n2694 = 1'b0;
      5'b00010: n2694 = 1'b1;
      5'b00001: n2694 = 1'b0;
      default: n2694 = 1'b0;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2666)
      5'b10000: n2697 = 1'b0;
      5'b01000: n2697 = 1'b1;
      5'b00100: n2697 = 1'b0;
      5'b00010: n2697 = 1'b0;
      5'b00001: n2697 = 1'b0;
      default: n2697 = 1'b0;
    endcase
  /*# t80_mcode.vhd:650:33 */
  always @*
    case (n2666)
      5'b10000: n2701 = 1'b1;
      5'b01000: n2701 = 1'b0;
      5'b00100: n2701 = 1'b1;
      5'b00010: n2701 = 1'b0;
      5'b00001: n2701 = 1'b0;
      default: n2701 = 1'b0;
    endcase
  /*# t80_mcode.vhd:646:17 */
  assign n2703 = ir == 8'b11100011;
  /*# t80_mcode.vhd:679:17 */
  assign n2706 = ir == 8'b10000000;
  /*# t80_mcode.vhd:679:32 */
  assign n2708 = ir == 8'b10000001;
  /*# t80_mcode.vhd:679:32 */
  assign n2709 = n2706 | n2708;
  /*# t80_mcode.vhd:679:43 */
  assign n2711 = ir == 8'b10000010;
  /*# t80_mcode.vhd:679:43 */
  assign n2712 = n2709 | n2711;
  /*# t80_mcode.vhd:679:54 */
  assign n2714 = ir == 8'b10000011;
  /*# t80_mcode.vhd:679:54 */
  assign n2715 = n2712 | n2714;
  /*# t80_mcode.vhd:679:65 */
  assign n2717 = ir == 8'b10000100;
  /*# t80_mcode.vhd:679:65 */
  assign n2718 = n2715 | n2717;
  /*# t80_mcode.vhd:679:76 */
  assign n2720 = ir == 8'b10000101;
  /*# t80_mcode.vhd:679:76 */
  assign n2721 = n2718 | n2720;
  /*# t80_mcode.vhd:679:87 */
  assign n2723 = ir == 8'b10000111;
  /*# t80_mcode.vhd:679:87 */
  assign n2724 = n2721 | n2723;
  /*# t80_mcode.vhd:680:25 */
  assign n2726 = ir == 8'b10001000;
  /*# t80_mcode.vhd:680:25 */
  assign n2727 = n2724 | n2726;
  /*# t80_mcode.vhd:680:36 */
  assign n2729 = ir == 8'b10001001;
  /*# t80_mcode.vhd:680:36 */
  assign n2730 = n2727 | n2729;
  /*# t80_mcode.vhd:680:47 */
  assign n2732 = ir == 8'b10001010;
  /*# t80_mcode.vhd:680:47 */
  assign n2733 = n2730 | n2732;
  /*# t80_mcode.vhd:680:58 */
  assign n2735 = ir == 8'b10001011;
  /*# t80_mcode.vhd:680:58 */
  assign n2736 = n2733 | n2735;
  /*# t80_mcode.vhd:680:69 */
  assign n2738 = ir == 8'b10001100;
  /*# t80_mcode.vhd:680:69 */
  assign n2739 = n2736 | n2738;
  /*# t80_mcode.vhd:680:80 */
  assign n2741 = ir == 8'b10001101;
  /*# t80_mcode.vhd:680:80 */
  assign n2742 = n2739 | n2741;
  /*# t80_mcode.vhd:680:91 */
  assign n2744 = ir == 8'b10001111;
  /*# t80_mcode.vhd:680:91 */
  assign n2745 = n2742 | n2744;
  /*# t80_mcode.vhd:681:25 */
  assign n2747 = ir == 8'b10010000;
  /*# t80_mcode.vhd:681:25 */
  assign n2748 = n2745 | n2747;
  /*# t80_mcode.vhd:681:36 */
  assign n2750 = ir == 8'b10010001;
  /*# t80_mcode.vhd:681:36 */
  assign n2751 = n2748 | n2750;
  /*# t80_mcode.vhd:681:47 */
  assign n2753 = ir == 8'b10010010;
  /*# t80_mcode.vhd:681:47 */
  assign n2754 = n2751 | n2753;
  /*# t80_mcode.vhd:681:58 */
  assign n2756 = ir == 8'b10010011;
  /*# t80_mcode.vhd:681:58 */
  assign n2757 = n2754 | n2756;
  /*# t80_mcode.vhd:681:69 */
  assign n2759 = ir == 8'b10010100;
  /*# t80_mcode.vhd:681:69 */
  assign n2760 = n2757 | n2759;
  /*# t80_mcode.vhd:681:80 */
  assign n2762 = ir == 8'b10010101;
  /*# t80_mcode.vhd:681:80 */
  assign n2763 = n2760 | n2762;
  /*# t80_mcode.vhd:681:91 */
  assign n2765 = ir == 8'b10010111;
  /*# t80_mcode.vhd:681:91 */
  assign n2766 = n2763 | n2765;
  /*# t80_mcode.vhd:682:25 */
  assign n2768 = ir == 8'b10011000;
  /*# t80_mcode.vhd:682:25 */
  assign n2769 = n2766 | n2768;
  /*# t80_mcode.vhd:682:36 */
  assign n2771 = ir == 8'b10011001;
  /*# t80_mcode.vhd:682:36 */
  assign n2772 = n2769 | n2771;
  /*# t80_mcode.vhd:682:47 */
  assign n2774 = ir == 8'b10011010;
  /*# t80_mcode.vhd:682:47 */
  assign n2775 = n2772 | n2774;
  /*# t80_mcode.vhd:682:58 */
  assign n2777 = ir == 8'b10011011;
  /*# t80_mcode.vhd:682:58 */
  assign n2778 = n2775 | n2777;
  /*# t80_mcode.vhd:682:69 */
  assign n2780 = ir == 8'b10011100;
  /*# t80_mcode.vhd:682:69 */
  assign n2781 = n2778 | n2780;
  /*# t80_mcode.vhd:682:80 */
  assign n2783 = ir == 8'b10011101;
  /*# t80_mcode.vhd:682:80 */
  assign n2784 = n2781 | n2783;
  /*# t80_mcode.vhd:682:91 */
  assign n2786 = ir == 8'b10011111;
  /*# t80_mcode.vhd:682:91 */
  assign n2787 = n2784 | n2786;
  /*# t80_mcode.vhd:683:25 */
  assign n2789 = ir == 8'b10100000;
  /*# t80_mcode.vhd:683:25 */
  assign n2790 = n2787 | n2789;
  /*# t80_mcode.vhd:683:36 */
  assign n2792 = ir == 8'b10100001;
  /*# t80_mcode.vhd:683:36 */
  assign n2793 = n2790 | n2792;
  /*# t80_mcode.vhd:683:47 */
  assign n2795 = ir == 8'b10100010;
  /*# t80_mcode.vhd:683:47 */
  assign n2796 = n2793 | n2795;
  /*# t80_mcode.vhd:683:58 */
  assign n2798 = ir == 8'b10100011;
  /*# t80_mcode.vhd:683:58 */
  assign n2799 = n2796 | n2798;
  /*# t80_mcode.vhd:683:69 */
  assign n2801 = ir == 8'b10100100;
  /*# t80_mcode.vhd:683:69 */
  assign n2802 = n2799 | n2801;
  /*# t80_mcode.vhd:683:80 */
  assign n2804 = ir == 8'b10100101;
  /*# t80_mcode.vhd:683:80 */
  assign n2805 = n2802 | n2804;
  /*# t80_mcode.vhd:683:91 */
  assign n2807 = ir == 8'b10100111;
  /*# t80_mcode.vhd:683:91 */
  assign n2808 = n2805 | n2807;
  /*# t80_mcode.vhd:684:25 */
  assign n2810 = ir == 8'b10101000;
  /*# t80_mcode.vhd:684:25 */
  assign n2811 = n2808 | n2810;
  /*# t80_mcode.vhd:684:36 */
  assign n2813 = ir == 8'b10101001;
  /*# t80_mcode.vhd:684:36 */
  assign n2814 = n2811 | n2813;
  /*# t80_mcode.vhd:684:47 */
  assign n2816 = ir == 8'b10101010;
  /*# t80_mcode.vhd:684:47 */
  assign n2817 = n2814 | n2816;
  /*# t80_mcode.vhd:684:58 */
  assign n2819 = ir == 8'b10101011;
  /*# t80_mcode.vhd:684:58 */
  assign n2820 = n2817 | n2819;
  /*# t80_mcode.vhd:684:69 */
  assign n2822 = ir == 8'b10101100;
  /*# t80_mcode.vhd:684:69 */
  assign n2823 = n2820 | n2822;
  /*# t80_mcode.vhd:684:80 */
  assign n2825 = ir == 8'b10101101;
  /*# t80_mcode.vhd:684:80 */
  assign n2826 = n2823 | n2825;
  /*# t80_mcode.vhd:684:91 */
  assign n2828 = ir == 8'b10101111;
  /*# t80_mcode.vhd:684:91 */
  assign n2829 = n2826 | n2828;
  /*# t80_mcode.vhd:685:25 */
  assign n2831 = ir == 8'b10110000;
  /*# t80_mcode.vhd:685:25 */
  assign n2832 = n2829 | n2831;
  /*# t80_mcode.vhd:685:36 */
  assign n2834 = ir == 8'b10110001;
  /*# t80_mcode.vhd:685:36 */
  assign n2835 = n2832 | n2834;
  /*# t80_mcode.vhd:685:47 */
  assign n2837 = ir == 8'b10110010;
  /*# t80_mcode.vhd:685:47 */
  assign n2838 = n2835 | n2837;
  /*# t80_mcode.vhd:685:58 */
  assign n2840 = ir == 8'b10110011;
  /*# t80_mcode.vhd:685:58 */
  assign n2841 = n2838 | n2840;
  /*# t80_mcode.vhd:685:69 */
  assign n2843 = ir == 8'b10110100;
  /*# t80_mcode.vhd:685:69 */
  assign n2844 = n2841 | n2843;
  /*# t80_mcode.vhd:685:80 */
  assign n2846 = ir == 8'b10110101;
  /*# t80_mcode.vhd:685:80 */
  assign n2847 = n2844 | n2846;
  /*# t80_mcode.vhd:685:91 */
  assign n2849 = ir == 8'b10110111;
  /*# t80_mcode.vhd:685:91 */
  assign n2850 = n2847 | n2849;
  /*# t80_mcode.vhd:686:25 */
  assign n2852 = ir == 8'b10111000;
  /*# t80_mcode.vhd:686:25 */
  assign n2853 = n2850 | n2852;
  /*# t80_mcode.vhd:686:36 */
  assign n2855 = ir == 8'b10111001;
  /*# t80_mcode.vhd:686:36 */
  assign n2856 = n2853 | n2855;
  /*# t80_mcode.vhd:686:47 */
  assign n2858 = ir == 8'b10111010;
  /*# t80_mcode.vhd:686:47 */
  assign n2859 = n2856 | n2858;
  /*# t80_mcode.vhd:686:58 */
  assign n2861 = ir == 8'b10111011;
  /*# t80_mcode.vhd:686:58 */
  assign n2862 = n2859 | n2861;
  /*# t80_mcode.vhd:686:69 */
  assign n2864 = ir == 8'b10111100;
  /*# t80_mcode.vhd:686:69 */
  assign n2865 = n2862 | n2864;
  /*# t80_mcode.vhd:686:80 */
  assign n2867 = ir == 8'b10111101;
  /*# t80_mcode.vhd:686:80 */
  assign n2868 = n2865 | n2867;
  /*# t80_mcode.vhd:686:91 */
  assign n2870 = ir == 8'b10111111;
  /*# t80_mcode.vhd:686:91 */
  assign n2871 = n2868 | n2870;
  /*# t80_mcode.vhd:709:30 */
  assign n2872 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:710:25 */
  assign n2874 = n2872 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:712:25 */
  assign n2877 = n2872 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:709:25 */
  assign n2878 = {n2877, n2874};
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2878)
      2'b10: n2881 = 1'b1;
      2'b01: n2881 = 1'b0;
      default: n2881 = 1'b0;
    endcase
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2878)
      2'b10: n2883 = 3'b111;
      2'b01: n2883 = 3'b000;
      default: n2883 = 3'b000;
    endcase
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2878)
      2'b10: n2885 = n2015;
      2'b01: n2885 = 3'b000;
      default: n2885 = 3'b000;
    endcase
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2878)
      2'b10: n2888 = 1'b1;
      2'b01: n2888 = 1'b0;
      default: n2888 = 1'b0;
    endcase
  /*# t80_mcode.vhd:709:25 */
  always @*
    case (n2878)
      2'b10: n2891 = 3'b111;
      2'b01: n2891 = 3'b010;
      default: n2891 = 3'b111;
    endcase
  /*# t80_mcode.vhd:699:17 */
  assign n2893 = ir == 8'b10000110;
  /*# t80_mcode.vhd:699:32 */
  assign n2895 = ir == 8'b10001110;
  /*# t80_mcode.vhd:699:32 */
  assign n2896 = n2893 | n2895;
  /*# t80_mcode.vhd:699:43 */
  assign n2898 = ir == 8'b10010110;
  /*# t80_mcode.vhd:699:43 */
  assign n2899 = n2896 | n2898;
  /*# t80_mcode.vhd:699:54 */
  assign n2901 = ir == 8'b10011110;
  /*# t80_mcode.vhd:699:54 */
  assign n2902 = n2899 | n2901;
  /*# t80_mcode.vhd:699:65 */
  assign n2904 = ir == 8'b10100110;
  /*# t80_mcode.vhd:699:65 */
  assign n2905 = n2902 | n2904;
  /*# t80_mcode.vhd:699:76 */
  assign n2907 = ir == 8'b10101110;
  /*# t80_mcode.vhd:699:76 */
  assign n2908 = n2905 | n2907;
  /*# t80_mcode.vhd:699:87 */
  assign n2910 = ir == 8'b10110110;
  /*# t80_mcode.vhd:699:87 */
  assign n2911 = n2908 | n2910;
  /*# t80_mcode.vhd:699:98 */
  assign n2913 = ir == 8'b10111110;
  /*# t80_mcode.vhd:699:98 */
  assign n2914 = n2911 | n2913;
  /*# t80_mcode.vhd:729:35 */
  assign n2916 = mcycle == 3'b010;
  /*# t80_mcode.vhd:729:25 */
  assign n2920 = n2916 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:729:25 */
  assign n2923 = n2916 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:729:25 */
  assign n2925 = n2916 ? 3'b111 : 3'b000;
  /*# t80_mcode.vhd:729:25 */
  assign n2927 = n2916 ? n2015 : 3'b000;
  /*# t80_mcode.vhd:729:25 */
  assign n2930 = n2916 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:719:17 */
  assign n2932 = ir == 8'b11000110;
  /*# t80_mcode.vhd:719:32 */
  assign n2934 = ir == 8'b11001110;
  /*# t80_mcode.vhd:719:32 */
  assign n2935 = n2932 | n2934;
  /*# t80_mcode.vhd:719:43 */
  assign n2937 = ir == 8'b11010110;
  /*# t80_mcode.vhd:719:43 */
  assign n2938 = n2935 | n2937;
  /*# t80_mcode.vhd:719:54 */
  assign n2940 = ir == 8'b11011110;
  /*# t80_mcode.vhd:719:54 */
  assign n2941 = n2938 | n2940;
  /*# t80_mcode.vhd:719:65 */
  assign n2943 = ir == 8'b11100110;
  /*# t80_mcode.vhd:719:65 */
  assign n2944 = n2941 | n2943;
  /*# t80_mcode.vhd:719:76 */
  assign n2946 = ir == 8'b11101110;
  /*# t80_mcode.vhd:719:76 */
  assign n2947 = n2944 | n2946;
  /*# t80_mcode.vhd:719:87 */
  assign n2949 = ir == 8'b11110110;
  /*# t80_mcode.vhd:719:87 */
  assign n2950 = n2947 | n2949;
  /*# t80_mcode.vhd:719:98 */
  assign n2952 = ir == 8'b11111110;
  /*# t80_mcode.vhd:719:98 */
  assign n2953 = n2950 | n2952;
  /*# t80_mcode.vhd:736:17 */
  assign n2955 = ir == 8'b00000100;
  /*# t80_mcode.vhd:736:32 */
  assign n2957 = ir == 8'b00001100;
  /*# t80_mcode.vhd:736:32 */
  assign n2958 = n2955 | n2957;
  /*# t80_mcode.vhd:736:43 */
  assign n2960 = ir == 8'b00010100;
  /*# t80_mcode.vhd:736:43 */
  assign n2961 = n2958 | n2960;
  /*# t80_mcode.vhd:736:54 */
  assign n2963 = ir == 8'b00011100;
  /*# t80_mcode.vhd:736:54 */
  assign n2964 = n2961 | n2963;
  /*# t80_mcode.vhd:736:65 */
  assign n2966 = ir == 8'b00100100;
  /*# t80_mcode.vhd:736:65 */
  assign n2967 = n2964 | n2966;
  /*# t80_mcode.vhd:736:76 */
  assign n2969 = ir == 8'b00101100;
  /*# t80_mcode.vhd:736:76 */
  assign n2970 = n2967 | n2969;
  /*# t80_mcode.vhd:736:87 */
  assign n2972 = ir == 8'b00111100;
  /*# t80_mcode.vhd:736:87 */
  assign n2973 = n2970 | n2972;
  /*# t80_mcode.vhd:747:30 */
  assign n2974 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:748:25 */
  assign n2976 = n2974 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:750:25 */
  assign n2978 = n2974 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:759:25 */
  assign n2980 = n2974 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:747:25 */
  assign n2981 = {n2980, n2978, n2976};
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n2981)
      3'b100: n2983 = n2021;
      3'b010: n2983 = 3'b100;
      3'b001: n2983 = n2021;
      default: n2983 = n2021;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n2981)
      3'b100: n2986 = 1'b0;
      3'b010: n2986 = 1'b1;
      3'b001: n2986 = 1'b0;
      default: n2986 = 1'b0;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n2981)
      3'b100: n2988 = 3'b000;
      3'b010: n2988 = n2014;
      3'b001: n2988 = 3'b000;
      default: n2988 = 3'b000;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n2981)
      3'b100: n2991 = 4'b0000;
      3'b010: n2991 = 4'b1010;
      3'b001: n2991 = 4'b0000;
      default: n2991 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n2981)
      3'b100: n2993 = n2024;
      3'b010: n2993 = 4'b0000;
      3'b001: n2993 = n2024;
      default: n2993 = n2024;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n2981)
      3'b100: n2996 = 1'b0;
      3'b010: n2996 = 1'b1;
      3'b001: n2996 = 1'b0;
      default: n2996 = 1'b0;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n2981)
      3'b100: n2999 = 1'b0;
      3'b010: n2999 = 1'b1;
      3'b001: n2999 = 1'b0;
      default: n2999 = 1'b0;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n2981)
      3'b100: n3003 = 3'b111;
      3'b010: n3003 = 3'b010;
      3'b001: n3003 = 3'b010;
      default: n3003 = 3'b111;
    endcase
  /*# t80_mcode.vhd:747:25 */
  always @*
    case (n2981)
      3'b100: n3006 = 1'b1;
      3'b010: n3006 = 1'b0;
      3'b001: n3006 = 1'b0;
      default: n3006 = 1'b0;
    endcase
  /*# t80_mcode.vhd:744:17 */
  assign n3008 = ir == 8'b00110100;
  /*# t80_mcode.vhd:763:17 */
  assign n3010 = ir == 8'b00000101;
  /*# t80_mcode.vhd:763:32 */
  assign n3012 = ir == 8'b00001101;
  /*# t80_mcode.vhd:763:32 */
  assign n3013 = n3010 | n3012;
  /*# t80_mcode.vhd:763:43 */
  assign n3015 = ir == 8'b00010101;
  /*# t80_mcode.vhd:763:43 */
  assign n3016 = n3013 | n3015;
  /*# t80_mcode.vhd:763:54 */
  assign n3018 = ir == 8'b00011101;
  /*# t80_mcode.vhd:763:54 */
  assign n3019 = n3016 | n3018;
  /*# t80_mcode.vhd:763:65 */
  assign n3021 = ir == 8'b00100101;
  /*# t80_mcode.vhd:763:65 */
  assign n3022 = n3019 | n3021;
  /*# t80_mcode.vhd:763:76 */
  assign n3024 = ir == 8'b00101101;
  /*# t80_mcode.vhd:763:76 */
  assign n3025 = n3022 | n3024;
  /*# t80_mcode.vhd:763:87 */
  assign n3027 = ir == 8'b00111101;
  /*# t80_mcode.vhd:763:87 */
  assign n3028 = n3025 | n3027;
  /*# t80_mcode.vhd:774:30 */
  assign n3029 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:775:25 */
  assign n3031 = n3029 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:777:25 */
  assign n3033 = n3029 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:786:25 */
  assign n3035 = n3029 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:774:25 */
  assign n3036 = {n3035, n3033, n3031};
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3036)
      3'b100: n3038 = n2021;
      3'b010: n3038 = 3'b100;
      3'b001: n3038 = n2021;
      default: n3038 = n2021;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3036)
      3'b100: n3041 = 1'b0;
      3'b010: n3041 = 1'b1;
      3'b001: n3041 = 1'b0;
      default: n3041 = 1'b0;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3036)
      3'b100: n3043 = 3'b000;
      3'b010: n3043 = n2014;
      3'b001: n3043 = 3'b000;
      default: n3043 = 3'b000;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3036)
      3'b100: n3046 = 4'b0000;
      3'b010: n3046 = 4'b1010;
      3'b001: n3046 = 4'b0000;
      default: n3046 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3036)
      3'b100: n3048 = n2024;
      3'b010: n3048 = 4'b0010;
      3'b001: n3048 = n2024;
      default: n3048 = n2024;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3036)
      3'b100: n3051 = 1'b0;
      3'b010: n3051 = 1'b1;
      3'b001: n3051 = 1'b0;
      default: n3051 = 1'b0;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3036)
      3'b100: n3054 = 1'b0;
      3'b010: n3054 = 1'b1;
      3'b001: n3054 = 1'b0;
      default: n3054 = 1'b0;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3036)
      3'b100: n3058 = 3'b111;
      3'b010: n3058 = 3'b010;
      3'b001: n3058 = 3'b010;
      default: n3058 = 3'b111;
    endcase
  /*# t80_mcode.vhd:774:25 */
  always @*
    case (n3036)
      3'b100: n3061 = 1'b1;
      3'b010: n3061 = 1'b0;
      3'b001: n3061 = 1'b0;
      default: n3061 = 1'b0;
    endcase
  /*# t80_mcode.vhd:771:17 */
  assign n3063 = ir == 8'b00110101;
  /*# t80_mcode.vhd:792:17 */
  assign n3066 = ir == 8'b00100111;
  /*# t80_mcode.vhd:798:17 */
  assign n3068 = ir == 8'b00101111;
  /*# t80_mcode.vhd:801:17 */
  assign n3070 = ir == 8'b00111111;
  /*# t80_mcode.vhd:804:17 */
  assign n3072 = ir == 8'b00110111;
  /*# t80_mcode.vhd:811:38 */
  assign n3073 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:812:33 */
  assign n3075 = n3073 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:817:33 */
  assign n3077 = n3073 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:822:33 */
  assign n3079 = n3073 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:811:33 */
  assign n3080 = {n3079, n3077, n3075};
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3080)
      3'b100: n3082 = n2021;
      3'b010: n3082 = n2021;
      3'b001: n3082 = 3'b101;
      default: n3082 = n2021;
    endcase
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3080)
      3'b100: n3086 = 4'b0000;
      3'b010: n3086 = 4'b1111;
      3'b001: n3086 = 4'b1111;
      default: n3086 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3080)
      3'b100: n3090 = 4'b0000;
      3'b010: n3090 = 4'b1100;
      3'b001: n3090 = 4'b1101;
      default: n3090 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3080)
      3'b100: n3094 = 3'b111;
      3'b010: n3094 = 3'b101;
      3'b001: n3094 = 3'b101;
      default: n3094 = 3'b111;
    endcase
  /*# t80_mcode.vhd:811:33 */
  always @*
    case (n3080)
      3'b100: n3098 = 1'b1;
      3'b010: n3098 = 1'b1;
      3'b001: n3098 = 1'b0;
      default: n3098 = 1'b0;
    endcase
  /*# t80_mcode.vhd:829:38 */
  assign n3099 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:830:33 */
  assign n3101 = n3099 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:836:33 */
  assign n3103 = n3099 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:842:33 */
  assign n3105 = n3099 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:845:33 */
  assign n3107 = n3099 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:848:33 */
  assign n3109 = n3099 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:829:33 */
  assign n3110 = {n3109, n3107, n3105, n3103, n3101};
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3110)
      5'b10000: n3112 = n2021;
      5'b01000: n3112 = n2021;
      5'b00100: n3112 = n2021;
      5'b00010: n3112 = n2021;
      5'b00001: n3112 = 3'b101;
      default: n3112 = n2021;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3110)
      5'b10000: n3115 = 1'b0;
      5'b01000: n3115 = 1'b1;
      5'b00100: n3115 = 1'b0;
      5'b00010: n3115 = 1'b0;
      5'b00001: n3115 = 1'b0;
      default: n3115 = 1'b0;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3110)
      5'b10000: n3119 = 4'b0000;
      5'b01000: n3119 = 4'b0000;
      5'b00100: n3119 = 4'b0000;
      5'b00010: n3119 = 4'b1111;
      5'b00001: n3119 = 4'b1111;
      default: n3119 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3110)
      5'b10000: n3123 = 4'b0000;
      5'b01000: n3123 = 4'b0000;
      5'b00100: n3123 = 4'b0000;
      5'b00010: n3123 = 4'b1100;
      5'b00001: n3123 = 4'b1101;
      default: n3123 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3110)
      5'b10000: n3127 = 3'b111;
      5'b01000: n3127 = 3'b111;
      5'b00100: n3127 = 3'b111;
      5'b00010: n3127 = 3'b101;
      5'b00001: n3127 = 3'b101;
      default: n3127 = 3'b111;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3110)
      5'b10000: n3130 = 1'b1;
      5'b01000: n3130 = 1'b0;
      5'b00100: n3130 = 1'b0;
      5'b00010: n3130 = 1'b0;
      5'b00001: n3130 = 1'b0;
      default: n3130 = 1'b0;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3110)
      5'b10000: n3134 = 1'b0;
      5'b01000: n3134 = 1'b1;
      5'b00100: n3134 = 1'b0;
      5'b00010: n3134 = 1'b0;
      5'b00001: n3134 = 1'b1;
      default: n3134 = 1'b0;
    endcase
  /*# t80_mcode.vhd:829:33 */
  always @*
    case (n3110)
      5'b10000: n3138 = 1'b0;
      5'b01000: n3138 = 1'b0;
      5'b00100: n3138 = 1'b1;
      5'b00010: n3138 = 1'b1;
      5'b00001: n3138 = 1'b0;
      default: n3138 = 1'b0;
    endcase
  /*# t80_mcode.vhd:826:25 */
  assign n3141 = intcycle ? 3'b101 : 3'b001;
  /*# t80_mcode.vhd:826:25 */
  assign n3142 = intcycle ? n3112 : n2021;
  /*# t80_mcode.vhd:826:25 */
  assign n3144 = intcycle ? n3115 : 1'b0;
  /*# t80_mcode.vhd:826:25 */
  assign n3146 = intcycle ? n3119 : 4'b0000;
  /*# t80_mcode.vhd:826:25 */
  assign n3148 = intcycle ? n3123 : 4'b0000;
  /*# t80_mcode.vhd:826:25 */
  assign n3150 = intcycle ? n3127 : 3'b111;
  /*# t80_mcode.vhd:826:25 */
  assign n3152 = intcycle ? n3130 : 1'b0;
  /*# t80_mcode.vhd:826:25 */
  assign n3154 = intcycle ? n3134 : 1'b0;
  /*# t80_mcode.vhd:826:25 */
  assign n3156 = intcycle ? n3138 : 1'b0;
  /*# t80_mcode.vhd:808:25 */
  assign n3158 = nmicycle ? 3'b011 : n3141;
  /*# t80_mcode.vhd:808:25 */
  assign n3159 = nmicycle ? n3082 : n3142;
  /*# t80_mcode.vhd:808:25 */
  assign n3161 = nmicycle ? 1'b0 : n3144;
  /*# t80_mcode.vhd:808:25 */
  assign n3162 = nmicycle ? n3086 : n3146;
  /*# t80_mcode.vhd:808:25 */
  assign n3163 = nmicycle ? n3090 : n3148;
  /*# t80_mcode.vhd:808:25 */
  assign n3164 = nmicycle ? n3094 : n3150;
  /*# t80_mcode.vhd:808:25 */
  assign n3166 = nmicycle ? 1'b0 : n3152;
  /*# t80_mcode.vhd:808:25 */
  assign n3168 = nmicycle ? 1'b0 : n3154;
  /*# t80_mcode.vhd:808:25 */
  assign n3169 = nmicycle ? n3098 : n3156;
  /*# t80_mcode.vhd:807:17 */
  assign n3171 = ir == 8'b00000000;
  /*# t80_mcode.vhd:855:17 */
  assign n3173 = ir == 8'b01110110;
  /*# t80_mcode.vhd:858:17 */
  assign n3175 = ir == 8'b11110011;
  /*# t80_mcode.vhd:861:17 */
  assign n3177 = ir == 8'b11111011;
  /*# t80_mcode.vhd:869:30 */
  assign n3178 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:876:60 */
  assign n3180 = ir[5:4]; // extract
  /*# t80_mcode.vhd:876:38 */
  assign n3181 = {29'b0, n3180};  // uext
  /*# t80_mcode.vhd:878:70 */
  assign n3182 = ir[5:4]; // extract
  /*# t80_mcode.vhd:877:33 */
  assign n3185 = n3181 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:877:39 */
  assign n3187 = n3181 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:877:39 */
  assign n3188 = n3185 | n3187;
  /*# t80_mcode.vhd:877:41 */
  assign n3190 = n3181 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:877:41 */
  assign n3191 = n3188 | n3190;
  /*# t80_mcode.vhd:876:33 */
  always @*
    case (n3191)
      1'b1: n3193 = 1'b1;
      default: n3193 = 1'b0;
    endcase
  /*# t80_mcode.vhd:876:33 */
  always @*
    case (n3191)
      1'b1: n3195 = n3182;
      default: n3195 = 2'b00;
    endcase
  /*# t80_mcode.vhd:876:33 */
  always @*
    case (n3191)
      1'b1: n3198 = 1'b0;
      default: n3198 = 1'b1;
    endcase
  /*# t80_mcode.vhd:870:25 */
  assign n3200 = n3178 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:892:60 */
  assign n3202 = ir[5:4]; // extract
  /*# t80_mcode.vhd:892:38 */
  assign n3203 = {29'b0, n3202};  // uext
  /*# t80_mcode.vhd:894:70 */
  assign n3204 = ir[5:4]; // extract
  /*# t80_mcode.vhd:893:33 */
  assign n3206 = n3203 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:893:39 */
  assign n3208 = n3203 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:893:39 */
  assign n3209 = n3206 | n3208;
  /*# t80_mcode.vhd:893:41 */
  assign n3211 = n3203 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:893:41 */
  assign n3212 = n3209 | n3211;
  /*# t80_mcode.vhd:892:33 */
  always @*
    case (n3212)
      1'b1: n3215 = 1'b0;
      default: n3215 = 1'b1;
    endcase
  /*# t80_mcode.vhd:892:33 */
  always @*
    case (n3212)
      1'b1: n3217 = n3204;
      default: n3217 = 2'b00;
    endcase
  /*# t80_mcode.vhd:892:33 */
  always @*
    case (n3212)
      1'b1: n3220 = 1'b0;
      default: n3220 = 1'b1;
    endcase
  /*# t80_mcode.vhd:886:25 */
  assign n3222 = n3178 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:869:25 */
  assign n3223 = {n3222, n3200};
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3223)
      2'b10: n3225 = n2021;
      2'b01: n3225 = 3'b100;
      default: n3225 = n2021;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3223)
      2'b10: n3229 = 1'b1;
      2'b01: n3229 = 1'b1;
      default: n3229 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3223)
      2'b10: n3231 = 3'b100;
      2'b01: n3231 = 3'b101;
      default: n3231 = 3'b000;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3223)
      2'b10: n3233 = n3215;
      2'b01: n3233 = n3193;
      default: n3233 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3223)
      2'b10: n3235 = n3217;
      2'b01: n3235 = n3195;
      default: n3235 = 2'b00;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3223)
      2'b10: n3237 = n3220;
      2'b01: n3237 = n3198;
      default: n3237 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3223)
      2'b10: n3240 = 4'b0001;
      2'b01: n3240 = 4'b0000;
      default: n3240 = n2024;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3223)
      2'b10: n3244 = 1'b1;
      2'b01: n3244 = 1'b1;
      default: n3244 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3223)
      2'b10: n3248 = 1'b1;
      2'b01: n3248 = 1'b1;
      default: n3248 = 1'b0;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3223)
      2'b10: n3251 = 2'b00;
      2'b01: n3251 = 2'b11;
      default: n3251 = 2'b00;
    endcase
  /*# t80_mcode.vhd:869:25 */
  always @*
    case (n3223)
      2'b10: n3255 = 1'b1;
      2'b01: n3255 = 1'b1;
      default: n3255 = 1'b0;
    endcase
  /*# t80_mcode.vhd:866:17 */
  assign n3257 = ir == 8'b00001001;
  /*# t80_mcode.vhd:866:32 */
  assign n3259 = ir == 8'b00011001;
  /*# t80_mcode.vhd:866:32 */
  assign n3260 = n3257 | n3259;
  /*# t80_mcode.vhd:866:43 */
  assign n3262 = ir == 8'b00101001;
  /*# t80_mcode.vhd:866:43 */
  assign n3263 = n3260 | n3262;
  /*# t80_mcode.vhd:866:54 */
  assign n3265 = ir == 8'b00111001;
  /*# t80_mcode.vhd:866:54 */
  assign n3266 = n3263 | n3265;
  /*# t80_mcode.vhd:901:17 */
  assign n3269 = ir == 8'b00000011;
  /*# t80_mcode.vhd:901:32 */
  assign n3271 = ir == 8'b00010011;
  /*# t80_mcode.vhd:901:32 */
  assign n3272 = n3269 | n3271;
  /*# t80_mcode.vhd:901:43 */
  assign n3274 = ir == 8'b00100011;
  /*# t80_mcode.vhd:901:43 */
  assign n3275 = n3272 | n3274;
  /*# t80_mcode.vhd:901:54 */
  assign n3277 = ir == 8'b00110011;
  /*# t80_mcode.vhd:901:54 */
  assign n3278 = n3275 | n3277;
  /*# t80_mcode.vhd:906:17 */
  assign n3281 = ir == 8'b00001011;
  /*# t80_mcode.vhd:906:32 */
  assign n3283 = ir == 8'b00011011;
  /*# t80_mcode.vhd:906:32 */
  assign n3284 = n3281 | n3283;
  /*# t80_mcode.vhd:906:43 */
  assign n3286 = ir == 8'b00101011;
  /*# t80_mcode.vhd:906:43 */
  assign n3287 = n3284 | n3286;
  /*# t80_mcode.vhd:906:54 */
  assign n3289 = ir == 8'b00111011;
  /*# t80_mcode.vhd:906:54 */
  assign n3290 = n3287 | n3289;
  /*# t80_mcode.vhd:913:17 */
  assign n3293 = ir == 8'b00000111;
  /*# t80_mcode.vhd:915:25 */
  assign n3295 = ir == 8'b00010111;
  /*# t80_mcode.vhd:915:25 */
  assign n3296 = n3293 | n3295;
  /*# t80_mcode.vhd:917:25 */
  assign n3298 = ir == 8'b00001111;
  /*# t80_mcode.vhd:917:25 */
  assign n3299 = n3296 | n3298;
  /*# t80_mcode.vhd:919:25 */
  assign n3301 = ir == 8'b00011111;
  /*# t80_mcode.vhd:919:25 */
  assign n3302 = n3299 | n3301;
  /*# t80_mcode.vhd:930:30 */
  assign n3303 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:931:25 */
  assign n3305 = n3303 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:934:25 */
  assign n3307 = n3303 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:930:25 */
  assign n3308 = {n3307, n3305};
  /*# t80_mcode.vhd:930:25 */
  always @*
    case (n3308)
      2'b10: n3312 = 1'b1;
      2'b01: n3312 = 1'b1;
      default: n3312 = 1'b0;
    endcase
  /*# t80_mcode.vhd:930:25 */
  always @*
    case (n3308)
      2'b10: n3315 = 1'b1;
      2'b01: n3315 = 1'b0;
      default: n3315 = 1'b0;
    endcase
  /*# t80_mcode.vhd:930:25 */
  always @*
    case (n3308)
      2'b10: n3318 = 1'b0;
      2'b01: n3318 = 1'b1;
      default: n3318 = 1'b0;
    endcase
  /*# t80_mcode.vhd:930:25 */
  always @*
    case (n3308)
      2'b10: n3321 = 1'b1;
      2'b01: n3321 = 1'b0;
      default: n3321 = 1'b0;
    endcase
  /*# t80_mcode.vhd:927:17 */
  assign n3323 = ir == 8'b11000011;
  /*# t80_mcode.vhd:999:38 */
  assign n3325 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1000:33 */
  assign n3327 = n3325 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1006:73 */
  assign n3329 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3334 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3335 = ~n3334;
  /*# t80_mcode.vhd:182:25 */
  assign n3337 = n3329 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3338 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3340 = n3329 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3341 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3342 = ~n3341;
  /*# t80_mcode.vhd:184:25 */
  assign n3344 = n3329 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3345 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3347 = n3329 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3348 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3349 = ~n3348;
  /*# t80_mcode.vhd:186:25 */
  assign n3351 = n3329 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3352 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3354 = n3329 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3355 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3356 = ~n3355;
  /*# t80_mcode.vhd:188:25 */
  assign n3358 = n3329 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3359 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3361 = n3329 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3362 = {n3361, n3358, n3354, n3351, n3347, n3344, n3340, n3337};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3362)
      8'b10000000: n3364 = n3359;
      8'b01000000: n3364 = n3356;
      8'b00100000: n3364 = n3352;
      8'b00010000: n3364 = n3349;
      8'b00001000: n3364 = n3345;
      8'b00000100: n3364 = n3342;
      8'b00000010: n3364 = n3338;
      8'b00000001: n3364 = n3335;
      default: n3364 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1006:41 */
  assign n3367 = n3364 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1003:33 */
  assign n3369 = n3325 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:999:33 */
  assign n3370 = {n3369, n3327};
  /*# t80_mcode.vhd:999:33 */
  always @*
    case (n3370)
      2'b10: n3374 = 1'b1;
      2'b01: n3374 = 1'b1;
      default: n3374 = 1'b0;
    endcase
  /*# t80_mcode.vhd:999:33 */
  always @*
    case (n3370)
      2'b10: n3376 = n3367;
      2'b01: n3376 = 1'b0;
      default: n3376 = 1'b0;
    endcase
  /*# t80_mcode.vhd:999:33 */
  always @*
    case (n3370)
      2'b10: n3379 = 1'b0;
      2'b01: n3379 = 1'b1;
      default: n3379 = 1'b0;
    endcase
  /*# t80_mcode.vhd:999:33 */
  always @*
    case (n3370)
      2'b10: n3382 = 1'b1;
      2'b01: n3382 = 1'b0;
      default: n3382 = 1'b0;
    endcase
  /*# t80_mcode.vhd:940:17 */
  assign n3384 = ir == 8'b11000010;
  /*# t80_mcode.vhd:940:32 */
  assign n3386 = ir == 8'b11001010;
  /*# t80_mcode.vhd:940:32 */
  assign n3387 = n3384 | n3386;
  /*# t80_mcode.vhd:940:43 */
  assign n3389 = ir == 8'b11010010;
  /*# t80_mcode.vhd:940:43 */
  assign n3390 = n3387 | n3389;
  /*# t80_mcode.vhd:940:54 */
  assign n3392 = ir == 8'b11011010;
  /*# t80_mcode.vhd:940:54 */
  assign n3393 = n3390 | n3392;
  /*# t80_mcode.vhd:940:65 */
  assign n3395 = ir == 8'b11100010;
  /*# t80_mcode.vhd:940:65 */
  assign n3396 = n3393 | n3395;
  /*# t80_mcode.vhd:940:76 */
  assign n3398 = ir == 8'b11101010;
  /*# t80_mcode.vhd:940:76 */
  assign n3399 = n3396 | n3398;
  /*# t80_mcode.vhd:940:87 */
  assign n3401 = ir == 8'b11110010;
  /*# t80_mcode.vhd:940:87 */
  assign n3402 = n3399 | n3401;
  /*# t80_mcode.vhd:940:98 */
  assign n3404 = ir == 8'b11111010;
  /*# t80_mcode.vhd:940:98 */
  assign n3405 = n3402 | n3404;
  /*# t80_mcode.vhd:1016:38 */
  assign n3406 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1017:33 */
  assign n3408 = n3406 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1019:33 */
  assign n3410 = n3406 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1016:33 */
  assign n3411 = {n3410, n3408};
  /*# t80_mcode.vhd:1016:33 */
  always @*
    case (n3411)
      2'b10: n3413 = 3'b101;
      2'b01: n3413 = n2021;
      default: n3413 = n2021;
    endcase
  /*# t80_mcode.vhd:1016:33 */
  always @*
    case (n3411)
      2'b10: n3416 = 1'b0;
      2'b01: n3416 = 1'b1;
      default: n3416 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1016:33 */
  always @*
    case (n3411)
      2'b10: n3419 = 1'b1;
      2'b01: n3419 = 1'b0;
      default: n3419 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1016:33 */
  always @*
    case (n3411)
      2'b10: n3422 = 1'b1;
      2'b01: n3422 = 1'b0;
      default: n3422 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1012:17 */
  assign n3424 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1030:38 */
  assign n3425 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1033:45 */
  assign n3426 = f[0]; // extract
  /*# t80_mcode.vhd:1033:54 */
  assign n3427 = ~n3426;
  /*# t80_mcode.vhd:1033:41 */
  assign n3430 = n3427 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1031:33 */
  assign n3432 = n3425 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1036:33 */
  assign n3434 = n3425 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1030:33 */
  assign n3435 = {n3434, n3432};
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3435)
      2'b10: n3437 = 3'b011;
      2'b01: n3437 = n3430;
      default: n3437 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3435)
      2'b10: n3440 = 3'b101;
      2'b01: n3440 = n2021;
      default: n3440 = n2021;
    endcase
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3435)
      2'b10: n3443 = 1'b0;
      2'b01: n3443 = 1'b1;
      default: n3443 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3435)
      2'b10: n3446 = 1'b1;
      2'b01: n3446 = 1'b0;
      default: n3446 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1030:33 */
  always @*
    case (n3435)
      2'b10: n3449 = 1'b1;
      2'b01: n3449 = 1'b0;
      default: n3449 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1026:17 */
  assign n3451 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1047:38 */
  assign n3452 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1050:45 */
  assign n3453 = f[0]; // extract
  /*# t80_mcode.vhd:1050:41 */
  assign n3456 = n3453 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1048:33 */
  assign n3458 = n3452 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1053:33 */
  assign n3460 = n3452 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1047:33 */
  assign n3461 = {n3460, n3458};
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3461)
      2'b10: n3463 = 3'b011;
      2'b01: n3463 = n3456;
      default: n3463 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3461)
      2'b10: n3466 = 3'b101;
      2'b01: n3466 = n2021;
      default: n3466 = n2021;
    endcase
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3461)
      2'b10: n3469 = 1'b0;
      2'b01: n3469 = 1'b1;
      default: n3469 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3461)
      2'b10: n3472 = 1'b1;
      2'b01: n3472 = 1'b0;
      default: n3472 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1047:33 */
  always @*
    case (n3461)
      2'b10: n3475 = 1'b1;
      2'b01: n3475 = 1'b0;
      default: n3475 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1043:17 */
  assign n3477 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1064:38 */
  assign n3478 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1067:45 */
  assign n3479 = f[6]; // extract
  /*# t80_mcode.vhd:1067:54 */
  assign n3480 = ~n3479;
  /*# t80_mcode.vhd:1067:41 */
  assign n3483 = n3480 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1065:33 */
  assign n3485 = n3478 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1070:33 */
  assign n3487 = n3478 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1064:33 */
  assign n3488 = {n3487, n3485};
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3488)
      2'b10: n3490 = 3'b011;
      2'b01: n3490 = n3483;
      default: n3490 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3488)
      2'b10: n3493 = 3'b101;
      2'b01: n3493 = n2021;
      default: n3493 = n2021;
    endcase
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3488)
      2'b10: n3496 = 1'b0;
      2'b01: n3496 = 1'b1;
      default: n3496 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3488)
      2'b10: n3499 = 1'b1;
      2'b01: n3499 = 1'b0;
      default: n3499 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1064:33 */
  always @*
    case (n3488)
      2'b10: n3502 = 1'b1;
      2'b01: n3502 = 1'b0;
      default: n3502 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1060:17 */
  assign n3504 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1081:38 */
  assign n3505 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1084:45 */
  assign n3506 = f[6]; // extract
  /*# t80_mcode.vhd:1084:41 */
  assign n3509 = n3506 ? 3'b010 : 3'b011;
  /*# t80_mcode.vhd:1082:33 */
  assign n3511 = n3505 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1087:33 */
  assign n3513 = n3505 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1081:33 */
  assign n3514 = {n3513, n3511};
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3514)
      2'b10: n3516 = 3'b011;
      2'b01: n3516 = n3509;
      default: n3516 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3514)
      2'b10: n3519 = 3'b101;
      2'b01: n3519 = n2021;
      default: n3519 = n2021;
    endcase
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3514)
      2'b10: n3522 = 1'b0;
      2'b01: n3522 = 1'b1;
      default: n3522 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3514)
      2'b10: n3525 = 1'b1;
      2'b01: n3525 = 1'b0;
      default: n3525 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1081:33 */
  always @*
    case (n3514)
      2'b10: n3528 = 1'b1;
      2'b01: n3528 = 1'b0;
      default: n3528 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1077:17 */
  assign n3530 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1094:17 */
  assign n3532 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1103:38 */
  assign n3533 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1104:33 */
  assign n3536 = n3533 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1112:33 */
  assign n3538 = n3533 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1115:33 */
  assign n3540 = n3533 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1103:33 */
  assign n3541 = {n3540, n3538, n3536};
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3541)
      3'b100: n3544 = 3'b101;
      3'b010: n3544 = n2021;
      3'b001: n3544 = 3'b101;
      default: n3544 = n2021;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3541)
      3'b100: n3547 = 1'b0;
      3'b010: n3547 = 1'b1;
      3'b001: n3547 = 1'b0;
      default: n3547 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3541)
      3'b100: n3550 = 1'b0;
      3'b010: n3550 = 1'b0;
      3'b001: n3550 = 1'b1;
      default: n3550 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3541)
      3'b100: n3552 = 3'b000;
      3'b010: n3552 = 3'b000;
      3'b001: n3552 = 3'b000;
      default: n3552 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3541)
      3'b100: n3555 = 4'b0000;
      3'b010: n3555 = 4'b0000;
      3'b001: n3555 = 4'b1010;
      default: n3555 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3541)
      3'b100: n3557 = n2024;
      3'b010: n3557 = n2024;
      3'b001: n3557 = 4'b0010;
      default: n3557 = n2024;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3541)
      3'b100: n3560 = 1'b0;
      3'b010: n3560 = 1'b0;
      3'b001: n3560 = 1'b1;
      default: n3560 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3541)
      3'b100: n3563 = 1'b1;
      3'b010: n3563 = 1'b0;
      3'b001: n3563 = 1'b0;
      default: n3563 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3541)
      3'b100: n3567 = 1'b0;
      3'b010: n3567 = 1'b1;
      3'b001: n3567 = 1'b1;
      default: n3567 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1103:33 */
  always @*
    case (n3541)
      3'b100: n3570 = 1'b1;
      3'b010: n3570 = 1'b0;
      3'b001: n3570 = 1'b0;
      default: n3570 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1097:17 */
  assign n3572 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1127:30 */
  assign n3573 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1128:25 */
  assign n3575 = n3573 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1131:25 */
  assign n3577 = n3573 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1138:25 */
  assign n3579 = n3573 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1143:25 */
  assign n3581 = n3573 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1127:25 */
  assign n3582 = {n3581, n3579, n3577, n3575};
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3582)
      4'b1000: n3584 = n2021;
      4'b0100: n3584 = n2021;
      4'b0010: n3584 = 3'b100;
      4'b0001: n3584 = n2021;
      default: n3584 = n2021;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3582)
      4'b1000: n3588 = 1'b0;
      4'b0100: n3588 = 1'b0;
      4'b0010: n3588 = 1'b1;
      4'b0001: n3588 = 1'b1;
      default: n3588 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3582)
      4'b1000: n3592 = 4'b0000;
      4'b0100: n3592 = 4'b1111;
      4'b0010: n3592 = 4'b1111;
      4'b0001: n3592 = 4'b0000;
      default: n3592 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3582)
      4'b1000: n3596 = 4'b0000;
      4'b0100: n3596 = 4'b1100;
      4'b0010: n3596 = 4'b1101;
      4'b0001: n3596 = 4'b0000;
      default: n3596 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3582)
      4'b1000: n3600 = 3'b111;
      4'b0100: n3600 = 3'b101;
      4'b0010: n3600 = 3'b101;
      4'b0001: n3600 = 3'b111;
      default: n3600 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3582)
      4'b1000: n3603 = 1'b1;
      4'b0100: n3603 = 1'b0;
      4'b0010: n3603 = 1'b0;
      4'b0001: n3603 = 1'b0;
      default: n3603 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3582)
      4'b1000: n3606 = 1'b0;
      4'b0100: n3606 = 1'b0;
      4'b0010: n3606 = 1'b0;
      4'b0001: n3606 = 1'b1;
      default: n3606 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3582)
      4'b1000: n3609 = 1'b0;
      4'b0100: n3609 = 1'b0;
      4'b0010: n3609 = 1'b1;
      4'b0001: n3609 = 1'b0;
      default: n3609 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1127:25 */
  always @*
    case (n3582)
      4'b1000: n3613 = 1'b1;
      4'b0100: n3613 = 1'b1;
      4'b0010: n3613 = 1'b0;
      4'b0001: n3613 = 1'b0;
      default: n3613 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1124:17 */
  assign n3615 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1152:38 */
  assign n3618 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1153:33 */
  assign n3620 = n3618 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1159:73 */
  assign n3622 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3627 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3628 = ~n3627;
  /*# t80_mcode.vhd:182:25 */
  assign n3630 = n3622 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3631 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3633 = n3622 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3634 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3635 = ~n3634;
  /*# t80_mcode.vhd:184:25 */
  assign n3637 = n3622 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3638 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3640 = n3622 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3641 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3642 = ~n3641;
  /*# t80_mcode.vhd:186:25 */
  assign n3644 = n3622 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3645 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3647 = n3622 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3648 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3649 = ~n3648;
  /*# t80_mcode.vhd:188:25 */
  assign n3651 = n3622 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3652 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3654 = n3622 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3655 = {n3654, n3651, n3647, n3644, n3640, n3637, n3633, n3630};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3655)
      8'b10000000: n3657 = n3652;
      8'b01000000: n3657 = n3649;
      8'b00100000: n3657 = n3645;
      8'b00010000: n3657 = n3642;
      8'b00001000: n3657 = n3638;
      8'b00000100: n3657 = n3635;
      8'b00000010: n3657 = n3631;
      8'b00000001: n3657 = n3628;
      default: n3657 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1159:41 */
  assign n3660 = n3657 ? 3'b101 : 3'b011;
  /*# t80_mcode.vhd:1159:41 */
  assign n3662 = n3657 ? 3'b100 : n2021;
  /*# t80_mcode.vhd:1159:41 */
  assign n3665 = n3657 ? 4'b1111 : 4'b0000;
  /*# t80_mcode.vhd:1159:41 */
  assign n3668 = n3657 ? 4'b1101 : 4'b0000;
  /*# t80_mcode.vhd:1159:41 */
  assign n3671 = n3657 ? 3'b101 : 3'b111;
  /*# t80_mcode.vhd:1156:33 */
  assign n3673 = n3618 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1167:33 */
  assign n3675 = n3618 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1172:33 */
  assign n3677 = n3618 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1152:33 */
  assign n3678 = {n3677, n3675, n3673, n3620};
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3678)
      4'b1000: n3680 = 3'b101;
      4'b0100: n3680 = 3'b101;
      4'b0010: n3680 = n3660;
      4'b0001: n3680 = 3'b101;
      default: n3680 = 3'b101;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3678)
      4'b1000: n3682 = n2021;
      4'b0100: n3682 = n2021;
      4'b0010: n3682 = n3662;
      4'b0001: n3682 = n2021;
      default: n3682 = n2021;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3678)
      4'b1000: n3686 = 1'b0;
      4'b0100: n3686 = 1'b0;
      4'b0010: n3686 = 1'b1;
      4'b0001: n3686 = 1'b1;
      default: n3686 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3678)
      4'b1000: n3689 = 4'b0000;
      4'b0100: n3689 = 4'b1111;
      4'b0010: n3689 = n3665;
      4'b0001: n3689 = 4'b0000;
      default: n3689 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3678)
      4'b1000: n3692 = 4'b0000;
      4'b0100: n3692 = 4'b1100;
      4'b0010: n3692 = n3668;
      4'b0001: n3692 = 4'b0000;
      default: n3692 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3678)
      4'b1000: n3695 = 3'b111;
      4'b0100: n3695 = 3'b101;
      4'b0010: n3695 = n3671;
      4'b0001: n3695 = 3'b111;
      default: n3695 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3678)
      4'b1000: n3698 = 1'b1;
      4'b0100: n3698 = 1'b0;
      4'b0010: n3698 = 1'b0;
      4'b0001: n3698 = 1'b0;
      default: n3698 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3678)
      4'b1000: n3701 = 1'b0;
      4'b0100: n3701 = 1'b0;
      4'b0010: n3701 = 1'b0;
      4'b0001: n3701 = 1'b1;
      default: n3701 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3678)
      4'b1000: n3704 = 1'b0;
      4'b0100: n3704 = 1'b0;
      4'b0010: n3704 = 1'b1;
      4'b0001: n3704 = 1'b0;
      default: n3704 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1152:33 */
  always @*
    case (n3678)
      4'b1000: n3708 = 1'b1;
      4'b0100: n3708 = 1'b1;
      4'b0010: n3708 = 1'b0;
      4'b0001: n3708 = 1'b0;
      default: n3708 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1148:17 */
  assign n3710 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1148:32 */
  assign n3712 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1148:32 */
  assign n3713 = n3710 | n3712;
  /*# t80_mcode.vhd:1148:43 */
  assign n3715 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1148:43 */
  assign n3716 = n3713 | n3715;
  /*# t80_mcode.vhd:1148:54 */
  assign n3718 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1148:54 */
  assign n3719 = n3716 | n3718;
  /*# t80_mcode.vhd:1148:65 */
  assign n3721 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1148:65 */
  assign n3722 = n3719 | n3721;
  /*# t80_mcode.vhd:1148:76 */
  assign n3724 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1148:76 */
  assign n3725 = n3722 | n3724;
  /*# t80_mcode.vhd:1148:87 */
  assign n3727 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1148:87 */
  assign n3728 = n3725 | n3727;
  /*# t80_mcode.vhd:1148:98 */
  assign n3730 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1148:98 */
  assign n3731 = n3728 | n3730;
  /*# t80_mcode.vhd:1181:30 */
  assign n3732 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1182:25 */
  assign n3734 = n3732 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1185:25 */
  assign n3736 = n3732 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1189:25 */
  assign n3738 = n3732 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1181:25 */
  assign n3739 = {n3738, n3736, n3734};
  /*# t80_mcode.vhd:1181:25 */
  always @*
    case (n3739)
      3'b100: n3743 = 4'b0111;
      3'b010: n3743 = 4'b0111;
      3'b001: n3743 = 4'b0000;
      default: n3743 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1181:25 */
  always @*
    case (n3739)
      3'b100: n3747 = 3'b111;
      3'b010: n3747 = 3'b101;
      3'b001: n3747 = 3'b101;
      default: n3747 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1181:25 */
  always @*
    case (n3739)
      3'b100: n3750 = 1'b1;
      3'b010: n3750 = 1'b0;
      3'b001: n3750 = 1'b0;
      default: n3750 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1181:25 */
  always @*
    case (n3739)
      3'b100: n3753 = 1'b0;
      3'b010: n3753 = 1'b1;
      3'b001: n3753 = 1'b0;
      default: n3753 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1178:17 */
  assign n3755 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1265:38 */
  assign n3757 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1267:73 */
  assign n3759 = ir[5:3]; // extract
  /*# t80_mcode.vhd:182:47 */
  assign n3764 = f[6]; // extract
  /*# t80_mcode.vhd:182:51 */
  assign n3765 = ~n3764;
  /*# t80_mcode.vhd:182:25 */
  assign n3767 = n3759 == 3'b000;
  /*# t80_mcode.vhd:183:47 */
  assign n3768 = f[6]; // extract
  /*# t80_mcode.vhd:183:25 */
  assign n3770 = n3759 == 3'b001;
  /*# t80_mcode.vhd:184:47 */
  assign n3771 = f[0]; // extract
  /*# t80_mcode.vhd:184:51 */
  assign n3772 = ~n3771;
  /*# t80_mcode.vhd:184:25 */
  assign n3774 = n3759 == 3'b010;
  /*# t80_mcode.vhd:185:47 */
  assign n3775 = f[0]; // extract
  /*# t80_mcode.vhd:185:25 */
  assign n3777 = n3759 == 3'b011;
  /*# t80_mcode.vhd:186:47 */
  assign n3778 = f[2]; // extract
  /*# t80_mcode.vhd:186:51 */
  assign n3779 = ~n3778;
  /*# t80_mcode.vhd:186:25 */
  assign n3781 = n3759 == 3'b100;
  /*# t80_mcode.vhd:187:47 */
  assign n3782 = f[2]; // extract
  /*# t80_mcode.vhd:187:25 */
  assign n3784 = n3759 == 3'b101;
  /*# t80_mcode.vhd:188:47 */
  assign n3785 = f[7]; // extract
  /*# t80_mcode.vhd:188:51 */
  assign n3786 = ~n3785;
  /*# t80_mcode.vhd:188:25 */
  assign n3788 = n3759 == 3'b110;
  /*# t80_mcode.vhd:189:47 */
  assign n3789 = f[7]; // extract
  /*# t80_mcode.vhd:189:25 */
  assign n3791 = n3759 == 3'b111;
  /*# t80_mcode.vhd:181:25 */
  assign n3792 = {n3791, n3788, n3784, n3781, n3777, n3774, n3770, n3767};
  /*# t80_mcode.vhd:181:25 */
  always @*
    case (n3792)
      8'b10000000: n3794 = n3789;
      8'b01000000: n3794 = n3786;
      8'b00100000: n3794 = n3782;
      8'b00010000: n3794 = n3779;
      8'b00001000: n3794 = n3775;
      8'b00000100: n3794 = n3772;
      8'b00000010: n3794 = n3768;
      8'b00000001: n3794 = n3765;
      default: n3794 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1267:41 */
  assign n3797 = n3794 ? 3'b011 : 3'b001;
  /*# t80_mcode.vhd:1267:41 */
  assign n3800 = n3794 ? 3'b101 : 3'b111;
  /*# t80_mcode.vhd:1266:33 */
  assign n3802 = n3757 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1273:33 */
  assign n3804 = n3757 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1277:33 */
  assign n3806 = n3757 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1265:33 */
  assign n3807 = {n3806, n3804, n3802};
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3807)
      3'b100: n3809 = 3'b011;
      3'b010: n3809 = 3'b011;
      3'b001: n3809 = n3797;
      default: n3809 = 3'b011;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3807)
      3'b100: n3812 = n2021;
      3'b010: n3812 = n2021;
      3'b001: n3812 = 3'b101;
      default: n3812 = n2021;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3807)
      3'b100: n3816 = 4'b0111;
      3'b010: n3816 = 4'b0111;
      3'b001: n3816 = 4'b0000;
      default: n3816 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3807)
      3'b100: n3819 = 3'b111;
      3'b010: n3819 = 3'b101;
      3'b001: n3819 = n3800;
      default: n3819 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3807)
      3'b100: n3822 = 1'b1;
      3'b010: n3822 = 1'b0;
      3'b001: n3822 = 1'b0;
      default: n3822 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1265:33 */
  always @*
    case (n3807)
      3'b100: n3825 = 1'b0;
      3'b010: n3825 = 1'b1;
      3'b001: n3825 = 1'b0;
      default: n3825 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1194:17 */
  assign n3827 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1194:32 */
  assign n3829 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1194:32 */
  assign n3830 = n3827 | n3829;
  /*# t80_mcode.vhd:1194:43 */
  assign n3832 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1194:43 */
  assign n3833 = n3830 | n3832;
  /*# t80_mcode.vhd:1194:54 */
  assign n3835 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1194:54 */
  assign n3836 = n3833 | n3835;
  /*# t80_mcode.vhd:1194:65 */
  assign n3838 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1194:65 */
  assign n3839 = n3836 | n3838;
  /*# t80_mcode.vhd:1194:76 */
  assign n3841 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1194:76 */
  assign n3842 = n3839 | n3841;
  /*# t80_mcode.vhd:1194:87 */
  assign n3844 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1194:87 */
  assign n3845 = n3842 | n3844;
  /*# t80_mcode.vhd:1194:98 */
  assign n3847 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1194:98 */
  assign n3848 = n3845 | n3847;
  /*# t80_mcode.vhd:1286:30 */
  assign n3849 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1287:25 */
  assign n3851 = n3849 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1292:25 */
  assign n3853 = n3849 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1297:25 */
  assign n3855 = n3849 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1286:25 */
  assign n3856 = {n3855, n3853, n3851};
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3856)
      3'b100: n3858 = n2021;
      3'b010: n3858 = n2021;
      3'b001: n3858 = 3'b101;
      default: n3858 = n2021;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3856)
      3'b100: n3862 = 4'b0000;
      3'b010: n3862 = 4'b1111;
      3'b001: n3862 = 4'b1111;
      default: n3862 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3856)
      3'b100: n3866 = 4'b0000;
      3'b010: n3866 = 4'b1100;
      3'b001: n3866 = 4'b1101;
      default: n3866 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3856)
      3'b100: n3870 = 3'b111;
      3'b010: n3870 = 3'b101;
      3'b001: n3870 = 3'b101;
      default: n3870 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3856)
      3'b100: n3873 = 1'b1;
      3'b010: n3873 = 1'b0;
      3'b001: n3873 = 1'b0;
      default: n3873 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1286:25 */
  always @*
    case (n3856)
      3'b100: n3877 = 1'b1;
      3'b010: n3877 = 1'b1;
      3'b001: n3877 = 1'b0;
      default: n3877 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1283:17 */
  assign n3879 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1283:32 */
  assign n3881 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1283:32 */
  assign n3882 = n3879 | n3881;
  /*# t80_mcode.vhd:1283:43 */
  assign n3884 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1283:43 */
  assign n3885 = n3882 | n3884;
  /*# t80_mcode.vhd:1283:54 */
  assign n3887 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1283:54 */
  assign n3888 = n3885 | n3887;
  /*# t80_mcode.vhd:1283:65 */
  assign n3890 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1283:65 */
  assign n3891 = n3888 | n3890;
  /*# t80_mcode.vhd:1283:76 */
  assign n3893 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1283:76 */
  assign n3894 = n3891 | n3893;
  /*# t80_mcode.vhd:1283:87 */
  assign n3896 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1283:87 */
  assign n3897 = n3894 | n3896;
  /*# t80_mcode.vhd:1283:98 */
  assign n3899 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1283:98 */
  assign n3900 = n3897 | n3899;
  /*# t80_mcode.vhd:1308:38 */
  assign n3901 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1309:33 */
  assign n3903 = n3901 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1312:33 */
  assign n3905 = n3901 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1308:33 */
  assign n3906 = {n3905, n3903};
  /*# t80_mcode.vhd:1308:33 */
  always @*
    case (n3906)
      2'b10: n3909 = 1'b0;
      2'b01: n3909 = 1'b1;
      default: n3909 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1308:33 */
  always @*
    case (n3906)
      2'b10: n3912 = 1'b1;
      2'b01: n3912 = 1'b0;
      default: n3912 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1308:33 */
  always @*
    case (n3906)
      2'b10: n3915 = 3'b111;
      2'b01: n3915 = 3'b100;
      default: n3915 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1308:33 */
  always @*
    case (n3906)
      2'b10: n3918 = 1'b1;
      2'b01: n3918 = 1'b0;
      default: n3918 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1304:17 */
  assign n3920 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1322:38 */
  assign n3921 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1323:33 */
  assign n3923 = n3921 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1327:33 */
  assign n3925 = n3921 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1322:33 */
  assign n3926 = {n3925, n3923};
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3926)
      2'b10: n3929 = 1'b0;
      2'b01: n3929 = 1'b1;
      default: n3929 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3926)
      2'b10: n3932 = 4'b0000;
      2'b01: n3932 = 4'b0111;
      default: n3932 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3926)
      2'b10: n3935 = 3'b111;
      2'b01: n3935 = 3'b100;
      default: n3935 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3926)
      2'b10: n3938 = 1'b1;
      2'b01: n3938 = 1'b0;
      default: n3938 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1322:33 */
  always @*
    case (n3926)
      2'b10: n3941 = 1'b1;
      2'b01: n3941 = 1'b0;
      default: n3941 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1318:17 */
  assign n3943 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1340:17 */
  assign n3945 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1345:17 */
  assign n3947 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1350:17 */
  assign n3949 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1350:32 */
  assign n3951 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1350:32 */
  assign n3952 = n3949 | n3951;
  /*# t80_mcode.vhd:271:17 */
  assign n3953 = {n3952, n3947, n3945, n3943, n3920, n3900, n3848, n3755, n3731, n3615, n3572, n3532, n3530, n3504, n3477, n3451, n3424, n3405, n3323, n3302, n3290, n3278, n3266, n3177, n3175, n3173, n3171, n3072, n3070, n3068, n3066, n3063, n3028, n3008, n2973, n2953, n2914, n2871, n2703, n2654, n2652, n2650, n2648, n2595, n2546, n2544, n2507, n2470, n2423, n2394, n2374, n2354, n2328, n2311, n2294, n2272, n2235, n2201, n2170};
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n3986 = 3'b001;
      59'b01000000000000000000000000000000000000000000000000000000000: n3986 = 3'b001;
      59'b00100000000000000000000000000000000000000000000000000000000: n3986 = 3'b001;
      59'b00010000000000000000000000000000000000000000000000000000000: n3986 = 3'b011;
      59'b00001000000000000000000000000000000000000000000000000000000: n3986 = 3'b011;
      59'b00000100000000000000000000000000000000000000000000000000000: n3986 = 3'b011;
      59'b00000010000000000000000000000000000000000000000000000000000: n3986 = n3809;
      59'b00000001000000000000000000000000000000000000000000000000000: n3986 = 3'b011;
      59'b00000000100000000000000000000000000000000000000000000000000: n3986 = n3680;
      59'b00000000010000000000000000000000000000000000000000000000000: n3986 = 3'b101;
      59'b00000000001000000000000000000000000000000000000000000000000: n3986 = 3'b011;
      59'b00000000000100000000000000000000000000000000000000000000000: n3986 = 3'b001;
      59'b00000000000010000000000000000000000000000000000000000000000: n3986 = n3516;
      59'b00000000000001000000000000000000000000000000000000000000000: n3986 = n3490;
      59'b00000000000000100000000000000000000000000000000000000000000: n3986 = n3463;
      59'b00000000000000010000000000000000000000000000000000000000000: n3986 = n3437;
      59'b00000000000000001000000000000000000000000000000000000000000: n3986 = 3'b011;
      59'b00000000000000000100000000000000000000000000000000000000000: n3986 = 3'b011;
      59'b00000000000000000010000000000000000000000000000000000000000: n3986 = 3'b011;
      59'b00000000000000000001000000000000000000000000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000100000000000000000000000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000010000000000000000000000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000001000000000000000000000000000000000000: n3986 = 3'b011;
      59'b00000000000000000000000100000000000000000000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000000010000000000000000000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000000001000000000000000000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000000000100000000000000000000000000000000: n3986 = n3158;
      59'b00000000000000000000000000010000000000000000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000000000001000000000000000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000000000000100000000000000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000000000000010000000000000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000000000000001000000000000000000000000000: n3986 = 3'b011;
      59'b00000000000000000000000000000000100000000000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000000000000000010000000000000000000000000: n3986 = 3'b011;
      59'b00000000000000000000000000000000001000000000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000000000000000000100000000000000000000000: n3986 = 3'b010;
      59'b00000000000000000000000000000000000010000000000000000000000: n3986 = 3'b010;
      59'b00000000000000000000000000000000000001000000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000000000000000000000100000000000000000000: n3986 = 3'b101;
      59'b00000000000000000000000000000000000000010000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000000000000000000000001000000000000000000: n3986 = 3'b001;
      59'b00000000000000000000000000000000000000000100000000000000000: n3986 = 3'b001;
      59'b00000000000000000000000000000000000000000010000000000000000: n3986 = 3'b011;
      59'b00000000000000000000000000000000000000000001000000000000000: n3986 = 3'b011;
      59'b00000000000000000000000000000000000000000000100000000000000: n3986 = 3'b001;
      59'b00000000000000000000000000000000000000000000010000000000000: n3986 = 3'b101;
      59'b00000000000000000000000000000000000000000000001000000000000: n3986 = 3'b101;
      59'b00000000000000000000000000000000000000000000000100000000000: n3986 = 3'b011;
      59'b00000000000000000000000000000000000000000000000010000000000: n3986 = 3'b100;
      59'b00000000000000000000000000000000000000000000000001000000000: n3986 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000100000000: n3986 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000010000000: n3986 = 3'b100;
      59'b00000000000000000000000000000000000000000000000000001000000: n3986 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000100000: n3986 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000010000: n3986 = 3'b011;
      59'b00000000000000000000000000000000000000000000000000000001000: n3986 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000100: n3986 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000010: n3986 = 3'b010;
      59'b00000000000000000000000000000000000000000000000000000000001: n3986 = 3'b001;
      default: n3986 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n3991 = n2021;
      59'b01000000000000000000000000000000000000000000000000000000000: n3991 = n2021;
      59'b00100000000000000000000000000000000000000000000000000000000: n3991 = n2021;
      59'b00010000000000000000000000000000000000000000000000000000000: n3991 = n2021;
      59'b00001000000000000000000000000000000000000000000000000000000: n3991 = n2021;
      59'b00000100000000000000000000000000000000000000000000000000000: n3991 = n3858;
      59'b00000010000000000000000000000000000000000000000000000000000: n3991 = n3812;
      59'b00000001000000000000000000000000000000000000000000000000000: n3991 = n2021;
      59'b00000000100000000000000000000000000000000000000000000000000: n3991 = n3682;
      59'b00000000010000000000000000000000000000000000000000000000000: n3991 = n3584;
      59'b00000000001000000000000000000000000000000000000000000000000: n3991 = n3544;
      59'b00000000000100000000000000000000000000000000000000000000000: n3991 = n2021;
      59'b00000000000010000000000000000000000000000000000000000000000: n3991 = n3519;
      59'b00000000000001000000000000000000000000000000000000000000000: n3991 = n3493;
      59'b00000000000000100000000000000000000000000000000000000000000: n3991 = n3466;
      59'b00000000000000010000000000000000000000000000000000000000000: n3991 = n3440;
      59'b00000000000000001000000000000000000000000000000000000000000: n3991 = n3413;
      59'b00000000000000000100000000000000000000000000000000000000000: n3991 = n2021;
      59'b00000000000000000010000000000000000000000000000000000000000: n3991 = n2021;
      59'b00000000000000000001000000000000000000000000000000000000000: n3991 = n2021;
      59'b00000000000000000000100000000000000000000000000000000000000: n3991 = 3'b110;
      59'b00000000000000000000010000000000000000000000000000000000000: n3991 = 3'b110;
      59'b00000000000000000000001000000000000000000000000000000000000: n3991 = n3225;
      59'b00000000000000000000000100000000000000000000000000000000000: n3991 = n2021;
      59'b00000000000000000000000010000000000000000000000000000000000: n3991 = n2021;
      59'b00000000000000000000000001000000000000000000000000000000000: n3991 = n2021;
      59'b00000000000000000000000000100000000000000000000000000000000: n3991 = n3159;
      59'b00000000000000000000000000010000000000000000000000000000000: n3991 = n2021;
      59'b00000000000000000000000000001000000000000000000000000000000: n3991 = n2021;
      59'b00000000000000000000000000000100000000000000000000000000000: n3991 = n2021;
      59'b00000000000000000000000000000010000000000000000000000000000: n3991 = n2021;
      59'b00000000000000000000000000000001000000000000000000000000000: n3991 = n3038;
      59'b00000000000000000000000000000000100000000000000000000000000: n3991 = n2021;
      59'b00000000000000000000000000000000010000000000000000000000000: n3991 = n2983;
      59'b00000000000000000000000000000000001000000000000000000000000: n3991 = n2021;
      59'b00000000000000000000000000000000000100000000000000000000000: n3991 = n2021;
      59'b00000000000000000000000000000000000010000000000000000000000: n3991 = n2021;
      59'b00000000000000000000000000000000000001000000000000000000000: n3991 = n2021;
      59'b00000000000000000000000000000000000000100000000000000000000: n3991 = n2669;
      59'b00000000000000000000000000000000000000010000000000000000000: n3991 = n2021;
      59'b00000000000000000000000000000000000000001000000000000000000: n3991 = n2021;
      59'b00000000000000000000000000000000000000000100000000000000000: n3991 = n2021;
      59'b00000000000000000000000000000000000000000010000000000000000: n3991 = n2021;
      59'b00000000000000000000000000000000000000000001000000000000000: n3991 = n2570;
      59'b00000000000000000000000000000000000000000000100000000000000: n3991 = 3'b110;
      59'b00000000000000000000000000000000000000000000010000000000000: n3991 = n2021;
      59'b00000000000000000000000000000000000000000000001000000000000: n3991 = n2021;
      59'b00000000000000000000000000000000000000000000000100000000000: n3991 = n2021;
      59'b00000000000000000000000000000000000000000000000010000000000: n3991 = n2021;
      59'b00000000000000000000000000000000000000000000000001000000000: n3991 = n2021;
      59'b00000000000000000000000000000000000000000000000000100000000: n3991 = n2021;
      59'b00000000000000000000000000000000000000000000000000010000000: n3991 = n2021;
      59'b00000000000000000000000000000000000000000000000000001000000: n3991 = n2021;
      59'b00000000000000000000000000000000000000000000000000000100000: n3991 = n2021;
      59'b00000000000000000000000000000000000000000000000000000010000: n3991 = n2021;
      59'b00000000000000000000000000000000000000000000000000000001000: n3991 = n2021;
      59'b00000000000000000000000000000000000000000000000000000000100: n3991 = n2021;
      59'b00000000000000000000000000000000000000000000000000000000010: n3991 = n2021;
      59'b00000000000000000000000000000000000000000000000000000000001: n3991 = n2021;
      default: n3991 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n3997 = 2'b11;
      59'b01000000000000000000000000000000000000000000000000000000000: n3997 = 2'b10;
      59'b00100000000000000000000000000000000000000000000000000000000: n3997 = 2'b01;
      59'b00010000000000000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000010000000000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000010000000000000000000000000000000000000000000000000: n3997 = 2'b00;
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
      59'b00000000000000000000100000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n3997 = 2'b00;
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
      59'b00000000000000000000000000000000000000100000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000010000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n3997 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n3997 = 2'b00;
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
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4000 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4000 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4000 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4000 = n3929;
      59'b00001000000000000000000000000000000000000000000000000000000: n4000 = n3909;
      59'b00000100000000000000000000000000000000000000000000000000000: n4000 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4000 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4000 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4000 = n3686;
      59'b00000000010000000000000000000000000000000000000000000000000: n4000 = n3588;
      59'b00000000001000000000000000000000000000000000000000000000000: n4000 = n3547;
      59'b00000000000100000000000000000000000000000000000000000000000: n4000 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4000 = n3522;
      59'b00000000000001000000000000000000000000000000000000000000000: n4000 = n3496;
      59'b00000000000000100000000000000000000000000000000000000000000: n4000 = n3469;
      59'b00000000000000010000000000000000000000000000000000000000000: n4000 = n3443;
      59'b00000000000000001000000000000000000000000000000000000000000: n4000 = n3416;
      59'b00000000000000000100000000000000000000000000000000000000000: n4000 = n3374;
      59'b00000000000000000010000000000000000000000000000000000000000: n4000 = n3312;
      59'b00000000000000000001000000000000000000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4000 = n3161;
      59'b00000000000000000000000000010000000000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4000 = n2920;
      59'b00000000000000000000000000000000000010000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4000 = n2521;
      59'b00000000000000000000000000000000000000000000001000000000000: n4000 = n2486;
      59'b00000000000000000000000000000000000000000000000100000000000: n4000 = n2451;
      59'b00000000000000000000000000000000000000000000000010000000000: n4000 = n2406;
      59'b00000000000000000000000000000000000000000000000001000000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4000 = n2340;
      59'b00000000000000000000000000000000000000000000000000001000000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4000 = n2282;
      59'b00000000000000000000000000000000000000000000000000000001000: n4000 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4000 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4000 = n2176;
      59'b00000000000000000000000000000000000000000000000000000000001: n4000 = 1'b0;
      default: n4000 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4003 = n2524;
      59'b00000000000000000000000000000000000000000000001000000000000: n4003 = n2489;
      59'b00000000000000000000000000000000000000000000000100000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4003 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4003 = 1'b0;
      default: n4003 = 1'bX;
    endcase
  /*# t80_mcode.vhd:537:25 */
  assign n4004 = n2574[1:0]; // extract
  /*# t80_mcode.vhd:567:25 */
  assign n4005 = n2625[1:0]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4006 = n2673[1:0]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4007 = n3162[1:0]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4008 = n3592[1:0]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4009 = n3689[1:0]; // extract
  /*# t80_mcode.vhd:1181:25 */
  assign n4010 = n3743[1:0]; // extract
  /*# t80_mcode.vhd:1265:33 */
  assign n4011 = n3816[1:0]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4012 = n3862[1:0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4015 = n4012;
      59'b00000010000000000000000000000000000000000000000000000000000: n4015 = n4011;
      59'b00000001000000000000000000000000000000000000000000000000000: n4015 = n4010;
      59'b00000000100000000000000000000000000000000000000000000000000: n4015 = n4009;
      59'b00000000010000000000000000000000000000000000000000000000000: n4015 = n4008;
      59'b00000000001000000000000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4015 = n2016;
      59'b00000000000000000000010000000000000000000000000000000000000: n4015 = n2016;
      59'b00000000000000000000001000000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4015 = n4007;
      59'b00000000000000000000000000010000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n4015 = n4006;
      59'b00000000000000000000000000000000000000010000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4015 = n4005;
      59'b00000000000000000000000000000000000000000001000000000000000: n4015 = n4004;
      59'b00000000000000000000000000000000000000000000100000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4015 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4015 = 2'b00;
      default: n4015 = 2'bX;
    endcase
  /*# t80_mcode.vhd:537:25 */
  assign n4016 = n2574[3:2]; // extract
  /*# t80_mcode.vhd:567:25 */
  assign n4017 = n2625[3:2]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4018 = n2673[3:2]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4019 = n3162[3:2]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4020 = n3592[3:2]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4021 = n3689[3:2]; // extract
  /*# t80_mcode.vhd:1181:25 */
  assign n4022 = n3743[3:2]; // extract
  /*# t80_mcode.vhd:1265:33 */
  assign n4023 = n3816[3:2]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4024 = n3862[3:2]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4027 = n4024;
      59'b00000010000000000000000000000000000000000000000000000000000: n4027 = n4023;
      59'b00000001000000000000000000000000000000000000000000000000000: n4027 = n4022;
      59'b00000000100000000000000000000000000000000000000000000000000: n4027 = n4021;
      59'b00000000010000000000000000000000000000000000000000000000000: n4027 = n4020;
      59'b00000000001000000000000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4027 = 2'b11;
      59'b00000000000000000000010000000000000000000000000000000000000: n4027 = 2'b01;
      59'b00000000000000000000001000000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000100000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4027 = n4019;
      59'b00000000000000000000000000010000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n4027 = n4018;
      59'b00000000000000000000000000000000000000010000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4027 = n4017;
      59'b00000000000000000000000000000000000000000001000000000000000: n4027 = n4016;
      59'b00000000000000000000000000000000000000000000100000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000000000001000000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000100000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000010000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4027 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4027 = 2'b00;
      default: n4027 = 2'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4036 = n3550;
      59'b00000000000100000000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4036 = 1'b1;
      59'b00000000000000000000100000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4036 = n3229;
      59'b00000000000000000000000100000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4036 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4036 = 1'b1;
      59'b00000000000000000000000000000001000000000000000000000000000: n4036 = n3041;
      59'b00000000000000000000000000000000100000000000000000000000000: n4036 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4036 = n2986;
      59'b00000000000000000000000000000000001000000000000000000000000: n4036 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4036 = n2923;
      59'b00000000000000000000000000000000000010000000000000000000000: n4036 = n2881;
      59'b00000000000000000000000000000000000001000000000000000000000: n4036 = 1'b1;
      59'b00000000000000000000000000000000000000100000000000000000000: n4036 = n2677;
      59'b00000000000000000000000000000000000000010000000000000000000: n4036 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4036 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4036 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4036 = n2629;
      59'b00000000000000000000000000000000000000000001000000000000000: n4036 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4036 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4036 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4036 = n2493;
      59'b00000000000000000000000000000000000000000000000100000000000: n4036 = n2455;
      59'b00000000000000000000000000000000000000000000000010000000000: n4036 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4036 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4036 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4036 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4036 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4036 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4036 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4036 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4036 = n2210;
      59'b00000000000000000000000000000000000000000000000000000000010: n4036 = n2179;
      59'b00000000000000000000000000000000000000000000000000000000001: n4036 = 1'b1;
      default: n4036 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4039 = n3912;
      59'b00000100000000000000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4039 = n2343;
      59'b00000000000000000000000000000000000000000000000000001000000: n4039 = n2320;
      59'b00000000000000000000000000000000000000000000000000000100000: n4039 = n2303;
      59'b00000000000000000000000000000000000000000000000000000010000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4039 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4039 = 1'b0;
      default: n4039 = 1'bX;
    endcase
  /*# t80_mcode.vhd:650:33 */
  assign n4040 = n2681[2:0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b01000000000000000000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00100000000000000000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00010000000000000000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00001000000000000000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000100000000000000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000010000000000000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000001000000000000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000100000000000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000010000000000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000001000000000000000000000000000000000000000000000000: n4043 = n3552;
      59'b00000000000100000000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000010000000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000001000000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000100000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000010000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000001000000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000000100000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000000010000000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000000001000000000000000000000000000000000000000: n4043 = 3'b111;
      59'b00000000000000000000100000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000000000010000000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000000000001000000000000000000000000000000000000: n4043 = n3231;
      59'b00000000000000000000000100000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000000000000010000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000000000000001000000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000000000000000100000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000000000000000010000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000000000000000001000000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000000000000000000100000000000000000000000000000: n4043 = 3'b000;
      59'b00000000000000000000000000000010000000000000000000000000000: n4043 = 3'b111;
      59'b00000000000000000000000000000001000000000000000000000000000: n4043 = n3043;
      59'b00000000000000000000000000000000100000000000000000000000000: n4043 = n2014;
      59'b00000000000000000000000000000000010000000000000000000000000: n4043 = n2988;
      59'b00000000000000000000000000000000001000000000000000000000000: n4043 = n2014;
      59'b00000000000000000000000000000000000100000000000000000000000: n4043 = n2925;
      59'b00000000000000000000000000000000000010000000000000000000000: n4043 = n2883;
      59'b00000000000000000000000000000000000001000000000000000000000: n4043 = 3'b111;
      59'b00000000000000000000000000000000000000100000000000000000000: n4043 = n4040;
      59'b00000000000000000000000000000000000000010000000000000000000: n4043 = 3'b000;
      59'b00000000000000000000000000000000000000001000000000000000000: n4043 = 3'b000;
      59'b00000000000000000000000000000000000000000100000000000000000: n4043 = 3'b000;
      59'b00000000000000000000000000000000000000000010000000000000000: n4043 = n2631;
      59'b00000000000000000000000000000000000000000001000000000000000: n4043 = 3'b000;
      59'b00000000000000000000000000000000000000000000100000000000000: n4043 = 3'b000;
      59'b00000000000000000000000000000000000000000000010000000000000: n4043 = 3'b000;
      59'b00000000000000000000000000000000000000000000001000000000000: n4043 = n2495;
      59'b00000000000000000000000000000000000000000000000100000000000: n4043 = n2457;
      59'b00000000000000000000000000000000000000000000000010000000000: n4043 = 3'b000;
      59'b00000000000000000000000000000000000000000000000001000000000: n4043 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000100000000: n4043 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000010000000: n4043 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000001000000: n4043 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000100000: n4043 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000010000: n4043 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000001000: n4043 = 3'b000;
      59'b00000000000000000000000000000000000000000000000000000000100: n4043 = n2212;
      59'b00000000000000000000000000000000000000000000000000000000010: n4043 = n2181;
      59'b00000000000000000000000000000000000000000000000000000000001: n4043 = n2014;
      default: n4043 = 3'bX;
    endcase
  /*# t80_mcode.vhd:650:33 */
  assign n4044 = n2681[3]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4047 = n4044;
      59'b00000000000000000000000000000000000000010000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4047 = n2633;
      59'b00000000000000000000000000000000000000000001000000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4047 = n2459;
      59'b00000000000000000000000000000000000000000000000010000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4047 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4047 = 1'b0;
      default: n4047 = 1'bX;
    endcase
  /*# t80_mcode.vhd:203:26 */
  assign n4048 = n2015[0]; // extract
  /*# t80_mcode.vhd:309:25 */
  assign n4049 = n2244[0]; // extract
  /*# t80_mcode.vhd:321:25 */
  assign n4050 = n2284[0]; // extract
  /*# t80_mcode.vhd:384:25 */
  assign n4051 = n2363[0]; // extract
  /*# t80_mcode.vhd:396:25 */
  assign n4052 = n2383[0]; // extract
  /*# t80_mcode.vhd:421:33 */
  assign n4053 = n2409[0]; // extract
  /*# t80_mcode.vhd:511:33 */
  assign n4054 = n2528[0]; // extract
  /*# t80_mcode.vhd:537:25 */
  assign n4055 = n2576[0]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4056 = n2685[0]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n4057 = n2015[0]; // extract
  /*# t80_mcode.vhd:709:25 */
  assign n4058 = n2885[0]; // extract
  /*# t80_mcode.vhd:729:25 */
  assign n4059 = n2927[0]; // extract
  /*# t80_mcode.vhd:747:25 */
  assign n4061 = n2991[0]; // extract
  /*# t80_mcode.vhd:774:25 */
  assign n4063 = n3046[0]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4064 = n3163[0]; // extract
  /*# t80_mcode.vhd:1103:33 */
  assign n4065 = n3555[0]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4066 = n3596[0]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4067 = n3692[0]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4068 = n3866[0]; // extract
  /*# t80_mcode.vhd:1322:33 */
  assign n4069 = n3932[0]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4072 = n4069;
      59'b00001000000000000000000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4072 = n4068;
      59'b00000010000000000000000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4072 = n4067;
      59'b00000000010000000000000000000000000000000000000000000000000: n4072 = n4066;
      59'b00000000001000000000000000000000000000000000000000000000000: n4072 = n4065;
      59'b00000000000100000000000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4072 = n3233;
      59'b00000000000000000000000100000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4072 = n4064;
      59'b00000000000000000000000000010000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4072 = n4063;
      59'b00000000000000000000000000000000100000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4072 = n4061;
      59'b00000000000000000000000000000000001000000000000000000000000: n4072 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4072 = n4059;
      59'b00000000000000000000000000000000000010000000000000000000000: n4072 = n4058;
      59'b00000000000000000000000000000000000001000000000000000000000: n4072 = n4057;
      59'b00000000000000000000000000000000000000100000000000000000000: n4072 = n4056;
      59'b00000000000000000000000000000000000000010000000000000000000: n4072 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4072 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4072 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4072 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4072 = n4055;
      59'b00000000000000000000000000000000000000000000100000000000000: n4072 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4072 = n4054;
      59'b00000000000000000000000000000000000000000000001000000000000: n4072 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4072 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4072 = n4053;
      59'b00000000000000000000000000000000000000000000000001000000000: n4072 = n4052;
      59'b00000000000000000000000000000000000000000000000000100000000: n4072 = n4051;
      59'b00000000000000000000000000000000000000000000000000010000000: n4072 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4072 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4072 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4072 = n4050;
      59'b00000000000000000000000000000000000000000000000000000001000: n4072 = n4049;
      59'b00000000000000000000000000000000000000000000000000000000100: n4072 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4072 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4072 = n4048;
      default: n4072 = 1'bX;
    endcase
  /*# t80_mcode.vhd:203:26 */
  assign n4073 = n2015[2:1]; // extract
  /*# t80_mcode.vhd:309:25 */
  assign n4074 = n2244[2:1]; // extract
  /*# t80_mcode.vhd:321:25 */
  assign n4075 = n2284[2:1]; // extract
  /*# t80_mcode.vhd:384:25 */
  assign n4076 = n2363[2:1]; // extract
  /*# t80_mcode.vhd:396:25 */
  assign n4077 = n2383[2:1]; // extract
  /*# t80_mcode.vhd:421:33 */
  assign n4078 = n2409[2:1]; // extract
  /*# t80_mcode.vhd:511:33 */
  assign n4079 = n2528[2:1]; // extract
  /*# t80_mcode.vhd:537:25 */
  assign n4080 = n2576[2:1]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4081 = n2685[2:1]; // extract
  /*# t80_mcode.vhd:203:26 */
  assign n4082 = n2015[2:1]; // extract
  /*# t80_mcode.vhd:709:25 */
  assign n4083 = n2885[2:1]; // extract
  /*# t80_mcode.vhd:729:25 */
  assign n4084 = n2927[2:1]; // extract
  /*# t80_mcode.vhd:747:25 */
  assign n4086 = n2991[2:1]; // extract
  /*# t80_mcode.vhd:774:25 */
  assign n4088 = n3046[2:1]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4089 = n3163[2:1]; // extract
  /*# t80_mcode.vhd:1103:33 */
  assign n4090 = n3555[2:1]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4091 = n3596[2:1]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4092 = n3692[2:1]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4093 = n3866[2:1]; // extract
  /*# t80_mcode.vhd:1322:33 */
  assign n4094 = n3932[2:1]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4097 = n4094;
      59'b00001000000000000000000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4097 = n4093;
      59'b00000010000000000000000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n4097 = n4092;
      59'b00000000010000000000000000000000000000000000000000000000000: n4097 = n4091;
      59'b00000000001000000000000000000000000000000000000000000000000: n4097 = n4090;
      59'b00000000000100000000000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n4097 = n3235;
      59'b00000000000000000000000100000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4097 = n4089;
      59'b00000000000000000000000000010000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4097 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4097 = n4088;
      59'b00000000000000000000000000000000100000000000000000000000000: n4097 = 2'b01;
      59'b00000000000000000000000000000000010000000000000000000000000: n4097 = n4086;
      59'b00000000000000000000000000000000001000000000000000000000000: n4097 = 2'b01;
      59'b00000000000000000000000000000000000100000000000000000000000: n4097 = n4084;
      59'b00000000000000000000000000000000000010000000000000000000000: n4097 = n4083;
      59'b00000000000000000000000000000000000001000000000000000000000: n4097 = n4082;
      59'b00000000000000000000000000000000000000100000000000000000000: n4097 = n4081;
      59'b00000000000000000000000000000000000000010000000000000000000: n4097 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4097 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4097 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4097 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n4097 = n4080;
      59'b00000000000000000000000000000000000000000000100000000000000: n4097 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4097 = n4079;
      59'b00000000000000000000000000000000000000000000001000000000000: n4097 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4097 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4097 = n4078;
      59'b00000000000000000000000000000000000000000000000001000000000: n4097 = n4077;
      59'b00000000000000000000000000000000000000000000000000100000000: n4097 = n4076;
      59'b00000000000000000000000000000000000000000000000000010000000: n4097 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000001000000: n4097 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000100000: n4097 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000010000: n4097 = n4075;
      59'b00000000000000000000000000000000000000000000000000000001000: n4097 = n4074;
      59'b00000000000000000000000000000000000000000000000000000000100: n4097 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4097 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4097 = n4073;
      default: n4097 = 2'bX;
    endcase
  /*# t80_mcode.vhd:384:25 */
  assign n4098 = n2363[3]; // extract
  /*# t80_mcode.vhd:396:25 */
  assign n4099 = n2383[3]; // extract
  /*# t80_mcode.vhd:421:33 */
  assign n4100 = n2409[3]; // extract
  /*# t80_mcode.vhd:511:33 */
  assign n4101 = n2528[3]; // extract
  /*# t80_mcode.vhd:537:25 */
  assign n4102 = n2576[3]; // extract
  /*# t80_mcode.vhd:650:33 */
  assign n4103 = n2685[3]; // extract
  /*# t80_mcode.vhd:747:25 */
  assign n4105 = n2991[3]; // extract
  /*# t80_mcode.vhd:774:25 */
  assign n4107 = n3046[3]; // extract
  /*# t80_mcode.vhd:808:25 */
  assign n4108 = n3163[3]; // extract
  /*# t80_mcode.vhd:1103:33 */
  assign n4109 = n3555[3]; // extract
  /*# t80_mcode.vhd:1127:25 */
  assign n4110 = n3596[3]; // extract
  /*# t80_mcode.vhd:1152:33 */
  assign n4111 = n3692[3]; // extract
  /*# t80_mcode.vhd:1286:25 */
  assign n4112 = n3866[3]; // extract
  /*# t80_mcode.vhd:1322:33 */
  assign n4113 = n3932[3]; // extract
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4116 = n4113;
      59'b00001000000000000000000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4116 = n4112;
      59'b00000010000000000000000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4116 = n4111;
      59'b00000000010000000000000000000000000000000000000000000000000: n4116 = n4110;
      59'b00000000001000000000000000000000000000000000000000000000000: n4116 = n4109;
      59'b00000000000100000000000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4116 = n3237;
      59'b00000000000000000000000100000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4116 = n4108;
      59'b00000000000000000000000000010000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4116 = n4107;
      59'b00000000000000000000000000000000100000000000000000000000000: n4116 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4116 = n4105;
      59'b00000000000000000000000000000000001000000000000000000000000: n4116 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4116 = n4103;
      59'b00000000000000000000000000000000000000010000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4116 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4116 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4116 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4116 = n4102;
      59'b00000000000000000000000000000000000000000000100000000000000: n4116 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4116 = n4101;
      59'b00000000000000000000000000000000000000000000001000000000000: n4116 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4116 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4116 = n4100;
      59'b00000000000000000000000000000000000000000000000001000000000: n4116 = n4099;
      59'b00000000000000000000000000000000000000000000000000100000000: n4116 = n4098;
      59'b00000000000000000000000000000000000000000000000000010000000: n4116 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4116 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4116 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4116 = n2286;
      59'b00000000000000000000000000000000000000000000000000000001000: n4116 = n2246;
      59'b00000000000000000000000000000000000000000000000000000000100: n4116 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4116 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4116 = 1'b0;
      default: n4116 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4122 = n2024;
      59'b01000000000000000000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00100000000000000000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00010000000000000000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00001000000000000000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00000100000000000000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00000010000000000000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00000001000000000000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00000000100000000000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00000000010000000000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00000000001000000000000000000000000000000000000000000000000: n4122 = n3557;
      59'b00000000000100000000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00000000000010000000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00000000000001000000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00000000000000100000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00000000000000010000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00000000000000001000000000000000000000000000000000000000000: n4122 = n2024;
      59'b00000000000000000100000000000000000000000000000000000000000: n4122 = n2024;
      59'b00000000000000000010000000000000000000000000000000000000000: n4122 = n2024;
      59'b00000000000000000001000000000000000000000000000000000000000: n4122 = 4'b1000;
      59'b00000000000000000000100000000000000000000000000000000000000: n4122 = n2024;
      59'b00000000000000000000010000000000000000000000000000000000000: n4122 = n2024;
      59'b00000000000000000000001000000000000000000000000000000000000: n4122 = n3240;
      59'b00000000000000000000000100000000000000000000000000000000000: n4122 = n2024;
      59'b00000000000000000000000010000000000000000000000000000000000: n4122 = n2024;
      59'b00000000000000000000000001000000000000000000000000000000000: n4122 = n2024;
      59'b00000000000000000000000000100000000000000000000000000000000: n4122 = n2024;
      59'b00000000000000000000000000010000000000000000000000000000000: n4122 = n2024;
      59'b00000000000000000000000000001000000000000000000000000000000: n4122 = n2024;
      59'b00000000000000000000000000000100000000000000000000000000000: n4122 = n2024;
      59'b00000000000000000000000000000010000000000000000000000000000: n4122 = 4'b1100;
      59'b00000000000000000000000000000001000000000000000000000000000: n4122 = n3048;
      59'b00000000000000000000000000000000100000000000000000000000000: n4122 = 4'b0010;
      59'b00000000000000000000000000000000010000000000000000000000000: n4122 = n2993;
      59'b00000000000000000000000000000000001000000000000000000000000: n4122 = 4'b0000;
      59'b00000000000000000000000000000000000100000000000000000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000010000000000000000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000001000000000000000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000100000000000000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000010000000000000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000001000000000000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000100000000000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000010000000000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000001000000000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000100000000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000010000000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000001000000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000000100000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000000010000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000000001000000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000000000100000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000000000010000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000000000001000000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000000000000100000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000000000000010000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000000000000001000: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000000000000000100: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000000000000000010: n4122 = n2024;
      59'b00000000000000000000000000000000000000000000000000000000001: n4122 = n2024;
      default: n4122 = 4'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4130 = n3560;
      59'b00000000000100000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4130 = 1'b1;
      59'b00000000000000000000100000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4130 = n3244;
      59'b00000000000000000000000100000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4130 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4130 = 1'b1;
      59'b00000000000000000000000000000001000000000000000000000000000: n4130 = n3051;
      59'b00000000000000000000000000000000100000000000000000000000000: n4130 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4130 = n2996;
      59'b00000000000000000000000000000000001000000000000000000000000: n4130 = 1'b1;
      59'b00000000000000000000000000000000000100000000000000000000000: n4130 = n2930;
      59'b00000000000000000000000000000000000010000000000000000000000: n4130 = n2888;
      59'b00000000000000000000000000000000000001000000000000000000000: n4130 = 1'b1;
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
    case (n3953)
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
      59'b00000000000000000000000000000001000000000000000000000000000: n4135 = n3054;
      59'b00000000000000000000000000000000100000000000000000000000000: n4135 = 1'b1;
      59'b00000000000000000000000000000000010000000000000000000000000: n4135 = n2999;
      59'b00000000000000000000000000000000001000000000000000000000000: n4135 = 1'b1;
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
      59'b00000000000000000000000000000000000000000000000000000000001: n4135 = 1'b0;
      default: n4135 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4138 = n3248;
      59'b00000000000000000000000100000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4138 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4138 = 1'b0;
      default: n4138 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4141 = 3'b111;
      59'b01000000000000000000000000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00100000000000000000000000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00010000000000000000000000000000000000000000000000000000000: n4141 = n3935;
      59'b00001000000000000000000000000000000000000000000000000000000: n4141 = n3915;
      59'b00000100000000000000000000000000000000000000000000000000000: n4141 = n3870;
      59'b00000010000000000000000000000000000000000000000000000000000: n4141 = n3819;
      59'b00000001000000000000000000000000000000000000000000000000000: n4141 = n3747;
      59'b00000000100000000000000000000000000000000000000000000000000: n4141 = n3695;
      59'b00000000010000000000000000000000000000000000000000000000000: n4141 = n3600;
      59'b00000000001000000000000000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000100000000000000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000010000000000000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000001000000000000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000100000000000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000010000000000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000001000000000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000100000000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000010000000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000001000000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000100000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000010000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000001000000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000100000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000010000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000001000000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000000100000000000000000000000000000000: n4141 = n3164;
      59'b00000000000000000000000000010000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000000001000000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000000000100000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000000000010000000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000000000001000000000000000000000000000: n4141 = n3058;
      59'b00000000000000000000000000000000100000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000000000000010000000000000000000000000: n4141 = n3003;
      59'b00000000000000000000000000000000001000000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000000000000000100000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000000000000000010000000000000000000000: n4141 = n2891;
      59'b00000000000000000000000000000000000001000000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000000000000000000100000000000000000000: n4141 = n2691;
      59'b00000000000000000000000000000000000000010000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000000000000000000001000000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000000000000000000000100000000000000000: n4141 = 3'b111;
      59'b00000000000000000000000000000000000000000010000000000000000: n4141 = n2637;
      59'b00000000000000000000000000000000000000000001000000000000000: n4141 = n2580;
      59'b00000000000000000000000000000000000000000000100000000000000: n4141 = 3'b111;
      59'b00000000000000000000000000000000000000000000010000000000000: n4141 = n2532;
      59'b00000000000000000000000000000000000000000000001000000000000: n4141 = n2499;
      59'b00000000000000000000000000000000000000000000000100000000000: n4141 = 3'b111;
      59'b00000000000000000000000000000000000000000000000010000000000: n4141 = n2412;
      59'b00000000000000000000000000000000000000000000000001000000000: n4141 = n2386;
      59'b00000000000000000000000000000000000000000000000000100000000: n4141 = n2366;
      59'b00000000000000000000000000000000000000000000000000010000000: n4141 = n2346;
      59'b00000000000000000000000000000000000000000000000000001000000: n4141 = n2323;
      59'b00000000000000000000000000000000000000000000000000000100000: n4141 = n2306;
      59'b00000000000000000000000000000000000000000000000000000010000: n4141 = n2289;
      59'b00000000000000000000000000000000000000000000000000000001000: n4141 = n2249;
      59'b00000000000000000000000000000000000000000000000000000000100: n4141 = n2215;
      59'b00000000000000000000000000000000000000000000000000000000010: n4141 = 3'b111;
      59'b00000000000000000000000000000000000000000000000000000000001: n4141 = 3'b111;
      default: n4141 = 3'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4144 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4144 = n3938;
      59'b00001000000000000000000000000000000000000000000000000000000: n4144 = n3918;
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
      59'b00000000000000000000000000000000000000000100000000000000000: n4144 = 1'b0;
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
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4147 = n3822;
      59'b00000001000000000000000000000000000000000000000000000000000: n4147 = n3750;
      59'b00000000100000000000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4147 = n3376;
      59'b00000000000000000010000000000000000000000000000000000000000: n4147 = n3315;
      59'b00000000000000000001000000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4147 = n3166;
      59'b00000000000000000000000000010000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4147 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4147 = 1'b0;
      default: n4147 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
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
      59'b00000000001000000000000000000000000000000000000000000000000: n4150 = n3563;
      59'b00000000000100000000000000000000000000000000000000000000000: n4150 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4150 = n3525;
      59'b00000000000001000000000000000000000000000000000000000000000: n4150 = n3499;
      59'b00000000000000100000000000000000000000000000000000000000000: n4150 = n3472;
      59'b00000000000000010000000000000000000000000000000000000000000: n4150 = n3446;
      59'b00000000000000001000000000000000000000000000000000000000000: n4150 = n3419;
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
      59'b00000000000000000000000000000100000000000000000000000000000: n4150 = 1'b0;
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
    case (n3953)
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
      59'b00000000000100000000000000000000000000000000000000000000000: n4154 = 1'b1;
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
      59'b00000000000000000000000000001000000000000000000000000000000: n4154 = 1'b0;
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
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4157 = n3698;
      59'b00000000010000000000000000000000000000000000000000000000000: n4157 = n3603;
      59'b00000000001000000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4157 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4157 = 1'b0;
      default: n4157 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4160 = n3873;
      59'b00000010000000000000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4160 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4160 = 1'b0;
      default: n4160 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4163 = n3825;
      59'b00000001000000000000000000000000000000000000000000000000000: n4163 = n3753;
      59'b00000000100000000000000000000000000000000000000000000000000: n4163 = n3701;
      59'b00000000010000000000000000000000000000000000000000000000000: n4163 = n3606;
      59'b00000000001000000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4163 = n3379;
      59'b00000000000000000010000000000000000000000000000000000000000: n4163 = n3318;
      59'b00000000000000000001000000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4163 = n3168;
      59'b00000000000000000000000000010000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4163 = n2694;
      59'b00000000000000000000000000000000000000010000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4163 = n2535;
      59'b00000000000000000000000000000000000000000000001000000000000: n4163 = n2502;
      59'b00000000000000000000000000000000000000000000000100000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4163 = n2415;
      59'b00000000000000000000000000000000000000000000000001000000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4163 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4163 = n2349;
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
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4166 = n3704;
      59'b00000000010000000000000000000000000000000000000000000000000: n4166 = n3609;
      59'b00000000001000000000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4166 = n3382;
      59'b00000000000000000010000000000000000000000000000000000000000: n4166 = n3321;
      59'b00000000000000000001000000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4166 = n2697;
      59'b00000000000000000000000000000000000000010000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4166 = n2538;
      59'b00000000000000000000000000000000000000000000001000000000000: n4166 = n2505;
      59'b00000000000000000000000000000000000000000000000100000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4166 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4166 = 1'b0;
      default: n4166 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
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
      59'b00000000000000000000000000000001000000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4170 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4170 = 1'b1;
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
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4174 = 1'b1;
      59'b00000000000000000000000000000000000000000010000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4174 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4174 = 1'b0;
      default: n4174 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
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
      59'b00000000000000000000000010000000000000000000000000000000000: n4178 = 1'b0;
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
      59'b00000000000000000000000000000000000000000000000000000000001: n4178 = 1'b1;
      default: n4178 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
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
      59'b00000000000000000000000100000000000000000000000000000000000: n4182 = 1'b0;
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
      59'b00000000000000000000000000000000000000001000000000000000000: n4182 = 1'b1;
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
    case (n3953)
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
      59'b00000000000000000000000001000000000000000000000000000000000: n4186 = 1'b0;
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
      59'b00000000000000000000000000000000000000010000000000000000000: n4186 = 1'b1;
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
    case (n3953)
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
      59'b00000000001000000000000000000000000000000000000000000000000: n4189 = n3567;
      59'b00000000000100000000000000000000000000000000000000000000000: n4189 = 1'b0;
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
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4193 = 1'b1;
      59'b00000000000000000000000000000010000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4193 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4193 = 1'b0;
      default: n4193 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4197 = 1'b1;
      59'b00000000000000000000000000000100000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4197 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4197 = 1'b0;
      default: n4197 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4201 = 1'b1;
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
      59'b00000000000000000000000000000000000000100000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4201 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4201 = 1'b0;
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
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b01000000000000000000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00100000000000000000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00010000000000000000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00001000000000000000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000100000000000000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000010000000000000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000001000000000000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000100000000000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000010000000000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000001000000000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000100000000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000010000000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000001000000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000100000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000010000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000001000000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000100000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000010000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000001000000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000100000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000010000000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000001000000000000000000000000000000000000: n4204 = n3251;
      59'b00000000000000000000000100000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000010000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000001000000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000100000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000010000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000001000000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000100000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000010000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000001000000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000100000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000010000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000001000000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000100000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000010000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000001000000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000100000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000010000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000001000000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000000100000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000000010000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000000001000000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000000000100000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000000000010000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000000000001000000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000000000000100000000000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000000000000010000000000: n4204 = n2418;
      59'b00000000000000000000000000000000000000000000000001000000000: n4204 = n2389;
      59'b00000000000000000000000000000000000000000000000000100000000: n4204 = n2369;
      59'b00000000000000000000000000000000000000000000000000010000000: n4204 = n2352;
      59'b00000000000000000000000000000000000000000000000000001000000: n4204 = n2326;
      59'b00000000000000000000000000000000000000000000000000000100000: n4204 = n2309;
      59'b00000000000000000000000000000000000000000000000000000010000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000001000: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000100: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000010: n4204 = 2'b00;
      59'b00000000000000000000000000000000000000000000000000000000001: n4204 = 2'b00;
      default: n4204 = 2'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4208 = 1'b1;
      59'b00000000000000000000000001000000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4208 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4208 = 1'b0;
      default: n4208 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4212 = 1'b1;
      59'b00000000000000000000000010000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4212 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4212 = 1'b0;
      default: n4212 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4216 = 1'b1;
      59'b00000000000000000000000000100000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4216 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4216 = 1'b0;
      default: n4216 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4219 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00001000000000000000000000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000010000000000000000000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000010000000000000000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000001000000000000000000000000000000000000000000000000: n4219 = n3570;
      59'b00000000000100000000000000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4219 = n3528;
      59'b00000000000001000000000000000000000000000000000000000000000: n4219 = n3502;
      59'b00000000000000100000000000000000000000000000000000000000000: n4219 = n3475;
      59'b00000000000000010000000000000000000000000000000000000000000: n4219 = n3449;
      59'b00000000000000001000000000000000000000000000000000000000000: n4219 = n3422;
      59'b00000000000000000100000000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4219 = n3255;
      59'b00000000000000000000000100000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000010000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000100000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000001000000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000010000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000100000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000001000000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000000001000000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000100000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000010000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000001000: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000100: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4219 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4219 = 1'b0;
      default: n4219 = 1'bX;
    endcase
  /*# t80_mcode.vhd:271:17 */
  always @*
    case (n3953)
      59'b10000000000000000000000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b01000000000000000000000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00100000000000000000000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00010000000000000000000000000000000000000000000000000000000: n4222 = n3941;
      59'b00001000000000000000000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000100000000000000000000000000000000000000000000000000000: n4222 = n3877;
      59'b00000010000000000000000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000001000000000000000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000100000000000000000000000000000000000000000000000000: n4222 = n3708;
      59'b00000000010000000000000000000000000000000000000000000000000: n4222 = n3613;
      59'b00000000001000000000000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000100000000000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000010000000000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000001000000000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000100000000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000010000000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000001000000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000100000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000010000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000001000000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000100000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000010000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000001000000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000100000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000010000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000001000000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000100000000000000000000000000000000: n4222 = n3169;
      59'b00000000000000000000000000010000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000001000000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000100000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000010000000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000001000000000000000000000000000: n4222 = n3061;
      59'b00000000000000000000000000000000100000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000000010000000000000000000000000: n4222 = n3006;
      59'b00000000000000000000000000000000001000000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000000000100000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000000000010000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000000000001000000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000000000000100000000000000000000: n4222 = n2701;
      59'b00000000000000000000000000000000000000010000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000000000000001000000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000000000000000100000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000000000000000010000000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000000000000000001000000000000000: n4222 = n2584;
      59'b00000000000000000000000000000000000000000000100000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000000000000000000010000000000000: n4222 = n2542;
      59'b00000000000000000000000000000000000000000000001000000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000000000000000000000100000000000: n4222 = 1'b0;
      59'b00000000000000000000000000000000000000000000000010000000000: n4222 = n2421;
      59'b00000000000000000000000000000000000000000000000001000000000: n4222 = n2392;
      59'b00000000000000000000000000000000000000000000000000100000000: n4222 = n2372;
      59'b00000000000000000000000000000000000000000000000000010000000: n4222 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000001000000: n4222 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000100000: n4222 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000010000: n4222 = n2292;
      59'b00000000000000000000000000000000000000000000000000000001000: n4222 = n2252;
      59'b00000000000000000000000000000000000000000000000000000000100: n4222 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000010: n4222 = 1'b0;
      59'b00000000000000000000000000000000000000000000000000000000001: n4222 = 1'b0;
      default: n4222 = 1'bX;
    endcase
  /*# t80_mcode.vhd:263:17 */
  assign n4224 = iset == 2'b00;
  /*# t80_mcode.vhd:1365:42 */
  assign n4225 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1366:42 */
  assign n4226 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1385:28 */
  assign n4228 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1386:31 */
  assign n4230 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1386:21 */
  assign n4233 = n4230 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1386:21 */
  assign n4235 = n4230 ? 4'b1000 : n2024;
  /*# t80_mcode.vhd:1386:21 */
  assign n4238 = n4230 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1395:26 */
  assign n4239 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1396:21 */
  assign n4241 = n4239 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1396:28 */
  assign n4243 = n4239 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1396:28 */
  assign n4244 = n4241 | n4243;
  /*# t80_mcode.vhd:1398:21 */
  assign n4246 = n4239 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1404:21 */
  assign n4248 = n4239 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1395:21 */
  assign n4249 = {n4248, n4246, n4244};
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4249)
      3'b100: n4251 = n2021;
      3'b010: n4251 = 3'b100;
      3'b001: n4251 = n2021;
      default: n4251 = n2021;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4249)
      3'b100: n4254 = 1'b0;
      3'b010: n4254 = 1'b1;
      3'b001: n4254 = 1'b0;
      default: n4254 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4249)
      3'b100: n4256 = n2024;
      3'b010: n4256 = 4'b1000;
      3'b001: n4256 = n2024;
      default: n4256 = n2024;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4249)
      3'b100: n4259 = 1'b0;
      3'b010: n4259 = 1'b1;
      3'b001: n4259 = 1'b0;
      default: n4259 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4249)
      3'b100: n4263 = 3'b111;
      3'b010: n4263 = 3'b010;
      3'b001: n4263 = 3'b010;
      default: n4263 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1395:21 */
  always @*
    case (n4249)
      3'b100: n4266 = 1'b1;
      3'b010: n4266 = 1'b0;
      3'b001: n4266 = 1'b0;
      default: n4266 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1385:17 */
  assign n4269 = n4228 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1385:17 */
  assign n4270 = n4228 ? n2021 : n4251;
  /*# t80_mcode.vhd:1385:17 */
  assign n4271 = n4228 ? n4233 : n4254;
  /*# t80_mcode.vhd:1385:17 */
  assign n4272 = n4228 ? n4235 : n4256;
  /*# t80_mcode.vhd:1385:17 */
  assign n4273 = n4228 ? n4238 : n4259;
  /*# t80_mcode.vhd:1385:17 */
  assign n4275 = n4228 ? 3'b111 : n4263;
  /*# t80_mcode.vhd:1385:17 */
  assign n4277 = n4228 ? 1'b0 : n4266;
  /*# t80_mcode.vhd:1385:17 */
  assign n4280 = n4228 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1369:13 */
  assign n4282 = ir == 8'b00000000;
  /*# t80_mcode.vhd:1369:28 */
  assign n4284 = ir == 8'b00000001;
  /*# t80_mcode.vhd:1369:28 */
  assign n4285 = n4282 | n4284;
  /*# t80_mcode.vhd:1369:39 */
  assign n4287 = ir == 8'b00000010;
  /*# t80_mcode.vhd:1369:39 */
  assign n4288 = n4285 | n4287;
  /*# t80_mcode.vhd:1369:50 */
  assign n4290 = ir == 8'b00000011;
  /*# t80_mcode.vhd:1369:50 */
  assign n4291 = n4288 | n4290;
  /*# t80_mcode.vhd:1369:61 */
  assign n4293 = ir == 8'b00000100;
  /*# t80_mcode.vhd:1369:61 */
  assign n4294 = n4291 | n4293;
  /*# t80_mcode.vhd:1369:72 */
  assign n4296 = ir == 8'b00000101;
  /*# t80_mcode.vhd:1369:72 */
  assign n4297 = n4294 | n4296;
  /*# t80_mcode.vhd:1369:83 */
  assign n4299 = ir == 8'b00000111;
  /*# t80_mcode.vhd:1369:83 */
  assign n4300 = n4297 | n4299;
  /*# t80_mcode.vhd:1370:17 */
  assign n4302 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1370:17 */
  assign n4303 = n4300 | n4302;
  /*# t80_mcode.vhd:1370:28 */
  assign n4305 = ir == 8'b00010001;
  /*# t80_mcode.vhd:1370:28 */
  assign n4306 = n4303 | n4305;
  /*# t80_mcode.vhd:1370:39 */
  assign n4308 = ir == 8'b00010010;
  /*# t80_mcode.vhd:1370:39 */
  assign n4309 = n4306 | n4308;
  /*# t80_mcode.vhd:1370:50 */
  assign n4311 = ir == 8'b00010011;
  /*# t80_mcode.vhd:1370:50 */
  assign n4312 = n4309 | n4311;
  /*# t80_mcode.vhd:1370:61 */
  assign n4314 = ir == 8'b00010100;
  /*# t80_mcode.vhd:1370:61 */
  assign n4315 = n4312 | n4314;
  /*# t80_mcode.vhd:1370:72 */
  assign n4317 = ir == 8'b00010101;
  /*# t80_mcode.vhd:1370:72 */
  assign n4318 = n4315 | n4317;
  /*# t80_mcode.vhd:1370:83 */
  assign n4320 = ir == 8'b00010111;
  /*# t80_mcode.vhd:1370:83 */
  assign n4321 = n4318 | n4320;
  /*# t80_mcode.vhd:1371:17 */
  assign n4323 = ir == 8'b00001000;
  /*# t80_mcode.vhd:1371:17 */
  assign n4324 = n4321 | n4323;
  /*# t80_mcode.vhd:1371:28 */
  assign n4326 = ir == 8'b00001001;
  /*# t80_mcode.vhd:1371:28 */
  assign n4327 = n4324 | n4326;
  /*# t80_mcode.vhd:1371:39 */
  assign n4329 = ir == 8'b00001010;
  /*# t80_mcode.vhd:1371:39 */
  assign n4330 = n4327 | n4329;
  /*# t80_mcode.vhd:1371:50 */
  assign n4332 = ir == 8'b00001011;
  /*# t80_mcode.vhd:1371:50 */
  assign n4333 = n4330 | n4332;
  /*# t80_mcode.vhd:1371:61 */
  assign n4335 = ir == 8'b00001100;
  /*# t80_mcode.vhd:1371:61 */
  assign n4336 = n4333 | n4335;
  /*# t80_mcode.vhd:1371:72 */
  assign n4338 = ir == 8'b00001101;
  /*# t80_mcode.vhd:1371:72 */
  assign n4339 = n4336 | n4338;
  /*# t80_mcode.vhd:1371:83 */
  assign n4341 = ir == 8'b00001111;
  /*# t80_mcode.vhd:1371:83 */
  assign n4342 = n4339 | n4341;
  /*# t80_mcode.vhd:1372:17 */
  assign n4344 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1372:17 */
  assign n4345 = n4342 | n4344;
  /*# t80_mcode.vhd:1372:28 */
  assign n4347 = ir == 8'b00011001;
  /*# t80_mcode.vhd:1372:28 */
  assign n4348 = n4345 | n4347;
  /*# t80_mcode.vhd:1372:39 */
  assign n4350 = ir == 8'b00011010;
  /*# t80_mcode.vhd:1372:39 */
  assign n4351 = n4348 | n4350;
  /*# t80_mcode.vhd:1372:50 */
  assign n4353 = ir == 8'b00011011;
  /*# t80_mcode.vhd:1372:50 */
  assign n4354 = n4351 | n4353;
  /*# t80_mcode.vhd:1372:61 */
  assign n4356 = ir == 8'b00011100;
  /*# t80_mcode.vhd:1372:61 */
  assign n4357 = n4354 | n4356;
  /*# t80_mcode.vhd:1372:72 */
  assign n4359 = ir == 8'b00011101;
  /*# t80_mcode.vhd:1372:72 */
  assign n4360 = n4357 | n4359;
  /*# t80_mcode.vhd:1372:83 */
  assign n4362 = ir == 8'b00011111;
  /*# t80_mcode.vhd:1372:83 */
  assign n4363 = n4360 | n4362;
  /*# t80_mcode.vhd:1373:17 */
  assign n4365 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1373:17 */
  assign n4366 = n4363 | n4365;
  /*# t80_mcode.vhd:1373:28 */
  assign n4368 = ir == 8'b00100001;
  /*# t80_mcode.vhd:1373:28 */
  assign n4369 = n4366 | n4368;
  /*# t80_mcode.vhd:1373:39 */
  assign n4371 = ir == 8'b00100010;
  /*# t80_mcode.vhd:1373:39 */
  assign n4372 = n4369 | n4371;
  /*# t80_mcode.vhd:1373:50 */
  assign n4374 = ir == 8'b00100011;
  /*# t80_mcode.vhd:1373:50 */
  assign n4375 = n4372 | n4374;
  /*# t80_mcode.vhd:1373:61 */
  assign n4377 = ir == 8'b00100100;
  /*# t80_mcode.vhd:1373:61 */
  assign n4378 = n4375 | n4377;
  /*# t80_mcode.vhd:1373:72 */
  assign n4380 = ir == 8'b00100101;
  /*# t80_mcode.vhd:1373:72 */
  assign n4381 = n4378 | n4380;
  /*# t80_mcode.vhd:1373:83 */
  assign n4383 = ir == 8'b00100111;
  /*# t80_mcode.vhd:1373:83 */
  assign n4384 = n4381 | n4383;
  /*# t80_mcode.vhd:1374:17 */
  assign n4386 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1374:17 */
  assign n4387 = n4384 | n4386;
  /*# t80_mcode.vhd:1374:28 */
  assign n4389 = ir == 8'b00101001;
  /*# t80_mcode.vhd:1374:28 */
  assign n4390 = n4387 | n4389;
  /*# t80_mcode.vhd:1374:39 */
  assign n4392 = ir == 8'b00101010;
  /*# t80_mcode.vhd:1374:39 */
  assign n4393 = n4390 | n4392;
  /*# t80_mcode.vhd:1374:50 */
  assign n4395 = ir == 8'b00101011;
  /*# t80_mcode.vhd:1374:50 */
  assign n4396 = n4393 | n4395;
  /*# t80_mcode.vhd:1374:61 */
  assign n4398 = ir == 8'b00101100;
  /*# t80_mcode.vhd:1374:61 */
  assign n4399 = n4396 | n4398;
  /*# t80_mcode.vhd:1374:72 */
  assign n4401 = ir == 8'b00101101;
  /*# t80_mcode.vhd:1374:72 */
  assign n4402 = n4399 | n4401;
  /*# t80_mcode.vhd:1374:83 */
  assign n4404 = ir == 8'b00101111;
  /*# t80_mcode.vhd:1374:83 */
  assign n4405 = n4402 | n4404;
  /*# t80_mcode.vhd:1375:17 */
  assign n4407 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1375:17 */
  assign n4408 = n4405 | n4407;
  /*# t80_mcode.vhd:1375:28 */
  assign n4410 = ir == 8'b00110001;
  /*# t80_mcode.vhd:1375:28 */
  assign n4411 = n4408 | n4410;
  /*# t80_mcode.vhd:1375:39 */
  assign n4413 = ir == 8'b00110010;
  /*# t80_mcode.vhd:1375:39 */
  assign n4414 = n4411 | n4413;
  /*# t80_mcode.vhd:1375:50 */
  assign n4416 = ir == 8'b00110011;
  /*# t80_mcode.vhd:1375:50 */
  assign n4417 = n4414 | n4416;
  /*# t80_mcode.vhd:1375:61 */
  assign n4419 = ir == 8'b00110100;
  /*# t80_mcode.vhd:1375:61 */
  assign n4420 = n4417 | n4419;
  /*# t80_mcode.vhd:1375:72 */
  assign n4422 = ir == 8'b00110101;
  /*# t80_mcode.vhd:1375:72 */
  assign n4423 = n4420 | n4422;
  /*# t80_mcode.vhd:1375:83 */
  assign n4425 = ir == 8'b00110111;
  /*# t80_mcode.vhd:1375:83 */
  assign n4426 = n4423 | n4425;
  /*# t80_mcode.vhd:1376:17 */
  assign n4428 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1376:17 */
  assign n4429 = n4426 | n4428;
  /*# t80_mcode.vhd:1376:28 */
  assign n4431 = ir == 8'b00111001;
  /*# t80_mcode.vhd:1376:28 */
  assign n4432 = n4429 | n4431;
  /*# t80_mcode.vhd:1376:39 */
  assign n4434 = ir == 8'b00111010;
  /*# t80_mcode.vhd:1376:39 */
  assign n4435 = n4432 | n4434;
  /*# t80_mcode.vhd:1376:50 */
  assign n4437 = ir == 8'b00111011;
  /*# t80_mcode.vhd:1376:50 */
  assign n4438 = n4435 | n4437;
  /*# t80_mcode.vhd:1376:61 */
  assign n4440 = ir == 8'b00111100;
  /*# t80_mcode.vhd:1376:61 */
  assign n4441 = n4438 | n4440;
  /*# t80_mcode.vhd:1376:72 */
  assign n4443 = ir == 8'b00111101;
  /*# t80_mcode.vhd:1376:72 */
  assign n4444 = n4441 | n4443;
  /*# t80_mcode.vhd:1376:83 */
  assign n4446 = ir == 8'b00111111;
  /*# t80_mcode.vhd:1376:83 */
  assign n4447 = n4444 | n4446;
  /*# t80_mcode.vhd:1420:22 */
  assign n4448 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1421:17 */
  assign n4450 = n4448 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1421:24 */
  assign n4452 = n4448 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1421:24 */
  assign n4453 = n4450 | n4452;
  /*# t80_mcode.vhd:1423:17 */
  assign n4455 = n4448 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1429:17 */
  assign n4457 = n4448 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1420:17 */
  assign n4458 = {n4457, n4455, n4453};
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4458)
      3'b100: n4460 = n2021;
      3'b010: n4460 = 3'b100;
      3'b001: n4460 = n2021;
      default: n4460 = n2021;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4458)
      3'b100: n4463 = 1'b0;
      3'b010: n4463 = 1'b1;
      3'b001: n4463 = 1'b0;
      default: n4463 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4458)
      3'b100: n4465 = n2024;
      3'b010: n4465 = 4'b1000;
      3'b001: n4465 = n2024;
      default: n4465 = n2024;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4458)
      3'b100: n4468 = 1'b0;
      3'b010: n4468 = 1'b1;
      3'b001: n4468 = 1'b0;
      default: n4468 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4458)
      3'b100: n4472 = 3'b111;
      3'b010: n4472 = 3'b010;
      3'b001: n4472 = 3'b010;
      default: n4472 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1420:17 */
  always @*
    case (n4458)
      3'b100: n4475 = 1'b1;
      3'b010: n4475 = 1'b0;
      3'b001: n4475 = 1'b0;
      default: n4475 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1410:13 */
  assign n4477 = ir == 8'b00000110;
  /*# t80_mcode.vhd:1410:28 */
  assign n4479 = ir == 8'b00010110;
  /*# t80_mcode.vhd:1410:28 */
  assign n4480 = n4477 | n4479;
  /*# t80_mcode.vhd:1410:39 */
  assign n4482 = ir == 8'b00001110;
  /*# t80_mcode.vhd:1410:39 */
  assign n4483 = n4480 | n4482;
  /*# t80_mcode.vhd:1410:50 */
  assign n4485 = ir == 8'b00011110;
  /*# t80_mcode.vhd:1410:50 */
  assign n4486 = n4483 | n4485;
  /*# t80_mcode.vhd:1410:61 */
  assign n4488 = ir == 8'b00101110;
  /*# t80_mcode.vhd:1410:61 */
  assign n4489 = n4486 | n4488;
  /*# t80_mcode.vhd:1410:72 */
  assign n4491 = ir == 8'b00111110;
  /*# t80_mcode.vhd:1410:72 */
  assign n4492 = n4489 | n4491;
  /*# t80_mcode.vhd:1410:83 */
  assign n4494 = ir == 8'b00100110;
  /*# t80_mcode.vhd:1410:83 */
  assign n4495 = n4492 | n4494;
  /*# t80_mcode.vhd:1410:94 */
  assign n4497 = ir == 8'b00110110;
  /*# t80_mcode.vhd:1410:94 */
  assign n4498 = n4495 | n4497;
  /*# t80_mcode.vhd:1442:28 */
  assign n4500 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1443:31 */
  assign n4502 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1444:52 */
  assign n4503 = ir[2:0]; // extract
  /*# t80_mcode.vhd:1442:17 */
  assign n4504 = n4527 ? n4503 : n4226;
  /*# t80_mcode.vhd:1443:21 */
  assign n4506 = n4502 ? 4'b1001 : n2024;
  /*# t80_mcode.vhd:1451:26 */
  assign n4507 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1452:21 */
  assign n4509 = n4507 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1452:28 */
  assign n4511 = n4507 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1452:28 */
  assign n4512 = n4509 | n4511;
  /*# t80_mcode.vhd:1454:21 */
  assign n4514 = n4507 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1451:21 */
  assign n4515 = {n4514, n4512};
  /*# t80_mcode.vhd:1451:21 */
  always @*
    case (n4515)
      2'b10: n4517 = 3'b100;
      2'b01: n4517 = n2021;
      default: n4517 = n2021;
    endcase
  /*# t80_mcode.vhd:1451:21 */
  always @*
    case (n4515)
      2'b10: n4519 = 4'b1001;
      2'b01: n4519 = n2024;
      default: n4519 = n2024;
    endcase
  /*# t80_mcode.vhd:1451:21 */
  always @*
    case (n4515)
      2'b10: n4522 = 3'b111;
      2'b01: n4522 = 3'b010;
      default: n4522 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1442:17 */
  assign n4525 = n4500 ? 3'b001 : 3'b010;
  /*# t80_mcode.vhd:1442:17 */
  assign n4526 = n4500 ? n2021 : n4517;
  /*# t80_mcode.vhd:1442:17 */
  assign n4527 = n4502 & n4500;
  /*# t80_mcode.vhd:1442:17 */
  assign n4528 = n4500 ? n4506 : n4519;
  /*# t80_mcode.vhd:1442:17 */
  assign n4530 = n4500 ? 3'b111 : n4522;
  /*# t80_mcode.vhd:1442:17 */
  assign n4533 = n4500 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1433:13 */
  assign n4535 = ir == 8'b01000000;
  /*# t80_mcode.vhd:1433:28 */
  assign n4537 = ir == 8'b01000001;
  /*# t80_mcode.vhd:1433:28 */
  assign n4538 = n4535 | n4537;
  /*# t80_mcode.vhd:1433:39 */
  assign n4540 = ir == 8'b01000010;
  /*# t80_mcode.vhd:1433:39 */
  assign n4541 = n4538 | n4540;
  /*# t80_mcode.vhd:1433:50 */
  assign n4543 = ir == 8'b01000011;
  /*# t80_mcode.vhd:1433:50 */
  assign n4544 = n4541 | n4543;
  /*# t80_mcode.vhd:1433:61 */
  assign n4546 = ir == 8'b01000100;
  /*# t80_mcode.vhd:1433:61 */
  assign n4547 = n4544 | n4546;
  /*# t80_mcode.vhd:1433:72 */
  assign n4549 = ir == 8'b01000101;
  /*# t80_mcode.vhd:1433:72 */
  assign n4550 = n4547 | n4549;
  /*# t80_mcode.vhd:1433:83 */
  assign n4552 = ir == 8'b01000111;
  /*# t80_mcode.vhd:1433:83 */
  assign n4553 = n4550 | n4552;
  /*# t80_mcode.vhd:1434:17 */
  assign n4555 = ir == 8'b01001000;
  /*# t80_mcode.vhd:1434:17 */
  assign n4556 = n4553 | n4555;
  /*# t80_mcode.vhd:1434:28 */
  assign n4558 = ir == 8'b01001001;
  /*# t80_mcode.vhd:1434:28 */
  assign n4559 = n4556 | n4558;
  /*# t80_mcode.vhd:1434:39 */
  assign n4561 = ir == 8'b01001010;
  /*# t80_mcode.vhd:1434:39 */
  assign n4562 = n4559 | n4561;
  /*# t80_mcode.vhd:1434:50 */
  assign n4564 = ir == 8'b01001011;
  /*# t80_mcode.vhd:1434:50 */
  assign n4565 = n4562 | n4564;
  /*# t80_mcode.vhd:1434:61 */
  assign n4567 = ir == 8'b01001100;
  /*# t80_mcode.vhd:1434:61 */
  assign n4568 = n4565 | n4567;
  /*# t80_mcode.vhd:1434:72 */
  assign n4570 = ir == 8'b01001101;
  /*# t80_mcode.vhd:1434:72 */
  assign n4571 = n4568 | n4570;
  /*# t80_mcode.vhd:1434:83 */
  assign n4573 = ir == 8'b01001111;
  /*# t80_mcode.vhd:1434:83 */
  assign n4574 = n4571 | n4573;
  /*# t80_mcode.vhd:1435:17 */
  assign n4576 = ir == 8'b01010000;
  /*# t80_mcode.vhd:1435:17 */
  assign n4577 = n4574 | n4576;
  /*# t80_mcode.vhd:1435:28 */
  assign n4579 = ir == 8'b01010001;
  /*# t80_mcode.vhd:1435:28 */
  assign n4580 = n4577 | n4579;
  /*# t80_mcode.vhd:1435:39 */
  assign n4582 = ir == 8'b01010010;
  /*# t80_mcode.vhd:1435:39 */
  assign n4583 = n4580 | n4582;
  /*# t80_mcode.vhd:1435:50 */
  assign n4585 = ir == 8'b01010011;
  /*# t80_mcode.vhd:1435:50 */
  assign n4586 = n4583 | n4585;
  /*# t80_mcode.vhd:1435:61 */
  assign n4588 = ir == 8'b01010100;
  /*# t80_mcode.vhd:1435:61 */
  assign n4589 = n4586 | n4588;
  /*# t80_mcode.vhd:1435:72 */
  assign n4591 = ir == 8'b01010101;
  /*# t80_mcode.vhd:1435:72 */
  assign n4592 = n4589 | n4591;
  /*# t80_mcode.vhd:1435:83 */
  assign n4594 = ir == 8'b01010111;
  /*# t80_mcode.vhd:1435:83 */
  assign n4595 = n4592 | n4594;
  /*# t80_mcode.vhd:1436:17 */
  assign n4597 = ir == 8'b01011000;
  /*# t80_mcode.vhd:1436:17 */
  assign n4598 = n4595 | n4597;
  /*# t80_mcode.vhd:1436:28 */
  assign n4600 = ir == 8'b01011001;
  /*# t80_mcode.vhd:1436:28 */
  assign n4601 = n4598 | n4600;
  /*# t80_mcode.vhd:1436:39 */
  assign n4603 = ir == 8'b01011010;
  /*# t80_mcode.vhd:1436:39 */
  assign n4604 = n4601 | n4603;
  /*# t80_mcode.vhd:1436:50 */
  assign n4606 = ir == 8'b01011011;
  /*# t80_mcode.vhd:1436:50 */
  assign n4607 = n4604 | n4606;
  /*# t80_mcode.vhd:1436:61 */
  assign n4609 = ir == 8'b01011100;
  /*# t80_mcode.vhd:1436:61 */
  assign n4610 = n4607 | n4609;
  /*# t80_mcode.vhd:1436:72 */
  assign n4612 = ir == 8'b01011101;
  /*# t80_mcode.vhd:1436:72 */
  assign n4613 = n4610 | n4612;
  /*# t80_mcode.vhd:1436:83 */
  assign n4615 = ir == 8'b01011111;
  /*# t80_mcode.vhd:1436:83 */
  assign n4616 = n4613 | n4615;
  /*# t80_mcode.vhd:1437:17 */
  assign n4618 = ir == 8'b01100000;
  /*# t80_mcode.vhd:1437:17 */
  assign n4619 = n4616 | n4618;
  /*# t80_mcode.vhd:1437:28 */
  assign n4621 = ir == 8'b01100001;
  /*# t80_mcode.vhd:1437:28 */
  assign n4622 = n4619 | n4621;
  /*# t80_mcode.vhd:1437:39 */
  assign n4624 = ir == 8'b01100010;
  /*# t80_mcode.vhd:1437:39 */
  assign n4625 = n4622 | n4624;
  /*# t80_mcode.vhd:1437:50 */
  assign n4627 = ir == 8'b01100011;
  /*# t80_mcode.vhd:1437:50 */
  assign n4628 = n4625 | n4627;
  /*# t80_mcode.vhd:1437:61 */
  assign n4630 = ir == 8'b01100100;
  /*# t80_mcode.vhd:1437:61 */
  assign n4631 = n4628 | n4630;
  /*# t80_mcode.vhd:1437:72 */
  assign n4633 = ir == 8'b01100101;
  /*# t80_mcode.vhd:1437:72 */
  assign n4634 = n4631 | n4633;
  /*# t80_mcode.vhd:1437:83 */
  assign n4636 = ir == 8'b01100111;
  /*# t80_mcode.vhd:1437:83 */
  assign n4637 = n4634 | n4636;
  /*# t80_mcode.vhd:1438:17 */
  assign n4639 = ir == 8'b01101000;
  /*# t80_mcode.vhd:1438:17 */
  assign n4640 = n4637 | n4639;
  /*# t80_mcode.vhd:1438:28 */
  assign n4642 = ir == 8'b01101001;
  /*# t80_mcode.vhd:1438:28 */
  assign n4643 = n4640 | n4642;
  /*# t80_mcode.vhd:1438:39 */
  assign n4645 = ir == 8'b01101010;
  /*# t80_mcode.vhd:1438:39 */
  assign n4646 = n4643 | n4645;
  /*# t80_mcode.vhd:1438:50 */
  assign n4648 = ir == 8'b01101011;
  /*# t80_mcode.vhd:1438:50 */
  assign n4649 = n4646 | n4648;
  /*# t80_mcode.vhd:1438:61 */
  assign n4651 = ir == 8'b01101100;
  /*# t80_mcode.vhd:1438:61 */
  assign n4652 = n4649 | n4651;
  /*# t80_mcode.vhd:1438:72 */
  assign n4654 = ir == 8'b01101101;
  /*# t80_mcode.vhd:1438:72 */
  assign n4655 = n4652 | n4654;
  /*# t80_mcode.vhd:1438:83 */
  assign n4657 = ir == 8'b01101111;
  /*# t80_mcode.vhd:1438:83 */
  assign n4658 = n4655 | n4657;
  /*# t80_mcode.vhd:1439:17 */
  assign n4660 = ir == 8'b01110000;
  /*# t80_mcode.vhd:1439:17 */
  assign n4661 = n4658 | n4660;
  /*# t80_mcode.vhd:1439:28 */
  assign n4663 = ir == 8'b01110001;
  /*# t80_mcode.vhd:1439:28 */
  assign n4664 = n4661 | n4663;
  /*# t80_mcode.vhd:1439:39 */
  assign n4666 = ir == 8'b01110010;
  /*# t80_mcode.vhd:1439:39 */
  assign n4667 = n4664 | n4666;
  /*# t80_mcode.vhd:1439:50 */
  assign n4669 = ir == 8'b01110011;
  /*# t80_mcode.vhd:1439:50 */
  assign n4670 = n4667 | n4669;
  /*# t80_mcode.vhd:1439:61 */
  assign n4672 = ir == 8'b01110100;
  /*# t80_mcode.vhd:1439:61 */
  assign n4673 = n4670 | n4672;
  /*# t80_mcode.vhd:1439:72 */
  assign n4675 = ir == 8'b01110101;
  /*# t80_mcode.vhd:1439:72 */
  assign n4676 = n4673 | n4675;
  /*# t80_mcode.vhd:1439:83 */
  assign n4678 = ir == 8'b01110111;
  /*# t80_mcode.vhd:1439:83 */
  assign n4679 = n4676 | n4678;
  /*# t80_mcode.vhd:1440:17 */
  assign n4681 = ir == 8'b01111000;
  /*# t80_mcode.vhd:1440:17 */
  assign n4682 = n4679 | n4681;
  /*# t80_mcode.vhd:1440:28 */
  assign n4684 = ir == 8'b01111001;
  /*# t80_mcode.vhd:1440:28 */
  assign n4685 = n4682 | n4684;
  /*# t80_mcode.vhd:1440:39 */
  assign n4687 = ir == 8'b01111010;
  /*# t80_mcode.vhd:1440:39 */
  assign n4688 = n4685 | n4687;
  /*# t80_mcode.vhd:1440:50 */
  assign n4690 = ir == 8'b01111011;
  /*# t80_mcode.vhd:1440:50 */
  assign n4691 = n4688 | n4690;
  /*# t80_mcode.vhd:1440:61 */
  assign n4693 = ir == 8'b01111100;
  /*# t80_mcode.vhd:1440:61 */
  assign n4694 = n4691 | n4693;
  /*# t80_mcode.vhd:1440:72 */
  assign n4696 = ir == 8'b01111101;
  /*# t80_mcode.vhd:1440:72 */
  assign n4697 = n4694 | n4696;
  /*# t80_mcode.vhd:1440:83 */
  assign n4699 = ir == 8'b01111111;
  /*# t80_mcode.vhd:1440:83 */
  assign n4700 = n4697 | n4699;
  /*# t80_mcode.vhd:1463:22 */
  assign n4701 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1464:17 */
  assign n4703 = n4701 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1464:24 */
  assign n4705 = n4701 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1464:24 */
  assign n4706 = n4703 | n4705;
  /*# t80_mcode.vhd:1466:17 */
  assign n4708 = n4701 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1463:17 */
  assign n4709 = {n4708, n4706};
  /*# t80_mcode.vhd:1463:17 */
  always @*
    case (n4709)
      2'b10: n4711 = 3'b100;
      2'b01: n4711 = n2021;
      default: n4711 = n2021;
    endcase
  /*# t80_mcode.vhd:1463:17 */
  always @*
    case (n4709)
      2'b10: n4713 = 4'b1001;
      2'b01: n4713 = n2024;
      default: n4713 = n2024;
    endcase
  /*# t80_mcode.vhd:1463:17 */
  always @*
    case (n4709)
      2'b10: n4716 = 3'b111;
      2'b01: n4716 = 3'b010;
      default: n4716 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1460:13 */
  assign n4718 = ir == 8'b01000110;
  /*# t80_mcode.vhd:1460:28 */
  assign n4720 = ir == 8'b01001110;
  /*# t80_mcode.vhd:1460:28 */
  assign n4721 = n4718 | n4720;
  /*# t80_mcode.vhd:1460:39 */
  assign n4723 = ir == 8'b01010110;
  /*# t80_mcode.vhd:1460:39 */
  assign n4724 = n4721 | n4723;
  /*# t80_mcode.vhd:1460:50 */
  assign n4726 = ir == 8'b01011110;
  /*# t80_mcode.vhd:1460:50 */
  assign n4727 = n4724 | n4726;
  /*# t80_mcode.vhd:1460:61 */
  assign n4729 = ir == 8'b01100110;
  /*# t80_mcode.vhd:1460:61 */
  assign n4730 = n4727 | n4729;
  /*# t80_mcode.vhd:1460:72 */
  assign n4732 = ir == 8'b01101110;
  /*# t80_mcode.vhd:1460:72 */
  assign n4733 = n4730 | n4732;
  /*# t80_mcode.vhd:1460:83 */
  assign n4735 = ir == 8'b01110110;
  /*# t80_mcode.vhd:1460:83 */
  assign n4736 = n4733 | n4735;
  /*# t80_mcode.vhd:1460:94 */
  assign n4738 = ir == 8'b01111110;
  /*# t80_mcode.vhd:1460:94 */
  assign n4739 = n4736 | n4738;
  /*# t80_mcode.vhd:1480:28 */
  assign n4741 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1481:31 */
  assign n4743 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1481:21 */
  assign n4746 = n4743 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1481:21 */
  assign n4748 = n4743 ? 4'b1010 : n2024;
  /*# t80_mcode.vhd:1481:21 */
  assign n4751 = n4743 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1490:26 */
  assign n4752 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1491:21 */
  assign n4754 = n4752 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1491:28 */
  assign n4756 = n4752 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1491:28 */
  assign n4757 = n4754 | n4756;
  /*# t80_mcode.vhd:1493:21 */
  assign n4759 = n4752 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1499:21 */
  assign n4761 = n4752 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1490:21 */
  assign n4762 = {n4761, n4759, n4757};
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4762)
      3'b100: n4764 = n2021;
      3'b010: n4764 = 3'b100;
      3'b001: n4764 = n2021;
      default: n4764 = n2021;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4762)
      3'b100: n4767 = 1'b0;
      3'b010: n4767 = 1'b1;
      3'b001: n4767 = 1'b0;
      default: n4767 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4762)
      3'b100: n4769 = n2024;
      3'b010: n4769 = 4'b1010;
      3'b001: n4769 = n2024;
      default: n4769 = n2024;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4762)
      3'b100: n4772 = 1'b0;
      3'b010: n4772 = 1'b1;
      3'b001: n4772 = 1'b0;
      default: n4772 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4762)
      3'b100: n4776 = 3'b111;
      3'b010: n4776 = 3'b010;
      3'b001: n4776 = 3'b010;
      default: n4776 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1490:21 */
  always @*
    case (n4762)
      3'b100: n4779 = 1'b1;
      3'b010: n4779 = 1'b0;
      3'b001: n4779 = 1'b0;
      default: n4779 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1480:17 */
  assign n4782 = n4741 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1480:17 */
  assign n4783 = n4741 ? n2021 : n4764;
  /*# t80_mcode.vhd:1480:17 */
  assign n4784 = n4741 ? n4746 : n4767;
  /*# t80_mcode.vhd:1480:17 */
  assign n4785 = n4741 ? n4748 : n4769;
  /*# t80_mcode.vhd:1480:17 */
  assign n4786 = n4741 ? n4751 : n4772;
  /*# t80_mcode.vhd:1480:17 */
  assign n4788 = n4741 ? 3'b111 : n4776;
  /*# t80_mcode.vhd:1480:17 */
  assign n4790 = n4741 ? 1'b0 : n4779;
  /*# t80_mcode.vhd:1480:17 */
  assign n4793 = n4741 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1471:13 */
  assign n4795 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1471:28 */
  assign n4797 = ir == 8'b11000001;
  /*# t80_mcode.vhd:1471:28 */
  assign n4798 = n4795 | n4797;
  /*# t80_mcode.vhd:1471:39 */
  assign n4800 = ir == 8'b11000010;
  /*# t80_mcode.vhd:1471:39 */
  assign n4801 = n4798 | n4800;
  /*# t80_mcode.vhd:1471:50 */
  assign n4803 = ir == 8'b11000011;
  /*# t80_mcode.vhd:1471:50 */
  assign n4804 = n4801 | n4803;
  /*# t80_mcode.vhd:1471:61 */
  assign n4806 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1471:61 */
  assign n4807 = n4804 | n4806;
  /*# t80_mcode.vhd:1471:72 */
  assign n4809 = ir == 8'b11000101;
  /*# t80_mcode.vhd:1471:72 */
  assign n4810 = n4807 | n4809;
  /*# t80_mcode.vhd:1471:83 */
  assign n4812 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1471:83 */
  assign n4813 = n4810 | n4812;
  /*# t80_mcode.vhd:1472:17 */
  assign n4815 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1472:17 */
  assign n4816 = n4813 | n4815;
  /*# t80_mcode.vhd:1472:28 */
  assign n4818 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1472:28 */
  assign n4819 = n4816 | n4818;
  /*# t80_mcode.vhd:1472:39 */
  assign n4821 = ir == 8'b11001010;
  /*# t80_mcode.vhd:1472:39 */
  assign n4822 = n4819 | n4821;
  /*# t80_mcode.vhd:1472:50 */
  assign n4824 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1472:50 */
  assign n4825 = n4822 | n4824;
  /*# t80_mcode.vhd:1472:61 */
  assign n4827 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1472:61 */
  assign n4828 = n4825 | n4827;
  /*# t80_mcode.vhd:1472:72 */
  assign n4830 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1472:72 */
  assign n4831 = n4828 | n4830;
  /*# t80_mcode.vhd:1472:83 */
  assign n4833 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1472:83 */
  assign n4834 = n4831 | n4833;
  /*# t80_mcode.vhd:1473:17 */
  assign n4836 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1473:17 */
  assign n4837 = n4834 | n4836;
  /*# t80_mcode.vhd:1473:28 */
  assign n4839 = ir == 8'b11010001;
  /*# t80_mcode.vhd:1473:28 */
  assign n4840 = n4837 | n4839;
  /*# t80_mcode.vhd:1473:39 */
  assign n4842 = ir == 8'b11010010;
  /*# t80_mcode.vhd:1473:39 */
  assign n4843 = n4840 | n4842;
  /*# t80_mcode.vhd:1473:50 */
  assign n4845 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1473:50 */
  assign n4846 = n4843 | n4845;
  /*# t80_mcode.vhd:1473:61 */
  assign n4848 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1473:61 */
  assign n4849 = n4846 | n4848;
  /*# t80_mcode.vhd:1473:72 */
  assign n4851 = ir == 8'b11010101;
  /*# t80_mcode.vhd:1473:72 */
  assign n4852 = n4849 | n4851;
  /*# t80_mcode.vhd:1473:83 */
  assign n4854 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1473:83 */
  assign n4855 = n4852 | n4854;
  /*# t80_mcode.vhd:1474:17 */
  assign n4857 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1474:17 */
  assign n4858 = n4855 | n4857;
  /*# t80_mcode.vhd:1474:28 */
  assign n4860 = ir == 8'b11011001;
  /*# t80_mcode.vhd:1474:28 */
  assign n4861 = n4858 | n4860;
  /*# t80_mcode.vhd:1474:39 */
  assign n4863 = ir == 8'b11011010;
  /*# t80_mcode.vhd:1474:39 */
  assign n4864 = n4861 | n4863;
  /*# t80_mcode.vhd:1474:50 */
  assign n4866 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1474:50 */
  assign n4867 = n4864 | n4866;
  /*# t80_mcode.vhd:1474:61 */
  assign n4869 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1474:61 */
  assign n4870 = n4867 | n4869;
  /*# t80_mcode.vhd:1474:72 */
  assign n4872 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1474:72 */
  assign n4873 = n4870 | n4872;
  /*# t80_mcode.vhd:1474:83 */
  assign n4875 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1474:83 */
  assign n4876 = n4873 | n4875;
  /*# t80_mcode.vhd:1475:17 */
  assign n4878 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1475:17 */
  assign n4879 = n4876 | n4878;
  /*# t80_mcode.vhd:1475:28 */
  assign n4881 = ir == 8'b11100001;
  /*# t80_mcode.vhd:1475:28 */
  assign n4882 = n4879 | n4881;
  /*# t80_mcode.vhd:1475:39 */
  assign n4884 = ir == 8'b11100010;
  /*# t80_mcode.vhd:1475:39 */
  assign n4885 = n4882 | n4884;
  /*# t80_mcode.vhd:1475:50 */
  assign n4887 = ir == 8'b11100011;
  /*# t80_mcode.vhd:1475:50 */
  assign n4888 = n4885 | n4887;
  /*# t80_mcode.vhd:1475:61 */
  assign n4890 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1475:61 */
  assign n4891 = n4888 | n4890;
  /*# t80_mcode.vhd:1475:72 */
  assign n4893 = ir == 8'b11100101;
  /*# t80_mcode.vhd:1475:72 */
  assign n4894 = n4891 | n4893;
  /*# t80_mcode.vhd:1475:83 */
  assign n4896 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1475:83 */
  assign n4897 = n4894 | n4896;
  /*# t80_mcode.vhd:1476:17 */
  assign n4899 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1476:17 */
  assign n4900 = n4897 | n4899;
  /*# t80_mcode.vhd:1476:28 */
  assign n4902 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1476:28 */
  assign n4903 = n4900 | n4902;
  /*# t80_mcode.vhd:1476:39 */
  assign n4905 = ir == 8'b11101010;
  /*# t80_mcode.vhd:1476:39 */
  assign n4906 = n4903 | n4905;
  /*# t80_mcode.vhd:1476:50 */
  assign n4908 = ir == 8'b11101011;
  /*# t80_mcode.vhd:1476:50 */
  assign n4909 = n4906 | n4908;
  /*# t80_mcode.vhd:1476:61 */
  assign n4911 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1476:61 */
  assign n4912 = n4909 | n4911;
  /*# t80_mcode.vhd:1476:72 */
  assign n4914 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1476:72 */
  assign n4915 = n4912 | n4914;
  /*# t80_mcode.vhd:1476:83 */
  assign n4917 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1476:83 */
  assign n4918 = n4915 | n4917;
  /*# t80_mcode.vhd:1477:17 */
  assign n4920 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1477:17 */
  assign n4921 = n4918 | n4920;
  /*# t80_mcode.vhd:1477:28 */
  assign n4923 = ir == 8'b11110001;
  /*# t80_mcode.vhd:1477:28 */
  assign n4924 = n4921 | n4923;
  /*# t80_mcode.vhd:1477:39 */
  assign n4926 = ir == 8'b11110010;
  /*# t80_mcode.vhd:1477:39 */
  assign n4927 = n4924 | n4926;
  /*# t80_mcode.vhd:1477:50 */
  assign n4929 = ir == 8'b11110011;
  /*# t80_mcode.vhd:1477:50 */
  assign n4930 = n4927 | n4929;
  /*# t80_mcode.vhd:1477:61 */
  assign n4932 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1477:61 */
  assign n4933 = n4930 | n4932;
  /*# t80_mcode.vhd:1477:72 */
  assign n4935 = ir == 8'b11110101;
  /*# t80_mcode.vhd:1477:72 */
  assign n4936 = n4933 | n4935;
  /*# t80_mcode.vhd:1477:83 */
  assign n4938 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1477:83 */
  assign n4939 = n4936 | n4938;
  /*# t80_mcode.vhd:1478:17 */
  assign n4941 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1478:17 */
  assign n4942 = n4939 | n4941;
  /*# t80_mcode.vhd:1478:28 */
  assign n4944 = ir == 8'b11111001;
  /*# t80_mcode.vhd:1478:28 */
  assign n4945 = n4942 | n4944;
  /*# t80_mcode.vhd:1478:39 */
  assign n4947 = ir == 8'b11111010;
  /*# t80_mcode.vhd:1478:39 */
  assign n4948 = n4945 | n4947;
  /*# t80_mcode.vhd:1478:50 */
  assign n4950 = ir == 8'b11111011;
  /*# t80_mcode.vhd:1478:50 */
  assign n4951 = n4948 | n4950;
  /*# t80_mcode.vhd:1478:61 */
  assign n4953 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1478:61 */
  assign n4954 = n4951 | n4953;
  /*# t80_mcode.vhd:1478:72 */
  assign n4956 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1478:72 */
  assign n4957 = n4954 | n4956;
  /*# t80_mcode.vhd:1478:83 */
  assign n4959 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1478:83 */
  assign n4960 = n4957 | n4959;
  /*# t80_mcode.vhd:1507:22 */
  assign n4961 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1508:17 */
  assign n4963 = n4961 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1508:24 */
  assign n4965 = n4961 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1508:24 */
  assign n4966 = n4963 | n4965;
  /*# t80_mcode.vhd:1510:17 */
  assign n4968 = n4961 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1516:17 */
  assign n4970 = n4961 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1507:17 */
  assign n4971 = {n4970, n4968, n4966};
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n4971)
      3'b100: n4973 = n2021;
      3'b010: n4973 = 3'b100;
      3'b001: n4973 = n2021;
      default: n4973 = n2021;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n4971)
      3'b100: n4976 = 1'b0;
      3'b010: n4976 = 1'b1;
      3'b001: n4976 = 1'b0;
      default: n4976 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n4971)
      3'b100: n4978 = n2024;
      3'b010: n4978 = 4'b1010;
      3'b001: n4978 = n2024;
      default: n4978 = n2024;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n4971)
      3'b100: n4981 = 1'b0;
      3'b010: n4981 = 1'b1;
      3'b001: n4981 = 1'b0;
      default: n4981 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n4971)
      3'b100: n4985 = 3'b111;
      3'b010: n4985 = 3'b010;
      3'b001: n4985 = 3'b010;
      default: n4985 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1507:17 */
  always @*
    case (n4971)
      3'b100: n4988 = 1'b1;
      3'b010: n4988 = 1'b0;
      3'b001: n4988 = 1'b0;
      default: n4988 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1504:13 */
  assign n4990 = ir == 8'b11000110;
  /*# t80_mcode.vhd:1504:28 */
  assign n4992 = ir == 8'b11001110;
  /*# t80_mcode.vhd:1504:28 */
  assign n4993 = n4990 | n4992;
  /*# t80_mcode.vhd:1504:39 */
  assign n4995 = ir == 8'b11010110;
  /*# t80_mcode.vhd:1504:39 */
  assign n4996 = n4993 | n4995;
  /*# t80_mcode.vhd:1504:50 */
  assign n4998 = ir == 8'b11011110;
  /*# t80_mcode.vhd:1504:50 */
  assign n4999 = n4996 | n4998;
  /*# t80_mcode.vhd:1504:61 */
  assign n5001 = ir == 8'b11100110;
  /*# t80_mcode.vhd:1504:61 */
  assign n5002 = n4999 | n5001;
  /*# t80_mcode.vhd:1504:72 */
  assign n5004 = ir == 8'b11101110;
  /*# t80_mcode.vhd:1504:72 */
  assign n5005 = n5002 | n5004;
  /*# t80_mcode.vhd:1504:83 */
  assign n5007 = ir == 8'b11110110;
  /*# t80_mcode.vhd:1504:83 */
  assign n5008 = n5005 | n5007;
  /*# t80_mcode.vhd:1504:94 */
  assign n5010 = ir == 8'b11111110;
  /*# t80_mcode.vhd:1504:94 */
  assign n5011 = n5008 | n5010;
  /*# t80_mcode.vhd:1529:28 */
  assign n5013 = xy_state == 2'b00;
  /*# t80_mcode.vhd:1530:31 */
  assign n5015 = mcycle == 3'b001;
  /*# t80_mcode.vhd:1530:21 */
  assign n5018 = n5015 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1530:21 */
  assign n5020 = n5015 ? 4'b1011 : n2024;
  /*# t80_mcode.vhd:1530:21 */
  assign n5023 = n5015 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1539:26 */
  assign n5024 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1540:21 */
  assign n5026 = n5024 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1540:28 */
  assign n5028 = n5024 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1540:28 */
  assign n5029 = n5026 | n5028;
  /*# t80_mcode.vhd:1542:21 */
  assign n5031 = n5024 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1548:21 */
  assign n5033 = n5024 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1539:21 */
  assign n5034 = {n5033, n5031, n5029};
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5034)
      3'b100: n5036 = n2021;
      3'b010: n5036 = 3'b100;
      3'b001: n5036 = n2021;
      default: n5036 = n2021;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5034)
      3'b100: n5039 = 1'b0;
      3'b010: n5039 = 1'b1;
      3'b001: n5039 = 1'b0;
      default: n5039 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5034)
      3'b100: n5041 = n2024;
      3'b010: n5041 = 4'b1011;
      3'b001: n5041 = n2024;
      default: n5041 = n2024;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5034)
      3'b100: n5044 = 1'b0;
      3'b010: n5044 = 1'b1;
      3'b001: n5044 = 1'b0;
      default: n5044 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5034)
      3'b100: n5048 = 3'b111;
      3'b010: n5048 = 3'b010;
      3'b001: n5048 = 3'b010;
      default: n5048 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1539:21 */
  always @*
    case (n5034)
      3'b100: n5051 = 1'b1;
      3'b010: n5051 = 1'b0;
      3'b001: n5051 = 1'b0;
      default: n5051 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1529:17 */
  assign n5054 = n5013 ? 3'b001 : 3'b011;
  /*# t80_mcode.vhd:1529:17 */
  assign n5055 = n5013 ? n2021 : n5036;
  /*# t80_mcode.vhd:1529:17 */
  assign n5056 = n5013 ? n5018 : n5039;
  /*# t80_mcode.vhd:1529:17 */
  assign n5057 = n5013 ? n5020 : n5041;
  /*# t80_mcode.vhd:1529:17 */
  assign n5058 = n5013 ? n5023 : n5044;
  /*# t80_mcode.vhd:1529:17 */
  assign n5060 = n5013 ? 3'b111 : n5048;
  /*# t80_mcode.vhd:1529:17 */
  assign n5062 = n5013 ? 1'b0 : n5051;
  /*# t80_mcode.vhd:1529:17 */
  assign n5065 = n5013 ? 1'b0 : 1'b1;
  /*# t80_mcode.vhd:1520:13 */
  assign n5067 = ir == 8'b10000000;
  /*# t80_mcode.vhd:1520:28 */
  assign n5069 = ir == 8'b10000001;
  /*# t80_mcode.vhd:1520:28 */
  assign n5070 = n5067 | n5069;
  /*# t80_mcode.vhd:1520:39 */
  assign n5072 = ir == 8'b10000010;
  /*# t80_mcode.vhd:1520:39 */
  assign n5073 = n5070 | n5072;
  /*# t80_mcode.vhd:1520:50 */
  assign n5075 = ir == 8'b10000011;
  /*# t80_mcode.vhd:1520:50 */
  assign n5076 = n5073 | n5075;
  /*# t80_mcode.vhd:1520:61 */
  assign n5078 = ir == 8'b10000100;
  /*# t80_mcode.vhd:1520:61 */
  assign n5079 = n5076 | n5078;
  /*# t80_mcode.vhd:1520:72 */
  assign n5081 = ir == 8'b10000101;
  /*# t80_mcode.vhd:1520:72 */
  assign n5082 = n5079 | n5081;
  /*# t80_mcode.vhd:1520:83 */
  assign n5084 = ir == 8'b10000111;
  /*# t80_mcode.vhd:1520:83 */
  assign n5085 = n5082 | n5084;
  /*# t80_mcode.vhd:1521:17 */
  assign n5087 = ir == 8'b10001000;
  /*# t80_mcode.vhd:1521:17 */
  assign n5088 = n5085 | n5087;
  /*# t80_mcode.vhd:1521:28 */
  assign n5090 = ir == 8'b10001001;
  /*# t80_mcode.vhd:1521:28 */
  assign n5091 = n5088 | n5090;
  /*# t80_mcode.vhd:1521:39 */
  assign n5093 = ir == 8'b10001010;
  /*# t80_mcode.vhd:1521:39 */
  assign n5094 = n5091 | n5093;
  /*# t80_mcode.vhd:1521:50 */
  assign n5096 = ir == 8'b10001011;
  /*# t80_mcode.vhd:1521:50 */
  assign n5097 = n5094 | n5096;
  /*# t80_mcode.vhd:1521:61 */
  assign n5099 = ir == 8'b10001100;
  /*# t80_mcode.vhd:1521:61 */
  assign n5100 = n5097 | n5099;
  /*# t80_mcode.vhd:1521:72 */
  assign n5102 = ir == 8'b10001101;
  /*# t80_mcode.vhd:1521:72 */
  assign n5103 = n5100 | n5102;
  /*# t80_mcode.vhd:1521:83 */
  assign n5105 = ir == 8'b10001111;
  /*# t80_mcode.vhd:1521:83 */
  assign n5106 = n5103 | n5105;
  /*# t80_mcode.vhd:1522:17 */
  assign n5108 = ir == 8'b10010000;
  /*# t80_mcode.vhd:1522:17 */
  assign n5109 = n5106 | n5108;
  /*# t80_mcode.vhd:1522:28 */
  assign n5111 = ir == 8'b10010001;
  /*# t80_mcode.vhd:1522:28 */
  assign n5112 = n5109 | n5111;
  /*# t80_mcode.vhd:1522:39 */
  assign n5114 = ir == 8'b10010010;
  /*# t80_mcode.vhd:1522:39 */
  assign n5115 = n5112 | n5114;
  /*# t80_mcode.vhd:1522:50 */
  assign n5117 = ir == 8'b10010011;
  /*# t80_mcode.vhd:1522:50 */
  assign n5118 = n5115 | n5117;
  /*# t80_mcode.vhd:1522:61 */
  assign n5120 = ir == 8'b10010100;
  /*# t80_mcode.vhd:1522:61 */
  assign n5121 = n5118 | n5120;
  /*# t80_mcode.vhd:1522:72 */
  assign n5123 = ir == 8'b10010101;
  /*# t80_mcode.vhd:1522:72 */
  assign n5124 = n5121 | n5123;
  /*# t80_mcode.vhd:1522:83 */
  assign n5126 = ir == 8'b10010111;
  /*# t80_mcode.vhd:1522:83 */
  assign n5127 = n5124 | n5126;
  /*# t80_mcode.vhd:1523:17 */
  assign n5129 = ir == 8'b10011000;
  /*# t80_mcode.vhd:1523:17 */
  assign n5130 = n5127 | n5129;
  /*# t80_mcode.vhd:1523:28 */
  assign n5132 = ir == 8'b10011001;
  /*# t80_mcode.vhd:1523:28 */
  assign n5133 = n5130 | n5132;
  /*# t80_mcode.vhd:1523:39 */
  assign n5135 = ir == 8'b10011010;
  /*# t80_mcode.vhd:1523:39 */
  assign n5136 = n5133 | n5135;
  /*# t80_mcode.vhd:1523:50 */
  assign n5138 = ir == 8'b10011011;
  /*# t80_mcode.vhd:1523:50 */
  assign n5139 = n5136 | n5138;
  /*# t80_mcode.vhd:1523:61 */
  assign n5141 = ir == 8'b10011100;
  /*# t80_mcode.vhd:1523:61 */
  assign n5142 = n5139 | n5141;
  /*# t80_mcode.vhd:1523:72 */
  assign n5144 = ir == 8'b10011101;
  /*# t80_mcode.vhd:1523:72 */
  assign n5145 = n5142 | n5144;
  /*# t80_mcode.vhd:1523:83 */
  assign n5147 = ir == 8'b10011111;
  /*# t80_mcode.vhd:1523:83 */
  assign n5148 = n5145 | n5147;
  /*# t80_mcode.vhd:1524:17 */
  assign n5150 = ir == 8'b10100000;
  /*# t80_mcode.vhd:1524:17 */
  assign n5151 = n5148 | n5150;
  /*# t80_mcode.vhd:1524:28 */
  assign n5153 = ir == 8'b10100001;
  /*# t80_mcode.vhd:1524:28 */
  assign n5154 = n5151 | n5153;
  /*# t80_mcode.vhd:1524:39 */
  assign n5156 = ir == 8'b10100010;
  /*# t80_mcode.vhd:1524:39 */
  assign n5157 = n5154 | n5156;
  /*# t80_mcode.vhd:1524:50 */
  assign n5159 = ir == 8'b10100011;
  /*# t80_mcode.vhd:1524:50 */
  assign n5160 = n5157 | n5159;
  /*# t80_mcode.vhd:1524:61 */
  assign n5162 = ir == 8'b10100100;
  /*# t80_mcode.vhd:1524:61 */
  assign n5163 = n5160 | n5162;
  /*# t80_mcode.vhd:1524:72 */
  assign n5165 = ir == 8'b10100101;
  /*# t80_mcode.vhd:1524:72 */
  assign n5166 = n5163 | n5165;
  /*# t80_mcode.vhd:1524:83 */
  assign n5168 = ir == 8'b10100111;
  /*# t80_mcode.vhd:1524:83 */
  assign n5169 = n5166 | n5168;
  /*# t80_mcode.vhd:1525:17 */
  assign n5171 = ir == 8'b10101000;
  /*# t80_mcode.vhd:1525:17 */
  assign n5172 = n5169 | n5171;
  /*# t80_mcode.vhd:1525:28 */
  assign n5174 = ir == 8'b10101001;
  /*# t80_mcode.vhd:1525:28 */
  assign n5175 = n5172 | n5174;
  /*# t80_mcode.vhd:1525:39 */
  assign n5177 = ir == 8'b10101010;
  /*# t80_mcode.vhd:1525:39 */
  assign n5178 = n5175 | n5177;
  /*# t80_mcode.vhd:1525:50 */
  assign n5180 = ir == 8'b10101011;
  /*# t80_mcode.vhd:1525:50 */
  assign n5181 = n5178 | n5180;
  /*# t80_mcode.vhd:1525:61 */
  assign n5183 = ir == 8'b10101100;
  /*# t80_mcode.vhd:1525:61 */
  assign n5184 = n5181 | n5183;
  /*# t80_mcode.vhd:1525:72 */
  assign n5186 = ir == 8'b10101101;
  /*# t80_mcode.vhd:1525:72 */
  assign n5187 = n5184 | n5186;
  /*# t80_mcode.vhd:1525:83 */
  assign n5189 = ir == 8'b10101111;
  /*# t80_mcode.vhd:1525:83 */
  assign n5190 = n5187 | n5189;
  /*# t80_mcode.vhd:1526:17 */
  assign n5192 = ir == 8'b10110000;
  /*# t80_mcode.vhd:1526:17 */
  assign n5193 = n5190 | n5192;
  /*# t80_mcode.vhd:1526:28 */
  assign n5195 = ir == 8'b10110001;
  /*# t80_mcode.vhd:1526:28 */
  assign n5196 = n5193 | n5195;
  /*# t80_mcode.vhd:1526:39 */
  assign n5198 = ir == 8'b10110010;
  /*# t80_mcode.vhd:1526:39 */
  assign n5199 = n5196 | n5198;
  /*# t80_mcode.vhd:1526:50 */
  assign n5201 = ir == 8'b10110011;
  /*# t80_mcode.vhd:1526:50 */
  assign n5202 = n5199 | n5201;
  /*# t80_mcode.vhd:1526:61 */
  assign n5204 = ir == 8'b10110100;
  /*# t80_mcode.vhd:1526:61 */
  assign n5205 = n5202 | n5204;
  /*# t80_mcode.vhd:1526:72 */
  assign n5207 = ir == 8'b10110101;
  /*# t80_mcode.vhd:1526:72 */
  assign n5208 = n5205 | n5207;
  /*# t80_mcode.vhd:1526:83 */
  assign n5210 = ir == 8'b10110111;
  /*# t80_mcode.vhd:1526:83 */
  assign n5211 = n5208 | n5210;
  /*# t80_mcode.vhd:1527:17 */
  assign n5213 = ir == 8'b10111000;
  /*# t80_mcode.vhd:1527:17 */
  assign n5214 = n5211 | n5213;
  /*# t80_mcode.vhd:1527:28 */
  assign n5216 = ir == 8'b10111001;
  /*# t80_mcode.vhd:1527:28 */
  assign n5217 = n5214 | n5216;
  /*# t80_mcode.vhd:1527:39 */
  assign n5219 = ir == 8'b10111010;
  /*# t80_mcode.vhd:1527:39 */
  assign n5220 = n5217 | n5219;
  /*# t80_mcode.vhd:1527:50 */
  assign n5222 = ir == 8'b10111011;
  /*# t80_mcode.vhd:1527:50 */
  assign n5223 = n5220 | n5222;
  /*# t80_mcode.vhd:1527:61 */
  assign n5225 = ir == 8'b10111100;
  /*# t80_mcode.vhd:1527:61 */
  assign n5226 = n5223 | n5225;
  /*# t80_mcode.vhd:1527:72 */
  assign n5228 = ir == 8'b10111101;
  /*# t80_mcode.vhd:1527:72 */
  assign n5229 = n5226 | n5228;
  /*# t80_mcode.vhd:1527:83 */
  assign n5231 = ir == 8'b10111111;
  /*# t80_mcode.vhd:1527:83 */
  assign n5232 = n5229 | n5231;
  /*# t80_mcode.vhd:1557:22 */
  assign n5233 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1558:17 */
  assign n5235 = n5233 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1558:24 */
  assign n5237 = n5233 == 31'b0000000000000000000000000000111;
  /*# t80_mcode.vhd:1558:24 */
  assign n5238 = n5235 | n5237;
  /*# t80_mcode.vhd:1560:17 */
  assign n5240 = n5233 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1566:17 */
  assign n5242 = n5233 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1557:17 */
  assign n5243 = {n5242, n5240, n5238};
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5243)
      3'b100: n5245 = n2021;
      3'b010: n5245 = 3'b100;
      3'b001: n5245 = n2021;
      default: n5245 = n2021;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5243)
      3'b100: n5248 = 1'b0;
      3'b010: n5248 = 1'b1;
      3'b001: n5248 = 1'b0;
      default: n5248 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5243)
      3'b100: n5250 = n2024;
      3'b010: n5250 = 4'b1011;
      3'b001: n5250 = n2024;
      default: n5250 = n2024;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5243)
      3'b100: n5253 = 1'b0;
      3'b010: n5253 = 1'b1;
      3'b001: n5253 = 1'b0;
      default: n5253 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5243)
      3'b100: n5257 = 3'b111;
      3'b010: n5257 = 3'b010;
      3'b001: n5257 = 3'b010;
      default: n5257 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1557:17 */
  always @*
    case (n5243)
      3'b100: n5260 = 1'b1;
      3'b010: n5260 = 1'b0;
      3'b001: n5260 = 1'b0;
      default: n5260 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1554:13 */
  assign n5262 = ir == 8'b10000110;
  /*# t80_mcode.vhd:1554:28 */
  assign n5264 = ir == 8'b10001110;
  /*# t80_mcode.vhd:1554:28 */
  assign n5265 = n5262 | n5264;
  /*# t80_mcode.vhd:1554:39 */
  assign n5267 = ir == 8'b10010110;
  /*# t80_mcode.vhd:1554:39 */
  assign n5268 = n5265 | n5267;
  /*# t80_mcode.vhd:1554:50 */
  assign n5270 = ir == 8'b10011110;
  /*# t80_mcode.vhd:1554:50 */
  assign n5271 = n5268 | n5270;
  /*# t80_mcode.vhd:1554:61 */
  assign n5273 = ir == 8'b10100110;
  /*# t80_mcode.vhd:1554:61 */
  assign n5274 = n5271 | n5273;
  /*# t80_mcode.vhd:1554:72 */
  assign n5276 = ir == 8'b10101110;
  /*# t80_mcode.vhd:1554:72 */
  assign n5277 = n5274 | n5276;
  /*# t80_mcode.vhd:1554:83 */
  assign n5279 = ir == 8'b10110110;
  /*# t80_mcode.vhd:1554:83 */
  assign n5280 = n5277 | n5279;
  /*# t80_mcode.vhd:1554:94 */
  assign n5282 = ir == 8'b10111110;
  /*# t80_mcode.vhd:1554:94 */
  assign n5283 = n5280 | n5282;
  /*# t80_mcode.vhd:1368:13 */
  assign n5284 = {n5283, n5232, n5011, n4960, n4739, n4700, n4498, n4447};
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5284)
      8'b10000000: n5290 = 3'b011;
      8'b01000000: n5290 = n5054;
      8'b00100000: n5290 = 3'b011;
      8'b00010000: n5290 = n4782;
      8'b00001000: n5290 = 3'b010;
      8'b00000100: n5290 = n4525;
      8'b00000010: n5290 = 3'b011;
      8'b00000001: n5290 = n4269;
      default: n5290 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5284)
      8'b10000000: n5292 = n5245;
      8'b01000000: n5292 = n5055;
      8'b00100000: n5292 = n4973;
      8'b00010000: n5292 = n4783;
      8'b00001000: n5292 = n4711;
      8'b00000100: n5292 = n4526;
      8'b00000010: n5292 = n4460;
      8'b00000001: n5292 = n4270;
      default: n5292 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5284)
      8'b10000000: n5295 = n5248;
      8'b01000000: n5295 = n5056;
      8'b00100000: n5295 = n4976;
      8'b00010000: n5295 = n4784;
      8'b00001000: n5295 = 1'b0;
      8'b00000100: n5295 = 1'b0;
      8'b00000010: n5295 = n4463;
      8'b00000001: n5295 = n4271;
      default: n5295 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5284)
      8'b10000000: n5297 = n4226;
      8'b01000000: n5297 = n4226;
      8'b00100000: n5297 = n4226;
      8'b00010000: n5297 = n4226;
      8'b00001000: n5297 = n4226;
      8'b00000100: n5297 = n4504;
      8'b00000010: n5297 = n4226;
      8'b00000001: n5297 = n4226;
      default: n5297 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5284)
      8'b10000000: n5299 = n5250;
      8'b01000000: n5299 = n5057;
      8'b00100000: n5299 = n4978;
      8'b00010000: n5299 = n4785;
      8'b00001000: n5299 = n4713;
      8'b00000100: n5299 = n4528;
      8'b00000010: n5299 = n4465;
      8'b00000001: n5299 = n4272;
      default: n5299 = 4'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5284)
      8'b10000000: n5302 = n5253;
      8'b01000000: n5302 = n5058;
      8'b00100000: n5302 = n4981;
      8'b00010000: n5302 = n4786;
      8'b00001000: n5302 = 1'b0;
      8'b00000100: n5302 = 1'b0;
      8'b00000010: n5302 = n4468;
      8'b00000001: n5302 = n4273;
      default: n5302 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5284)
      8'b10000000: n5304 = n5257;
      8'b01000000: n5304 = n5060;
      8'b00100000: n5304 = n4985;
      8'b00010000: n5304 = n4788;
      8'b00001000: n5304 = n4716;
      8'b00000100: n5304 = n4530;
      8'b00000010: n5304 = n4472;
      8'b00000001: n5304 = n4275;
      default: n5304 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5284)
      8'b10000000: n5307 = n5260;
      8'b01000000: n5307 = n5062;
      8'b00100000: n5307 = n4988;
      8'b00010000: n5307 = n4790;
      8'b00001000: n5307 = 1'b0;
      8'b00000100: n5307 = 1'b0;
      8'b00000010: n5307 = n4475;
      8'b00000001: n5307 = n4277;
      default: n5307 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  always @*
    case (n5284)
      8'b10000000: n5310 = 1'b0;
      8'b01000000: n5310 = n5065;
      8'b00100000: n5310 = 1'b0;
      8'b00010000: n5310 = n4793;
      8'b00001000: n5310 = 1'b0;
      8'b00000100: n5310 = n4533;
      8'b00000010: n5310 = 1'b0;
      8'b00000001: n5310 = n4280;
      default: n5310 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1357:17 */
  assign n5312 = iset == 2'b01;
  /*# t80_mcode.vhd:1581:25 */
  assign n5314 = ir == 8'b00000000;
  /*# t80_mcode.vhd:1581:40 */
  assign n5316 = ir == 8'b00000001;
  /*# t80_mcode.vhd:1581:40 */
  assign n5317 = n5314 | n5316;
  /*# t80_mcode.vhd:1581:51 */
  assign n5319 = ir == 8'b00000010;
  /*# t80_mcode.vhd:1581:51 */
  assign n5320 = n5317 | n5319;
  /*# t80_mcode.vhd:1581:62 */
  assign n5322 = ir == 8'b00000011;
  /*# t80_mcode.vhd:1581:62 */
  assign n5323 = n5320 | n5322;
  /*# t80_mcode.vhd:1581:73 */
  assign n5325 = ir == 8'b00000100;
  /*# t80_mcode.vhd:1581:73 */
  assign n5326 = n5323 | n5325;
  /*# t80_mcode.vhd:1581:84 */
  assign n5328 = ir == 8'b00000101;
  /*# t80_mcode.vhd:1581:84 */
  assign n5329 = n5326 | n5328;
  /*# t80_mcode.vhd:1581:95 */
  assign n5331 = ir == 8'b00000110;
  /*# t80_mcode.vhd:1581:95 */
  assign n5332 = n5329 | n5331;
  /*# t80_mcode.vhd:1581:106 */
  assign n5334 = ir == 8'b00000111;
  /*# t80_mcode.vhd:1581:106 */
  assign n5335 = n5332 | n5334;
  /*# t80_mcode.vhd:1582:33 */
  assign n5337 = ir == 8'b00001000;
  /*# t80_mcode.vhd:1582:33 */
  assign n5338 = n5335 | n5337;
  /*# t80_mcode.vhd:1582:44 */
  assign n5340 = ir == 8'b00001001;
  /*# t80_mcode.vhd:1582:44 */
  assign n5341 = n5338 | n5340;
  /*# t80_mcode.vhd:1582:55 */
  assign n5343 = ir == 8'b00001010;
  /*# t80_mcode.vhd:1582:55 */
  assign n5344 = n5341 | n5343;
  /*# t80_mcode.vhd:1582:66 */
  assign n5346 = ir == 8'b00001011;
  /*# t80_mcode.vhd:1582:66 */
  assign n5347 = n5344 | n5346;
  /*# t80_mcode.vhd:1582:77 */
  assign n5349 = ir == 8'b00001100;
  /*# t80_mcode.vhd:1582:77 */
  assign n5350 = n5347 | n5349;
  /*# t80_mcode.vhd:1582:88 */
  assign n5352 = ir == 8'b00001101;
  /*# t80_mcode.vhd:1582:88 */
  assign n5353 = n5350 | n5352;
  /*# t80_mcode.vhd:1582:99 */
  assign n5355 = ir == 8'b00001110;
  /*# t80_mcode.vhd:1582:99 */
  assign n5356 = n5353 | n5355;
  /*# t80_mcode.vhd:1582:110 */
  assign n5358 = ir == 8'b00001111;
  /*# t80_mcode.vhd:1582:110 */
  assign n5359 = n5356 | n5358;
  /*# t80_mcode.vhd:1583:33 */
  assign n5361 = ir == 8'b00010000;
  /*# t80_mcode.vhd:1583:33 */
  assign n5362 = n5359 | n5361;
  /*# t80_mcode.vhd:1583:44 */
  assign n5364 = ir == 8'b00010001;
  /*# t80_mcode.vhd:1583:44 */
  assign n5365 = n5362 | n5364;
  /*# t80_mcode.vhd:1583:55 */
  assign n5367 = ir == 8'b00010010;
  /*# t80_mcode.vhd:1583:55 */
  assign n5368 = n5365 | n5367;
  /*# t80_mcode.vhd:1583:66 */
  assign n5370 = ir == 8'b00010011;
  /*# t80_mcode.vhd:1583:66 */
  assign n5371 = n5368 | n5370;
  /*# t80_mcode.vhd:1583:77 */
  assign n5373 = ir == 8'b00010100;
  /*# t80_mcode.vhd:1583:77 */
  assign n5374 = n5371 | n5373;
  /*# t80_mcode.vhd:1583:88 */
  assign n5376 = ir == 8'b00010101;
  /*# t80_mcode.vhd:1583:88 */
  assign n5377 = n5374 | n5376;
  /*# t80_mcode.vhd:1583:99 */
  assign n5379 = ir == 8'b00010110;
  /*# t80_mcode.vhd:1583:99 */
  assign n5380 = n5377 | n5379;
  /*# t80_mcode.vhd:1583:110 */
  assign n5382 = ir == 8'b00010111;
  /*# t80_mcode.vhd:1583:110 */
  assign n5383 = n5380 | n5382;
  /*# t80_mcode.vhd:1584:33 */
  assign n5385 = ir == 8'b00011000;
  /*# t80_mcode.vhd:1584:33 */
  assign n5386 = n5383 | n5385;
  /*# t80_mcode.vhd:1584:44 */
  assign n5388 = ir == 8'b00011001;
  /*# t80_mcode.vhd:1584:44 */
  assign n5389 = n5386 | n5388;
  /*# t80_mcode.vhd:1584:55 */
  assign n5391 = ir == 8'b00011010;
  /*# t80_mcode.vhd:1584:55 */
  assign n5392 = n5389 | n5391;
  /*# t80_mcode.vhd:1584:66 */
  assign n5394 = ir == 8'b00011011;
  /*# t80_mcode.vhd:1584:66 */
  assign n5395 = n5392 | n5394;
  /*# t80_mcode.vhd:1584:77 */
  assign n5397 = ir == 8'b00011100;
  /*# t80_mcode.vhd:1584:77 */
  assign n5398 = n5395 | n5397;
  /*# t80_mcode.vhd:1584:88 */
  assign n5400 = ir == 8'b00011101;
  /*# t80_mcode.vhd:1584:88 */
  assign n5401 = n5398 | n5400;
  /*# t80_mcode.vhd:1584:99 */
  assign n5403 = ir == 8'b00011110;
  /*# t80_mcode.vhd:1584:99 */
  assign n5404 = n5401 | n5403;
  /*# t80_mcode.vhd:1584:110 */
  assign n5406 = ir == 8'b00011111;
  /*# t80_mcode.vhd:1584:110 */
  assign n5407 = n5404 | n5406;
  /*# t80_mcode.vhd:1585:33 */
  assign n5409 = ir == 8'b00100000;
  /*# t80_mcode.vhd:1585:33 */
  assign n5410 = n5407 | n5409;
  /*# t80_mcode.vhd:1585:44 */
  assign n5412 = ir == 8'b00100001;
  /*# t80_mcode.vhd:1585:44 */
  assign n5413 = n5410 | n5412;
  /*# t80_mcode.vhd:1585:55 */
  assign n5415 = ir == 8'b00100010;
  /*# t80_mcode.vhd:1585:55 */
  assign n5416 = n5413 | n5415;
  /*# t80_mcode.vhd:1585:66 */
  assign n5418 = ir == 8'b00100011;
  /*# t80_mcode.vhd:1585:66 */
  assign n5419 = n5416 | n5418;
  /*# t80_mcode.vhd:1585:77 */
  assign n5421 = ir == 8'b00100100;
  /*# t80_mcode.vhd:1585:77 */
  assign n5422 = n5419 | n5421;
  /*# t80_mcode.vhd:1585:88 */
  assign n5424 = ir == 8'b00100101;
  /*# t80_mcode.vhd:1585:88 */
  assign n5425 = n5422 | n5424;
  /*# t80_mcode.vhd:1585:99 */
  assign n5427 = ir == 8'b00100110;
  /*# t80_mcode.vhd:1585:99 */
  assign n5428 = n5425 | n5427;
  /*# t80_mcode.vhd:1585:110 */
  assign n5430 = ir == 8'b00100111;
  /*# t80_mcode.vhd:1585:110 */
  assign n5431 = n5428 | n5430;
  /*# t80_mcode.vhd:1586:33 */
  assign n5433 = ir == 8'b00101000;
  /*# t80_mcode.vhd:1586:33 */
  assign n5434 = n5431 | n5433;
  /*# t80_mcode.vhd:1586:44 */
  assign n5436 = ir == 8'b00101001;
  /*# t80_mcode.vhd:1586:44 */
  assign n5437 = n5434 | n5436;
  /*# t80_mcode.vhd:1586:55 */
  assign n5439 = ir == 8'b00101010;
  /*# t80_mcode.vhd:1586:55 */
  assign n5440 = n5437 | n5439;
  /*# t80_mcode.vhd:1586:66 */
  assign n5442 = ir == 8'b00101011;
  /*# t80_mcode.vhd:1586:66 */
  assign n5443 = n5440 | n5442;
  /*# t80_mcode.vhd:1586:77 */
  assign n5445 = ir == 8'b00101100;
  /*# t80_mcode.vhd:1586:77 */
  assign n5446 = n5443 | n5445;
  /*# t80_mcode.vhd:1586:88 */
  assign n5448 = ir == 8'b00101101;
  /*# t80_mcode.vhd:1586:88 */
  assign n5449 = n5446 | n5448;
  /*# t80_mcode.vhd:1586:99 */
  assign n5451 = ir == 8'b00101110;
  /*# t80_mcode.vhd:1586:99 */
  assign n5452 = n5449 | n5451;
  /*# t80_mcode.vhd:1586:110 */
  assign n5454 = ir == 8'b00101111;
  /*# t80_mcode.vhd:1586:110 */
  assign n5455 = n5452 | n5454;
  /*# t80_mcode.vhd:1587:33 */
  assign n5457 = ir == 8'b00110000;
  /*# t80_mcode.vhd:1587:33 */
  assign n5458 = n5455 | n5457;
  /*# t80_mcode.vhd:1587:44 */
  assign n5460 = ir == 8'b00110001;
  /*# t80_mcode.vhd:1587:44 */
  assign n5461 = n5458 | n5460;
  /*# t80_mcode.vhd:1587:55 */
  assign n5463 = ir == 8'b00110010;
  /*# t80_mcode.vhd:1587:55 */
  assign n5464 = n5461 | n5463;
  /*# t80_mcode.vhd:1587:66 */
  assign n5466 = ir == 8'b00110011;
  /*# t80_mcode.vhd:1587:66 */
  assign n5467 = n5464 | n5466;
  /*# t80_mcode.vhd:1587:77 */
  assign n5469 = ir == 8'b00110100;
  /*# t80_mcode.vhd:1587:77 */
  assign n5470 = n5467 | n5469;
  /*# t80_mcode.vhd:1587:88 */
  assign n5472 = ir == 8'b00110101;
  /*# t80_mcode.vhd:1587:88 */
  assign n5473 = n5470 | n5472;
  /*# t80_mcode.vhd:1587:99 */
  assign n5475 = ir == 8'b00110110;
  /*# t80_mcode.vhd:1587:99 */
  assign n5476 = n5473 | n5475;
  /*# t80_mcode.vhd:1587:110 */
  assign n5478 = ir == 8'b00110111;
  /*# t80_mcode.vhd:1587:110 */
  assign n5479 = n5476 | n5478;
  /*# t80_mcode.vhd:1588:33 */
  assign n5481 = ir == 8'b00111000;
  /*# t80_mcode.vhd:1588:33 */
  assign n5482 = n5479 | n5481;
  /*# t80_mcode.vhd:1588:44 */
  assign n5484 = ir == 8'b00111001;
  /*# t80_mcode.vhd:1588:44 */
  assign n5485 = n5482 | n5484;
  /*# t80_mcode.vhd:1588:55 */
  assign n5487 = ir == 8'b00111010;
  /*# t80_mcode.vhd:1588:55 */
  assign n5488 = n5485 | n5487;
  /*# t80_mcode.vhd:1588:66 */
  assign n5490 = ir == 8'b00111011;
  /*# t80_mcode.vhd:1588:66 */
  assign n5491 = n5488 | n5490;
  /*# t80_mcode.vhd:1588:77 */
  assign n5493 = ir == 8'b00111100;
  /*# t80_mcode.vhd:1588:77 */
  assign n5494 = n5491 | n5493;
  /*# t80_mcode.vhd:1588:88 */
  assign n5496 = ir == 8'b00111101;
  /*# t80_mcode.vhd:1588:88 */
  assign n5497 = n5494 | n5496;
  /*# t80_mcode.vhd:1588:99 */
  assign n5499 = ir == 8'b00111110;
  /*# t80_mcode.vhd:1588:99 */
  assign n5500 = n5497 | n5499;
  /*# t80_mcode.vhd:1588:110 */
  assign n5502 = ir == 8'b00111111;
  /*# t80_mcode.vhd:1588:110 */
  assign n5503 = n5500 | n5502;
  /*# t80_mcode.vhd:1591:33 */
  assign n5505 = ir == 8'b10000000;
  /*# t80_mcode.vhd:1591:33 */
  assign n5506 = n5503 | n5505;
  /*# t80_mcode.vhd:1591:44 */
  assign n5508 = ir == 8'b10000001;
  /*# t80_mcode.vhd:1591:44 */
  assign n5509 = n5506 | n5508;
  /*# t80_mcode.vhd:1591:55 */
  assign n5511 = ir == 8'b10000010;
  /*# t80_mcode.vhd:1591:55 */
  assign n5512 = n5509 | n5511;
  /*# t80_mcode.vhd:1591:66 */
  assign n5514 = ir == 8'b10000011;
  /*# t80_mcode.vhd:1591:66 */
  assign n5515 = n5512 | n5514;
  /*# t80_mcode.vhd:1591:77 */
  assign n5517 = ir == 8'b10000100;
  /*# t80_mcode.vhd:1591:77 */
  assign n5518 = n5515 | n5517;
  /*# t80_mcode.vhd:1591:88 */
  assign n5520 = ir == 8'b10000101;
  /*# t80_mcode.vhd:1591:88 */
  assign n5521 = n5518 | n5520;
  /*# t80_mcode.vhd:1591:99 */
  assign n5523 = ir == 8'b10000110;
  /*# t80_mcode.vhd:1591:99 */
  assign n5524 = n5521 | n5523;
  /*# t80_mcode.vhd:1591:110 */
  assign n5526 = ir == 8'b10000111;
  /*# t80_mcode.vhd:1591:110 */
  assign n5527 = n5524 | n5526;
  /*# t80_mcode.vhd:1592:33 */
  assign n5529 = ir == 8'b10001000;
  /*# t80_mcode.vhd:1592:33 */
  assign n5530 = n5527 | n5529;
  /*# t80_mcode.vhd:1592:44 */
  assign n5532 = ir == 8'b10001001;
  /*# t80_mcode.vhd:1592:44 */
  assign n5533 = n5530 | n5532;
  /*# t80_mcode.vhd:1592:55 */
  assign n5535 = ir == 8'b10001010;
  /*# t80_mcode.vhd:1592:55 */
  assign n5536 = n5533 | n5535;
  /*# t80_mcode.vhd:1592:66 */
  assign n5538 = ir == 8'b10001011;
  /*# t80_mcode.vhd:1592:66 */
  assign n5539 = n5536 | n5538;
  /*# t80_mcode.vhd:1592:77 */
  assign n5541 = ir == 8'b10001100;
  /*# t80_mcode.vhd:1592:77 */
  assign n5542 = n5539 | n5541;
  /*# t80_mcode.vhd:1592:88 */
  assign n5544 = ir == 8'b10001101;
  /*# t80_mcode.vhd:1592:88 */
  assign n5545 = n5542 | n5544;
  /*# t80_mcode.vhd:1592:99 */
  assign n5547 = ir == 8'b10001110;
  /*# t80_mcode.vhd:1592:99 */
  assign n5548 = n5545 | n5547;
  /*# t80_mcode.vhd:1592:110 */
  assign n5550 = ir == 8'b10001111;
  /*# t80_mcode.vhd:1592:110 */
  assign n5551 = n5548 | n5550;
  /*# t80_mcode.vhd:1593:33 */
  assign n5553 = ir == 8'b10010000;
  /*# t80_mcode.vhd:1593:33 */
  assign n5554 = n5551 | n5553;
  /*# t80_mcode.vhd:1593:44 */
  assign n5556 = ir == 8'b10010001;
  /*# t80_mcode.vhd:1593:44 */
  assign n5557 = n5554 | n5556;
  /*# t80_mcode.vhd:1593:55 */
  assign n5559 = ir == 8'b10010010;
  /*# t80_mcode.vhd:1593:55 */
  assign n5560 = n5557 | n5559;
  /*# t80_mcode.vhd:1593:66 */
  assign n5562 = ir == 8'b10010011;
  /*# t80_mcode.vhd:1593:66 */
  assign n5563 = n5560 | n5562;
  /*# t80_mcode.vhd:1593:77 */
  assign n5565 = ir == 8'b10010100;
  /*# t80_mcode.vhd:1593:77 */
  assign n5566 = n5563 | n5565;
  /*# t80_mcode.vhd:1593:88 */
  assign n5568 = ir == 8'b10010101;
  /*# t80_mcode.vhd:1593:88 */
  assign n5569 = n5566 | n5568;
  /*# t80_mcode.vhd:1593:99 */
  assign n5571 = ir == 8'b10010110;
  /*# t80_mcode.vhd:1593:99 */
  assign n5572 = n5569 | n5571;
  /*# t80_mcode.vhd:1593:110 */
  assign n5574 = ir == 8'b10010111;
  /*# t80_mcode.vhd:1593:110 */
  assign n5575 = n5572 | n5574;
  /*# t80_mcode.vhd:1594:33 */
  assign n5577 = ir == 8'b10011000;
  /*# t80_mcode.vhd:1594:33 */
  assign n5578 = n5575 | n5577;
  /*# t80_mcode.vhd:1594:44 */
  assign n5580 = ir == 8'b10011001;
  /*# t80_mcode.vhd:1594:44 */
  assign n5581 = n5578 | n5580;
  /*# t80_mcode.vhd:1594:55 */
  assign n5583 = ir == 8'b10011010;
  /*# t80_mcode.vhd:1594:55 */
  assign n5584 = n5581 | n5583;
  /*# t80_mcode.vhd:1594:66 */
  assign n5586 = ir == 8'b10011011;
  /*# t80_mcode.vhd:1594:66 */
  assign n5587 = n5584 | n5586;
  /*# t80_mcode.vhd:1594:77 */
  assign n5589 = ir == 8'b10011100;
  /*# t80_mcode.vhd:1594:77 */
  assign n5590 = n5587 | n5589;
  /*# t80_mcode.vhd:1594:88 */
  assign n5592 = ir == 8'b10011101;
  /*# t80_mcode.vhd:1594:88 */
  assign n5593 = n5590 | n5592;
  /*# t80_mcode.vhd:1594:99 */
  assign n5595 = ir == 8'b10011110;
  /*# t80_mcode.vhd:1594:99 */
  assign n5596 = n5593 | n5595;
  /*# t80_mcode.vhd:1594:110 */
  assign n5598 = ir == 8'b10011111;
  /*# t80_mcode.vhd:1594:110 */
  assign n5599 = n5596 | n5598;
  /*# t80_mcode.vhd:1595:33 */
  assign n5601 = ir == 8'b10100100;
  /*# t80_mcode.vhd:1595:33 */
  assign n5602 = n5599 | n5601;
  /*# t80_mcode.vhd:1595:88 */
  assign n5604 = ir == 8'b10100101;
  /*# t80_mcode.vhd:1595:88 */
  assign n5605 = n5602 | n5604;
  /*# t80_mcode.vhd:1595:99 */
  assign n5607 = ir == 8'b10100110;
  /*# t80_mcode.vhd:1595:99 */
  assign n5608 = n5605 | n5607;
  /*# t80_mcode.vhd:1595:110 */
  assign n5610 = ir == 8'b10100111;
  /*# t80_mcode.vhd:1595:110 */
  assign n5611 = n5608 | n5610;
  /*# t80_mcode.vhd:1596:33 */
  assign n5613 = ir == 8'b10101100;
  /*# t80_mcode.vhd:1596:33 */
  assign n5614 = n5611 | n5613;
  /*# t80_mcode.vhd:1596:88 */
  assign n5616 = ir == 8'b10101101;
  /*# t80_mcode.vhd:1596:88 */
  assign n5617 = n5614 | n5616;
  /*# t80_mcode.vhd:1596:99 */
  assign n5619 = ir == 8'b10101110;
  /*# t80_mcode.vhd:1596:99 */
  assign n5620 = n5617 | n5619;
  /*# t80_mcode.vhd:1596:110 */
  assign n5622 = ir == 8'b10101111;
  /*# t80_mcode.vhd:1596:110 */
  assign n5623 = n5620 | n5622;
  /*# t80_mcode.vhd:1597:33 */
  assign n5625 = ir == 8'b10110100;
  /*# t80_mcode.vhd:1597:33 */
  assign n5626 = n5623 | n5625;
  /*# t80_mcode.vhd:1597:88 */
  assign n5628 = ir == 8'b10110101;
  /*# t80_mcode.vhd:1597:88 */
  assign n5629 = n5626 | n5628;
  /*# t80_mcode.vhd:1597:99 */
  assign n5631 = ir == 8'b10110110;
  /*# t80_mcode.vhd:1597:99 */
  assign n5632 = n5629 | n5631;
  /*# t80_mcode.vhd:1597:110 */
  assign n5634 = ir == 8'b10110111;
  /*# t80_mcode.vhd:1597:110 */
  assign n5635 = n5632 | n5634;
  /*# t80_mcode.vhd:1598:33 */
  assign n5637 = ir == 8'b10111100;
  /*# t80_mcode.vhd:1598:33 */
  assign n5638 = n5635 | n5637;
  /*# t80_mcode.vhd:1598:88 */
  assign n5640 = ir == 8'b10111101;
  /*# t80_mcode.vhd:1598:88 */
  assign n5641 = n5638 | n5640;
  /*# t80_mcode.vhd:1598:99 */
  assign n5643 = ir == 8'b10111110;
  /*# t80_mcode.vhd:1598:99 */
  assign n5644 = n5641 | n5643;
  /*# t80_mcode.vhd:1598:110 */
  assign n5646 = ir == 8'b10111111;
  /*# t80_mcode.vhd:1598:110 */
  assign n5647 = n5644 | n5646;
  /*# t80_mcode.vhd:1599:33 */
  assign n5649 = ir == 8'b11000000;
  /*# t80_mcode.vhd:1599:33 */
  assign n5650 = n5647 | n5649;
  /*# t80_mcode.vhd:1599:44 */
  assign n5652 = ir == 8'b11000010;
  /*# t80_mcode.vhd:1599:44 */
  assign n5653 = n5650 | n5652;
  /*# t80_mcode.vhd:1599:66 */
  assign n5655 = ir == 8'b11000100;
  /*# t80_mcode.vhd:1599:66 */
  assign n5656 = n5653 | n5655;
  /*# t80_mcode.vhd:1599:88 */
  assign n5658 = ir == 8'b11000101;
  /*# t80_mcode.vhd:1599:88 */
  assign n5659 = n5656 | n5658;
  /*# t80_mcode.vhd:1599:99 */
  assign n5661 = ir == 8'b11000110;
  /*# t80_mcode.vhd:1599:99 */
  assign n5662 = n5659 | n5661;
  /*# t80_mcode.vhd:1599:110 */
  assign n5664 = ir == 8'b11000111;
  /*# t80_mcode.vhd:1599:110 */
  assign n5665 = n5662 | n5664;
  /*# t80_mcode.vhd:1600:33 */
  assign n5667 = ir == 8'b11001000;
  /*# t80_mcode.vhd:1600:33 */
  assign n5668 = n5665 | n5667;
  /*# t80_mcode.vhd:1600:44 */
  assign n5670 = ir == 8'b11001010;
  /*# t80_mcode.vhd:1600:44 */
  assign n5671 = n5668 | n5670;
  /*# t80_mcode.vhd:1600:66 */
  assign n5673 = ir == 8'b11001011;
  /*# t80_mcode.vhd:1600:66 */
  assign n5674 = n5671 | n5673;
  /*# t80_mcode.vhd:1600:77 */
  assign n5676 = ir == 8'b11001100;
  /*# t80_mcode.vhd:1600:77 */
  assign n5677 = n5674 | n5676;
  /*# t80_mcode.vhd:1600:88 */
  assign n5679 = ir == 8'b11001101;
  /*# t80_mcode.vhd:1600:88 */
  assign n5680 = n5677 | n5679;
  /*# t80_mcode.vhd:1600:99 */
  assign n5682 = ir == 8'b11001110;
  /*# t80_mcode.vhd:1600:99 */
  assign n5683 = n5680 | n5682;
  /*# t80_mcode.vhd:1600:110 */
  assign n5685 = ir == 8'b11001111;
  /*# t80_mcode.vhd:1600:110 */
  assign n5686 = n5683 | n5685;
  /*# t80_mcode.vhd:1601:33 */
  assign n5688 = ir == 8'b11010000;
  /*# t80_mcode.vhd:1601:33 */
  assign n5689 = n5686 | n5688;
  /*# t80_mcode.vhd:1601:44 */
  assign n5691 = ir == 8'b11010010;
  /*# t80_mcode.vhd:1601:44 */
  assign n5692 = n5689 | n5691;
  /*# t80_mcode.vhd:1601:66 */
  assign n5694 = ir == 8'b11010011;
  /*# t80_mcode.vhd:1601:66 */
  assign n5695 = n5692 | n5694;
  /*# t80_mcode.vhd:1601:77 */
  assign n5697 = ir == 8'b11010100;
  /*# t80_mcode.vhd:1601:77 */
  assign n5698 = n5695 | n5697;
  /*# t80_mcode.vhd:1601:88 */
  assign n5700 = ir == 8'b11010101;
  /*# t80_mcode.vhd:1601:88 */
  assign n5701 = n5698 | n5700;
  /*# t80_mcode.vhd:1601:99 */
  assign n5703 = ir == 8'b11010110;
  /*# t80_mcode.vhd:1601:99 */
  assign n5704 = n5701 | n5703;
  /*# t80_mcode.vhd:1601:110 */
  assign n5706 = ir == 8'b11010111;
  /*# t80_mcode.vhd:1601:110 */
  assign n5707 = n5704 | n5706;
  /*# t80_mcode.vhd:1602:33 */
  assign n5709 = ir == 8'b11011000;
  /*# t80_mcode.vhd:1602:33 */
  assign n5710 = n5707 | n5709;
  /*# t80_mcode.vhd:1602:44 */
  assign n5712 = ir == 8'b11011010;
  /*# t80_mcode.vhd:1602:44 */
  assign n5713 = n5710 | n5712;
  /*# t80_mcode.vhd:1602:66 */
  assign n5715 = ir == 8'b11011011;
  /*# t80_mcode.vhd:1602:66 */
  assign n5716 = n5713 | n5715;
  /*# t80_mcode.vhd:1602:77 */
  assign n5718 = ir == 8'b11011100;
  /*# t80_mcode.vhd:1602:77 */
  assign n5719 = n5716 | n5718;
  /*# t80_mcode.vhd:1602:88 */
  assign n5721 = ir == 8'b11011101;
  /*# t80_mcode.vhd:1602:88 */
  assign n5722 = n5719 | n5721;
  /*# t80_mcode.vhd:1602:99 */
  assign n5724 = ir == 8'b11011110;
  /*# t80_mcode.vhd:1602:99 */
  assign n5725 = n5722 | n5724;
  /*# t80_mcode.vhd:1602:110 */
  assign n5727 = ir == 8'b11011111;
  /*# t80_mcode.vhd:1602:110 */
  assign n5728 = n5725 | n5727;
  /*# t80_mcode.vhd:1603:33 */
  assign n5730 = ir == 8'b11100000;
  /*# t80_mcode.vhd:1603:33 */
  assign n5731 = n5728 | n5730;
  /*# t80_mcode.vhd:1603:44 */
  assign n5733 = ir == 8'b11100001;
  /*# t80_mcode.vhd:1603:44 */
  assign n5734 = n5731 | n5733;
  /*# t80_mcode.vhd:1603:55 */
  assign n5736 = ir == 8'b11100010;
  /*# t80_mcode.vhd:1603:55 */
  assign n5737 = n5734 | n5736;
  /*# t80_mcode.vhd:1603:66 */
  assign n5739 = ir == 8'b11100011;
  /*# t80_mcode.vhd:1603:66 */
  assign n5740 = n5737 | n5739;
  /*# t80_mcode.vhd:1603:77 */
  assign n5742 = ir == 8'b11100100;
  /*# t80_mcode.vhd:1603:77 */
  assign n5743 = n5740 | n5742;
  /*# t80_mcode.vhd:1603:88 */
  assign n5745 = ir == 8'b11100101;
  /*# t80_mcode.vhd:1603:88 */
  assign n5746 = n5743 | n5745;
  /*# t80_mcode.vhd:1603:99 */
  assign n5748 = ir == 8'b11100110;
  /*# t80_mcode.vhd:1603:99 */
  assign n5749 = n5746 | n5748;
  /*# t80_mcode.vhd:1603:110 */
  assign n5751 = ir == 8'b11100111;
  /*# t80_mcode.vhd:1603:110 */
  assign n5752 = n5749 | n5751;
  /*# t80_mcode.vhd:1604:33 */
  assign n5754 = ir == 8'b11101000;
  /*# t80_mcode.vhd:1604:33 */
  assign n5755 = n5752 | n5754;
  /*# t80_mcode.vhd:1604:44 */
  assign n5757 = ir == 8'b11101001;
  /*# t80_mcode.vhd:1604:44 */
  assign n5758 = n5755 | n5757;
  /*# t80_mcode.vhd:1604:55 */
  assign n5760 = ir == 8'b11101010;
  /*# t80_mcode.vhd:1604:55 */
  assign n5761 = n5758 | n5760;
  /*# t80_mcode.vhd:1604:66 */
  assign n5763 = ir == 8'b11101011;
  /*# t80_mcode.vhd:1604:66 */
  assign n5764 = n5761 | n5763;
  /*# t80_mcode.vhd:1604:77 */
  assign n5766 = ir == 8'b11101100;
  /*# t80_mcode.vhd:1604:77 */
  assign n5767 = n5764 | n5766;
  /*# t80_mcode.vhd:1604:88 */
  assign n5769 = ir == 8'b11101101;
  /*# t80_mcode.vhd:1604:88 */
  assign n5770 = n5767 | n5769;
  /*# t80_mcode.vhd:1604:99 */
  assign n5772 = ir == 8'b11101110;
  /*# t80_mcode.vhd:1604:99 */
  assign n5773 = n5770 | n5772;
  /*# t80_mcode.vhd:1604:110 */
  assign n5775 = ir == 8'b11101111;
  /*# t80_mcode.vhd:1604:110 */
  assign n5776 = n5773 | n5775;
  /*# t80_mcode.vhd:1605:33 */
  assign n5778 = ir == 8'b11110000;
  /*# t80_mcode.vhd:1605:33 */
  assign n5779 = n5776 | n5778;
  /*# t80_mcode.vhd:1605:44 */
  assign n5781 = ir == 8'b11110001;
  /*# t80_mcode.vhd:1605:44 */
  assign n5782 = n5779 | n5781;
  /*# t80_mcode.vhd:1605:55 */
  assign n5784 = ir == 8'b11110010;
  /*# t80_mcode.vhd:1605:55 */
  assign n5785 = n5782 | n5784;
  /*# t80_mcode.vhd:1605:66 */
  assign n5787 = ir == 8'b11110100;
  /*# t80_mcode.vhd:1605:66 */
  assign n5788 = n5785 | n5787;
  /*# t80_mcode.vhd:1605:88 */
  assign n5790 = ir == 8'b11110101;
  /*# t80_mcode.vhd:1605:88 */
  assign n5791 = n5788 | n5790;
  /*# t80_mcode.vhd:1605:99 */
  assign n5793 = ir == 8'b11110110;
  /*# t80_mcode.vhd:1605:99 */
  assign n5794 = n5791 | n5793;
  /*# t80_mcode.vhd:1605:110 */
  assign n5796 = ir == 8'b11110111;
  /*# t80_mcode.vhd:1605:110 */
  assign n5797 = n5794 | n5796;
  /*# t80_mcode.vhd:1606:33 */
  assign n5799 = ir == 8'b11111000;
  /*# t80_mcode.vhd:1606:33 */
  assign n5800 = n5797 | n5799;
  /*# t80_mcode.vhd:1606:44 */
  assign n5802 = ir == 8'b11111001;
  /*# t80_mcode.vhd:1606:44 */
  assign n5803 = n5800 | n5802;
  /*# t80_mcode.vhd:1606:55 */
  assign n5805 = ir == 8'b11111010;
  /*# t80_mcode.vhd:1606:55 */
  assign n5806 = n5803 | n5805;
  /*# t80_mcode.vhd:1606:66 */
  assign n5808 = ir == 8'b11111011;
  /*# t80_mcode.vhd:1606:66 */
  assign n5809 = n5806 | n5808;
  /*# t80_mcode.vhd:1606:77 */
  assign n5811 = ir == 8'b11111100;
  /*# t80_mcode.vhd:1606:77 */
  assign n5812 = n5809 | n5811;
  /*# t80_mcode.vhd:1606:88 */
  assign n5814 = ir == 8'b11111101;
  /*# t80_mcode.vhd:1606:88 */
  assign n5815 = n5812 | n5814;
  /*# t80_mcode.vhd:1606:99 */
  assign n5817 = ir == 8'b11111110;
  /*# t80_mcode.vhd:1606:99 */
  assign n5818 = n5815 | n5817;
  /*# t80_mcode.vhd:1606:110 */
  assign n5820 = ir == 8'b11111111;
  /*# t80_mcode.vhd:1606:110 */
  assign n5821 = n5818 | n5820;
  /*# t80_mcode.vhd:1608:25 */
  assign n5823 = ir == 8'b01110111;
  /*# t80_mcode.vhd:1608:40 */
  assign n5825 = ir == 8'b01111111;
  /*# t80_mcode.vhd:1608:40 */
  assign n5826 = n5823 | n5825;
  /*# t80_mcode.vhd:1612:25 */
  assign n5828 = ir == 8'b01010111;
  /*# t80_mcode.vhd:1616:25 */
  assign n5830 = ir == 8'b01011111;
  /*# t80_mcode.vhd:1620:25 */
  assign n5832 = ir == 8'b01000111;
  /*# t80_mcode.vhd:1624:25 */
  assign n5834 = ir == 8'b01001111;
  /*# t80_mcode.vhd:1632:38 */
  assign n5835 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1633:33 */
  assign n5837 = n5835 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1636:33 */
  assign n5839 = n5835 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1642:46 */
  assign n5840 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1642:59 */
  assign n5842 = n5840 == 2'b11;
  /*# t80_mcode.vhd:1645:78 */
  assign n5843 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1642:41 */
  assign n5845 = {n5843, 1'b1};
  /*# t80_mcode.vhd:1642:41 */
  assign n5847 = n5842 ? 3'b000 : n5845;
  /*# t80_mcode.vhd:1642:41 */
  assign n5850 = n5842 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1640:33 */
  assign n5852 = n5835 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1652:46 */
  assign n5853 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1652:59 */
  assign n5855 = n5853 == 2'b11;
  /*# t80_mcode.vhd:1655:78 */
  assign n5856 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1652:41 */
  assign n5858 = {n5856, 1'b0};
  /*# t80_mcode.vhd:1652:41 */
  assign n5860 = n5855 ? 3'b001 : n5858;
  /*# t80_mcode.vhd:1652:41 */
  assign n5863 = n5855 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1650:33 */
  assign n5865 = n5835 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1632:33 */
  assign n5866 = {n5865, n5852, n5839, n5837};
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5866)
      4'b1000: n5870 = 1'b0;
      4'b0100: n5870 = 1'b0;
      4'b0010: n5870 = 1'b1;
      4'b0001: n5870 = 1'b1;
      default: n5870 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5866)
      4'b1000: n5873 = 1'b0;
      4'b0100: n5873 = 1'b1;
      4'b0010: n5873 = 1'b0;
      4'b0001: n5873 = 1'b0;
      default: n5873 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5866)
      4'b1000: n5877 = 1'b1;
      4'b0100: n5877 = 1'b1;
      4'b0010: n5877 = 1'b0;
      4'b0001: n5877 = 1'b0;
      default: n5877 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5866)
      4'b1000: n5879 = n5860;
      4'b0100: n5879 = n5847;
      4'b0010: n5879 = 3'b000;
      4'b0001: n5879 = 3'b000;
      default: n5879 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5866)
      4'b1000: n5881 = n5863;
      4'b0100: n5881 = n5850;
      4'b0010: n5881 = 1'b0;
      4'b0001: n5881 = 1'b0;
      default: n5881 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5866)
      4'b1000: n5885 = 3'b111;
      4'b0100: n5885 = 3'b110;
      4'b0010: n5885 = 3'b110;
      4'b0001: n5885 = 3'b111;
      default: n5885 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5866)
      4'b1000: n5888 = 1'b0;
      4'b0100: n5888 = 1'b0;
      4'b0010: n5888 = 1'b0;
      4'b0001: n5888 = 1'b1;
      default: n5888 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1632:33 */
  always @*
    case (n5866)
      4'b1000: n5891 = 1'b0;
      4'b0100: n5891 = 1'b0;
      4'b0010: n5891 = 1'b1;
      4'b0001: n5891 = 1'b0;
      default: n5891 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1629:25 */
  assign n5893 = ir == 8'b01001011;
  /*# t80_mcode.vhd:1629:40 */
  assign n5895 = ir == 8'b01011011;
  /*# t80_mcode.vhd:1629:40 */
  assign n5896 = n5893 | n5895;
  /*# t80_mcode.vhd:1629:51 */
  assign n5898 = ir == 8'b01101011;
  /*# t80_mcode.vhd:1629:51 */
  assign n5899 = n5896 | n5898;
  /*# t80_mcode.vhd:1629:62 */
  assign n5901 = ir == 8'b01111011;
  /*# t80_mcode.vhd:1629:62 */
  assign n5902 = n5899 | n5901;
  /*# t80_mcode.vhd:1663:38 */
  assign n5903 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1664:33 */
  assign n5905 = n5903 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1671:46 */
  assign n5906 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1671:59 */
  assign n5908 = n5906 == 2'b11;
  /*# t80_mcode.vhd:1674:78 */
  assign n5909 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1671:41 */
  assign n5912 = {1'b0, n5909, 1'b1};
  /*# t80_mcode.vhd:1671:41 */
  assign n5914 = n5908 ? 4'b1000 : n5912;
  /*# t80_mcode.vhd:1667:33 */
  assign n5916 = n5903 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1682:46 */
  assign n5917 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1682:59 */
  assign n5919 = n5917 == 2'b11;
  /*# t80_mcode.vhd:1685:78 */
  assign n5920 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1682:41 */
  assign n5923 = {1'b0, n5920, 1'b0};
  /*# t80_mcode.vhd:1682:41 */
  assign n5925 = n5919 ? 4'b1001 : n5923;
  /*# t80_mcode.vhd:1678:33 */
  assign n5927 = n5903 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1689:33 */
  assign n5929 = n5903 == 31'b0000000000000000000000000000101;
  /*# t80_mcode.vhd:1663:33 */
  assign n5930 = {n5929, n5927, n5916, n5905};
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5930)
      4'b1000: n5934 = 1'b0;
      4'b0100: n5934 = 1'b0;
      4'b0010: n5934 = 1'b1;
      4'b0001: n5934 = 1'b1;
      default: n5934 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5930)
      4'b1000: n5937 = 1'b0;
      4'b0100: n5937 = 1'b1;
      4'b0010: n5937 = 1'b0;
      4'b0001: n5937 = 1'b0;
      default: n5937 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5930)
      4'b1000: n5939 = 4'b0000;
      4'b0100: n5939 = n5925;
      4'b0010: n5939 = n5914;
      4'b0001: n5939 = 4'b0000;
      default: n5939 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5930)
      4'b1000: n5943 = 3'b111;
      4'b0100: n5943 = 3'b110;
      4'b0010: n5943 = 3'b110;
      4'b0001: n5943 = 3'b111;
      default: n5943 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5930)
      4'b1000: n5946 = 1'b0;
      4'b0100: n5946 = 1'b0;
      4'b0010: n5946 = 1'b0;
      4'b0001: n5946 = 1'b1;
      default: n5946 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5930)
      4'b1000: n5949 = 1'b0;
      4'b0100: n5949 = 1'b0;
      4'b0010: n5949 = 1'b1;
      4'b0001: n5949 = 1'b0;
      default: n5949 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  always @*
    case (n5930)
      4'b1000: n5953 = 1'b1;
      4'b0100: n5953 = 1'b1;
      4'b0010: n5953 = 1'b0;
      4'b0001: n5953 = 1'b0;
      default: n5953 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1660:25 */
  assign n5955 = ir == 8'b01000011;
  /*# t80_mcode.vhd:1660:40 */
  assign n5957 = ir == 8'b01010011;
  /*# t80_mcode.vhd:1660:40 */
  assign n5958 = n5955 | n5957;
  /*# t80_mcode.vhd:1660:51 */
  assign n5960 = ir == 8'b01100011;
  /*# t80_mcode.vhd:1660:51 */
  assign n5961 = n5958 | n5960;
  /*# t80_mcode.vhd:1660:62 */
  assign n5963 = ir == 8'b01110011;
  /*# t80_mcode.vhd:1660:62 */
  assign n5964 = n5961 | n5963;
  /*# t80_mcode.vhd:1696:38 */
  assign n5965 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1697:33 */
  assign n5967 = n5965 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1705:46 */
  assign n5969 = ir[3]; // extract
  /*# t80_mcode.vhd:1705:50 */
  assign n5970 = ~n5969;
  /*# t80_mcode.vhd:1705:41 */
  assign n5973 = n5970 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1700:33 */
  assign n5975 = n5965 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1714:46 */
  assign n5976 = ir[3]; // extract
  /*# t80_mcode.vhd:1714:50 */
  assign n5977 = ~n5976;
  /*# t80_mcode.vhd:1714:41 */
  assign n5980 = n5977 ? 4'b0101 : 4'b1101;
  /*# t80_mcode.vhd:1710:33 */
  assign n5982 = n5965 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1719:33 */
  assign n5984 = n5965 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1696:33 */
  assign n5985 = {n5984, n5982, n5975, n5967};
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n5985)
      4'b1000: n5988 = 3'b101;
      4'b0100: n5988 = 3'b101;
      4'b0010: n5988 = n2021;
      4'b0001: n5988 = n2021;
      default: n5988 = n2021;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n5985)
      4'b1000: n5991 = 4'b0000;
      4'b0100: n5991 = n5980;
      4'b0010: n5991 = n5973;
      4'b0001: n5991 = 4'b1100;
      default: n5991 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n5985)
      4'b1000: n5993 = 3'b000;
      4'b0100: n5993 = 3'b000;
      4'b0010: n5993 = 3'b111;
      4'b0001: n5993 = 3'b000;
      default: n5993 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n5985)
      4'b1000: n5996 = 4'b0000;
      4'b0100: n5996 = 4'b0000;
      4'b0010: n5996 = 4'b0110;
      4'b0001: n5996 = 4'b0000;
      default: n5996 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n5985)
      4'b1000: n5998 = n2024;
      4'b0100: n5998 = n2024;
      4'b0010: n5998 = 4'b0000;
      4'b0001: n5998 = n2024;
      default: n5998 = n2024;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n5985)
      4'b1000: n6002 = 3'b111;
      4'b0100: n6002 = 3'b111;
      4'b0010: n6002 = 3'b001;
      4'b0001: n6002 = 3'b010;
      default: n6002 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n5985)
      4'b1000: n6005 = 1'b0;
      4'b0100: n6005 = 1'b1;
      4'b0010: n6005 = 1'b0;
      4'b0001: n6005 = 1'b0;
      default: n6005 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n5985)
      4'b1000: n6008 = 1'b1;
      4'b0100: n6008 = 1'b0;
      4'b0010: n6008 = 1'b0;
      4'b0001: n6008 = 1'b0;
      default: n6008 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  always @*
    case (n5985)
      4'b1000: n6011 = 1'b0;
      4'b0100: n6011 = 1'b1;
      4'b0010: n6011 = 1'b0;
      4'b0001: n6011 = 1'b0;
      default: n6011 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1693:25 */
  assign n6013 = ir == 8'b10100000;
  /*# t80_mcode.vhd:1693:41 */
  assign n6015 = ir == 8'b10101000;
  /*# t80_mcode.vhd:1693:41 */
  assign n6016 = n6013 | n6015;
  /*# t80_mcode.vhd:1693:54 */
  assign n6018 = ir == 8'b10110000;
  /*# t80_mcode.vhd:1693:54 */
  assign n6019 = n6016 | n6018;
  /*# t80_mcode.vhd:1693:67 */
  assign n6021 = ir == 8'b10111000;
  /*# t80_mcode.vhd:1693:67 */
  assign n6022 = n6019 | n6021;
  /*# t80_mcode.vhd:1727:38 */
  assign n6023 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1728:33 */
  assign n6025 = n6023 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1737:46 */
  assign n6027 = ir[3]; // extract
  /*# t80_mcode.vhd:1737:50 */
  assign n6028 = ~n6027;
  /*# t80_mcode.vhd:1737:41 */
  assign n6031 = n6028 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1731:33 */
  assign n6033 = n6023 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1742:33 */
  assign n6035 = n6023 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1746:33 */
  assign n6037 = n6023 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1727:33 */
  assign n6038 = {n6037, n6035, n6033, n6025};
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6038)
      4'b1000: n6041 = 3'b101;
      4'b0100: n6041 = 3'b101;
      4'b0010: n6041 = n2021;
      4'b0001: n6041 = n2021;
      default: n6041 = n2021;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6038)
      4'b1000: n6044 = 4'b0000;
      4'b0100: n6044 = 4'b0000;
      4'b0010: n6044 = n6031;
      4'b0001: n6044 = 4'b1100;
      default: n6044 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6038)
      4'b1000: n6046 = 3'b000;
      4'b0100: n6046 = 3'b000;
      4'b0010: n6046 = 3'b111;
      4'b0001: n6046 = 3'b000;
      default: n6046 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6038)
      4'b1000: n6049 = 4'b0000;
      4'b0100: n6049 = 4'b0000;
      4'b0010: n6049 = 4'b0110;
      4'b0001: n6049 = 4'b0000;
      default: n6049 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6038)
      4'b1000: n6051 = n2024;
      4'b0100: n6051 = n2024;
      4'b0010: n6051 = 4'b0111;
      4'b0001: n6051 = n2024;
      default: n6051 = n2024;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6038)
      4'b1000: n6054 = 1'b0;
      4'b0100: n6054 = 1'b0;
      4'b0010: n6054 = 1'b1;
      4'b0001: n6054 = 1'b0;
      default: n6054 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6038)
      4'b1000: n6057 = 1'b0;
      4'b0100: n6057 = 1'b0;
      4'b0010: n6057 = 1'b1;
      4'b0001: n6057 = 1'b0;
      default: n6057 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6038)
      4'b1000: n6060 = 3'b111;
      4'b0100: n6060 = 3'b111;
      4'b0010: n6060 = 3'b111;
      4'b0001: n6060 = 3'b010;
      default: n6060 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6038)
      4'b1000: n6063 = 1'b0;
      4'b0100: n6063 = 1'b1;
      4'b0010: n6063 = 1'b0;
      4'b0001: n6063 = 1'b0;
      default: n6063 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1727:33 */
  always @*
    case (n6038)
      4'b1000: n6067 = 1'b1;
      4'b0100: n6067 = 1'b1;
      4'b0010: n6067 = 1'b0;
      4'b0001: n6067 = 1'b0;
      default: n6067 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1724:25 */
  assign n6069 = ir == 8'b10100001;
  /*# t80_mcode.vhd:1724:41 */
  assign n6071 = ir == 8'b10101001;
  /*# t80_mcode.vhd:1724:41 */
  assign n6072 = n6069 | n6071;
  /*# t80_mcode.vhd:1724:54 */
  assign n6074 = ir == 8'b10110001;
  /*# t80_mcode.vhd:1724:54 */
  assign n6075 = n6072 | n6074;
  /*# t80_mcode.vhd:1724:67 */
  assign n6077 = ir == 8'b10111001;
  /*# t80_mcode.vhd:1724:67 */
  assign n6078 = n6075 | n6077;
  /*# t80_mcode.vhd:1751:25 */
  assign n6080 = ir == 8'b01000100;
  /*# t80_mcode.vhd:1751:40 */
  assign n6082 = ir == 8'b01001100;
  /*# t80_mcode.vhd:1751:40 */
  assign n6083 = n6080 | n6082;
  /*# t80_mcode.vhd:1751:51 */
  assign n6085 = ir == 8'b01010100;
  /*# t80_mcode.vhd:1751:51 */
  assign n6086 = n6083 | n6085;
  /*# t80_mcode.vhd:1751:62 */
  assign n6088 = ir == 8'b01011100;
  /*# t80_mcode.vhd:1751:62 */
  assign n6089 = n6086 | n6088;
  /*# t80_mcode.vhd:1751:73 */
  assign n6091 = ir == 8'b01100100;
  /*# t80_mcode.vhd:1751:73 */
  assign n6092 = n6089 | n6091;
  /*# t80_mcode.vhd:1751:84 */
  assign n6094 = ir == 8'b01101100;
  /*# t80_mcode.vhd:1751:84 */
  assign n6095 = n6092 | n6094;
  /*# t80_mcode.vhd:1751:95 */
  assign n6097 = ir == 8'b01110100;
  /*# t80_mcode.vhd:1751:95 */
  assign n6098 = n6095 | n6097;
  /*# t80_mcode.vhd:1751:106 */
  assign n6100 = ir == 8'b01111100;
  /*# t80_mcode.vhd:1751:106 */
  assign n6101 = n6098 | n6100;
  /*# t80_mcode.vhd:1758:25 */
  assign n6103 = ir == 8'b01000110;
  /*# t80_mcode.vhd:1758:40 */
  assign n6105 = ir == 8'b01001110;
  /*# t80_mcode.vhd:1758:40 */
  assign n6106 = n6103 | n6105;
  /*# t80_mcode.vhd:1758:51 */
  assign n6108 = ir == 8'b01100110;
  /*# t80_mcode.vhd:1758:51 */
  assign n6109 = n6106 | n6108;
  /*# t80_mcode.vhd:1758:62 */
  assign n6111 = ir == 8'b01101110;
  /*# t80_mcode.vhd:1758:62 */
  assign n6112 = n6109 | n6111;
  /*# t80_mcode.vhd:1761:25 */
  assign n6114 = ir == 8'b01010110;
  /*# t80_mcode.vhd:1761:40 */
  assign n6116 = ir == 8'b01110110;
  /*# t80_mcode.vhd:1761:40 */
  assign n6117 = n6114 | n6116;
  /*# t80_mcode.vhd:1764:25 */
  assign n6119 = ir == 8'b01011110;
  /*# t80_mcode.vhd:1764:40 */
  assign n6121 = ir == 8'b01111110;
  /*# t80_mcode.vhd:1764:40 */
  assign n6122 = n6119 | n6121;
  /*# t80_mcode.vhd:1771:38 */
  assign n6123 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1778:68 */
  assign n6125 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1778:46 */
  assign n6126 = {29'b0, n6125};  // uext
  /*# t80_mcode.vhd:1780:78 */
  assign n6127 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1779:41 */
  assign n6130 = n6126 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1779:47 */
  assign n6132 = n6126 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1779:47 */
  assign n6133 = n6130 | n6132;
  /*# t80_mcode.vhd:1779:49 */
  assign n6135 = n6126 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1779:49 */
  assign n6136 = n6133 | n6135;
  /*# t80_mcode.vhd:1778:41 */
  always @*
    case (n6136)
      1'b1: n6138 = 1'b1;
      default: n6138 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1778:41 */
  always @*
    case (n6136)
      1'b1: n6140 = n6127;
      default: n6140 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1778:41 */
  always @*
    case (n6136)
      1'b1: n6143 = 1'b0;
      default: n6143 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1772:33 */
  assign n6145 = n6123 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1793:68 */
  assign n6147 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1793:46 */
  assign n6148 = {29'b0, n6147};  // uext
  /*# t80_mcode.vhd:1795:78 */
  assign n6149 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1794:41 */
  assign n6152 = n6148 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1794:47 */
  assign n6154 = n6148 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1794:47 */
  assign n6155 = n6152 | n6154;
  /*# t80_mcode.vhd:1794:49 */
  assign n6157 = n6148 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1794:49 */
  assign n6158 = n6155 | n6157;
  /*# t80_mcode.vhd:1793:41 */
  always @*
    case (n6158)
      1'b1: n6160 = 1'b0;
      default: n6160 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1793:41 */
  always @*
    case (n6158)
      1'b1: n6162 = n6149;
      default: n6162 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1793:41 */
  always @*
    case (n6158)
      1'b1: n6165 = 1'b0;
      default: n6165 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1787:33 */
  assign n6167 = n6123 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1771:33 */
  assign n6168 = {n6167, n6145};
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6168)
      2'b10: n6170 = n2021;
      2'b01: n6170 = 3'b100;
      default: n6170 = n2021;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6168)
      2'b10: n6174 = 1'b1;
      2'b01: n6174 = 1'b1;
      default: n6174 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6168)
      2'b10: n6176 = 3'b100;
      2'b01: n6176 = 3'b101;
      default: n6176 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6168)
      2'b10: n6178 = n6160;
      2'b01: n6178 = n6138;
      default: n6178 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6168)
      2'b10: n6180 = n6162;
      2'b01: n6180 = n6140;
      default: n6180 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6168)
      2'b10: n6182 = n6165;
      2'b01: n6182 = n6143;
      default: n6182 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6168)
      2'b10: n6185 = 4'b0001;
      2'b01: n6185 = 4'b0001;
      default: n6185 = n2024;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6168)
      2'b10: n6189 = 1'b1;
      2'b01: n6189 = 1'b1;
      default: n6189 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6168)
      2'b10: n6192 = 2'b00;
      2'b01: n6192 = 2'b11;
      default: n6192 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1771:33 */
  always @*
    case (n6168)
      2'b10: n6196 = 1'b1;
      2'b01: n6196 = 1'b1;
      default: n6196 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1768:25 */
  assign n6198 = ir == 8'b01001010;
  /*# t80_mcode.vhd:1768:40 */
  assign n6200 = ir == 8'b01011010;
  /*# t80_mcode.vhd:1768:40 */
  assign n6201 = n6198 | n6200;
  /*# t80_mcode.vhd:1768:51 */
  assign n6203 = ir == 8'b01101010;
  /*# t80_mcode.vhd:1768:51 */
  assign n6204 = n6201 | n6203;
  /*# t80_mcode.vhd:1768:62 */
  assign n6206 = ir == 8'b01111010;
  /*# t80_mcode.vhd:1768:62 */
  assign n6207 = n6204 | n6206;
  /*# t80_mcode.vhd:1805:38 */
  assign n6208 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1812:68 */
  assign n6210 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1812:46 */
  assign n6211 = {29'b0, n6210};  // uext
  /*# t80_mcode.vhd:1814:78 */
  assign n6212 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1813:41 */
  assign n6215 = n6211 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1813:47 */
  assign n6217 = n6211 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1813:47 */
  assign n6218 = n6215 | n6217;
  /*# t80_mcode.vhd:1813:49 */
  assign n6220 = n6211 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1813:49 */
  assign n6221 = n6218 | n6220;
  /*# t80_mcode.vhd:1812:41 */
  always @*
    case (n6221)
      1'b1: n6223 = 1'b1;
      default: n6223 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1812:41 */
  always @*
    case (n6221)
      1'b1: n6225 = n6212;
      default: n6225 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1812:41 */
  always @*
    case (n6221)
      1'b1: n6228 = 1'b0;
      default: n6228 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1806:33 */
  assign n6230 = n6208 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1827:68 */
  assign n6232 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1827:46 */
  assign n6233 = {29'b0, n6232};  // uext
  /*# t80_mcode.vhd:1829:78 */
  assign n6234 = ir[5:4]; // extract
  /*# t80_mcode.vhd:1828:41 */
  assign n6236 = n6233 == 31'b0000000000000000000000000000000;
  /*# t80_mcode.vhd:1828:47 */
  assign n6238 = n6233 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1828:47 */
  assign n6239 = n6236 | n6238;
  /*# t80_mcode.vhd:1828:49 */
  assign n6241 = n6233 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1828:49 */
  assign n6242 = n6239 | n6241;
  /*# t80_mcode.vhd:1827:41 */
  always @*
    case (n6242)
      1'b1: n6245 = 1'b0;
      default: n6245 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1827:41 */
  always @*
    case (n6242)
      1'b1: n6247 = n6234;
      default: n6247 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1827:41 */
  always @*
    case (n6242)
      1'b1: n6250 = 1'b0;
      default: n6250 = 1'b1;
    endcase
  /*# t80_mcode.vhd:1821:33 */
  assign n6252 = n6208 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1805:33 */
  assign n6253 = {n6252, n6230};
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6253)
      2'b10: n6255 = n2021;
      2'b01: n6255 = 3'b100;
      default: n6255 = n2021;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6253)
      2'b10: n6259 = 1'b1;
      2'b01: n6259 = 1'b1;
      default: n6259 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6253)
      2'b10: n6261 = 3'b100;
      2'b01: n6261 = 3'b101;
      default: n6261 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6253)
      2'b10: n6263 = n6245;
      2'b01: n6263 = n6223;
      default: n6263 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6253)
      2'b10: n6265 = n6247;
      2'b01: n6265 = n6225;
      default: n6265 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6253)
      2'b10: n6267 = n6250;
      2'b01: n6267 = n6228;
      default: n6267 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6253)
      2'b10: n6270 = 4'b0011;
      2'b01: n6270 = 4'b0011;
      default: n6270 = n2024;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6253)
      2'b10: n6274 = 1'b1;
      2'b01: n6274 = 1'b1;
      default: n6274 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6253)
      2'b10: n6277 = 2'b00;
      2'b01: n6277 = 2'b11;
      default: n6277 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1805:33 */
  always @*
    case (n6253)
      2'b10: n6281 = 1'b1;
      2'b01: n6281 = 1'b1;
      default: n6281 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1802:25 */
  assign n6283 = ir == 8'b01000010;
  /*# t80_mcode.vhd:1802:40 */
  assign n6285 = ir == 8'b01010010;
  /*# t80_mcode.vhd:1802:40 */
  assign n6286 = n6283 | n6285;
  /*# t80_mcode.vhd:1802:51 */
  assign n6288 = ir == 8'b01100010;
  /*# t80_mcode.vhd:1802:51 */
  assign n6289 = n6286 | n6288;
  /*# t80_mcode.vhd:1802:62 */
  assign n6291 = ir == 8'b01110010;
  /*# t80_mcode.vhd:1802:62 */
  assign n6292 = n6289 | n6291;
  /*# t80_mcode.vhd:1838:38 */
  assign n6293 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1839:33 */
  assign n6295 = n6293 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1842:33 */
  assign n6299 = n6293 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1848:33 */
  assign n6301 = n6293 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1853:33 */
  assign n6303 = n6293 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1838:33 */
  assign n6304 = {n6303, n6301, n6299, n6295};
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6304)
      4'b1000: n6306 = n2021;
      4'b0100: n6306 = 3'b100;
      4'b0010: n6306 = n2021;
      4'b0001: n6306 = n2021;
      default: n6306 = n2021;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6304)
      4'b1000: n6309 = 1'b0;
      4'b0100: n6309 = 1'b0;
      4'b0010: n6309 = 1'b1;
      4'b0001: n6309 = 1'b0;
      default: n6309 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6304)
      4'b1000: n6311 = 3'b000;
      4'b0100: n6311 = 3'b000;
      4'b0010: n6311 = 3'b111;
      4'b0001: n6311 = 3'b000;
      default: n6311 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6304)
      4'b1000: n6313 = 3'b000;
      4'b0100: n6313 = 3'b000;
      4'b0010: n6313 = 3'b110;
      4'b0001: n6313 = 3'b000;
      default: n6313 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6304)
      4'b1000: n6315 = n2024;
      4'b0100: n6315 = n2024;
      4'b0010: n6315 = 4'b1101;
      4'b0001: n6315 = n2024;
      default: n6315 = n2024;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6304)
      4'b1000: n6318 = 1'b0;
      4'b0100: n6318 = 1'b0;
      4'b0010: n6318 = 1'b1;
      4'b0001: n6318 = 1'b0;
      default: n6318 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6304)
      4'b1000: n6322 = 3'b111;
      4'b0100: n6322 = 3'b010;
      4'b0010: n6322 = 3'b111;
      4'b0001: n6322 = 3'b010;
      default: n6322 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6304)
      4'b1000: n6325 = 1'b0;
      4'b0100: n6325 = 1'b1;
      4'b0010: n6325 = 1'b0;
      4'b0001: n6325 = 1'b0;
      default: n6325 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6304)
      4'b1000: n6328 = 2'b00;
      4'b0100: n6328 = 2'b00;
      4'b0010: n6328 = 2'b00;
      4'b0001: n6328 = 2'b01;
      default: n6328 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6304)
      4'b1000: n6331 = 1'b0;
      4'b0100: n6331 = 1'b1;
      4'b0010: n6331 = 1'b0;
      4'b0001: n6331 = 1'b0;
      default: n6331 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1838:33 */
  always @*
    case (n6304)
      4'b1000: n6334 = 1'b1;
      4'b0100: n6334 = 1'b0;
      4'b0010: n6334 = 1'b0;
      4'b0001: n6334 = 1'b0;
      default: n6334 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1835:25 */
  assign n6336 = ir == 8'b01101111;
  /*# t80_mcode.vhd:1860:38 */
  assign n6337 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1861:33 */
  assign n6339 = n6337 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1864:33 */
  assign n6343 = n6337 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1870:33 */
  assign n6345 = n6337 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1875:33 */
  assign n6347 = n6337 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1860:33 */
  assign n6348 = {n6347, n6345, n6343, n6339};
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6348)
      4'b1000: n6350 = n2021;
      4'b0100: n6350 = 3'b100;
      4'b0010: n6350 = n2021;
      4'b0001: n6350 = n2021;
      default: n6350 = n2021;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6348)
      4'b1000: n6353 = 1'b0;
      4'b0100: n6353 = 1'b0;
      4'b0010: n6353 = 1'b1;
      4'b0001: n6353 = 1'b0;
      default: n6353 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6348)
      4'b1000: n6355 = 3'b000;
      4'b0100: n6355 = 3'b000;
      4'b0010: n6355 = 3'b111;
      4'b0001: n6355 = 3'b000;
      default: n6355 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6348)
      4'b1000: n6357 = 3'b000;
      4'b0100: n6357 = 3'b000;
      4'b0010: n6357 = 3'b110;
      4'b0001: n6357 = 3'b000;
      default: n6357 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6348)
      4'b1000: n6359 = n2024;
      4'b0100: n6359 = n2024;
      4'b0010: n6359 = 4'b1110;
      4'b0001: n6359 = n2024;
      default: n6359 = n2024;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6348)
      4'b1000: n6362 = 1'b0;
      4'b0100: n6362 = 1'b0;
      4'b0010: n6362 = 1'b1;
      4'b0001: n6362 = 1'b0;
      default: n6362 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6348)
      4'b1000: n6366 = 3'b111;
      4'b0100: n6366 = 3'b010;
      4'b0010: n6366 = 3'b111;
      4'b0001: n6366 = 3'b010;
      default: n6366 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6348)
      4'b1000: n6369 = 1'b0;
      4'b0100: n6369 = 1'b1;
      4'b0010: n6369 = 1'b0;
      4'b0001: n6369 = 1'b0;
      default: n6369 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6348)
      4'b1000: n6372 = 2'b00;
      4'b0100: n6372 = 2'b00;
      4'b0010: n6372 = 2'b00;
      4'b0001: n6372 = 2'b01;
      default: n6372 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6348)
      4'b1000: n6375 = 1'b0;
      4'b0100: n6375 = 1'b1;
      4'b0010: n6375 = 1'b0;
      4'b0001: n6375 = 1'b0;
      default: n6375 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1860:33 */
  always @*
    case (n6348)
      4'b1000: n6378 = 1'b1;
      4'b0100: n6378 = 1'b0;
      4'b0010: n6378 = 1'b0;
      4'b0001: n6378 = 1'b0;
      default: n6378 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1857:25 */
  assign n6380 = ir == 8'b01100111;
  /*# t80_mcode.vhd:1882:38 */
  assign n6381 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1883:33 */
  assign n6383 = n6381 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1885:33 */
  assign n6385 = n6381 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1889:33 */
  assign n6387 = n6381 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1882:33 */
  assign n6388 = {n6387, n6385, n6383};
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6388)
      3'b100: n6392 = 4'b0111;
      3'b010: n6392 = 4'b0111;
      3'b001: n6392 = 4'b0000;
      default: n6392 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6388)
      3'b100: n6396 = 3'b111;
      3'b010: n6396 = 3'b101;
      3'b001: n6396 = 3'b101;
      default: n6396 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6388)
      3'b100: n6399 = 1'b1;
      3'b010: n6399 = 1'b0;
      3'b001: n6399 = 1'b0;
      default: n6399 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6388)
      3'b100: n6402 = 1'b0;
      3'b010: n6402 = 1'b1;
      3'b001: n6402 = 1'b0;
      default: n6402 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6388)
      3'b100: n6405 = 1'b1;
      3'b010: n6405 = 1'b0;
      3'b001: n6405 = 1'b0;
      default: n6405 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1882:33 */
  always @*
    case (n6388)
      3'b100: n6408 = 1'b1;
      3'b010: n6408 = 1'b0;
      3'b001: n6408 = 1'b0;
      default: n6408 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1879:25 */
  assign n6410 = ir == 8'b01000101;
  /*# t80_mcode.vhd:1879:40 */
  assign n6412 = ir == 8'b01001101;
  /*# t80_mcode.vhd:1879:40 */
  assign n6413 = n6410 | n6412;
  /*# t80_mcode.vhd:1879:51 */
  assign n6415 = ir == 8'b01010101;
  /*# t80_mcode.vhd:1879:51 */
  assign n6416 = n6413 | n6415;
  /*# t80_mcode.vhd:1879:62 */
  assign n6418 = ir == 8'b01011101;
  /*# t80_mcode.vhd:1879:62 */
  assign n6419 = n6416 | n6418;
  /*# t80_mcode.vhd:1879:73 */
  assign n6421 = ir == 8'b01100101;
  /*# t80_mcode.vhd:1879:73 */
  assign n6422 = n6419 | n6421;
  /*# t80_mcode.vhd:1879:84 */
  assign n6424 = ir == 8'b01101101;
  /*# t80_mcode.vhd:1879:84 */
  assign n6425 = n6422 | n6424;
  /*# t80_mcode.vhd:1879:95 */
  assign n6427 = ir == 8'b01110101;
  /*# t80_mcode.vhd:1879:95 */
  assign n6428 = n6425 | n6427;
  /*# t80_mcode.vhd:1879:106 */
  assign n6430 = ir == 8'b01111101;
  /*# t80_mcode.vhd:1879:106 */
  assign n6431 = n6428 | n6430;
  /*# t80_mcode.vhd:1899:38 */
  assign n6432 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1900:33 */
  assign n6434 = n6432 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1905:46 */
  assign n6435 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1905:59 */
  assign n6437 = n6435 != 3'b110;
  /*# t80_mcode.vhd:1907:78 */
  assign n6438 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1905:41 */
  assign n6441 = n6437 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1905:41 */
  assign n6443 = n6437 ? n6438 : 3'b000;
  /*# t80_mcode.vhd:1903:33 */
  assign n6445 = n6432 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1899:33 */
  assign n6446 = {n6445, n6434};
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6446)
      2'b10: n6448 = n6441;
      2'b01: n6448 = 1'b0;
      default: n6448 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6446)
      2'b10: n6450 = n6443;
      2'b01: n6450 = 3'b000;
      default: n6450 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6446)
      2'b10: n6453 = 3'b111;
      2'b01: n6453 = 3'b000;
      default: n6453 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6446)
      2'b10: n6456 = 1'b1;
      2'b01: n6456 = 1'b0;
      default: n6456 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6446)
      2'b10: n6459 = 1'b1;
      2'b01: n6459 = 1'b0;
      default: n6459 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1899:33 */
  always @*
    case (n6446)
      2'b10: n6462 = 2'b00;
      2'b01: n6462 = 2'b01;
      default: n6462 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1896:25 */
  assign n6464 = ir == 8'b01000000;
  /*# t80_mcode.vhd:1896:40 */
  assign n6466 = ir == 8'b01001000;
  /*# t80_mcode.vhd:1896:40 */
  assign n6467 = n6464 | n6466;
  /*# t80_mcode.vhd:1896:51 */
  assign n6469 = ir == 8'b01010000;
  /*# t80_mcode.vhd:1896:51 */
  assign n6470 = n6467 | n6469;
  /*# t80_mcode.vhd:1896:62 */
  assign n6472 = ir == 8'b01011000;
  /*# t80_mcode.vhd:1896:62 */
  assign n6473 = n6470 | n6472;
  /*# t80_mcode.vhd:1896:73 */
  assign n6475 = ir == 8'b01100000;
  /*# t80_mcode.vhd:1896:73 */
  assign n6476 = n6473 | n6475;
  /*# t80_mcode.vhd:1896:84 */
  assign n6478 = ir == 8'b01101000;
  /*# t80_mcode.vhd:1896:84 */
  assign n6479 = n6476 | n6478;
  /*# t80_mcode.vhd:1896:95 */
  assign n6481 = ir == 8'b01110000;
  /*# t80_mcode.vhd:1896:95 */
  assign n6482 = n6479 | n6481;
  /*# t80_mcode.vhd:1896:106 */
  assign n6484 = ir == 8'b01111000;
  /*# t80_mcode.vhd:1896:106 */
  assign n6485 = n6482 | n6484;
  /*# t80_mcode.vhd:1916:38 */
  assign n6486 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1920:70 */
  assign n6487 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1921:46 */
  assign n6488 = ir[5:3]; // extract
  /*# t80_mcode.vhd:1921:59 */
  assign n6490 = n6488 == 3'b110;
  /*# t80_mcode.vhd:1921:41 */
  assign n6493 = n6490 ? 1'b1 : 1'b0;
  /*# t80_mcode.vhd:1917:33 */
  assign n6495 = n6486 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1924:33 */
  assign n6497 = n6486 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1916:33 */
  assign n6498 = {n6497, n6495};
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6498)
      2'b10: n6500 = 3'b000;
      2'b01: n6500 = n6487;
      default: n6500 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6498)
      2'b10: n6502 = 1'b0;
      2'b01: n6502 = n6493;
      default: n6502 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6498)
      2'b10: n6505 = 3'b111;
      2'b01: n6505 = 3'b000;
      default: n6505 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6498)
      2'b10: n6508 = 1'b1;
      2'b01: n6508 = 1'b0;
      default: n6508 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6498)
      2'b10: n6511 = 2'b00;
      2'b01: n6511 = 2'b01;
      default: n6511 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1916:33 */
  always @*
    case (n6498)
      2'b10: n6514 = 1'b1;
      2'b01: n6514 = 1'b0;
      default: n6514 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1912:25 */
  assign n6516 = ir == 8'b01000001;
  /*# t80_mcode.vhd:1912:40 */
  assign n6518 = ir == 8'b01001001;
  /*# t80_mcode.vhd:1912:40 */
  assign n6519 = n6516 | n6518;
  /*# t80_mcode.vhd:1912:51 */
  assign n6521 = ir == 8'b01010001;
  /*# t80_mcode.vhd:1912:51 */
  assign n6522 = n6519 | n6521;
  /*# t80_mcode.vhd:1912:62 */
  assign n6524 = ir == 8'b01011001;
  /*# t80_mcode.vhd:1912:62 */
  assign n6525 = n6522 | n6524;
  /*# t80_mcode.vhd:1912:73 */
  assign n6527 = ir == 8'b01100001;
  /*# t80_mcode.vhd:1912:73 */
  assign n6528 = n6525 | n6527;
  /*# t80_mcode.vhd:1912:84 */
  assign n6530 = ir == 8'b01101001;
  /*# t80_mcode.vhd:1912:84 */
  assign n6531 = n6528 | n6530;
  /*# t80_mcode.vhd:1912:95 */
  assign n6533 = ir == 8'b01110001;
  /*# t80_mcode.vhd:1912:95 */
  assign n6534 = n6531 | n6533;
  /*# t80_mcode.vhd:1912:106 */
  assign n6536 = ir == 8'b01111001;
  /*# t80_mcode.vhd:1912:106 */
  assign n6537 = n6534 | n6536;
  /*# t80_mcode.vhd:1932:38 */
  assign n6538 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1942:59 */
  assign n6539 = ir[3]; // extract
  /*# t80_mcode.vhd:1933:33 */
  assign n6541 = n6538 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1943:33 */
  assign n6543 = n6538 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1948:46 */
  assign n6544 = ir[3]; // extract
  /*# t80_mcode.vhd:1948:50 */
  assign n6545 = ~n6544;
  /*# t80_mcode.vhd:1948:41 */
  assign n6548 = n6545 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1947:33 */
  assign n6550 = n6538 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1955:33 */
  assign n6552 = n6538 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1932:33 */
  assign n6553 = {n6552, n6550, n6543, n6541};
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6553)
      4'b1000: n6556 = 3'b101;
      4'b0100: n6556 = n2021;
      4'b0010: n6556 = n2021;
      4'b0001: n6556 = 3'b101;
      default: n6556 = n2021;
    endcase
  /*# t80_mcode.vhd:1948:41 */
  assign n6557 = n6548[2:0]; // extract
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6553)
      4'b1000: n6559 = 3'b000;
      4'b0100: n6559 = n6557;
      4'b0010: n6559 = 3'b000;
      4'b0001: n6559 = 3'b000;
      default: n6559 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1948:41 */
  assign n6560 = n6548[3]; // extract
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6553)
      4'b1000: n6562 = 1'b0;
      4'b0100: n6562 = n6560;
      4'b0010: n6562 = 1'b0;
      4'b0001: n6562 = n6539;
      default: n6562 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6553)
      4'b1000: n6565 = 1'b0;
      4'b0100: n6565 = 1'b0;
      4'b0010: n6565 = 1'b0;
      4'b0001: n6565 = 1'b1;
      default: n6565 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6553)
      4'b1000: n6568 = 4'b0000;
      4'b0100: n6568 = 4'b0000;
      4'b0010: n6568 = 4'b0000;
      4'b0001: n6568 = 4'b0000;
      default: n6568 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6553)
      4'b1000: n6572 = 4'b0000;
      4'b0100: n6572 = 4'b0000;
      4'b0010: n6572 = 4'b0110;
      4'b0001: n6572 = 4'b1010;
      default: n6572 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6553)
      4'b1000: n6574 = n2024;
      4'b0100: n6574 = n2024;
      4'b0010: n6574 = n2024;
      4'b0001: n6574 = 4'b0010;
      default: n6574 = n2024;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6553)
      4'b1000: n6577 = 1'b0;
      4'b0100: n6577 = 1'b0;
      4'b0010: n6577 = 1'b0;
      4'b0001: n6577 = 1'b1;
      default: n6577 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6553)
      4'b1000: n6581 = 3'b111;
      4'b0100: n6581 = 3'b111;
      4'b0010: n6581 = 3'b010;
      4'b0001: n6581 = 3'b000;
      default: n6581 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6553)
      4'b1000: n6584 = 1'b0;
      4'b0100: n6584 = 1'b0;
      4'b0010: n6584 = 1'b1;
      4'b0001: n6584 = 1'b0;
      default: n6584 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6553)
      4'b1000: n6587 = 1'b0;
      4'b0100: n6587 = 1'b1;
      4'b0010: n6587 = 1'b0;
      4'b0001: n6587 = 1'b0;
      default: n6587 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6553)
      4'b1000: n6590 = 2'b00;
      4'b0100: n6590 = 2'b00;
      4'b0010: n6590 = 2'b00;
      4'b0001: n6590 = 2'b11;
      default: n6590 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6553)
      4'b1000: n6593 = 1'b1;
      4'b0100: n6593 = 1'b0;
      4'b0010: n6593 = 1'b0;
      4'b0001: n6593 = 1'b0;
      default: n6593 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  always @*
    case (n6553)
      4'b1000: n6596 = 1'b0;
      4'b0100: n6596 = 1'b1;
      4'b0010: n6596 = 1'b0;
      4'b0001: n6596 = 1'b0;
      default: n6596 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1929:25 */
  assign n6598 = ir == 8'b10100010;
  /*# t80_mcode.vhd:1929:41 */
  assign n6600 = ir == 8'b10101010;
  /*# t80_mcode.vhd:1929:41 */
  assign n6601 = n6598 | n6600;
  /*# t80_mcode.vhd:1929:54 */
  assign n6603 = ir == 8'b10110010;
  /*# t80_mcode.vhd:1929:54 */
  assign n6604 = n6601 | n6603;
  /*# t80_mcode.vhd:1929:67 */
  assign n6606 = ir == 8'b10111010;
  /*# t80_mcode.vhd:1929:67 */
  assign n6607 = n6604 | n6606;
  /*# t80_mcode.vhd:1963:38 */
  assign n6608 = {28'b0, mcycle};  // uext
  /*# t80_mcode.vhd:1964:33 */
  assign n6610 = n6608 == 31'b0000000000000000000000000000001;
  /*# t80_mcode.vhd:1976:59 */
  assign n6611 = ir[3]; // extract
  /*# t80_mcode.vhd:1972:33 */
  assign n6613 = n6608 == 31'b0000000000000000000000000000010;
  /*# t80_mcode.vhd:1978:46 */
  assign n6614 = ir[3]; // extract
  /*# t80_mcode.vhd:1978:50 */
  assign n6615 = ~n6614;
  /*# t80_mcode.vhd:1978:41 */
  assign n6618 = n6615 ? 4'b0110 : 4'b1110;
  /*# t80_mcode.vhd:1977:33 */
  assign n6620 = n6608 == 31'b0000000000000000000000000000011;
  /*# t80_mcode.vhd:1986:33 */
  assign n6622 = n6608 == 31'b0000000000000000000000000000100;
  /*# t80_mcode.vhd:1963:33 */
  assign n6623 = {n6622, n6620, n6613, n6610};
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6623)
      4'b1000: n6626 = 3'b101;
      4'b0100: n6626 = n2021;
      4'b0010: n6626 = n2021;
      4'b0001: n6626 = 3'b101;
      default: n6626 = n2021;
    endcase
  /*# t80_mcode.vhd:1978:41 */
  assign n6627 = n6618[2:0]; // extract
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6623)
      4'b1000: n6629 = 3'b000;
      4'b0100: n6629 = n6627;
      4'b0010: n6629 = 3'b000;
      4'b0001: n6629 = 3'b000;
      default: n6629 = 3'b000;
    endcase
  /*# t80_mcode.vhd:1978:41 */
  assign n6630 = n6618[3]; // extract
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6623)
      4'b1000: n6632 = 1'b0;
      4'b0100: n6632 = n6630;
      4'b0010: n6632 = n6611;
      4'b0001: n6632 = 1'b0;
      default: n6632 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6623)
      4'b1000: n6635 = 1'b0;
      4'b0100: n6635 = 1'b0;
      4'b0010: n6635 = 1'b0;
      4'b0001: n6635 = 1'b1;
      default: n6635 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6623)
      4'b1000: n6638 = 4'b0000;
      4'b0100: n6638 = 4'b0000;
      4'b0010: n6638 = 4'b0000;
      4'b0001: n6638 = 4'b0000;
      default: n6638 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6623)
      4'b1000: n6642 = 4'b0000;
      4'b0100: n6642 = 4'b0000;
      4'b0010: n6642 = 4'b0110;
      4'b0001: n6642 = 4'b1010;
      default: n6642 = 4'b0000;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6623)
      4'b1000: n6644 = n2024;
      4'b0100: n6644 = n2024;
      4'b0010: n6644 = n2024;
      4'b0001: n6644 = 4'b0010;
      default: n6644 = n2024;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6623)
      4'b1000: n6647 = 1'b0;
      4'b0100: n6647 = 1'b0;
      4'b0010: n6647 = 1'b0;
      4'b0001: n6647 = 1'b1;
      default: n6647 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6623)
      4'b1000: n6651 = 3'b111;
      4'b0100: n6651 = 3'b111;
      4'b0010: n6651 = 3'b000;
      4'b0001: n6651 = 3'b010;
      default: n6651 = 3'b111;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6623)
      4'b1000: n6654 = 1'b0;
      4'b0100: n6654 = 1'b1;
      4'b0010: n6654 = 1'b0;
      4'b0001: n6654 = 1'b0;
      default: n6654 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6623)
      4'b1000: n6657 = 1'b0;
      4'b0100: n6657 = 1'b1;
      4'b0010: n6657 = 1'b0;
      4'b0001: n6657 = 1'b0;
      default: n6657 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6623)
      4'b1000: n6660 = 2'b00;
      4'b0100: n6660 = 2'b00;
      4'b0010: n6660 = 2'b11;
      4'b0001: n6660 = 2'b00;
      default: n6660 = 2'b00;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6623)
      4'b1000: n6663 = 1'b1;
      4'b0100: n6663 = 1'b0;
      4'b0010: n6663 = 1'b0;
      4'b0001: n6663 = 1'b0;
      default: n6663 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1963:33 */
  always @*
    case (n6623)
      4'b1000: n6666 = 1'b0;
      4'b0100: n6666 = 1'b1;
      4'b0010: n6666 = 1'b0;
      4'b0001: n6666 = 1'b0;
      default: n6666 = 1'b0;
    endcase
  /*# t80_mcode.vhd:1960:25 */
  assign n6668 = ir == 8'b10100011;
  /*# t80_mcode.vhd:1960:41 */
  assign n6670 = ir == 8'b10101011;
  /*# t80_mcode.vhd:1960:41 */
  assign n6671 = n6668 | n6670;
  /*# t80_mcode.vhd:1960:54 */
  assign n6673 = ir == 8'b10110011;
  /*# t80_mcode.vhd:1960:54 */
  assign n6674 = n6671 | n6673;
  /*# t80_mcode.vhd:1960:67 */
  assign n6676 = ir == 8'b10111011;
  /*# t80_mcode.vhd:1960:67 */
  assign n6677 = n6674 | n6676;
  /*# t80_mcode.vhd:1991:25 */
  assign n6679 = ir == 8'b11000001;
  /*# t80_mcode.vhd:1991:40 */
  assign n6681 = ir == 8'b11001001;
  /*# t80_mcode.vhd:1991:40 */
  assign n6682 = n6679 | n6681;
  /*# t80_mcode.vhd:1991:51 */
  assign n6684 = ir == 8'b11010001;
  /*# t80_mcode.vhd:1991:51 */
  assign n6685 = n6682 | n6684;
  /*# t80_mcode.vhd:1991:62 */
  assign n6687 = ir == 8'b11011001;
  /*# t80_mcode.vhd:1991:62 */
  assign n6688 = n6685 | n6687;
  /*# t80_mcode.vhd:2008:25 */
  assign n6690 = ir == 8'b11000011;
  /*# t80_mcode.vhd:2008:40 */
  assign n6692 = ir == 8'b11110011;
  /*# t80_mcode.vhd:2008:40 */
  assign n6693 = n6690 | n6692;
  /*# t80_mcode.vhd:1580:25 */
  assign n6694 = {n6693, n6688, n6677, n6607, n6537, n6485, n6431, n6380, n6336, n6292, n6207, n6122, n6117, n6112, n6101, n6078, n6022, n5964, n5902, n5834, n5832, n5830, n5828, n5826, n5821};
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6710 = 3'b001;
      25'b0100000000000000000000000: n6710 = 3'b001;
      25'b0010000000000000000000000: n6710 = 3'b100;
      25'b0001000000000000000000000: n6710 = 3'b100;
      25'b0000100000000000000000000: n6710 = 3'b010;
      25'b0000010000000000000000000: n6710 = 3'b010;
      25'b0000001000000000000000000: n6710 = 3'b011;
      25'b0000000100000000000000000: n6710 = 3'b100;
      25'b0000000010000000000000000: n6710 = 3'b100;
      25'b0000000001000000000000000: n6710 = 3'b011;
      25'b0000000000100000000000000: n6710 = 3'b011;
      25'b0000000000010000000000000: n6710 = 3'b001;
      25'b0000000000001000000000000: n6710 = 3'b001;
      25'b0000000000000100000000000: n6710 = 3'b001;
      25'b0000000000000010000000000: n6710 = 3'b001;
      25'b0000000000000001000000000: n6710 = 3'b100;
      25'b0000000000000000100000000: n6710 = 3'b100;
      25'b0000000000000000010000000: n6710 = 3'b101;
      25'b0000000000000000001000000: n6710 = 3'b101;
      25'b0000000000000000000100000: n6710 = 3'b001;
      25'b0000000000000000000010000: n6710 = 3'b001;
      25'b0000000000000000000001000: n6710 = 3'b001;
      25'b0000000000000000000000100: n6710 = 3'b001;
      25'b0000000000000000000000010: n6710 = 3'b001;
      25'b0000000000000000000000001: n6710 = 3'b001;
      default: n6710 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6716 = n2021;
      25'b0100000000000000000000000: n6716 = n2021;
      25'b0010000000000000000000000: n6716 = n6626;
      25'b0001000000000000000000000: n6716 = n6556;
      25'b0000100000000000000000000: n6716 = n2021;
      25'b0000010000000000000000000: n6716 = n2021;
      25'b0000001000000000000000000: n6716 = n2021;
      25'b0000000100000000000000000: n6716 = n6350;
      25'b0000000010000000000000000: n6716 = n6306;
      25'b0000000001000000000000000: n6716 = n6255;
      25'b0000000000100000000000000: n6716 = n6170;
      25'b0000000000010000000000000: n6716 = n2021;
      25'b0000000000001000000000000: n6716 = n2021;
      25'b0000000000000100000000000: n6716 = n2021;
      25'b0000000000000010000000000: n6716 = n2021;
      25'b0000000000000001000000000: n6716 = n6041;
      25'b0000000000000000100000000: n6716 = n5988;
      25'b0000000000000000010000000: n6716 = n2021;
      25'b0000000000000000001000000: n6716 = n2021;
      25'b0000000000000000000100000: n6716 = 3'b101;
      25'b0000000000000000000010000: n6716 = 3'b101;
      25'b0000000000000000000001000: n6716 = 3'b101;
      25'b0000000000000000000000100: n6716 = 3'b101;
      25'b0000000000000000000000010: n6716 = n2021;
      25'b0000000000000000000000001: n6716 = n2021;
      default: n6716 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6719 = 1'b0;
      25'b0100000000000000000000000: n6719 = 1'b0;
      25'b0010000000000000000000000: n6719 = 1'b0;
      25'b0001000000000000000000000: n6719 = 1'b0;
      25'b0000100000000000000000000: n6719 = 1'b0;
      25'b0000010000000000000000000: n6719 = 1'b0;
      25'b0000001000000000000000000: n6719 = 1'b0;
      25'b0000000100000000000000000: n6719 = 1'b0;
      25'b0000000010000000000000000: n6719 = 1'b0;
      25'b0000000001000000000000000: n6719 = 1'b0;
      25'b0000000000100000000000000: n6719 = 1'b0;
      25'b0000000000010000000000000: n6719 = 1'b0;
      25'b0000000000001000000000000: n6719 = 1'b0;
      25'b0000000000000100000000000: n6719 = 1'b0;
      25'b0000000000000010000000000: n6719 = 1'b0;
      25'b0000000000000001000000000: n6719 = 1'b0;
      25'b0000000000000000100000000: n6719 = 1'b0;
      25'b0000000000000000010000000: n6719 = n5934;
      25'b0000000000000000001000000: n6719 = n5870;
      25'b0000000000000000000100000: n6719 = 1'b0;
      25'b0000000000000000000010000: n6719 = 1'b0;
      25'b0000000000000000000001000: n6719 = 1'b0;
      25'b0000000000000000000000100: n6719 = 1'b0;
      25'b0000000000000000000000010: n6719 = 1'b0;
      25'b0000000000000000000000001: n6719 = 1'b0;
      default: n6719 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6722 = 1'b0;
      25'b0100000000000000000000000: n6722 = 1'b0;
      25'b0010000000000000000000000: n6722 = 1'b0;
      25'b0001000000000000000000000: n6722 = 1'b0;
      25'b0000100000000000000000000: n6722 = 1'b0;
      25'b0000010000000000000000000: n6722 = 1'b0;
      25'b0000001000000000000000000: n6722 = 1'b0;
      25'b0000000100000000000000000: n6722 = 1'b0;
      25'b0000000010000000000000000: n6722 = 1'b0;
      25'b0000000001000000000000000: n6722 = 1'b0;
      25'b0000000000100000000000000: n6722 = 1'b0;
      25'b0000000000010000000000000: n6722 = 1'b0;
      25'b0000000000001000000000000: n6722 = 1'b0;
      25'b0000000000000100000000000: n6722 = 1'b0;
      25'b0000000000000010000000000: n6722 = 1'b0;
      25'b0000000000000001000000000: n6722 = 1'b0;
      25'b0000000000000000100000000: n6722 = 1'b0;
      25'b0000000000000000010000000: n6722 = n5937;
      25'b0000000000000000001000000: n6722 = n5873;
      25'b0000000000000000000100000: n6722 = 1'b0;
      25'b0000000000000000000010000: n6722 = 1'b0;
      25'b0000000000000000000001000: n6722 = 1'b0;
      25'b0000000000000000000000100: n6722 = 1'b0;
      25'b0000000000000000000000010: n6722 = 1'b0;
      25'b0000000000000000000000001: n6722 = 1'b0;
      default: n6722 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  assign n6723 = n5991[2:0]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6724 = n6044[2:0]; // extract
  /*# t80_mcode.vhd:1882:33 */
  assign n6725 = n6392[2:0]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6728 = 3'b000;
      25'b0100000000000000000000000: n6728 = 3'b000;
      25'b0010000000000000000000000: n6728 = n6629;
      25'b0001000000000000000000000: n6728 = n6559;
      25'b0000100000000000000000000: n6728 = 3'b000;
      25'b0000010000000000000000000: n6728 = 3'b000;
      25'b0000001000000000000000000: n6728 = n6725;
      25'b0000000100000000000000000: n6728 = 3'b000;
      25'b0000000010000000000000000: n6728 = 3'b000;
      25'b0000000001000000000000000: n6728 = 3'b000;
      25'b0000000000100000000000000: n6728 = 3'b000;
      25'b0000000000010000000000000: n6728 = 3'b000;
      25'b0000000000001000000000000: n6728 = 3'b000;
      25'b0000000000000100000000000: n6728 = 3'b000;
      25'b0000000000000010000000000: n6728 = 3'b000;
      25'b0000000000000001000000000: n6728 = n6724;
      25'b0000000000000000100000000: n6728 = n6723;
      25'b0000000000000000010000000: n6728 = 3'b000;
      25'b0000000000000000001000000: n6728 = 3'b000;
      25'b0000000000000000000100000: n6728 = 3'b000;
      25'b0000000000000000000010000: n6728 = 3'b000;
      25'b0000000000000000000001000: n6728 = 3'b000;
      25'b0000000000000000000000100: n6728 = 3'b000;
      25'b0000000000000000000000010: n6728 = 3'b000;
      25'b0000000000000000000000001: n6728 = 3'b000;
      default: n6728 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1696:33 */
  assign n6729 = n5991[3]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6730 = n6044[3]; // extract
  /*# t80_mcode.vhd:1882:33 */
  assign n6731 = n6392[3]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6734 = 1'b0;
      25'b0100000000000000000000000: n6734 = 1'b0;
      25'b0010000000000000000000000: n6734 = n6632;
      25'b0001000000000000000000000: n6734 = n6562;
      25'b0000100000000000000000000: n6734 = 1'b0;
      25'b0000010000000000000000000: n6734 = 1'b0;
      25'b0000001000000000000000000: n6734 = n6731;
      25'b0000000100000000000000000: n6734 = 1'b0;
      25'b0000000010000000000000000: n6734 = 1'b0;
      25'b0000000001000000000000000: n6734 = 1'b0;
      25'b0000000000100000000000000: n6734 = 1'b0;
      25'b0000000000010000000000000: n6734 = 1'b0;
      25'b0000000000001000000000000: n6734 = 1'b0;
      25'b0000000000000100000000000: n6734 = 1'b0;
      25'b0000000000000010000000000: n6734 = 1'b0;
      25'b0000000000000001000000000: n6734 = n6730;
      25'b0000000000000000100000000: n6734 = n6729;
      25'b0000000000000000010000000: n6734 = 1'b0;
      25'b0000000000000000001000000: n6734 = 1'b0;
      25'b0000000000000000000100000: n6734 = 1'b0;
      25'b0000000000000000000010000: n6734 = 1'b0;
      25'b0000000000000000000001000: n6734 = 1'b0;
      25'b0000000000000000000000100: n6734 = 1'b0;
      25'b0000000000000000000000010: n6734 = 1'b0;
      25'b0000000000000000000000001: n6734 = 1'b0;
      default: n6734 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6737 = 1'b0;
      25'b0100000000000000000000000: n6737 = 1'b0;
      25'b0010000000000000000000000: n6737 = n6635;
      25'b0001000000000000000000000: n6737 = n6565;
      25'b0000100000000000000000000: n6737 = 1'b0;
      25'b0000010000000000000000000: n6737 = n6448;
      25'b0000001000000000000000000: n6737 = 1'b0;
      25'b0000000100000000000000000: n6737 = n6353;
      25'b0000000010000000000000000: n6737 = n6309;
      25'b0000000001000000000000000: n6737 = n6259;
      25'b0000000000100000000000000: n6737 = n6174;
      25'b0000000000010000000000000: n6737 = 1'b0;
      25'b0000000000001000000000000: n6737 = 1'b0;
      25'b0000000000000100000000000: n6737 = 1'b0;
      25'b0000000000000010000000000: n6737 = 1'b0;
      25'b0000000000000001000000000: n6737 = 1'b0;
      25'b0000000000000000100000000: n6737 = 1'b0;
      25'b0000000000000000010000000: n6737 = 1'b0;
      25'b0000000000000000001000000: n6737 = n5877;
      25'b0000000000000000000100000: n6737 = 1'b0;
      25'b0000000000000000000010000: n6737 = 1'b0;
      25'b0000000000000000000001000: n6737 = 1'b0;
      25'b0000000000000000000000100: n6737 = 1'b0;
      25'b0000000000000000000000010: n6737 = 1'b0;
      25'b0000000000000000000000001: n6737 = 1'b0;
      default: n6737 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6741 = 1'b0;
      25'b0100000000000000000000000: n6741 = 1'b0;
      25'b0010000000000000000000000: n6741 = 1'b0;
      25'b0001000000000000000000000: n6741 = 1'b0;
      25'b0000100000000000000000000: n6741 = 1'b0;
      25'b0000010000000000000000000: n6741 = 1'b0;
      25'b0000001000000000000000000: n6741 = 1'b0;
      25'b0000000100000000000000000: n6741 = 1'b0;
      25'b0000000010000000000000000: n6741 = 1'b0;
      25'b0000000001000000000000000: n6741 = 1'b0;
      25'b0000000000100000000000000: n6741 = 1'b0;
      25'b0000000000010000000000000: n6741 = 1'b0;
      25'b0000000000001000000000000: n6741 = 1'b0;
      25'b0000000000000100000000000: n6741 = 1'b0;
      25'b0000000000000010000000000: n6741 = 1'b1;
      25'b0000000000000001000000000: n6741 = 1'b0;
      25'b0000000000000000100000000: n6741 = 1'b0;
      25'b0000000000000000010000000: n6741 = 1'b0;
      25'b0000000000000000001000000: n6741 = 1'b0;
      25'b0000000000000000000100000: n6741 = 1'b0;
      25'b0000000000000000000010000: n6741 = 1'b0;
      25'b0000000000000000000001000: n6741 = 1'b0;
      25'b0000000000000000000000100: n6741 = 1'b0;
      25'b0000000000000000000000010: n6741 = 1'b0;
      25'b0000000000000000000000001: n6741 = 1'b0;
      default: n6741 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  assign n6743 = n6568[2:0]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6744 = n6638[2:0]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6747 = 3'b000;
      25'b0100000000000000000000000: n6747 = 3'b000;
      25'b0010000000000000000000000: n6747 = n6744;
      25'b0001000000000000000000000: n6747 = n6743;
      25'b0000100000000000000000000: n6747 = 3'b000;
      25'b0000010000000000000000000: n6747 = n6450;
      25'b0000001000000000000000000: n6747 = 3'b000;
      25'b0000000100000000000000000: n6747 = n6355;
      25'b0000000010000000000000000: n6747 = n6311;
      25'b0000000001000000000000000: n6747 = n6261;
      25'b0000000000100000000000000: n6747 = n6176;
      25'b0000000000010000000000000: n6747 = 3'b000;
      25'b0000000000001000000000000: n6747 = 3'b000;
      25'b0000000000000100000000000: n6747 = 3'b000;
      25'b0000000000000010000000000: n6747 = 3'b010;
      25'b0000000000000001000000000: n6747 = n6046;
      25'b0000000000000000100000000: n6747 = n5993;
      25'b0000000000000000010000000: n6747 = 3'b000;
      25'b0000000000000000001000000: n6747 = n5879;
      25'b0000000000000000000100000: n6747 = 3'b000;
      25'b0000000000000000000010000: n6747 = 3'b000;
      25'b0000000000000000000001000: n6747 = 3'b000;
      25'b0000000000000000000000100: n6747 = 3'b000;
      25'b0000000000000000000000010: n6747 = 3'b000;
      25'b0000000000000000000000001: n6747 = 3'b000;
      default: n6747 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1932:33 */
  assign n6749 = n6568[3]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6750 = n6638[3]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6753 = 1'b0;
      25'b0100000000000000000000000: n6753 = 1'b0;
      25'b0010000000000000000000000: n6753 = n6750;
      25'b0001000000000000000000000: n6753 = n6749;
      25'b0000100000000000000000000: n6753 = 1'b0;
      25'b0000010000000000000000000: n6753 = 1'b0;
      25'b0000001000000000000000000: n6753 = 1'b0;
      25'b0000000100000000000000000: n6753 = 1'b0;
      25'b0000000010000000000000000: n6753 = 1'b0;
      25'b0000000001000000000000000: n6753 = 1'b0;
      25'b0000000000100000000000000: n6753 = 1'b0;
      25'b0000000000010000000000000: n6753 = 1'b0;
      25'b0000000000001000000000000: n6753 = 1'b0;
      25'b0000000000000100000000000: n6753 = 1'b0;
      25'b0000000000000010000000000: n6753 = 1'b1;
      25'b0000000000000001000000000: n6753 = 1'b0;
      25'b0000000000000000100000000: n6753 = 1'b0;
      25'b0000000000000000010000000: n6753 = 1'b0;
      25'b0000000000000000001000000: n6753 = n5881;
      25'b0000000000000000000100000: n6753 = 1'b0;
      25'b0000000000000000000010000: n6753 = 1'b0;
      25'b0000000000000000000001000: n6753 = 1'b0;
      25'b0000000000000000000000100: n6753 = 1'b0;
      25'b0000000000000000000000010: n6753 = 1'b0;
      25'b0000000000000000000000001: n6753 = 1'b0;
      default: n6753 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  assign n6754 = n5939[0]; // extract
  /*# t80_mcode.vhd:1696:33 */
  assign n6755 = n5996[0]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6756 = n6049[0]; // extract
  /*# t80_mcode.vhd:1838:33 */
  assign n6758 = n6313[0]; // extract
  /*# t80_mcode.vhd:1860:33 */
  assign n6759 = n6357[0]; // extract
  /*# t80_mcode.vhd:1916:33 */
  assign n6760 = n6500[0]; // extract
  /*# t80_mcode.vhd:1932:33 */
  assign n6761 = n6572[0]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6762 = n6642[0]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6765 = 1'b0;
      25'b0100000000000000000000000: n6765 = 1'b0;
      25'b0010000000000000000000000: n6765 = n6762;
      25'b0001000000000000000000000: n6765 = n6761;
      25'b0000100000000000000000000: n6765 = n6760;
      25'b0000010000000000000000000: n6765 = 1'b0;
      25'b0000001000000000000000000: n6765 = 1'b0;
      25'b0000000100000000000000000: n6765 = n6759;
      25'b0000000010000000000000000: n6765 = n6758;
      25'b0000000001000000000000000: n6765 = n6263;
      25'b0000000000100000000000000: n6765 = n6178;
      25'b0000000000010000000000000: n6765 = 1'b0;
      25'b0000000000001000000000000: n6765 = 1'b0;
      25'b0000000000000100000000000: n6765 = 1'b0;
      25'b0000000000000010000000000: n6765 = 1'b1;
      25'b0000000000000001000000000: n6765 = n6756;
      25'b0000000000000000100000000: n6765 = n6755;
      25'b0000000000000000010000000: n6765 = n6754;
      25'b0000000000000000001000000: n6765 = 1'b0;
      25'b0000000000000000000100000: n6765 = 1'b0;
      25'b0000000000000000000010000: n6765 = 1'b0;
      25'b0000000000000000000001000: n6765 = 1'b0;
      25'b0000000000000000000000100: n6765 = 1'b0;
      25'b0000000000000000000000010: n6765 = 1'b0;
      25'b0000000000000000000000001: n6765 = 1'b0;
      default: n6765 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  assign n6766 = n5939[2:1]; // extract
  /*# t80_mcode.vhd:1696:33 */
  assign n6767 = n5996[2:1]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6768 = n6049[2:1]; // extract
  /*# t80_mcode.vhd:1838:33 */
  assign n6770 = n6313[2:1]; // extract
  /*# t80_mcode.vhd:1860:33 */
  assign n6771 = n6357[2:1]; // extract
  /*# t80_mcode.vhd:1916:33 */
  assign n6772 = n6500[2:1]; // extract
  /*# t80_mcode.vhd:1932:33 */
  assign n6773 = n6572[2:1]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6774 = n6642[2:1]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6777 = 2'b00;
      25'b0100000000000000000000000: n6777 = 2'b00;
      25'b0010000000000000000000000: n6777 = n6774;
      25'b0001000000000000000000000: n6777 = n6773;
      25'b0000100000000000000000000: n6777 = n6772;
      25'b0000010000000000000000000: n6777 = 2'b00;
      25'b0000001000000000000000000: n6777 = 2'b00;
      25'b0000000100000000000000000: n6777 = n6771;
      25'b0000000010000000000000000: n6777 = n6770;
      25'b0000000001000000000000000: n6777 = n6265;
      25'b0000000000100000000000000: n6777 = n6180;
      25'b0000000000010000000000000: n6777 = 2'b00;
      25'b0000000000001000000000000: n6777 = 2'b00;
      25'b0000000000000100000000000: n6777 = 2'b00;
      25'b0000000000000010000000000: n6777 = 2'b11;
      25'b0000000000000001000000000: n6777 = n6768;
      25'b0000000000000000100000000: n6777 = n6767;
      25'b0000000000000000010000000: n6777 = n6766;
      25'b0000000000000000001000000: n6777 = 2'b00;
      25'b0000000000000000000100000: n6777 = 2'b00;
      25'b0000000000000000000010000: n6777 = 2'b00;
      25'b0000000000000000000001000: n6777 = 2'b00;
      25'b0000000000000000000000100: n6777 = 2'b00;
      25'b0000000000000000000000010: n6777 = 2'b00;
      25'b0000000000000000000000001: n6777 = 2'b00;
      default: n6777 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1663:33 */
  assign n6778 = n5939[3]; // extract
  /*# t80_mcode.vhd:1696:33 */
  assign n6779 = n5996[3]; // extract
  /*# t80_mcode.vhd:1727:33 */
  assign n6780 = n6049[3]; // extract
  /*# t80_mcode.vhd:1932:33 */
  assign n6782 = n6572[3]; // extract
  /*# t80_mcode.vhd:1963:33 */
  assign n6783 = n6642[3]; // extract
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6786 = 1'b0;
      25'b0100000000000000000000000: n6786 = 1'b0;
      25'b0010000000000000000000000: n6786 = n6783;
      25'b0001000000000000000000000: n6786 = n6782;
      25'b0000100000000000000000000: n6786 = n6502;
      25'b0000010000000000000000000: n6786 = 1'b0;
      25'b0000001000000000000000000: n6786 = 1'b0;
      25'b0000000100000000000000000: n6786 = 1'b0;
      25'b0000000010000000000000000: n6786 = 1'b0;
      25'b0000000001000000000000000: n6786 = n6267;
      25'b0000000000100000000000000: n6786 = n6182;
      25'b0000000000010000000000000: n6786 = 1'b0;
      25'b0000000000001000000000000: n6786 = 1'b0;
      25'b0000000000000100000000000: n6786 = 1'b0;
      25'b0000000000000010000000000: n6786 = 1'b0;
      25'b0000000000000001000000000: n6786 = n6780;
      25'b0000000000000000100000000: n6786 = n6779;
      25'b0000000000000000010000000: n6786 = n6778;
      25'b0000000000000000001000000: n6786 = 1'b0;
      25'b0000000000000000000100000: n6786 = 1'b0;
      25'b0000000000000000000010000: n6786 = 1'b0;
      25'b0000000000000000000001000: n6786 = 1'b0;
      25'b0000000000000000000000100: n6786 = 1'b0;
      25'b0000000000000000000000010: n6786 = 1'b0;
      25'b0000000000000000000000001: n6786 = 1'b0;
      default: n6786 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6789 = n2024;
      25'b0100000000000000000000000: n6789 = n2024;
      25'b0010000000000000000000000: n6789 = n6644;
      25'b0001000000000000000000000: n6789 = n6574;
      25'b0000100000000000000000000: n6789 = n2024;
      25'b0000010000000000000000000: n6789 = n2024;
      25'b0000001000000000000000000: n6789 = n2024;
      25'b0000000100000000000000000: n6789 = n6359;
      25'b0000000010000000000000000: n6789 = n6315;
      25'b0000000001000000000000000: n6789 = n6270;
      25'b0000000000100000000000000: n6789 = n6185;
      25'b0000000000010000000000000: n6789 = n2024;
      25'b0000000000001000000000000: n6789 = n2024;
      25'b0000000000000100000000000: n6789 = n2024;
      25'b0000000000000010000000000: n6789 = 4'b0010;
      25'b0000000000000001000000000: n6789 = n6051;
      25'b0000000000000000100000000: n6789 = n5998;
      25'b0000000000000000010000000: n6789 = n2024;
      25'b0000000000000000001000000: n6789 = n2024;
      25'b0000000000000000000100000: n6789 = n2024;
      25'b0000000000000000000010000: n6789 = n2024;
      25'b0000000000000000000001000: n6789 = n2024;
      25'b0000000000000000000000100: n6789 = n2024;
      25'b0000000000000000000000010: n6789 = n2024;
      25'b0000000000000000000000001: n6789 = n2024;
      default: n6789 = 4'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6793 = 1'b0;
      25'b0100000000000000000000000: n6793 = 1'b0;
      25'b0010000000000000000000000: n6793 = n6647;
      25'b0001000000000000000000000: n6793 = n6577;
      25'b0000100000000000000000000: n6793 = 1'b0;
      25'b0000010000000000000000000: n6793 = 1'b0;
      25'b0000001000000000000000000: n6793 = 1'b0;
      25'b0000000100000000000000000: n6793 = n6362;
      25'b0000000010000000000000000: n6793 = n6318;
      25'b0000000001000000000000000: n6793 = n6274;
      25'b0000000000100000000000000: n6793 = n6189;
      25'b0000000000010000000000000: n6793 = 1'b0;
      25'b0000000000001000000000000: n6793 = 1'b0;
      25'b0000000000000100000000000: n6793 = 1'b0;
      25'b0000000000000010000000000: n6793 = 1'b1;
      25'b0000000000000001000000000: n6793 = n6054;
      25'b0000000000000000100000000: n6793 = 1'b0;
      25'b0000000000000000010000000: n6793 = 1'b0;
      25'b0000000000000000001000000: n6793 = 1'b0;
      25'b0000000000000000000100000: n6793 = 1'b0;
      25'b0000000000000000000010000: n6793 = 1'b0;
      25'b0000000000000000000001000: n6793 = 1'b0;
      25'b0000000000000000000000100: n6793 = 1'b0;
      25'b0000000000000000000000010: n6793 = 1'b0;
      25'b0000000000000000000000001: n6793 = 1'b0;
      default: n6793 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6796 = 1'b0;
      25'b0100000000000000000000000: n6796 = 1'b0;
      25'b0010000000000000000000000: n6796 = 1'b0;
      25'b0001000000000000000000000: n6796 = 1'b0;
      25'b0000100000000000000000000: n6796 = 1'b0;
      25'b0000010000000000000000000: n6796 = 1'b0;
      25'b0000001000000000000000000: n6796 = 1'b0;
      25'b0000000100000000000000000: n6796 = 1'b0;
      25'b0000000010000000000000000: n6796 = 1'b0;
      25'b0000000001000000000000000: n6796 = 1'b0;
      25'b0000000000100000000000000: n6796 = 1'b0;
      25'b0000000000010000000000000: n6796 = 1'b0;
      25'b0000000000001000000000000: n6796 = 1'b0;
      25'b0000000000000100000000000: n6796 = 1'b0;
      25'b0000000000000010000000000: n6796 = 1'b0;
      25'b0000000000000001000000000: n6796 = n6057;
      25'b0000000000000000100000000: n6796 = 1'b0;
      25'b0000000000000000010000000: n6796 = 1'b0;
      25'b0000000000000000001000000: n6796 = 1'b0;
      25'b0000000000000000000100000: n6796 = 1'b0;
      25'b0000000000000000000010000: n6796 = 1'b0;
      25'b0000000000000000000001000: n6796 = 1'b0;
      25'b0000000000000000000000100: n6796 = 1'b0;
      25'b0000000000000000000000010: n6796 = 1'b0;
      25'b0000000000000000000000001: n6796 = 1'b0;
      default: n6796 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6799 = 3'b111;
      25'b0100000000000000000000000: n6799 = 3'b111;
      25'b0010000000000000000000000: n6799 = n6651;
      25'b0001000000000000000000000: n6799 = n6581;
      25'b0000100000000000000000000: n6799 = n6505;
      25'b0000010000000000000000000: n6799 = n6453;
      25'b0000001000000000000000000: n6799 = n6396;
      25'b0000000100000000000000000: n6799 = n6366;
      25'b0000000010000000000000000: n6799 = n6322;
      25'b0000000001000000000000000: n6799 = 3'b111;
      25'b0000000000100000000000000: n6799 = 3'b111;
      25'b0000000000010000000000000: n6799 = 3'b111;
      25'b0000000000001000000000000: n6799 = 3'b111;
      25'b0000000000000100000000000: n6799 = 3'b111;
      25'b0000000000000010000000000: n6799 = 3'b111;
      25'b0000000000000001000000000: n6799 = n6060;
      25'b0000000000000000100000000: n6799 = n6002;
      25'b0000000000000000010000000: n6799 = n5943;
      25'b0000000000000000001000000: n6799 = n5885;
      25'b0000000000000000000100000: n6799 = 3'b111;
      25'b0000000000000000000010000: n6799 = 3'b111;
      25'b0000000000000000000001000: n6799 = 3'b111;
      25'b0000000000000000000000100: n6799 = 3'b111;
      25'b0000000000000000000000010: n6799 = 3'b111;
      25'b0000000000000000000000001: n6799 = 3'b111;
      default: n6799 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6802 = 1'b0;
      25'b0100000000000000000000000: n6802 = 1'b0;
      25'b0010000000000000000000000: n6802 = n6654;
      25'b0001000000000000000000000: n6802 = n6584;
      25'b0000100000000000000000000: n6802 = n6508;
      25'b0000010000000000000000000: n6802 = n6456;
      25'b0000001000000000000000000: n6802 = 1'b0;
      25'b0000000100000000000000000: n6802 = 1'b0;
      25'b0000000010000000000000000: n6802 = 1'b0;
      25'b0000000001000000000000000: n6802 = 1'b0;
      25'b0000000000100000000000000: n6802 = 1'b0;
      25'b0000000000010000000000000: n6802 = 1'b0;
      25'b0000000000001000000000000: n6802 = 1'b0;
      25'b0000000000000100000000000: n6802 = 1'b0;
      25'b0000000000000010000000000: n6802 = 1'b0;
      25'b0000000000000001000000000: n6802 = 1'b0;
      25'b0000000000000000100000000: n6802 = 1'b0;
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
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6805 = 1'b0;
      25'b0100000000000000000000000: n6805 = 1'b0;
      25'b0010000000000000000000000: n6805 = 1'b0;
      25'b0001000000000000000000000: n6805 = 1'b0;
      25'b0000100000000000000000000: n6805 = 1'b0;
      25'b0000010000000000000000000: n6805 = 1'b0;
      25'b0000001000000000000000000: n6805 = n6399;
      25'b0000000100000000000000000: n6805 = 1'b0;
      25'b0000000010000000000000000: n6805 = 1'b0;
      25'b0000000001000000000000000: n6805 = 1'b0;
      25'b0000000000100000000000000: n6805 = 1'b0;
      25'b0000000000010000000000000: n6805 = 1'b0;
      25'b0000000000001000000000000: n6805 = 1'b0;
      25'b0000000000000100000000000: n6805 = 1'b0;
      25'b0000000000000010000000000: n6805 = 1'b0;
      25'b0000000000000001000000000: n6805 = 1'b0;
      25'b0000000000000000100000000: n6805 = 1'b0;
      25'b0000000000000000010000000: n6805 = 1'b0;
      25'b0000000000000000001000000: n6805 = 1'b0;
      25'b0000000000000000000100000: n6805 = 1'b0;
      25'b0000000000000000000010000: n6805 = 1'b0;
      25'b0000000000000000000001000: n6805 = 1'b0;
      25'b0000000000000000000000100: n6805 = 1'b0;
      25'b0000000000000000000000010: n6805 = 1'b0;
      25'b0000000000000000000000001: n6805 = 1'b0;
      default: n6805 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6808 = 1'b0;
      25'b0100000000000000000000000: n6808 = 1'b0;
      25'b0010000000000000000000000: n6808 = 1'b0;
      25'b0001000000000000000000000: n6808 = 1'b0;
      25'b0000100000000000000000000: n6808 = 1'b0;
      25'b0000010000000000000000000: n6808 = 1'b0;
      25'b0000001000000000000000000: n6808 = n6402;
      25'b0000000100000000000000000: n6808 = 1'b0;
      25'b0000000010000000000000000: n6808 = 1'b0;
      25'b0000000001000000000000000: n6808 = 1'b0;
      25'b0000000000100000000000000: n6808 = 1'b0;
      25'b0000000000010000000000000: n6808 = 1'b0;
      25'b0000000000001000000000000: n6808 = 1'b0;
      25'b0000000000000100000000000: n6808 = 1'b0;
      25'b0000000000000010000000000: n6808 = 1'b0;
      25'b0000000000000001000000000: n6808 = 1'b0;
      25'b0000000000000000100000000: n6808 = 1'b0;
      25'b0000000000000000010000000: n6808 = n5946;
      25'b0000000000000000001000000: n6808 = n5888;
      25'b0000000000000000000100000: n6808 = 1'b0;
      25'b0000000000000000000010000: n6808 = 1'b0;
      25'b0000000000000000000001000: n6808 = 1'b0;
      25'b0000000000000000000000100: n6808 = 1'b0;
      25'b0000000000000000000000010: n6808 = 1'b0;
      25'b0000000000000000000000001: n6808 = 1'b0;
      default: n6808 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6811 = 1'b0;
      25'b0100000000000000000000000: n6811 = 1'b0;
      25'b0010000000000000000000000: n6811 = 1'b0;
      25'b0001000000000000000000000: n6811 = 1'b0;
      25'b0000100000000000000000000: n6811 = 1'b0;
      25'b0000010000000000000000000: n6811 = 1'b0;
      25'b0000001000000000000000000: n6811 = n6405;
      25'b0000000100000000000000000: n6811 = 1'b0;
      25'b0000000010000000000000000: n6811 = 1'b0;
      25'b0000000001000000000000000: n6811 = 1'b0;
      25'b0000000000100000000000000: n6811 = 1'b0;
      25'b0000000000010000000000000: n6811 = 1'b0;
      25'b0000000000001000000000000: n6811 = 1'b0;
      25'b0000000000000100000000000: n6811 = 1'b0;
      25'b0000000000000010000000000: n6811 = 1'b0;
      25'b0000000000000001000000000: n6811 = 1'b0;
      25'b0000000000000000100000000: n6811 = 1'b0;
      25'b0000000000000000010000000: n6811 = n5949;
      25'b0000000000000000001000000: n6811 = n5891;
      25'b0000000000000000000100000: n6811 = 1'b0;
      25'b0000000000000000000010000: n6811 = 1'b0;
      25'b0000000000000000000001000: n6811 = 1'b0;
      25'b0000000000000000000000100: n6811 = 1'b0;
      25'b0000000000000000000000010: n6811 = 1'b0;
      25'b0000000000000000000000001: n6811 = 1'b0;
      default: n6811 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6818 = 3'b000;
      25'b0100000000000000000000000: n6818 = 3'b000;
      25'b0010000000000000000000000: n6818 = 3'b000;
      25'b0001000000000000000000000: n6818 = 3'b000;
      25'b0000100000000000000000000: n6818 = 3'b000;
      25'b0000010000000000000000000: n6818 = 3'b000;
      25'b0000001000000000000000000: n6818 = 3'b000;
      25'b0000000100000000000000000: n6818 = 3'b000;
      25'b0000000010000000000000000: n6818 = 3'b000;
      25'b0000000001000000000000000: n6818 = 3'b000;
      25'b0000000000100000000000000: n6818 = 3'b000;
      25'b0000000000010000000000000: n6818 = 3'b000;
      25'b0000000000001000000000000: n6818 = 3'b000;
      25'b0000000000000100000000000: n6818 = 3'b000;
      25'b0000000000000010000000000: n6818 = 3'b000;
      25'b0000000000000001000000000: n6818 = 3'b000;
      25'b0000000000000000100000000: n6818 = 3'b000;
      25'b0000000000000000010000000: n6818 = 3'b000;
      25'b0000000000000000001000000: n6818 = 3'b000;
      25'b0000000000000000000100000: n6818 = 3'b111;
      25'b0000000000000000000010000: n6818 = 3'b110;
      25'b0000000000000000000001000: n6818 = 3'b101;
      25'b0000000000000000000000100: n6818 = 3'b100;
      25'b0000000000000000000000010: n6818 = 3'b000;
      25'b0000000000000000000000001: n6818 = 3'b000;
      default: n6818 = 3'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6821 = 1'b0;
      25'b0100000000000000000000000: n6821 = 1'b0;
      25'b0010000000000000000000000: n6821 = 1'b0;
      25'b0001000000000000000000000: n6821 = 1'b0;
      25'b0000100000000000000000000: n6821 = 1'b0;
      25'b0000010000000000000000000: n6821 = 1'b0;
      25'b0000001000000000000000000: n6821 = n6408;
      25'b0000000100000000000000000: n6821 = 1'b0;
      25'b0000000010000000000000000: n6821 = 1'b0;
      25'b0000000001000000000000000: n6821 = 1'b0;
      25'b0000000000100000000000000: n6821 = 1'b0;
      25'b0000000000010000000000000: n6821 = 1'b0;
      25'b0000000000001000000000000: n6821 = 1'b0;
      25'b0000000000000100000000000: n6821 = 1'b0;
      25'b0000000000000010000000000: n6821 = 1'b0;
      25'b0000000000000001000000000: n6821 = 1'b0;
      25'b0000000000000000100000000: n6821 = 1'b0;
      25'b0000000000000000010000000: n6821 = 1'b0;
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
    case (n6694)
      25'b1000000000000000000000000: n6824 = 1'b0;
      25'b0100000000000000000000000: n6824 = 1'b0;
      25'b0010000000000000000000000: n6824 = 1'b0;
      25'b0001000000000000000000000: n6824 = 1'b0;
      25'b0000100000000000000000000: n6824 = 1'b0;
      25'b0000010000000000000000000: n6824 = 1'b0;
      25'b0000001000000000000000000: n6824 = 1'b0;
      25'b0000000100000000000000000: n6824 = 1'b0;
      25'b0000000010000000000000000: n6824 = 1'b0;
      25'b0000000001000000000000000: n6824 = 1'b0;
      25'b0000000000100000000000000: n6824 = 1'b0;
      25'b0000000000010000000000000: n6824 = 1'b0;
      25'b0000000000001000000000000: n6824 = 1'b0;
      25'b0000000000000100000000000: n6824 = 1'b0;
      25'b0000000000000010000000000: n6824 = 1'b0;
      25'b0000000000000001000000000: n6824 = 1'b0;
      25'b0000000000000000100000000: n6824 = n6005;
      25'b0000000000000000010000000: n6824 = 1'b0;
      25'b0000000000000000001000000: n6824 = 1'b0;
      25'b0000000000000000000100000: n6824 = 1'b0;
      25'b0000000000000000000010000: n6824 = 1'b0;
      25'b0000000000000000000001000: n6824 = 1'b0;
      25'b0000000000000000000000100: n6824 = 1'b0;
      25'b0000000000000000000000010: n6824 = 1'b0;
      25'b0000000000000000000000001: n6824 = 1'b0;
      default: n6824 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6827 = 1'b0;
      25'b0100000000000000000000000: n6827 = 1'b0;
      25'b0010000000000000000000000: n6827 = 1'b0;
      25'b0001000000000000000000000: n6827 = 1'b0;
      25'b0000100000000000000000000: n6827 = 1'b0;
      25'b0000010000000000000000000: n6827 = 1'b0;
      25'b0000001000000000000000000: n6827 = 1'b0;
      25'b0000000100000000000000000: n6827 = 1'b0;
      25'b0000000010000000000000000: n6827 = 1'b0;
      25'b0000000001000000000000000: n6827 = 1'b0;
      25'b0000000000100000000000000: n6827 = 1'b0;
      25'b0000000000010000000000000: n6827 = 1'b0;
      25'b0000000000001000000000000: n6827 = 1'b0;
      25'b0000000000000100000000000: n6827 = 1'b0;
      25'b0000000000000010000000000: n6827 = 1'b0;
      25'b0000000000000001000000000: n6827 = n6063;
      25'b0000000000000000100000000: n6827 = 1'b0;
      25'b0000000000000000010000000: n6827 = 1'b0;
      25'b0000000000000000001000000: n6827 = 1'b0;
      25'b0000000000000000000100000: n6827 = 1'b0;
      25'b0000000000000000000010000: n6827 = 1'b0;
      25'b0000000000000000000001000: n6827 = 1'b0;
      25'b0000000000000000000000100: n6827 = 1'b0;
      25'b0000000000000000000000010: n6827 = 1'b0;
      25'b0000000000000000000000001: n6827 = 1'b0;
      default: n6827 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6830 = 1'b0;
      25'b0100000000000000000000000: n6830 = 1'b0;
      25'b0010000000000000000000000: n6830 = n6657;
      25'b0001000000000000000000000: n6830 = n6587;
      25'b0000100000000000000000000: n6830 = 1'b0;
      25'b0000010000000000000000000: n6830 = 1'b0;
      25'b0000001000000000000000000: n6830 = 1'b0;
      25'b0000000100000000000000000: n6830 = 1'b0;
      25'b0000000010000000000000000: n6830 = 1'b0;
      25'b0000000001000000000000000: n6830 = 1'b0;
      25'b0000000000100000000000000: n6830 = 1'b0;
      25'b0000000000010000000000000: n6830 = 1'b0;
      25'b0000000000001000000000000: n6830 = 1'b0;
      25'b0000000000000100000000000: n6830 = 1'b0;
      25'b0000000000000010000000000: n6830 = 1'b0;
      25'b0000000000000001000000000: n6830 = 1'b0;
      25'b0000000000000000100000000: n6830 = 1'b0;
      25'b0000000000000000010000000: n6830 = 1'b0;
      25'b0000000000000000001000000: n6830 = 1'b0;
      25'b0000000000000000000100000: n6830 = 1'b0;
      25'b0000000000000000000010000: n6830 = 1'b0;
      25'b0000000000000000000001000: n6830 = 1'b0;
      25'b0000000000000000000000100: n6830 = 1'b0;
      25'b0000000000000000000000010: n6830 = 1'b0;
      25'b0000000000000000000000001: n6830 = 1'b0;
      default: n6830 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6833 = 1'b0;
      25'b0100000000000000000000000: n6833 = 1'b0;
      25'b0010000000000000000000000: n6833 = 1'b0;
      25'b0001000000000000000000000: n6833 = 1'b0;
      25'b0000100000000000000000000: n6833 = 1'b0;
      25'b0000010000000000000000000: n6833 = 1'b0;
      25'b0000001000000000000000000: n6833 = 1'b0;
      25'b0000000100000000000000000: n6833 = 1'b0;
      25'b0000000010000000000000000: n6833 = n6325;
      25'b0000000001000000000000000: n6833 = 1'b0;
      25'b0000000000100000000000000: n6833 = 1'b0;
      25'b0000000000010000000000000: n6833 = 1'b0;
      25'b0000000000001000000000000: n6833 = 1'b0;
      25'b0000000000000100000000000: n6833 = 1'b0;
      25'b0000000000000010000000000: n6833 = 1'b0;
      25'b0000000000000001000000000: n6833 = 1'b0;
      25'b0000000000000000100000000: n6833 = 1'b0;
      25'b0000000000000000010000000: n6833 = 1'b0;
      25'b0000000000000000001000000: n6833 = 1'b0;
      25'b0000000000000000000100000: n6833 = 1'b0;
      25'b0000000000000000000010000: n6833 = 1'b0;
      25'b0000000000000000000001000: n6833 = 1'b0;
      25'b0000000000000000000000100: n6833 = 1'b0;
      25'b0000000000000000000000010: n6833 = 1'b0;
      25'b0000000000000000000000001: n6833 = 1'b0;
      default: n6833 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6836 = 1'b0;
      25'b0100000000000000000000000: n6836 = 1'b0;
      25'b0010000000000000000000000: n6836 = 1'b0;
      25'b0001000000000000000000000: n6836 = 1'b0;
      25'b0000100000000000000000000: n6836 = 1'b0;
      25'b0000010000000000000000000: n6836 = 1'b0;
      25'b0000001000000000000000000: n6836 = 1'b0;
      25'b0000000100000000000000000: n6836 = n6369;
      25'b0000000010000000000000000: n6836 = 1'b0;
      25'b0000000001000000000000000: n6836 = 1'b0;
      25'b0000000000100000000000000: n6836 = 1'b0;
      25'b0000000000010000000000000: n6836 = 1'b0;
      25'b0000000000001000000000000: n6836 = 1'b0;
      25'b0000000000000100000000000: n6836 = 1'b0;
      25'b0000000000000010000000000: n6836 = 1'b0;
      25'b0000000000000001000000000: n6836 = 1'b0;
      25'b0000000000000000100000000: n6836 = 1'b0;
      25'b0000000000000000010000000: n6836 = 1'b0;
      25'b0000000000000000001000000: n6836 = 1'b0;
      25'b0000000000000000000100000: n6836 = 1'b0;
      25'b0000000000000000000010000: n6836 = 1'b0;
      25'b0000000000000000000001000: n6836 = 1'b0;
      25'b0000000000000000000000100: n6836 = 1'b0;
      25'b0000000000000000000000010: n6836 = 1'b0;
      25'b0000000000000000000000001: n6836 = 1'b0;
      default: n6836 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6839 = 1'b0;
      25'b0100000000000000000000000: n6839 = 1'b0;
      25'b0010000000000000000000000: n6839 = 1'b0;
      25'b0001000000000000000000000: n6839 = 1'b0;
      25'b0000100000000000000000000: n6839 = 1'b0;
      25'b0000010000000000000000000: n6839 = n6459;
      25'b0000001000000000000000000: n6839 = 1'b0;
      25'b0000000100000000000000000: n6839 = 1'b0;
      25'b0000000010000000000000000: n6839 = 1'b0;
      25'b0000000001000000000000000: n6839 = 1'b0;
      25'b0000000000100000000000000: n6839 = 1'b0;
      25'b0000000000010000000000000: n6839 = 1'b0;
      25'b0000000000001000000000000: n6839 = 1'b0;
      25'b0000000000000100000000000: n6839 = 1'b0;
      25'b0000000000000010000000000: n6839 = 1'b0;
      25'b0000000000000001000000000: n6839 = 1'b0;
      25'b0000000000000000100000000: n6839 = 1'b0;
      25'b0000000000000000010000000: n6839 = 1'b0;
      25'b0000000000000000001000000: n6839 = 1'b0;
      25'b0000000000000000000100000: n6839 = 1'b0;
      25'b0000000000000000000010000: n6839 = 1'b0;
      25'b0000000000000000000001000: n6839 = 1'b0;
      25'b0000000000000000000000100: n6839 = 1'b0;
      25'b0000000000000000000000010: n6839 = 1'b0;
      25'b0000000000000000000000001: n6839 = 1'b0;
      default: n6839 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6842 = 2'b00;
      25'b0100000000000000000000000: n6842 = 2'b00;
      25'b0010000000000000000000000: n6842 = n6660;
      25'b0001000000000000000000000: n6842 = n6590;
      25'b0000100000000000000000000: n6842 = n6511;
      25'b0000010000000000000000000: n6842 = n6462;
      25'b0000001000000000000000000: n6842 = 2'b00;
      25'b0000000100000000000000000: n6842 = n6372;
      25'b0000000010000000000000000: n6842 = n6328;
      25'b0000000001000000000000000: n6842 = n6277;
      25'b0000000000100000000000000: n6842 = n6192;
      25'b0000000000010000000000000: n6842 = 2'b00;
      25'b0000000000001000000000000: n6842 = 2'b00;
      25'b0000000000000100000000000: n6842 = 2'b00;
      25'b0000000000000010000000000: n6842 = 2'b00;
      25'b0000000000000001000000000: n6842 = 2'b00;
      25'b0000000000000000100000000: n6842 = 2'b00;
      25'b0000000000000000010000000: n6842 = 2'b00;
      25'b0000000000000000001000000: n6842 = 2'b00;
      25'b0000000000000000000100000: n6842 = 2'b00;
      25'b0000000000000000000010000: n6842 = 2'b00;
      25'b0000000000000000000001000: n6842 = 2'b00;
      25'b0000000000000000000000100: n6842 = 2'b00;
      25'b0000000000000000000000010: n6842 = 2'b00;
      25'b0000000000000000000000001: n6842 = 2'b00;
      default: n6842 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6848 = 2'b11;
      25'b0100000000000000000000000: n6848 = 2'b11;
      25'b0010000000000000000000000: n6848 = 2'b11;
      25'b0001000000000000000000000: n6848 = 2'b11;
      25'b0000100000000000000000000: n6848 = 2'b11;
      25'b0000010000000000000000000: n6848 = 2'b11;
      25'b0000001000000000000000000: n6848 = 2'b11;
      25'b0000000100000000000000000: n6848 = 2'b11;
      25'b0000000010000000000000000: n6848 = 2'b11;
      25'b0000000001000000000000000: n6848 = 2'b11;
      25'b0000000000100000000000000: n6848 = 2'b11;
      25'b0000000000010000000000000: n6848 = 2'b10;
      25'b0000000000001000000000000: n6848 = 2'b01;
      25'b0000000000000100000000000: n6848 = 2'b00;
      25'b0000000000000010000000000: n6848 = 2'b11;
      25'b0000000000000001000000000: n6848 = 2'b11;
      25'b0000000000000000100000000: n6848 = 2'b11;
      25'b0000000000000000010000000: n6848 = 2'b11;
      25'b0000000000000000001000000: n6848 = 2'b11;
      25'b0000000000000000000100000: n6848 = 2'b11;
      25'b0000000000000000000010000: n6848 = 2'b11;
      25'b0000000000000000000001000: n6848 = 2'b11;
      25'b0000000000000000000000100: n6848 = 2'b11;
      25'b0000000000000000000000010: n6848 = 2'b11;
      25'b0000000000000000000000001: n6848 = 2'b11;
      default: n6848 = 2'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6851 = 1'b0;
      25'b0100000000000000000000000: n6851 = 1'b0;
      25'b0010000000000000000000000: n6851 = n6663;
      25'b0001000000000000000000000: n6851 = n6593;
      25'b0000100000000000000000000: n6851 = 1'b0;
      25'b0000010000000000000000000: n6851 = 1'b0;
      25'b0000001000000000000000000: n6851 = 1'b0;
      25'b0000000100000000000000000: n6851 = n6375;
      25'b0000000010000000000000000: n6851 = n6331;
      25'b0000000001000000000000000: n6851 = n6281;
      25'b0000000000100000000000000: n6851 = n6196;
      25'b0000000000010000000000000: n6851 = 1'b0;
      25'b0000000000001000000000000: n6851 = 1'b0;
      25'b0000000000000100000000000: n6851 = 1'b0;
      25'b0000000000000010000000000: n6851 = 1'b0;
      25'b0000000000000001000000000: n6851 = n6067;
      25'b0000000000000000100000000: n6851 = n6008;
      25'b0000000000000000010000000: n6851 = 1'b0;
      25'b0000000000000000001000000: n6851 = 1'b0;
      25'b0000000000000000000100000: n6851 = 1'b0;
      25'b0000000000000000000010000: n6851 = 1'b0;
      25'b0000000000000000000001000: n6851 = 1'b0;
      25'b0000000000000000000000100: n6851 = 1'b0;
      25'b0000000000000000000000010: n6851 = 1'b0;
      25'b0000000000000000000000001: n6851 = 1'b0;
      default: n6851 = 1'bX;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  always @*
    case (n6694)
      25'b1000000000000000000000000: n6854 = 1'b0;
      25'b0100000000000000000000000: n6854 = 1'b0;
      25'b0010000000000000000000000: n6854 = n6666;
      25'b0001000000000000000000000: n6854 = n6596;
      25'b0000100000000000000000000: n6854 = n6514;
      25'b0000010000000000000000000: n6854 = 1'b0;
      25'b0000001000000000000000000: n6854 = 1'b0;
      25'b0000000100000000000000000: n6854 = n6378;
      25'b0000000010000000000000000: n6854 = n6334;
      25'b0000000001000000000000000: n6854 = 1'b0;
      25'b0000000000100000000000000: n6854 = 1'b0;
      25'b0000000000010000000000000: n6854 = 1'b0;
      25'b0000000000001000000000000: n6854 = 1'b0;
      25'b0000000000000100000000000: n6854 = 1'b0;
      25'b0000000000000010000000000: n6854 = 1'b0;
      25'b0000000000000001000000000: n6854 = 1'b0;
      25'b0000000000000000100000000: n6854 = n6011;
      25'b0000000000000000010000000: n6854 = n5953;
      25'b0000000000000000001000000: n6854 = 1'b0;
      25'b0000000000000000000100000: n6854 = 1'b0;
      25'b0000000000000000000010000: n6854 = 1'b0;
      25'b0000000000000000000001000: n6854 = 1'b0;
      25'b0000000000000000000000100: n6854 = 1'b0;
      25'b0000000000000000000000010: n6854 = 1'b0;
      25'b0000000000000000000000001: n6854 = 1'b0;
      default: n6854 = 1'bX;
    endcase
  /*# t80_mcode.vhd:262:17 */
  assign n6855 = {n5312, n4224};
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6856 = n5290;
      2'b01: n6856 = n3986;
      default: n6856 = n6710;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6858 = n5292;
      2'b01: n6858 = n3991;
      default: n6858 = n6716;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6860 = 2'b00;
      2'b01: n6860 = n3997;
      default: n6860 = 2'b00;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6863 = 1'b0;
      2'b01: n6863 = n4000;
      default: n6863 = n6719;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6866 = 1'b0;
      2'b01: n6866 = n4003;
      default: n6866 = n6722;
    endcase
  /*# t80_mcode.vhd:1580:25 */
  assign n6868 = n6728[1:0]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6870 = 2'b00;
      2'b01: n6870 = n4015;
      default: n6870 = n6868;
    endcase
  /*# t80_mcode.vhd:271:17 */
  assign n6871 = n4027[0]; // extract
  /*# t80_mcode.vhd:1580:25 */
  assign n6872 = n6728[2]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6874 = 1'b0;
      2'b01: n6874 = n6871;
      default: n6874 = n6872;
    endcase
  /*# t80_mcode.vhd:271:17 */
  assign n6875 = n4027[1]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6877 = 1'b0;
      2'b01: n6877 = n6875;
      default: n6877 = n6734;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6881 = n5295;
      2'b01: n6881 = n4036;
      default: n6881 = n6737;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6884 = 1'b0;
      2'b01: n6884 = n4039;
      default: n6884 = n6741;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6886 = n4225;
      2'b01: n6886 = n4043;
      default: n6886 = n6747;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6888 = 1'b0;
      2'b01: n6888 = n4047;
      default: n6888 = n6753;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  assign n6891 = n5297[0]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6892 = n6891;
      2'b01: n6892 = n4072;
      default: n6892 = n6765;
    endcase
  /*# t80_mcode.vhd:1368:13 */
  assign n6893 = n5297[2:1]; // extract
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6894 = n6893;
      2'b01: n6894 = n4097;
      default: n6894 = n6777;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6896 = 1'b0;
      2'b01: n6896 = n4116;
      default: n6896 = n6786;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6900 = n5299;
      2'b01: n6900 = n4122;
      default: n6900 = n6789;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6901 = n5302;
      2'b01: n6901 = n4130;
      default: n6901 = n6793;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6904 = 1'b0;
      2'b01: n6904 = n4135;
      default: n6904 = n6796;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6907 = 1'b0;
      2'b01: n6907 = n4138;
      default: n6907 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6909 = n5304;
      2'b01: n6909 = n4141;
      default: n6909 = n6799;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6912 = 1'b0;
      2'b01: n6912 = n4144;
      default: n6912 = n6802;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6915 = 1'b0;
      2'b01: n6915 = n4147;
      default: n6915 = n6805;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6918 = 1'b0;
      2'b01: n6918 = n4150;
      default: n6918 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6921 = 1'b0;
      2'b01: n6921 = n4154;
      default: n6921 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6924 = 1'b0;
      2'b01: n6924 = n4157;
      default: n6924 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6927 = 1'b0;
      2'b01: n6927 = n4160;
      default: n6927 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6930 = 1'b0;
      2'b01: n6930 = n4163;
      default: n6930 = n6808;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6933 = 1'b0;
      2'b01: n6933 = n4166;
      default: n6933 = n6811;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6936 = 1'b0;
      2'b01: n6936 = n4170;
      default: n6936 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6939 = 3'b000;
      2'b01: n6939 = 3'b000;
      default: n6939 = n6818;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6942 = 1'b0;
      2'b01: n6942 = n4174;
      default: n6942 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6945 = 1'b0;
      2'b01: n6945 = n4178;
      default: n6945 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6948 = 1'b0;
      2'b01: n6948 = n4182;
      default: n6948 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6951 = 1'b0;
      2'b01: n6951 = n4186;
      default: n6951 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6954 = 1'b0;
      2'b01: n6954 = n4189;
      default: n6954 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6957 = 1'b0;
      2'b01: n6957 = n4193;
      default: n6957 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6960 = 1'b0;
      2'b01: n6960 = n4197;
      default: n6960 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6963 = 1'b0;
      2'b01: n6963 = n4201;
      default: n6963 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6966 = 1'b0;
      2'b01: n6966 = 1'b0;
      default: n6966 = n6821;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6969 = 1'b0;
      2'b01: n6969 = 1'b0;
      default: n6969 = n6824;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6972 = 1'b0;
      2'b01: n6972 = 1'b0;
      default: n6972 = n6827;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6975 = 1'b0;
      2'b01: n6975 = 1'b0;
      default: n6975 = n6830;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6978 = 1'b0;
      2'b01: n6978 = 1'b0;
      default: n6978 = n6833;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6981 = 1'b0;
      2'b01: n6981 = 1'b0;
      default: n6981 = n6836;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6984 = 1'b0;
      2'b01: n6984 = 1'b0;
      default: n6984 = n6839;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6987 = 2'b00;
      2'b01: n6987 = n4204;
      default: n6987 = n6842;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6990 = 1'b0;
      2'b01: n6990 = n4208;
      default: n6990 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6993 = 1'b0;
      2'b01: n6993 = n4212;
      default: n6993 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6996 = 2'b11;
      2'b01: n6996 = 2'b11;
      default: n6996 = n6848;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n6999 = 1'b0;
      2'b01: n6999 = n4216;
      default: n6999 = 1'b0;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n7002 = 1'b0;
      2'b01: n7002 = n4219;
      default: n7002 = n6851;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n7004 = n5307;
      2'b01: n7004 = n4222;
      default: n7004 = n6854;
    endcase
  /*# t80_mcode.vhd:262:17 */
  always @*
    case (n6855)
      2'b10: n7007 = n5310;
      2'b01: n7007 = 1'b0;
      default: n7007 = 1'b0;
    endcase
  /*# t80_mcode.vhd:2052:35 */
  assign n7010 = mcycle == 3'b110;
  /*# t80_mcode.vhd:2060:40 */
  assign n7012 = ir == 8'b00110110;
  /*# t80_mcode.vhd:2060:60 */
  assign n7014 = ir == 8'b11001011;
  /*# t80_mcode.vhd:2060:53 */
  assign n7015 = n7012 | n7014;
  /*# t80_mcode.vhd:2052:25 */
  assign n7017 = n7020 ? 3'b111 : n6909;
  /*# t80_mcode.vhd:2052:25 */
  assign n7019 = n7010 ? 1'b1 : n6863;
  /*# t80_mcode.vhd:2052:25 */
  assign n7020 = n7015 & n7010;
  /*# t80_mcode.vhd:2064:35 */
  assign n7022 = mcycle == 3'b111;
  /*# t80_mcode.vhd:2068:41 */
  assign n7024 = iset != 2'b01;
  /*# t80_mcode.vhd:2064:25 */
  assign n7026 = n7043 ? 3'b010 : n7017;
  /*# t80_mcode.vhd:2073:40 */
  assign n7029 = ir == 8'b00110110;
  /*# t80_mcode.vhd:2073:61 */
  assign n7031 = iset == 2'b01;
  /*# t80_mcode.vhd:2073:53 */
  assign n7032 = n7029 | n7031;
  /*# t80_mcode.vhd:2064:25 */
  assign n7034 = n7039 ? 1'b1 : n7019;
  /*# t80_mcode.vhd:2073:33 */
  assign n7036 = n7032 ? n7002 : 1'b1;
  /*# t80_mcode.vhd:2064:25 */
  assign n7038 = n7022 ? 3'b101 : n6858;
  /*# t80_mcode.vhd:2064:25 */
  assign n7039 = n7032 & n7022;
  /*# t80_mcode.vhd:2064:25 */
  assign n7040 = {1'b0, n2015};
  /*# t80_mcode.vhd:108:17 */
  assign n7041 = {n6896, n6894, n6892};
  /*# t80_mcode.vhd:2064:25 */
  assign n7042 = n7022 ? n7040 : n7041;
  /*# t80_mcode.vhd:2064:25 */
  assign n7043 = n7024 & n7022;
  /*# t80_mcode.vhd:2064:25 */
  assign n7044 = n7022 ? n7036 : n7002;
  /*# t80_mcode.vhd:104:17 */
  assign n7048 = {n6877, n6874, n6870};
  /*# t80_mcode.vhd:107:17 */
  assign n7049 = {n6888, n6886};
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
  wire n845;
  wire n846;
  wire n848;
  wire n849;
  wire [6:0] n850;
  wire n851;
  wire n852;
  wire n853;
  wire [7:0] n854;
  wire [7:0] n855;
  wire [7:0] n856;
  wire n857;
  wire n860;
  wire n861;
  wire n863;
  wire n866;
  wire n867;
  wire n868;
  wire n869;
  wire n870;
  wire n871;
  wire n872;
  wire n873;
  wire n874;
  wire n875;
  wire n876;
  wire n877;
  wire n878;
  wire n879;
  wire n880;
  wire n881;
  wire n882;
  wire n883;
  wire [6:0] n884;
  wire [6:0] n885;
  wire [6:0] n886;
  wire n887;
  wire [30:0] n888;
  wire n890;
  wire n891;
  wire n892;
  wire n893;
  wire n894;
  wire [7:0] n895;
  wire [3:0] n896;
  wire [3:0] n897;
  wire [7:0] n898;
  wire [7:0] n899;
  wire [3:0] n900;
  wire [3:0] n901;
  wire [7:0] n902;
  wire [7:0] n903;
  wire [7:0] n904;
  wire n905;
  wire [4:0] n908;
  wire [4:0] n909;
  wire [4:0] n910;
  wire [4:0] n912;
  wire [30:0] n914;
  wire n916;
  wire n917;
  wire n918;
  wire n919;
  wire [2:0] n922;
  wire n923;
  wire n924;
  wire [2:0] n925;
  wire [2:0] n926;
  wire [1:0] n928;
  wire n929;
  wire [30:0] n930;
  wire n932;
  wire n933;
  wire n934;
  wire [7:0] n936;
  wire [7:0] n937;
  wire n938;
  wire n939;
  wire n940;
  wire n941;
  wire n942;
  wire n943;
  wire n945;
  wire n947;
  wire n948;
  wire [30:0] n949;
  wire n951;
  wire n952;
  wire n953;
  wire n954;
  wire n955;
  wire n957;
  wire n958;
  wire n959;
  wire n961;
  wire n963;
  wire n965;
  wire n967;
  wire n969;
  wire [4:0] n970;
  reg [7:0] n971;
  reg [7:0] n972;
  wire [7:0] n973;
  reg [7:0] n974;
  wire [7:0] n975;
  reg [7:0] n976;
  wire [7:0] n977;
  reg [7:0] n978;
  wire [7:0] n979;
  wire [7:0] n980;
  wire [7:0] n981;
  wire [7:0] n982;
  wire [7:0] n983;
  wire [15:0] n984;
  wire [15:0] n985;
  wire [15:0] n986;
  wire [7:0] n987;
  wire [7:0] n988;
  wire [7:0] n989;
  wire [7:0] n990;
  wire [7:0] n991;
  wire n992;
  wire [7:0] n993;
  wire [15:0] n994;
  wire [15:0] n995;
  wire n996;
  wire [15:0] n997;
  wire [7:0] n998;
  wire [1:0] n999;
  wire n1000;
  wire n1001;
  wire n1002;
  wire n1003;
  wire [4:0] n1004;
  wire n1005;
  wire n1006;
  wire [3:0] n1007;
  wire n1008;
  wire n1009;
  wire [2:0] n1010;
  wire n1011;
  wire [15:0] n1014;
  wire [7:0] n1015;
  wire [7:0] n1016;
  wire [7:0] n1017;
  wire [7:0] n1018;
  wire [7:0] n1019;
  wire [7:0] n1020;
  wire [7:0] n1021;
  wire [15:0] n1022;
  wire [15:0] n1023;
  wire n1024;
  wire [15:0] n1025;
  wire [7:0] n1026;
  wire [1:0] n1027;
  wire [1:0] n1028;
  wire [1:0] n1029;
  wire n1030;
  wire n1031;
  wire [4:0] n1032;
  wire n1033;
  wire n1034;
  wire [3:0] n1035;
  wire n1036;
  wire n1037;
  wire [2:0] n1038;
  wire n1039;
  wire [3:0] n1127;
  wire [19:0] n1128;
  wire [19:0] n1129;
  wire [19:0] n1130;
  wire [15:0] n1131;
  wire [19:0] n1133;
  wire [19:0] n1134;
  wire [11:0] n1135;
  wire n1140;
  wire [7:0] n1141;
  wire [7:0] n1142;
  wire [7:0] n1143;
  wire [31:0] n1145;
  wire [31:0] n1146;
  wire [31:0] n1147;
  wire [15:0] n1148;
  wire [15:0] n1149;
  wire [31:0] n1150;
  wire n1153;
  wire [1:0] n1160;
  wire [2:0] n1161;
  wire n1162;
  wire n1164;
  wire n1165;
  wire [1:0] n1166;
  wire n1168;
  wire n1169;
  wire n1170;
  wire [2:0] n1172;
  wire [2:0] n1173;
  wire [1:0] n1174;
  wire [2:0] n1175;
  wire n1176;
  wire n1178;
  wire n1179;
  wire [1:0] n1180;
  wire n1182;
  wire n1183;
  wire n1184;
  wire [2:0] n1186;
  wire [2:0] n1187;
  wire [1:0] n1188;
  wire [2:0] n1189;
  wire n1190;
  wire [2:0] n1192;
  wire [2:0] n1193;
  wire n1194;
  wire n1196;
  wire n1197;
  wire n1199;
  wire n1200;
  wire n1201;
  wire [2:0] n1203;
  wire [2:0] n1204;
  wire n1205;
  wire n1207;
  wire n1208;
  wire n1209;
  wire [30:0] n1210;
  wire n1212;
  wire [30:0] n1213;
  wire n1215;
  wire n1217;
  wire n1218;
  wire n1219;
  wire [2:0] n1220;
  wire n1222;
  wire n1223;
  wire [31:0] n1224;
  wire n1226;
  wire n1229;
  wire n1230;
  wire n1242;
  wire [2:0] n1244;
  wire [30:0] n1245;
  wire n1247;
  wire [30:0] n1248;
  wire n1250;
  wire n1252;
  wire n1253;
  wire n1254;
  wire n1255;
  wire n1256;
  wire n1258;
  wire n1259;
  wire [1:0] n1260;
  wire n1262;
  wire n1263;
  wire [2:0] n1264;
  wire [1:0] n1265;
  wire [2:0] n1266;
  wire [30:0] n1267;
  wire n1269;
  wire [30:0] n1270;
  wire n1272;
  wire n1274;
  wire n1275;
  wire n1276;
  wire n1277;
  wire n1278;
  wire [2:0] n1279;
  wire [2:0] n1281;
  wire [30:0] n1282;
  wire n1284;
  wire n1285;
  wire [2:0] n1286;
  wire [2:0] n1288;
  wire n1289;
  wire [30:0] n1290;
  wire n1292;
  wire n1293;
  wire [2:0] n1294;
  wire [2:0] n1296;
  wire [30:0] n1297;
  wire n1299;
  wire n1300;
  wire [2:0] n1301;
  wire [15:0] n1303;
  wire n1304;
  wire [15:0] n1305;
  wire [15:0] n1307;
  wire [30:0] n1310;
  wire n1312;
  wire n1313;
  wire n1314;
  wire n1315;
  wire n1316;
  wire n1318;
  wire n1319;
  wire n1320;
  wire n1321;
  wire n1322;
  wire n1323;
  wire n1325;
  wire n1327;
  wire n1328;
  wire n1330;
  wire n1331;
  wire n1333;
  wire n1334;
  wire n1336;
  wire n1337;
  wire n1339;
  wire n1340;
  reg n1342;
  reg n1344;
  wire n1346;
  wire n1349;
  wire [30:0] n1351;
  wire n1353;
  wire n1354;
  wire n1355;
  wire n1357;
  wire n1359;
  wire [30:0] n1360;
  wire n1362;
  wire [30:0] n1363;
  wire n1365;
  wire n1366;
  wire n1367;
  wire n1369;
  wire n1371;
  wire n1372;
  wire [30:0] n1373;
  wire n1375;
  wire n1376;
  wire n1378;
  wire n1379;
  wire [30:0] n1380;
  wire n1382;
  wire n1384;
  wire n1385;
  wire n1386;
  wire n1387;
  wire [1:0] n1388;
  wire n1390;
  wire n1392;
  wire n1393;
  wire n1395;
  wire n1396;
  reg n1398;
  reg n1400;
  wire n1401;
  wire n1402;
  wire [7:0] n1406;
  wire [7:0] n1407;
  wire [7:0] n1408;
  wire [7:0] n1409;
  wire [7:0] n1410;
  wire [7:0] n1411;
  wire [7:0] n1412;
  wire [7:0] n1413;
  wire [30:0] n1414;
  wire n1416;
  wire n1417;
  wire [7:0] n1418;
  wire [7:0] n1419;
  wire [7:0] n1420;
  wire [7:0] n1421;
  wire [30:0] n1422;
  wire n1424;
  wire n1425;
  wire [7:0] n1426;
  wire [7:0] n1427;
  wire [7:0] n1428;
  wire [7:0] n1429;
  wire n1430;
  wire [30:0] n1431;
  wire n1433;
  wire n1435;
  wire n1436;
  wire [30:0] n1437;
  wire n1439;
  wire n1441;
  wire n1442;
  wire n1443;
  wire n1444;
  wire [7:0] n1445;
  wire [7:0] n1446;
  wire [7:0] n1447;
  wire [7:0] n1448;
  wire [7:0] \regs.doah ;
  wire [7:0] \regs.doal ;
  wire [7:0] \regs.dobh ;
  wire [7:0] \regs.dobl ;
  wire [7:0] \regs.doch ;
  wire [7:0] \regs.docl ;
  wire [127:0] n1457;
  wire n1462;
  wire n1463;
  wire [7:0] n1464;
  wire [7:0] n1465;
  wire [7:0] n1466;
  wire n1468;
  wire n1470;
  wire n1471;
  wire n1473;
  wire n1474;
  wire n1476;
  wire n1477;
  wire n1479;
  wire n1480;
  wire n1482;
  wire n1483;
  wire n1485;
  wire [7:0] n1486;
  wire n1488;
  wire [7:0] n1489;
  wire n1491;
  wire n1493;
  wire n1495;
  wire [7:0] n1496;
  wire n1498;
  wire [7:0] n1499;
  wire n1501;
  wire n1503;
  wire n1504;
  wire [7:0] n1507;
  wire n1509;
  wire [9:0] n1510;
  reg [7:0] n1513;
  wire n1515;
  wire n1516;
  wire [7:0] n1517;
  wire [7:0] n1518;
  wire [7:0] n1519;
  wire n1521;
  wire n1523;
  wire n1524;
  wire n1526;
  wire n1527;
  wire n1529;
  wire n1530;
  wire n1532;
  wire n1533;
  wire n1535;
  wire n1536;
  wire n1538;
  wire [7:0] n1539;
  wire n1541;
  wire [7:0] n1542;
  wire n1544;
  wire n1546;
  wire [5:0] n1547;
  reg [7:0] n1550;
  wire [7:0] n1551;
  wire [7:0] n1552;
  wire n1560;
  wire n1562;
  wire n1563;
  wire n1565;
  wire [30:0] n1566;
  wire n1568;
  wire n1569;
  wire [30:0] n1570;
  wire n1572;
  wire n1573;
  wire n1574;
  wire n1577;
  wire n1583;
  wire n1584;
  wire n1585;
  reg n1586_oldnmi_n;
  wire n1589;
  wire n1591;
  wire n1592;
  wire n1593;
  wire n1594;
  wire n1596;
  wire n1597;
  wire n1598;
  wire n1600;
  wire n1602;
  wire n1603;
  wire n1604;
  wire n1605;
  wire n1606;
  wire n1607;
  wire n1608;
  wire n1609;
  wire n1610;
  wire n1611;
  wire n1612;
  wire n1613;
  wire n1614;
  wire n1615;
  wire n1616;
  wire n1617;
  wire n1618;
  wire n1619;
  wire n1620;
  wire n1621;
  wire n1622;
  wire n1623;
  wire [30:0] n1624;
  wire n1626;
  wire n1628;
  wire n1630;
  wire n1631;
  wire n1632;
  wire n1633;
  wire [30:0] n1634;
  wire n1636;
  wire n1638;
  wire n1640;
  wire n1641;
  wire n1642;
  wire n1643;
  wire n1645;
  wire n1647;
  wire [30:0] n1648;
  wire n1650;
  wire n1651;
  wire n1652;
  wire n1654;
  wire n1655;
  wire [30:0] n1656;
  wire n1658;
  wire n1659;
  wire n1660;
  wire n1662;
  wire n1664;
  wire n1666;
  wire [2:0] n1668;
  wire n1670;
  wire n1674;
  wire [2:0] n1676;
  wire n1677;
  wire n1678;
  wire n1680;
  wire n1681;
  wire n1682;
  wire n1683;
  wire n1685;
  wire n1686;
  wire n1687;
  wire n1688;
  wire n1690;
  wire n1691;
  wire n1692;
  wire n1693;
  wire n1695;
  wire n1697;
  wire n1700;
  wire n1702;
  wire n1703;
  wire n1705;
  wire n1707;
  wire n1711;
  wire [2:0] n1714;
  wire n1716;
  wire [2:0] n1718;
  wire n1719;
  wire n1720;
  wire n1721;
  wire n1722;
  wire n1723;
  wire n1724;
  wire [2:0] n1725;
  wire n1726;
  wire n1727;
  wire n1728;
  wire n1729;
  wire n1730;
  wire n1731;
  wire [2:0] n1733;
  wire n1734;
  wire n1735;
  wire n1736;
  wire [2:0] n1737;
  wire n1738;
  wire n1739;
  wire n1740;
  wire [2:0] n1742;
  wire [2:0] n1743;
  wire n1744;
  wire n1745;
  wire n1748;
  wire n1749;
  wire [2:0] n1750;
  wire n1751;
  wire n1752;
  wire n1753;
  wire n1754;
  wire n1756;
  wire n1757;
  wire n1758;
  wire n1759;
  wire n1760;
  wire [2:0] n1762;
  wire [2:0] n1763;
  wire n1764;
  wire [2:0] n1765;
  wire [2:0] n1766;
  wire n1767;
  wire n1768;
  wire n1769;
  wire n1771;
  wire n1772;
  wire [2:0] n1773;
  wire n1774;
  wire n1775;
  wire n1776;
  wire [2:0] n1777;
  wire [2:0] n1778;
  wire n1779;
  wire n1780;
  wire n1781;
  wire n1783;
  wire n1785;
  wire [2:0] n1786;
  wire n1787;
  wire n1788;
  wire n1789;
  wire [2:0] n1790;
  wire [2:0] n1791;
  wire n1792;
  wire n1793;
  wire n1794;
  wire n1795;
  wire n1796;
  wire [2:0] n1797;
  wire n1798;
  wire n1799;
  wire [30:0] n1800;
  wire n1802;
  wire n1804;
  wire n1805;
  wire [2:0] n1806;
  wire [2:0] n1807;
  wire n1808;
  wire n1809;
  wire n1810;
  wire n1811;
  wire n1812;
  wire n1813;
  wire [2:0] n1814;
  wire n1815;
  wire n1816;
  wire n1817;
  wire n1818;
  wire n1819;
  wire n1820;
  wire [2:0] n1821;
  wire [2:0] n1822;
  wire n1823;
  wire n1824;
  wire n1825;
  wire n1826;
  wire n1827;
  wire n1828;
  wire [2:0] n1829;
  wire n1830;
  wire n1831;
  wire n1832;
  wire n1833;
  wire n1834;
  wire n1835;
  wire n1886;
  wire n1887;
  wire n1888;
  wire [15:0] n1890;
  wire [15:0] n1891;
  wire [15:0] n1892;
  wire [31:0] n1893;
  reg n1894;
  wire n1895;
  reg n1896;
  reg [15:0] n1897;
  reg [7:0] n1898;
  reg [7:0] n1899;
  reg [7:0] n1900;
  reg [7:0] n1901;
  reg [7:0] n1902;
  reg [7:0] n1903;
  reg [7:0] n1904;
  reg [15:0] n1905;
  reg [15:0] n1906;
  wire [2:0] n1907;
  reg [2:0] n1908;
  wire [2:0] n1909;
  reg [2:0] n1910;
  wire [2:0] n1911;
  reg [2:0] n1912;
  reg n1913;
  reg [15:0] n1914;
  reg [7:0] n1915;
  reg [1:0] n1916;
  wire [15:0] n1917;
  reg [15:0] n1918;
  wire [31:0] n1919;
  reg [31:0] n1920;
  wire [15:0] n1921;
  reg [15:0] n1922;
  reg [2:0] n1923;
  reg [2:0] n1924;
  reg n1925;
  reg n1926;
  reg n1927;
  reg n1928;
  reg n1929;
  reg n1930;
  reg [1:0] n1931;
  reg [1:0] n1932;
  reg [2:0] n1933;
  reg n1934;
  reg n1935;
  reg n1936;
  reg n1937;
  reg n1938;
  wire n1939;
  reg n1940;
  wire [7:0] n1941;
  reg [7:0] n1942;
  wire [7:0] n1943;
  reg [7:0] n1944;
  reg [4:0] n1945;
  reg n1946;
  reg n1947;
  reg [3:0] n1948;
  reg n1949;
  reg n1950;
  reg [2:0] n1951;
  reg n1952;
  reg n1953;
  reg n1954;
  wire n1955;
  wire n1956;
  reg n1957;
  assign m1_n = n1894; //(module output)
  assign iorq = iorq_i; //(module output)
  assign rfsh_n = n1896; //(module output)
  assign halt_n = n1583; //(module output)
  assign busak_n = n1584; //(module output)
  assign a = n1897; //(module output)
  assign \do  = n1898; //(module output)
  assign mc = mcycle; //(module output)
  assign ts = tstate; //(module output)
  assign intcycle_n = n1585; //(module output)
  assign inte = inte_ff1; //(module output)
  assign stop = i_djnz; //(module output)
  assign \reg  = n201; //(module output)
  /*# t80.vhd:141:12 */
  assign acc = n1899; // (signal)
  /*# t80.vhd:141:17 */
  assign f = n1900; // (signal)
  /*# t80.vhd:142:12 */
  assign ap = n1901; // (signal)
  /*# t80.vhd:142:16 */
  assign fp = n1902; // (signal)
  /*# t80.vhd:143:12 */
  assign i = n1903; // (signal)
  /*# t80.vhd:144:12 */
  assign r = n1904; // (signal)
  /*# t80.vhd:145:12 */
  assign sp = n1905; // (signal)
  /*# t80.vhd:145:16 */
  assign pc = n1906; // (signal)
  /*# t80.vhd:146:12 */
  assign regdih = n1447; // (signal)
  /*# t80.vhd:147:12 */
  assign regdil = n1448; // (signal)
  /*# t80.vhd:148:12 */
  assign regbusa = n1890; // (signal)
  /*# t80.vhd:149:12 */
  assign regbusb = n1891; // (signal)
  /*# t80.vhd:150:12 */
  assign regbusc = n1892; // (signal)
  /*# t80.vhd:151:12 */
  assign regaddra_r = n1908; // (signal)
  /*# t80.vhd:152:12 */
  assign regaddra = n1264; // (signal)
  /*# t80.vhd:153:12 */
  assign regaddrb_r = n1910; // (signal)
  /*# t80.vhd:154:12 */
  assign regaddrb = n1301; // (signal)
  /*# t80.vhd:155:12 */
  assign regaddrc = n1912; // (signal)
  /*# t80.vhd:156:12 */
  assign regweh = n1401; // (signal)
  /*# t80.vhd:157:12 */
  assign regwel = n1402; // (signal)
  /*# t80.vhd:158:12 */
  assign alternate = n1913; // (signal)
  /*# t80.vhd:161:12 */
  assign wz = n1914; // (signal)
  /*# t80.vhd:162:12 */
  assign ir = n1915; // (signal)
  /*# t80.vhd:163:12 */
  assign iset = n1916; // (signal)
  /*# t80.vhd:164:12 */
  assign regbusa_r = n1918; // (signal)
  /*# t80.vhd:165:12 */
  assign mulu_prod32 = n1920; // (signal)
  /*# t80.vhd:166:12 */
  assign mulu_tmp = n1893; // (signal)
  /*# t80.vhd:167:12 */
  assign mulu_fakt1 = n1922; // (signal)
  /*# t80.vhd:169:12 */
  assign id16 = n1305; // (signal)
  /*# t80.vhd:170:12 */
  assign save_mux = n301; // (signal)
  /*# t80.vhd:172:12 */
  assign tstate = n1923; // (signal)
  /*# t80.vhd:173:12 */
  assign mcycle = n1924; // (signal)
  /*# t80.vhd:174:12 */
  assign inte_ff1 = n1925; // (signal)
  /*# t80.vhd:175:12 */
  assign inte_ff2 = n1926; // (signal)
  /*# t80.vhd:176:12 */
  assign halt_ff = n1927; // (signal)
  /*# t80.vhd:177:12 */
  assign busreq_s = n1928; // (signal)
  /*# t80.vhd:178:12 */
  assign busack = n1929; // (signal)
  /*# t80.vhd:179:12 */
  assign clken = n274; // (signal)
  /*# t80.vhd:180:12 */
  assign nmi_s = n1930; // (signal)
  /*# t80.vhd:181:12 */
  assign istatus = n1931; // (signal)
  /*# t80.vhd:183:12 */
  assign di_reg = di; // (signal)
  /*# t80.vhd:184:12 */
  assign t_res = n277; // (signal)
  /*# t80.vhd:185:12 */
  assign xy_state = n1932; // (signal)
  /*# t80.vhd:186:12 */
  assign pre_xy_f_m = n1933; // (signal)
  /*# t80.vhd:187:12 */
  assign nextis_xy_fetch = n299; // (signal)
  /*# t80.vhd:188:12 */
  assign xy_ind = n1934; // (signal)
  /*# t80.vhd:189:12 */
  assign no_btr = n1935; // (signal)
  /*# t80.vhd:190:12 */
  assign btr_r = n1936; // (signal)
  /*# t80.vhd:191:12 */
  assign auto_wait = n1888; // (signal)
  /*# t80.vhd:192:12 */
  assign auto_wait_t1 = n1937; // (signal)
  /*# t80.vhd:193:12 */
  assign auto_wait_t2 = n1938; // (signal)
  /*# t80.vhd:194:12 */
  assign incdecz = n1940; // (signal)
  /*# t80.vhd:197:12 */
  assign busb = n1942; // (signal)
  /*# t80.vhd:198:12 */
  assign busa = n1944; // (signal)
  /*# t80.vhd:203:12 */
  assign read_to_reg_r = n1945; // (signal)
  /*# t80.vhd:204:12 */
  assign arith16_r = n1946; // (signal)
  /*# t80.vhd:205:12 */
  assign z16_r = n1947; // (signal)
  /*# t80.vhd:206:12 */
  assign alu_op_r = n1948; // (signal)
  /*# t80.vhd:207:12 */
  assign save_alu_r = n1949; // (signal)
  /*# t80.vhd:208:12 */
  assign preservec_r = n1950; // (signal)
  /*# t80.vhd:209:12 */
  assign mcycles = n1951; // (signal)
  /*# t80.vhd:214:12 */
  assign intcycle = n1952; // (signal)
  /*# t80.vhd:215:12 */
  assign nmicycle = n1953; // (signal)
  /*# t80.vhd:253:12 */
  assign i_rxdd = n1954; // (signal)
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
  assign n322 = n1000 ? imode : istatus;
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
  assign n399 = n344 ? n398 : n1897;
  /*# t80.vhd:144:12 */
  assign n400 = r[6:0]; // extract
  /*# t80.vhd:448:13 */
  assign n401 = n755 ? n347 : n400;
  /*# t80.vhd:451:17 */
  assign n402 = n357 & n344;
  /*# t80.vhd:451:17 */
  assign n403 = n344 ? n372 : ir;
  /*# t80.vhd:451:17 */
  assign n404 = n344 ? n392 : iset;
  /*# t80.vhd:429:12 */
  assign n405 = n1001 ? n395 : xy_state;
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
  /*# t80.vhd:528:42 */
  assign n436 = setwz == 2'b01;
  /*# t80.vhd:529:51 */
  assign n439 = regbusc + 16'b0000000000000001;
  /*# t80.vhd:526:29 */
  assign n440 = n443 ? n439 : wz;
  /*# t80.vhd:532:33 */
  assign n441 = nextis_xy_fetch ? pc : wz;
  /*# t80.vhd:526:29 */
  assign n442 = n434 ? regbusc : n441;
  /*# t80.vhd:526:29 */
  assign n443 = n436 & n434;
  /*# t80.vhd:525:25 */
  assign n445 = set_addr_to == 3'b010;
  /*# t80.vhd:549:76 */
  assign n446 = {acc, di_reg};
  /*# t80.vhd:549:86 */
  assign n449 = n446 + 16'b0000000000000001;
  /*# t80.vhd:538:25 */
  assign n451 = set_addr_to == 3'b100;
  /*# t80.vhd:550:25 */
  assign n453 = set_addr_to == 3'b101;
  /*# t80.vhd:559:82 */
  assign n455 = setwz == 2'b01;
  /*# t80.vhd:560:95 */
  assign n458 = regbusc + 16'b0000000000000001;
  /*# t80.vhd:559:73 */
  assign n459 = n455 ? n458 : wz;
  /*# t80.vhd:562:82 */
  assign n461 = setwz == 2'b10;
  /*# t80.vhd:563:106 */
  assign n462 = regbusc[7:0]; // extract
  /*# t80.vhd:563:119 */
  assign n465 = n462 + 8'b00000001;
  /*# t80.vhd:562:73 */
  assign n466 = {acc, n465};
  /*# t80.vhd:562:73 */
  assign n467 = n461 ? n466 : n459;
  /*# t80.vhd:552:25 */
  assign n469 = set_addr_to == 3'b000;
  /*# t80.vhd:569:74 */
  assign n471 = setwz == 2'b01;
  /*# t80.vhd:570:87 */
  assign n474 = regbusc + 16'b0000000000000001;
  /*# t80.vhd:569:65 */
  assign n475 = n471 ? n474 : wz;
  /*# t80.vhd:572:74 */
  assign n477 = setwz == 2'b10;
  /*# t80.vhd:573:98 */
  assign n478 = regbusc[7:0]; // extract
  /*# t80.vhd:573:111 */
  assign n481 = n478 + 8'b00000001;
  /*# t80.vhd:572:65 */
  assign n482 = {acc, n481};
  /*# t80.vhd:572:65 */
  assign n483 = n477 ? n482 : n475;
  /*# t80.vhd:567:25 */
  assign n485 = set_addr_to == 3'b001;
  /*# t80.vhd:578:108 */
  assign n487 = wz + 16'b0000000000000001;
  /*# t80.vhd:581:92 */
  assign n488 = wz[7:0]; // extract
  /*# t80.vhd:582:82 */
  assign n490 = setwz == 2'b01;
  /*# t80.vhd:583:99 */
  assign n491 = wz[7:0]; // extract
  /*# t80.vhd:583:95 */
  assign n492 = {di_reg, n491};
  /*# t80.vhd:583:113 */
  assign n495 = n492 + 16'b0000000000000001;
  /*# t80.vhd:582:73 */
  assign n496 = n490 ? n495 : wz;
  /*# t80.vhd:585:82 */
  assign n498 = setwz == 2'b10;
  /*# t80.vhd:586:101 */
  assign n499 = wz[7:0]; // extract
  /*# t80.vhd:586:114 */
  assign n502 = n499 + 8'b00000001;
  /*# t80.vhd:585:73 */
  assign n503 = {acc, n502};
  /*# t80.vhd:585:73 */
  assign n504 = n498 ? n503 : n496;
  /*# t80.vhd:577:29 */
  assign n505 = {di_reg, n488};
  /*# t80.vhd:577:29 */
  assign n506 = inc_wz ? n487 : n505;
  /*# t80.vhd:577:29 */
  assign n507 = inc_wz ? wz : n504;
  /*# t80.vhd:576:25 */
  assign n509 = set_addr_to == 3'b110;
  /*# t80.vhd:524:25 */
  assign n510 = {n509, n485, n469, n453, n451, n445};
  /*# t80.vhd:526:29 */
  assign n511 = n442[7:0]; // extract
  /*# t80.vhd:145:12 */
  assign n512 = sp[7:0]; // extract
  /*# t80.vhd:150:12 */
  assign n513 = regbusc[7:0]; // extract
  /*# t80.vhd:150:12 */
  assign n514 = regbusc[7:0]; // extract
  /*# t80.vhd:577:29 */
  assign n515 = n506[7:0]; // extract
  /*# t80.vhd:145:16 */
  assign n516 = pc[7:0]; // extract
  /*# t80.vhd:524:25 */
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
  /*# t80.vhd:526:29 */
  assign n518 = n442[15:8]; // extract
  /*# t80.vhd:145:12 */
  assign n519 = sp[15:8]; // extract
  /*# t80.vhd:150:12 */
  assign n520 = regbusc[15:8]; // extract
  /*# t80.vhd:150:12 */
  assign n521 = regbusc[15:8]; // extract
  /*# t80.vhd:577:29 */
  assign n522 = n506[15:8]; // extract
  /*# t80.vhd:145:16 */
  assign n523 = pc[15:8]; // extract
  /*# t80.vhd:524:25 */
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
  /*# t80.vhd:524:25 */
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
  /*# t80.vhd:518:21 */
  assign n526 = {n524, n517};
  /*# t80.vhd:518:21 */
  assign n527 = {i, n431};
  /*# t80.vhd:518:21 */
  assign n528 = n430 ? n527 : n526;
  /*# t80.vhd:518:21 */
  assign n529 = {i, n432};
  /*# t80.vhd:518:21 */
  assign n530 = n430 ? n529 : pc;
  /*# t80.vhd:518:21 */
  assign n531 = n430 ? wz : n525;
  /*# t80.vhd:515:21 */
  assign n533 = n424 ? 16'b0000000001100110 : n528;
  /*# t80.vhd:515:21 */
  assign n535 = n424 ? 16'b0000000001100110 : n530;
  /*# t80.vhd:515:21 */
  assign n536 = n424 ? wz : n531;
  /*# t80.vhd:512:21 */
  assign n537 = n422 ? wz : n533;
  /*# t80.vhd:512:21 */
  assign n538 = n422 ? wz : n535;
  /*# t80.vhd:512:21 */
  assign n539 = n422 ? wz : n536;
  /*# t80.vhd:509:21 */
  assign n540 = jumpxy ? regbusc : n537;
  /*# t80.vhd:509:21 */
  assign n541 = jumpxy ? regbusc : n538;
  /*# t80.vhd:509:21 */
  assign n542 = jumpxy ? wz : n539;
  /*# t80.vhd:503:21 */
  assign n543 = {di_reg, n420};
  /*# t80.vhd:503:21 */
  assign n544 = jump ? n543 : n540;
  /*# t80.vhd:503:21 */
  assign n545 = {di_reg, n421};
  /*# t80.vhd:503:21 */
  assign n546 = jump ? n545 : n541;
  /*# t80.vhd:509:21 */
  assign n547 = n542[7:0]; // extract
  /*# t80.vhd:161:12 */
  assign n548 = wz[7:0]; // extract
  /*# t80.vhd:503:21 */
  assign n549 = jump ? n548 : n547;
  /*# t80.vhd:509:21 */
  assign n550 = n542[15:8]; // extract
  /*# t80.vhd:503:21 */
  assign n551 = jump ? di_reg : n550;
  /*# t80.vhd:595:58 */
  assign n553 = setwz == 2'b11;
  /*# t80.vhd:161:12 */
  assign n554 = {n551, n549};
  /*# t80.vhd:595:49 */
  assign n555 = n553 ? id16 : n554;
  /*# t80.vhd:604:32 */
  assign n556 = ~acc;
  /*# t80.vhd:605:45 */
  assign n557 = acc[5]; // extract
  /*# t80.vhd:605:38 */
  assign n558 = ~n557;
  /*# t80.vhd:607:45 */
  assign n560 = acc[3]; // extract
  /*# t80.vhd:607:38 */
  assign n561 = ~n560;
  /*# t80.vhd:501:17 */
  assign n563 = n599 ? n556 : acc;
  /*# t80.vhd:602:21 */
  assign n564 = {n558, 1'b1, n561};
  /*# t80.vhd:141:17 */
  assign n565 = f[1]; // extract
  /*# t80.vhd:602:21 */
  assign n566 = i_cpl ? 1'b1 : n565;
  /*# t80.vhd:141:17 */
  assign n567 = f[5:3]; // extract
  /*# t80.vhd:602:21 */
  assign n568 = i_cpl ? n564 : n567;
  /*# t80.vhd:612:43 */
  assign n569 = f[0]; // extract
  /*# t80.vhd:612:38 */
  assign n570 = ~n569;
  /*# t80.vhd:613:39 */
  assign n571 = f[5]; // extract
  /*# t80.vhd:613:54 */
  assign n572 = acc[5]; // extract
  /*# t80.vhd:613:48 */
  assign n573 = n571 | n572;
  /*# t80.vhd:614:39 */
  assign n574 = f[0]; // extract
  /*# t80.vhd:615:39 */
  assign n575 = f[3]; // extract
  /*# t80.vhd:615:54 */
  assign n576 = acc[3]; // extract
  /*# t80.vhd:615:48 */
  assign n577 = n575 | n576;
  /*# t80.vhd:610:21 */
  assign n579 = {1'b0, n570};
  /*# t80.vhd:610:21 */
  assign n580 = {n573, n574, n577};
  /*# t80.vhd:141:17 */
  assign n581 = f[0]; // extract
  /*# t80.vhd:141:17 */
  assign n582 = {n566, n581};
  /*# t80.vhd:610:21 */
  assign n583 = i_ccf ? n579 : n582;
  /*# t80.vhd:610:21 */
  assign n584 = i_ccf ? n580 : n568;
  /*# t80.vhd:621:39 */
  assign n586 = f[5]; // extract
  /*# t80.vhd:621:54 */
  assign n587 = acc[5]; // extract
  /*# t80.vhd:621:48 */
  assign n588 = n586 | n587;
  /*# t80.vhd:623:39 */
  assign n590 = f[3]; // extract
  /*# t80.vhd:623:54 */
  assign n591 = acc[3]; // extract
  /*# t80.vhd:623:48 */
  assign n592 = n590 | n591;
  /*# t80.vhd:618:21 */
  assign n594 = {1'b0, 1'b1};
  /*# t80.vhd:618:21 */
  assign n595 = {n588, 1'b0, n592};
  /*# t80.vhd:618:21 */
  assign n596 = i_scf ? n594 : n583;
  /*# t80.vhd:618:21 */
  assign n597 = i_scf ? n595 : n584;
  /*# t80.vhd:501:17 */
  assign n598 = t_res ? n544 : n1897;
  /*# t80.vhd:501:17 */
  assign n599 = i_cpl & t_res;
  /*# t80.vhd:141:17 */
  assign n600 = f[1:0]; // extract
  /*# t80.vhd:501:17 */
  assign n601 = t_res ? n596 : n600;
  /*# t80.vhd:141:17 */
  assign n602 = f[5:3]; // extract
  /*# t80.vhd:501:17 */
  assign n603 = t_res ? n597 : n602;
  /*# t80.vhd:501:17 */
  assign n604 = t_res ? n546 : pc;
  /*# t80.vhd:501:17 */
  assign n605 = t_res ? n555 : wz;
  /*# t80.vhd:501:17 */
  assign n606 = t_res ? n419 : btr_r;
  /*# t80.vhd:501:17 */
  assign n608 = t_res ? alu_op : 4'b0000;
  /*# t80.vhd:501:17 */
  assign n610 = t_res ? save_alu : 1'b0;
  /*# t80.vhd:628:52 */
  assign n611 = {28'b0, tstate};  // uext
  /*# t80.vhd:628:52 */
  assign n613 = n611 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:628:56 */
  assign n614 = i_btr & n613;
  /*# t80.vhd:628:78 */
  assign n615 = ir[0]; // extract
  /*# t80.vhd:628:72 */
  assign n616 = n615 & n614;
  /*# t80.vhd:628:100 */
  assign n617 = {28'b0, tstate};  // uext
  /*# t80.vhd:628:100 */
  assign n619 = n617 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:628:104 */
  assign n620 = i_btr & n619;
  /*# t80.vhd:628:126 */
  assign n621 = ir[0]; // extract
  /*# t80.vhd:628:130 */
  assign n622 = ~n621;
  /*# t80.vhd:628:120 */
  assign n623 = n622 & n620;
  /*# t80.vhd:628:89 */
  assign n624 = n616 | n623;
  /*# t80.vhd:629:61 */
  assign n626 = {1'b0, di_reg};
  /*# t80.vhd:629:101 */
  assign n627 = id16[7:0]; // extract
  /*# t80.vhd:629:78 */
  assign n629 = {1'b0, n627};
  /*# t80.vhd:629:71 */
  assign n630 = n626 + n629;
  /*# t80.vhd:630:68 */
  assign n631 = di_reg[7]; // extract
  /*# t80.vhd:631:65 */
  assign n632 = n630[8]; // extract
  /*# t80.vhd:632:65 */
  assign n633 = n630[8]; // extract
  /*# t80.vhd:633:61 */
  assign n635 = n630 & 9'b000000111;
  /*# t80.vhd:633:86 */
  assign n637 = {1'b0, busa};
  /*# t80.vhd:633:78 */
  assign n638 = n635 ^ n637;
  /*# t80.vhd:634:70 */
  assign n639 = n638[0]; // extract
  /*# t80.vhd:634:81 */
  assign n640 = n638[1]; // extract
  /*# t80.vhd:634:74 */
  assign n641 = n639 ^ n640;
  /*# t80.vhd:634:92 */
  assign n642 = n638[2]; // extract
  /*# t80.vhd:634:85 */
  assign n643 = n641 ^ n642;
  /*# t80.vhd:634:103 */
  assign n644 = n638[3]; // extract
  /*# t80.vhd:634:96 */
  assign n645 = n643 ^ n644;
  /*# t80.vhd:634:114 */
  assign n646 = n638[4]; // extract
  /*# t80.vhd:634:107 */
  assign n647 = n645 ^ n646;
  /*# t80.vhd:634:125 */
  assign n648 = n638[5]; // extract
  /*# t80.vhd:634:118 */
  assign n649 = n647 ^ n648;
  /*# t80.vhd:634:136 */
  assign n650 = n638[6]; // extract
  /*# t80.vhd:634:129 */
  assign n651 = n649 ^ n650;
  /*# t80.vhd:634:147 */
  assign n652 = n638[7]; // extract
  /*# t80.vhd:634:140 */
  assign n653 = n651 ^ n652;
  /*# t80.vhd:634:62 */
  assign n654 = ~n653;
  /*# t80.vhd:628:41 */
  assign n655 = {n654, n631, n632};
  /*# t80.vhd:141:17 */
  assign n656 = f[2]; // extract
  /*# t80.vhd:141:17 */
  assign n657 = {n656, n601};
  /*# t80.vhd:628:41 */
  assign n658 = n624 ? n655 : n657;
  /*# t80.vhd:141:17 */
  assign n659 = n603[1]; // extract
  /*# t80.vhd:628:41 */
  assign n660 = n624 ? n633 : n659;
  /*# t80.vhd:141:17 */
  assign n661 = n603[2]; // extract
  /*# t80.vhd:141:17 */
  assign n662 = n603[0]; // extract
  /*# t80.vhd:637:27 */
  assign n664 = {28'b0, tstate};  // uext
  /*# t80.vhd:637:27 */
  assign n666 = n664 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:637:31 */
  assign n667 = wait_n & n666;
  /*# t80.vhd:638:29 */
  assign n669 = iset == 2'b01;
  /*# t80.vhd:638:47 */
  assign n671 = mcycle == 3'b111;
  /*# t80.vhd:638:36 */
  assign n672 = n671 & n669;
  /*# t80.vhd:637:17 */
  assign n673 = n694 ? dinst : ir;
  /*# t80.vhd:642:51 */
  assign n674 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:642:51 */
  assign n675 = pc + n674;
  /*# t80.vhd:643:91 */
  assign n676 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:643:91 */
  assign n677 = pc + n676;
  /*# t80.vhd:645:34 */
  assign n679 = pc + 16'b0000000000000001;
  /*# t80.vhd:644:21 */
  assign n680 = inc_pc ? n679 : n604;
  /*# t80.vhd:641:21 */
  assign n681 = jumpe ? n675 : n680;
  /*# t80.vhd:641:21 */
  assign n682 = jumpe ? n677 : n605;
  /*# t80.vhd:648:34 */
  assign n684 = pc - 16'b0000000000000010;
  /*# t80.vhd:647:21 */
  assign n685 = btr_r ? n684 : n681;
  /*# t80.vhd:652:77 */
  assign n686 = ir[5:3]; // extract
  /*# t80.vhd:161:12 */
  assign n688 = n687[15:6]; // extract
  /*# t80.vhd:161:12 */
  assign n689 = n687[2:0]; // extract
  /*# t80.vhd:650:21 */
  assign n690 = {n688, n686, n689};
  /*# t80.vhd:650:21 */
  assign n691 = rstp ? n690 : n682;
  /*# t80.vhd:637:17 */
  assign n692 = n667 ? n685 : n604;
  /*# t80.vhd:637:17 */
  assign n693 = n667 ? n691 : n605;
  /*# t80.vhd:637:17 */
  assign n694 = n672 & n667;
  /*# t80.vhd:655:27 */
  assign n695 = {28'b0, tstate};  // uext
  /*# t80.vhd:655:27 */
  assign n697 = n695 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:655:42 */
  assign n699 = mcycle == 3'b110;
  /*# t80.vhd:655:31 */
  assign n700 = n699 & n697;
  /*# t80.vhd:656:88 */
  assign n701 = {{8{di_reg[7]}}, di_reg}; // sext
  /*# t80.vhd:656:88 */
  assign n702 = regbusc + n701;
  /*# t80.vhd:655:17 */
  assign n703 = n700 ? n702 : n693;
  /*# t80.vhd:659:51 */
  assign n705 = mcycle == 3'b011;
  /*# t80.vhd:659:70 */
  assign n706 = {28'b0, tstate};  // uext
  /*# t80.vhd:659:70 */
  assign n708 = n706 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:659:59 */
  assign n709 = n708 & n705;
  /*# t80.vhd:659:85 */
  assign n710 = ~no_btr;
  /*# t80.vhd:659:74 */
  assign n711 = n710 & n709;
  /*# t80.vhd:660:63 */
  assign n712 = i_bt | i_bc;
  /*# t80.vhd:661:83 */
  assign n715 = pc - 16'b0000000000000001;
  /*# t80.vhd:659:41 */
  assign n716 = n717 ? n715 : n703;
  /*# t80.vhd:659:41 */
  assign n717 = n712 & n711;
  /*# t80.vhd:665:28 */
  assign n718 = {28'b0, tstate};  // uext
  /*# t80.vhd:665:28 */
  assign n720 = n718 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:665:32 */
  assign n721 = wait_n & n720;
  /*# t80.vhd:665:61 */
  assign n722 = {28'b0, tstate};  // uext
  /*# t80.vhd:665:61 */
  assign n724 = n722 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:665:76 */
  assign n726 = mcycle == 3'b001;
  /*# t80.vhd:665:65 */
  assign n727 = n726 & n724;
  /*# t80.vhd:665:50 */
  assign n728 = n721 | n727;
  /*# t80.vhd:666:33 */
  assign n729 = incdec_16[2:0]; // extract
  /*# t80.vhd:666:46 */
  assign n731 = n729 == 3'b111;
  /*# t80.vhd:667:37 */
  assign n732 = incdec_16[3]; // extract
  /*# t80.vhd:668:38 */
  assign n734 = sp - 16'b0000000000000001;
  /*# t80.vhd:670:38 */
  assign n736 = sp + 16'b0000000000000001;
  /*# t80.vhd:667:25 */
  assign n737 = n732 ? n734 : n736;
  /*# t80.vhd:665:17 */
  assign n738 = n739 ? n737 : sp;
  /*# t80.vhd:665:17 */
  assign n739 = n731 & n728;
  /*# t80.vhd:675:17 */
  assign n740 = ldsphl ? regbusc : n738;
  /*# t80.vhd:678:17 */
  assign n741 = exchangeaf ? ap : n563;
  /*# t80.vhd:141:17 */
  assign n742 = f[7:6]; // extract
  /*# t80.vhd:141:17 */
  assign n743 = {n742, n661, n660, n662, n658};
  /*# t80.vhd:678:17 */
  assign n744 = exchangeaf ? fp : n743;
  /*# t80.vhd:678:17 */
  assign n745 = exchangeaf ? acc : ap;
  /*# t80.vhd:678:17 */
  assign n746 = exchangeaf ? f : fp;
  /*# t80.vhd:685:34 */
  assign n747 = ~alternate;
  /*# t80.vhd:684:17 */
  assign n748 = exchangers ? n747 : alternate;
  /*# t80.vhd:448:13 */
  assign n749 = n340 ? n399 : n598;
  /*# t80.vhd:448:13 */
  assign n750 = n340 ? acc : n741;
  /*# t80.vhd:448:13 */
  assign n751 = n340 ? f : n744;
  /*# t80.vhd:448:13 */
  assign n752 = n340 ? ap : n745;
  /*# t80.vhd:448:13 */
  assign n753 = n340 ? fp : n746;
  /*# t80.vhd:448:13 */
  assign n755 = n344 & n340;
  /*# t80.vhd:448:13 */
  assign n756 = n340 ? sp : n740;
  /*# t80.vhd:448:13 */
  assign n757 = n340 ? n360 : n692;
  /*# t80.vhd:448:13 */
  assign n758 = n340 ? alternate : n748;
  /*# t80.vhd:448:13 */
  assign n759 = n340 ? wz : n716;
  /*# t80.vhd:448:13 */
  assign n760 = n340 ? n403 : n673;
  /*# t80.vhd:448:13 */
  assign n761 = n340 ? n404 : n412;
  /*# t80.vhd:448:13 */
  assign n762 = n344 & n340;
  /*# t80.vhd:448:13 */
  assign n763 = n340 ? n406 : n415;
  /*# t80.vhd:448:13 */
  assign n764 = n340 ? btr_r : n606;
  /*# t80.vhd:448:13 */
  assign n766 = n340 ? 4'b0000 : n608;
  /*# t80.vhd:448:13 */
  assign n769 = n340 ? 1'b0 : n610;
  /*# t80.vhd:689:23 */
  assign n772 = {28'b0, tstate};  // uext
  /*# t80.vhd:689:23 */
  assign n774 = n772 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:161:12 */
  assign n775 = n759[7:0]; // extract
  /*# t80.vhd:690:17 */
  assign n776 = ldz ? di_reg : n775;
  /*# t80.vhd:161:12 */
  assign n777 = n759[15:8]; // extract
  /*# t80.vhd:693:17 */
  assign n778 = ldw ? di_reg : n777;
  /*# t80.vhd:697:30 */
  assign n779 = special_ld[2]; // extract
  /*# t80.vhd:698:36 */
  assign n780 = special_ld[1:0]; // extract
  /*# t80.vhd:702:71 */
  assign n781 = i[7]; // extract
  /*# t80.vhd:704:62 */
  assign n783 = i == 8'b00000000;
  /*# t80.vhd:704:57 */
  assign n786 = n783 ? 1'b1 : 1'b0;
  /*# t80.vhd:710:71 */
  assign n787 = i[5]; // extract
  /*# t80.vhd:712:71 */
  assign n789 = i[3]; // extract
  /*# t80.vhd:699:21 */
  assign n792 = n780 == 2'b00;
  /*# t80.vhd:719:71 */
  assign n793 = r[7]; // extract
  /*# t80.vhd:721:62 */
  assign n795 = r == 8'b00000000;
  /*# t80.vhd:721:57 */
  assign n798 = n795 ? 1'b1 : 1'b0;
  /*# t80.vhd:727:71 */
  assign n799 = r[5]; // extract
  /*# t80.vhd:729:71 */
  assign n801 = r[3]; // extract
  /*# t80.vhd:716:21 */
  assign n804 = n780 == 2'b01;
  /*# t80.vhd:732:21 */
  assign n806 = n780 == 2'b10;
  /*# t80.vhd:698:21 */
  assign n807 = {n806, n804, n792};
  /*# t80.vhd:698:21 */
  always @*
    case (n807)
      3'b100: n808 = n750;
      3'b010: n808 = r;
      3'b001: n808 = i;
      default: n808 = n750;
    endcase
  /*# t80.vhd:141:17 */
  assign n809 = n751[1]; // extract
  /*# t80.vhd:698:21 */
  always @*
    case (n807)
      3'b100: n810 = n809;
      3'b010: n810 = 1'b0;
      3'b001: n810 = 1'b0;
      default: n810 = n809;
    endcase
  /*# t80.vhd:141:17 */
  assign n811 = n751[2]; // extract
  /*# t80.vhd:698:21 */
  always @*
    case (n807)
      3'b100: n812 = n811;
      3'b010: n812 = inte_ff2;
      3'b001: n812 = inte_ff2;
      default: n812 = n811;
    endcase
  /*# t80.vhd:141:17 */
  assign n813 = n751[3]; // extract
  /*# t80.vhd:698:21 */
  always @*
    case (n807)
      3'b100: n814 = n813;
      3'b010: n814 = n801;
      3'b001: n814 = n789;
      default: n814 = n813;
    endcase
  /*# t80.vhd:141:17 */
  assign n815 = n751[4]; // extract
  /*# t80.vhd:698:21 */
  always @*
    case (n807)
      3'b100: n816 = n815;
      3'b010: n816 = 1'b0;
      3'b001: n816 = 1'b0;
      default: n816 = n815;
    endcase
  /*# t80.vhd:141:17 */
  assign n817 = n751[5]; // extract
  /*# t80.vhd:698:21 */
  always @*
    case (n807)
      3'b100: n818 = n817;
      3'b010: n818 = n799;
      3'b001: n818 = n787;
      default: n818 = n817;
    endcase
  /*# t80.vhd:141:17 */
  assign n819 = n751[6]; // extract
  /*# t80.vhd:698:21 */
  always @*
    case (n807)
      3'b100: n820 = n819;
      3'b010: n820 = n798;
      3'b001: n820 = n786;
      default: n820 = n819;
    endcase
  /*# t80.vhd:141:17 */
  assign n821 = n751[7]; // extract
  /*# t80.vhd:698:21 */
  always @*
    case (n807)
      3'b100: n822 = n821;
      3'b010: n822 = n793;
      3'b001: n822 = n781;
      default: n822 = n821;
    endcase
  /*# t80.vhd:698:21 */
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
  /*# t80.vhd:698:21 */
  always @*
    case (n807)
      3'b100: n826 = n825;
      3'b010: n826 = n825;
      3'b001: n826 = n825;
      default: n826 = acc;
    endcase
  /*# t80.vhd:689:13 */
  assign n827 = n835 ? n808 : n750;
  /*# t80.vhd:697:17 */
  assign n828 = {n822, n820, n818, n816, n814, n812, n810};
  /*# t80.vhd:141:17 */
  assign n829 = n751[7:1]; // extract
  /*# t80.vhd:689:13 */
  assign n830 = n837 ? n828 : n829;
  /*# t80.vhd:429:12 */
  assign n831 = n992 ? n823 : i;
  /*# t80.vhd:144:12 */
  assign n832 = r[7]; // extract
  /*# t80.vhd:144:12 */
  assign n833 = {n832, n401};
  /*# t80.vhd:697:17 */
  assign n834 = n779 ? n826 : n833;
  /*# t80.vhd:689:13 */
  assign n835 = n779 & n774;
  /*# t80.vhd:689:13 */
  assign n837 = n779 & n774;
  /*# t80.vhd:141:17 */
  assign n838 = n751[0]; // extract
  /*# t80.vhd:689:13 */
  assign n839 = n779 & n774;
  /*# t80.vhd:144:12 */
  assign n840 = r[7]; // extract
  /*# t80.vhd:144:12 */
  assign n841 = {n840, n401};
  /*# t80.vhd:689:13 */
  assign n842 = n774 ? n834 : n841;
  /*# t80.vhd:689:13 */
  assign n843 = {n778, n776};
  /*# t80.vhd:689:13 */
  assign n844 = n774 ? n843 : n759;
  /*# t80.vhd:740:24 */
  assign n845 = ~i_djnz;
  /*# t80.vhd:740:30 */
  assign n846 = save_alu_r & n845;
  /*# t80.vhd:740:64 */
  assign n848 = alu_op_r == 4'b1001;
  /*# t80.vhd:740:52 */
  assign n849 = n846 | n848;
  /*# t80.vhd:749:43 */
  assign n850 = f_out[7:1]; // extract
  /*# t80.vhd:750:36 */
  assign n851 = ~preservec_r;
  /*# t80.vhd:751:43 */
  assign n852 = f_out[0]; // extract
  /*# t80.vhd:750:21 */
  assign n853 = n851 ? n852 : n838;
  /*# t80.vhd:740:13 */
  assign n854 = {n850, n853};
  /*# t80.vhd:141:17 */
  assign n855 = {n830, n838};
  /*# t80.vhd:740:13 */
  assign n856 = n849 ? n854 : n855;
  /*# t80.vhd:755:28 */
  assign n857 = i_inrc & t_res;
  /*# t80.vhd:758:60 */
  assign n860 = di_reg[3]; // extract
  /*# t80.vhd:759:60 */
  assign n861 = di_reg[5]; // extract
  /*# t80.vhd:760:39 */
  assign n863 = di_reg == 8'b00000000;
  /*# t80.vhd:760:17 */
  assign n866 = n863 ? 1'b1 : 1'b0;
  /*# t80.vhd:765:36 */
  assign n867 = di_reg[7]; // extract
  /*# t80.vhd:766:41 */
  assign n868 = di_reg[0]; // extract
  /*# t80.vhd:766:55 */
  assign n869 = di_reg[1]; // extract
  /*# t80.vhd:766:45 */
  assign n870 = n868 ^ n869;
  /*# t80.vhd:766:69 */
  assign n871 = di_reg[2]; // extract
  /*# t80.vhd:766:59 */
  assign n872 = n870 ^ n871;
  /*# t80.vhd:766:83 */
  assign n873 = di_reg[3]; // extract
  /*# t80.vhd:766:73 */
  assign n874 = n872 ^ n873;
  /*# t80.vhd:767:27 */
  assign n875 = di_reg[4]; // extract
  /*# t80.vhd:766:87 */
  assign n876 = n874 ^ n875;
  /*# t80.vhd:767:41 */
  assign n877 = di_reg[5]; // extract
  /*# t80.vhd:767:31 */
  assign n878 = n876 ^ n877;
  /*# t80.vhd:767:55 */
  assign n879 = di_reg[6]; // extract
  /*# t80.vhd:767:45 */
  assign n880 = n878 ^ n879;
  /*# t80.vhd:767:69 */
  assign n881 = di_reg[7]; // extract
  /*# t80.vhd:767:59 */
  assign n882 = n880 ^ n881;
  /*# t80.vhd:766:30 */
  assign n883 = ~n882;
  /*# t80.vhd:755:13 */
  assign n884 = {n867, n866, n861, 1'b0, n860, n883, 1'b0};
  /*# t80.vhd:141:17 */
  assign n885 = n856[7:1]; // extract
  /*# t80.vhd:755:13 */
  assign n886 = n857 ? n884 : n885;
  /*# t80.vhd:141:17 */
  assign n887 = n856[0]; // extract
  /*# t80.vhd:770:23 */
  assign n888 = {28'b0, tstate};  // uext
  /*# t80.vhd:770:23 */
  assign n890 = n888 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:770:44 */
  assign n891 = ~auto_wait_t1;
  /*# t80.vhd:770:27 */
  assign n892 = n891 & n890;
  /*# t80.vhd:772:57 */
  assign n893 = i_rld | i_rrd;
  /*# t80.vhd:773:50 */
  assign n894 = ~i_rxdd;
  /*# t80.vhd:773:41 */
  assign n895 = n894 ? busb : n1898;
  /*# t80.vhd:777:43 */
  assign n896 = busa[3:0]; // extract
  /*# t80.vhd:778:43 */
  assign n897 = busb[3:0]; // extract
  /*# t80.vhd:776:17 */
  assign n898 = {n897, n896};
  /*# t80.vhd:776:17 */
  assign n899 = i_rld ? n898 : n895;
  /*# t80.vhd:781:43 */
  assign n900 = busb[7:4]; // extract
  /*# t80.vhd:782:43 */
  assign n901 = busa[3:0]; // extract
  /*# t80.vhd:780:17 */
  assign n902 = {n901, n900};
  /*# t80.vhd:780:17 */
  assign n903 = i_rrd ? n902 : n899;
  /*# t80.vhd:770:13 */
  assign n904 = n892 ? n903 : n1898;
  /*# t80.vhd:429:12 */
  assign n905 = n1011 ? n893 : i_rxdd;
  /*# t80.vhd:789:17 */
  assign n908 = {1'b1, 4'b0111};
  /*# t80.vhd:203:12 */
  assign n909 = {read_to_reg, set_busa_to};
  /*# t80.vhd:789:17 */
  assign n910 = read_to_acc ? n908 : n909;
  /*# t80.vhd:786:13 */
  assign n912 = t_res ? n910 : 5'b00000;
  /*# t80.vhd:795:23 */
  assign n914 = {28'b0, tstate};  // uext
  /*# t80.vhd:795:23 */
  assign n916 = n914 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:795:27 */
  assign n917 = i_bt & n916;
  /*# t80.vhd:796:35 */
  assign n918 = alu_q[3]; // extract
  /*# t80.vhd:797:35 */
  assign n919 = alu_q[1]; // extract
  /*# t80.vhd:795:13 */
  assign n922 = {n919, 1'b0, n918};
  /*# t80.vhd:141:17 */
  assign n923 = n886[0]; // extract
  /*# t80.vhd:795:13 */
  assign n924 = n917 ? 1'b0 : n923;
  /*# t80.vhd:141:17 */
  assign n925 = n886[4:2]; // extract
  /*# t80.vhd:795:13 */
  assign n926 = n917 ? n922 : n925;
  /*# t80.vhd:141:17 */
  assign n928 = n886[6:5]; // extract
  /*# t80.vhd:141:17 */
  assign n929 = n886[1]; // extract
  /*# t80.vhd:801:43 */
  assign n930 = {28'b0, tstate};  // uext
  /*# t80.vhd:801:43 */
  assign n932 = n930 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:801:47 */
  assign n933 = i_bc & n932;
  /*# t80.vhd:802:72 */
  assign n934 = f_out[4]; // extract
  /*# t80.vhd:802:65 */
  assign n936 = {7'b0000000, n934};
  /*# t80.vhd:802:52 */
  assign n937 = alu_q - n936;
  /*# t80.vhd:803:55 */
  assign n938 = n937[3]; // extract
  /*# t80.vhd:804:55 */
  assign n939 = n937[1]; // extract
  /*# t80.vhd:141:17 */
  assign n940 = n926[0]; // extract
  /*# t80.vhd:801:33 */
  assign n941 = n933 ? n938 : n940;
  /*# t80.vhd:141:17 */
  assign n942 = n926[2]; // extract
  /*# t80.vhd:801:33 */
  assign n943 = n933 ? n939 : n942;
  /*# t80.vhd:141:17 */
  assign n945 = n926[1]; // extract
  /*# t80.vhd:806:27 */
  assign n947 = i_bc | i_bt;
  /*# t80.vhd:806:13 */
  assign n948 = n947 ? incdecz : n929;
  /*# t80.vhd:810:24 */
  assign n949 = {28'b0, tstate};  // uext
  /*# t80.vhd:810:24 */
  assign n951 = n949 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:810:43 */
  assign n952 = ~save_alu_r;
  /*# t80.vhd:810:28 */
  assign n953 = n952 & n951;
  /*# t80.vhd:810:66 */
  assign n954 = ~auto_wait_t1;
  /*# t80.vhd:810:49 */
  assign n955 = n954 & n953;
  /*# t80.vhd:811:48 */
  assign n957 = alu_op_r != 4'b0111;
  /*# t80.vhd:811:35 */
  assign n958 = n957 & save_alu_r;
  /*# t80.vhd:810:73 */
  assign n959 = n955 | n958;
  /*# t80.vhd:813:17 */
  assign n961 = read_to_reg_r == 5'b10111;
  /*# t80.vhd:815:17 */
  assign n963 = read_to_reg_r == 5'b10110;
  /*# t80.vhd:817:17 */
  assign n965 = read_to_reg_r == 5'b11000;
  /*# t80.vhd:819:17 */
  assign n967 = read_to_reg_r == 5'b11001;
  /*# t80.vhd:821:17 */
  assign n969 = read_to_reg_r == 5'b11011;
  /*# t80.vhd:812:17 */
  assign n970 = {n969, n967, n965, n963, n961};
  /*# t80.vhd:812:17 */
  always @*
    case (n970)
      5'b10000: n971 = n904;
      5'b01000: n971 = n904;
      5'b00100: n971 = n904;
      5'b00010: n971 = save_mux;
      5'b00001: n971 = n904;
      default: n971 = n904;
    endcase
  /*# t80.vhd:812:17 */
  always @*
    case (n970)
      5'b10000: n972 = n827;
      5'b01000: n972 = n827;
      5'b00100: n972 = n827;
      5'b00010: n972 = n827;
      5'b00001: n972 = save_mux;
      default: n972 = n827;
    endcase
  /*# t80.vhd:141:17 */
  assign n973 = {n928, n943, n945, n941, n948, n924, n887};
  /*# t80.vhd:812:17 */
  always @*
    case (n970)
      5'b10000: n974 = save_mux;
      5'b01000: n974 = n973;
      5'b00100: n974 = n973;
      5'b00010: n974 = n973;
      5'b00001: n974 = n973;
      default: n974 = n973;
    endcase
  /*# t80.vhd:145:12 */
  assign n975 = n756[7:0]; // extract
  /*# t80.vhd:812:17 */
  always @*
    case (n970)
      5'b10000: n976 = n975;
      5'b01000: n976 = n975;
      5'b00100: n976 = save_mux;
      5'b00010: n976 = n975;
      5'b00001: n976 = n975;
      default: n976 = n975;
    endcase
  /*# t80.vhd:145:12 */
  assign n977 = n756[15:8]; // extract
  /*# t80.vhd:812:17 */
  always @*
    case (n970)
      5'b10000: n978 = n977;
      5'b01000: n978 = save_mux;
      5'b00100: n978 = n977;
      5'b00010: n978 = n977;
      5'b00001: n978 = n977;
      default: n978 = n977;
    endcase
  /*# t80.vhd:825:17 */
  assign n979 = xybit_undoc ? alu_q : n971;
  /*# t80.vhd:810:13 */
  assign n980 = n959 ? n979 : n904;
  /*# t80.vhd:810:13 */
  assign n981 = n959 ? n972 : n827;
  /*# t80.vhd:141:17 */
  assign n982 = {n928, n943, n945, n941, n948, n924, n887};
  /*# t80.vhd:810:13 */
  assign n983 = n959 ? n974 : n982;
  /*# t80.vhd:810:13 */
  assign n984 = {n978, n976};
  /*# t80.vhd:810:13 */
  assign n985 = n959 ? n984 : n756;
  /*# t80.vhd:429:12 */
  assign n986 = clken ? n749 : n1897;
  /*# t80.vhd:429:12 */
  assign n987 = clken ? n980 : n1898;
  /*# t80.vhd:429:12 */
  assign n988 = clken ? n981 : acc;
  /*# t80.vhd:429:12 */
  assign n989 = clken ? n983 : f;
  /*# t80.vhd:429:12 */
  assign n990 = clken ? n752 : ap;
  /*# t80.vhd:429:12 */
  assign n991 = clken ? n753 : fp;
  /*# t80.vhd:429:12 */
  assign n992 = n839 & clken;
  /*# t80.vhd:429:12 */
  assign n993 = clken ? n842 : r;
  /*# t80.vhd:429:12 */
  assign n994 = clken ? n985 : sp;
  /*# t80.vhd:429:12 */
  assign n995 = clken ? n757 : pc;
  /*# t80.vhd:429:12 */
  assign n996 = clken ? n758 : alternate;
  /*# t80.vhd:429:12 */
  assign n997 = clken ? n844 : wz;
  /*# t80.vhd:429:12 */
  assign n998 = clken ? n760 : ir;
  /*# t80.vhd:429:12 */
  assign n999 = clken ? n761 : iset;
  /*# t80.vhd:429:12 */
  assign n1000 = n321 & clken;
  /*# t80.vhd:429:12 */
  assign n1001 = n762 & clken;
  /*# t80.vhd:429:12 */
  assign n1002 = clken ? n763 : xy_ind;
  /*# t80.vhd:429:12 */
  assign n1003 = clken ? n764 : btr_r;
  /*# t80.vhd:429:12 */
  assign n1004 = clken ? n912 : read_to_reg_r;
  /*# t80.vhd:429:12 */
  assign n1005 = clken ? arith16 : arith16_r;
  /*# t80.vhd:429:12 */
  assign n1006 = clken ? n335 : z16_r;
  /*# t80.vhd:429:12 */
  assign n1007 = clken ? n766 : alu_op_r;
  /*# t80.vhd:429:12 */
  assign n1008 = clken ? n769 : save_alu_r;
  /*# t80.vhd:429:12 */
  assign n1009 = clken ? preservec : preservec_r;
  /*# t80.vhd:429:12 */
  assign n1010 = clken ? mcycles_d : mcycles;
  /*# t80.vhd:429:12 */
  assign n1011 = n892 & clken;
  /*# t80.vhd:417:12 */
  assign n1014 = dirset ? n318 : n986;
  /*# t80.vhd:417:12 */
  assign n1015 = dirset ? n1898 : n987;
  /*# t80.vhd:417:12 */
  assign n1016 = dirset ? n310 : n988;
  /*# t80.vhd:417:12 */
  assign n1017 = dirset ? n311 : n989;
  /*# t80.vhd:417:12 */
  assign n1018 = dirset ? n312 : n990;
  /*# t80.vhd:417:12 */
  assign n1019 = dirset ? n313 : n991;
  /*# t80.vhd:417:12 */
  assign n1020 = dirset ? n314 : n831;
  /*# t80.vhd:417:12 */
  assign n1021 = dirset ? n315 : n993;
  /*# t80.vhd:417:12 */
  assign n1022 = dirset ? n316 : n994;
  /*# t80.vhd:417:12 */
  assign n1023 = dirset ? n317 : n995;
  /*# t80.vhd:417:12 */
  assign n1024 = dirset ? alternate : n996;
  /*# t80.vhd:417:12 */
  assign n1025 = dirset ? wz : n997;
  /*# t80.vhd:417:12 */
  assign n1026 = dirset ? ir : n998;
  /*# t80.vhd:417:12 */
  assign n1027 = dirset ? iset : n999;
  /*# t80.vhd:417:12 */
  assign n1028 = dirset ? n319 : n322;
  /*# t80.vhd:417:12 */
  assign n1029 = dirset ? xy_state : n405;
  /*# t80.vhd:417:12 */
  assign n1030 = dirset ? xy_ind : n1002;
  /*# t80.vhd:417:12 */
  assign n1031 = dirset ? btr_r : n1003;
  /*# t80.vhd:417:12 */
  assign n1032 = dirset ? read_to_reg_r : n1004;
  /*# t80.vhd:417:12 */
  assign n1033 = dirset ? arith16_r : n1005;
  /*# t80.vhd:417:12 */
  assign n1034 = dirset ? z16_r : n1006;
  /*# t80.vhd:417:12 */
  assign n1035 = dirset ? alu_op_r : n1007;
  /*# t80.vhd:417:12 */
  assign n1036 = dirset ? save_alu_r : n1008;
  /*# t80.vhd:417:12 */
  assign n1037 = dirset ? preservec_r : n1009;
  /*# t80.vhd:417:12 */
  assign n1038 = dirset ? mcycles : n1010;
  /*# t80.vhd:417:12 */
  assign n1039 = dirset ? i_rxdd : n905;
  /*# t80.vhd:844:94 */
  assign n1127 = mulu_prod32[3:0]; // extract
  /*# t80.vhd:844:73 */
  assign n1128 = {4'b0, mulu_fakt1};  // uext
  /*# t80.vhd:844:73 */
  assign n1129 = {16'b0, n1127};  // uext
  /*# t80.vhd:844:73 */
  assign n1130 = n1128 * n1129; // umul
  /*# t80.vhd:844:136 */
  assign n1131 = mulu_prod32[31:16]; // extract
  /*# t80.vhd:844:124 */
  assign n1133 = {4'b0000, n1131};
  /*# t80.vhd:844:108 */
  assign n1134 = n1130 + n1133;
  /*# t80.vhd:845:45 */
  assign n1135 = mulu_prod32[15:4]; // extract
  /*# t80.vhd:855:39 */
  assign n1140 = set_busb_to[0]; // extract
  /*# t80.vhd:856:63 */
  assign n1141 = regbusb[7:0]; // extract
  /*# t80.vhd:858:63 */
  assign n1142 = regbusb[15:8]; // extract
  /*# t80.vhd:855:25 */
  assign n1143 = n1140 ? n1141 : n1142;
  /*# t80.vhd:850:21 */
  assign n1145 = {16'b0000000000000000, regbusa};
  /*# t80.vhd:850:21 */
  assign n1146 = {16'b0000000000000000, 8'bX, acc};
  /*# t80.vhd:850:21 */
  assign n1147 = i_mulub ? n1146 : n1145;
  /*# t80.vhd:850:21 */
  assign n1148 = {n1143, 8'b00000000};
  /*# t80.vhd:850:21 */
  assign n1149 = i_mulub ? n1148 : regbusb;
  /*# t80.vhd:849:17 */
  assign n1150 = t_res ? n1147 : mulu_tmp;
  /*# t80.vhd:848:13 */
  assign n1153 = t_res & clken;
  /*# t80.vhd:883:54 */
  assign n1160 = set_busa_to[2:1]; // extract
  /*# t80.vhd:883:41 */
  assign n1161 = {alternate, n1160};
  /*# t80.vhd:884:27 */
  assign n1162 = ~xy_ind;
  /*# t80.vhd:884:46 */
  assign n1164 = xy_state != 2'b00;
  /*# t80.vhd:884:33 */
  assign n1165 = n1164 & n1162;
  /*# t80.vhd:884:69 */
  assign n1166 = set_busa_to[2:1]; // extract
  /*# t80.vhd:884:82 */
  assign n1168 = n1166 == 2'b10;
  /*# t80.vhd:884:54 */
  assign n1169 = n1168 & n1165;
  /*# t80.vhd:885:43 */
  assign n1170 = xy_state[1]; // extract
  /*# t80.vhd:885:47 */
  assign n1172 = {n1170, 2'b11};
  /*# t80.vhd:884:17 */
  assign n1173 = n1169 ? n1172 : n1161;
  /*# t80.vhd:889:54 */
  assign n1174 = set_busb_to[2:1]; // extract
  /*# t80.vhd:889:41 */
  assign n1175 = {alternate, n1174};
  /*# t80.vhd:890:27 */
  assign n1176 = ~xy_ind;
  /*# t80.vhd:890:46 */
  assign n1178 = xy_state != 2'b00;
  /*# t80.vhd:890:33 */
  assign n1179 = n1178 & n1176;
  /*# t80.vhd:890:69 */
  assign n1180 = set_busb_to[2:1]; // extract
  /*# t80.vhd:890:82 */
  assign n1182 = n1180 == 2'b10;
  /*# t80.vhd:890:54 */
  assign n1183 = n1182 & n1179;
  /*# t80.vhd:891:43 */
  assign n1184 = xy_state[1]; // extract
  /*# t80.vhd:891:47 */
  assign n1186 = {n1184, 2'b11};
  /*# t80.vhd:890:17 */
  assign n1187 = n1183 ? n1186 : n1175;
  /*# t80.vhd:895:52 */
  assign n1188 = set_addr_to[1:0]; // extract
  /*# t80.vhd:895:39 */
  assign n1189 = {alternate, n1188};
  /*# t80.vhd:897:34 */
  assign n1190 = jumpxy | ldsphl;
  /*# t80.vhd:898:43 */
  assign n1192 = {alternate, 2'b10};
  /*# t80.vhd:897:17 */
  assign n1193 = n1190 ? n1192 : n1189;
  /*# t80.vhd:900:35 */
  assign n1194 = jumpxy | ldsphl;
  /*# t80.vhd:900:65 */
  assign n1196 = xy_state != 2'b00;
  /*# t80.vhd:900:52 */
  assign n1197 = n1196 & n1194;
  /*# t80.vhd:900:85 */
  assign n1199 = mcycle == 3'b110;
  /*# t80.vhd:900:74 */
  assign n1200 = n1197 | n1199;
  /*# t80.vhd:901:41 */
  assign n1201 = xy_state[1]; // extract
  /*# t80.vhd:901:45 */
  assign n1203 = {n1201, 2'b11};
  /*# t80.vhd:900:17 */
  assign n1204 = n1200 ? n1203 : n1193;
  /*# t80.vhd:904:33 */
  assign n1205 = save_alu_r & i_djnz;
  /*# t80.vhd:904:54 */
  assign n1207 = 1'b1 & n1205;
  /*# t80.vhd:905:37 */
  assign n1208 = f_out[6]; // extract
  /*# t80.vhd:904:17 */
  assign n1209 = n1207 ? n1208 : incdecz;
  /*# t80.vhd:907:28 */
  assign n1210 = {28'b0, tstate};  // uext
  /*# t80.vhd:907:28 */
  assign n1212 = n1210 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:907:43 */
  assign n1213 = {28'b0, tstate};  // uext
  /*# t80.vhd:907:43 */
  assign n1215 = n1213 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:907:58 */
  assign n1217 = mcycle == 3'b001;
  /*# t80.vhd:907:47 */
  assign n1218 = n1217 & n1215;
  /*# t80.vhd:907:32 */
  assign n1219 = n1212 | n1218;
  /*# t80.vhd:907:81 */
  assign n1220 = incdec_16[2:0]; // extract
  /*# t80.vhd:907:94 */
  assign n1222 = n1220 == 3'b100;
  /*# t80.vhd:907:68 */
  assign n1223 = n1222 & n1219;
  /*# t80.vhd:908:29 */
  assign n1224 = {{16{id16[15]}}, id16}; // sext
  /*# t80.vhd:908:29 */
  assign n1226 = n1224 == 32'b00000000000000000000000000000000;
  /*# t80.vhd:908:21 */
  assign n1229 = n1226 ? 1'b0 : 1'b1;
  /*# t80.vhd:907:17 */
  assign n1230 = n1223 ? n1229 : n1209;
  /*# t80.vhd:923:21 */
  assign n1242 = xy_state[1]; // extract
  /*# t80.vhd:923:25 */
  assign n1244 = {n1242, 2'b11};
  /*# t80.vhd:923:45 */
  assign n1245 = {28'b0, tstate};  // uext
  /*# t80.vhd:923:45 */
  assign n1247 = n1245 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:924:25 */
  assign n1248 = {28'b0, tstate};  // uext
  /*# t80.vhd:924:25 */
  assign n1250 = n1248 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:924:40 */
  assign n1252 = mcycle == 3'b001;
  /*# t80.vhd:924:29 */
  assign n1253 = n1252 & n1250;
  /*# t80.vhd:924:61 */
  assign n1254 = incdec_16[2]; // extract
  /*# t80.vhd:924:48 */
  assign n1255 = n1254 & n1253;
  /*# t80.vhd:923:49 */
  assign n1256 = n1247 | n1255;
  /*# t80.vhd:924:86 */
  assign n1258 = xy_state != 2'b00;
  /*# t80.vhd:924:73 */
  assign n1259 = n1258 & n1256;
  /*# t80.vhd:924:107 */
  assign n1260 = incdec_16[1:0]; // extract
  /*# t80.vhd:924:120 */
  assign n1262 = n1260 == 2'b10;
  /*# t80.vhd:924:94 */
  assign n1263 = n1262 & n1259;
  /*# t80.vhd:923:32 */
  assign n1264 = n1263 ? n1244 : n1279;
  /*# t80.vhd:925:34 */
  assign n1265 = incdec_16[1:0]; // extract
  /*# t80.vhd:925:23 */
  assign n1266 = {alternate, n1265};
  /*# t80.vhd:925:60 */
  assign n1267 = {28'b0, tstate};  // uext
  /*# t80.vhd:925:60 */
  assign n1269 = n1267 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:926:25 */
  assign n1270 = {28'b0, tstate};  // uext
  /*# t80.vhd:926:25 */
  assign n1272 = n1270 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:926:40 */
  assign n1274 = mcycle == 3'b001;
  /*# t80.vhd:926:29 */
  assign n1275 = n1274 & n1272;
  /*# t80.vhd:926:61 */
  assign n1276 = incdec_16[2]; // extract
  /*# t80.vhd:926:48 */
  assign n1277 = n1276 & n1275;
  /*# t80.vhd:925:64 */
  assign n1278 = n1269 | n1277;
  /*# t80.vhd:924:127 */
  assign n1279 = n1278 ? n1266 : n1286;
  /*# t80.vhd:928:23 */
  assign n1281 = {alternate, 2'b10};
  /*# t80.vhd:928:63 */
  assign n1282 = {28'b0, tstate};  // uext
  /*# t80.vhd:928:63 */
  assign n1284 = n1282 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:928:52 */
  assign n1285 = n1284 & exchangedh;
  /*# t80.vhd:926:73 */
  assign n1286 = n1285 ? n1281 : n1294;
  /*# t80.vhd:929:23 */
  assign n1288 = {alternate, 2'b01};
  /*# t80.vhd:929:53 */
  assign n1289 = exchangedh | i_mulu;
  /*# t80.vhd:929:81 */
  assign n1290 = {28'b0, tstate};  // uext
  /*# t80.vhd:929:81 */
  assign n1292 = n1290 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:929:70 */
  assign n1293 = n1292 & n1289;
  /*# t80.vhd:928:67 */
  assign n1294 = n1293 ? n1288 : regaddra_r;
  /*# t80.vhd:935:23 */
  assign n1296 = {alternate, 2'b01};
  /*# t80.vhd:935:63 */
  assign n1297 = {28'b0, tstate};  // uext
  /*# t80.vhd:935:63 */
  assign n1299 = n1297 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:935:52 */
  assign n1300 = n1299 & exchangedh;
  /*# t80.vhd:935:30 */
  assign n1301 = n1300 ? n1296 : regaddrb_r;
  /*# t80.vhd:939:29 */
  assign n1303 = regbusa - 16'b0000000000000001;
  /*# t80.vhd:939:47 */
  assign n1304 = incdec_16[3]; // extract
  /*# t80.vhd:939:33 */
  assign n1305 = n1304 ? n1303 : n1307;
  /*# t80.vhd:940:29 */
  assign n1307 = regbusa + 16'b0000000000000001;
  /*# t80.vhd:947:20 */
  assign n1310 = {28'b0, tstate};  // uext
  /*# t80.vhd:947:20 */
  assign n1312 = n1310 == 31'b0000000000000000000000000000001;
  /*# t80.vhd:947:39 */
  assign n1313 = ~save_alu_r;
  /*# t80.vhd:947:24 */
  assign n1314 = n1313 & n1312;
  /*# t80.vhd:947:62 */
  assign n1315 = ~auto_wait_t1;
  /*# t80.vhd:947:45 */
  assign n1316 = n1315 & n1314;
  /*# t80.vhd:948:44 */
  assign n1318 = alu_op_r != 4'b0111;
  /*# t80.vhd:948:31 */
  assign n1319 = n1318 & save_alu_r;
  /*# t80.vhd:947:69 */
  assign n1320 = n1316 | n1319;
  /*# t80.vhd:951:44 */
  assign n1321 = read_to_reg_r[0]; // extract
  /*# t80.vhd:951:27 */
  assign n1322 = ~n1321;
  /*# t80.vhd:952:40 */
  assign n1323 = read_to_reg_r[0]; // extract
  /*# t80.vhd:950:13 */
  assign n1325 = read_to_reg_r == 5'b10000;
  /*# t80.vhd:950:26 */
  assign n1327 = read_to_reg_r == 5'b10001;
  /*# t80.vhd:950:26 */
  assign n1328 = n1325 | n1327;
  /*# t80.vhd:950:36 */
  assign n1330 = read_to_reg_r == 5'b10010;
  /*# t80.vhd:950:36 */
  assign n1331 = n1328 | n1330;
  /*# t80.vhd:950:46 */
  assign n1333 = read_to_reg_r == 5'b10011;
  /*# t80.vhd:950:46 */
  assign n1334 = n1331 | n1333;
  /*# t80.vhd:950:56 */
  assign n1336 = read_to_reg_r == 5'b10100;
  /*# t80.vhd:950:56 */
  assign n1337 = n1334 | n1336;
  /*# t80.vhd:950:66 */
  assign n1339 = read_to_reg_r == 5'b10101;
  /*# t80.vhd:950:66 */
  assign n1340 = n1337 | n1339;
  /*# t80.vhd:949:13 */
  always @*
    case (n1340)
      1'b1: n1342 = n1322;
      default: n1342 = 1'b0;
    endcase
  /*# t80.vhd:949:13 */
  always @*
    case (n1340)
      1'b1: n1344 = n1323;
      default: n1344 = 1'b0;
    endcase
  /*# t80.vhd:947:9 */
  assign n1346 = n1320 ? n1342 : 1'b0;
  /*# t80.vhd:947:9 */
  assign n1349 = n1320 ? n1344 : 1'b0;
  /*# t80.vhd:957:52 */
  assign n1351 = {28'b0, tstate};  // uext
  /*# t80.vhd:957:52 */
  assign n1353 = n1351 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:957:42 */
  assign n1354 = t_res | n1353;
  /*# t80.vhd:957:25 */
  assign n1355 = n1354 & i_mulu;
  /*# t80.vhd:957:9 */
  assign n1357 = n1355 ? 1'b1 : n1346;
  /*# t80.vhd:957:9 */
  assign n1359 = n1355 ? 1'b1 : n1349;
  /*# t80.vhd:961:41 */
  assign n1360 = {28'b0, tstate};  // uext
  /*# t80.vhd:961:41 */
  assign n1362 = n1360 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:961:55 */
  assign n1363 = {28'b0, tstate};  // uext
  /*# t80.vhd:961:55 */
  assign n1365 = n1363 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:961:45 */
  assign n1366 = n1362 | n1365;
  /*# t80.vhd:961:29 */
  assign n1367 = n1366 & exchangedh;
  /*# t80.vhd:961:9 */
  assign n1369 = n1367 ? 1'b1 : n1357;
  /*# t80.vhd:961:9 */
  assign n1371 = n1367 ? 1'b1 : n1359;
  /*# t80.vhd:966:21 */
  assign n1372 = incdec_16[2]; // extract
  /*# t80.vhd:966:44 */
  assign n1373 = {28'b0, tstate};  // uext
  /*# t80.vhd:966:44 */
  assign n1375 = n1373 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:966:48 */
  assign n1376 = wait_n & n1375;
  /*# t80.vhd:966:76 */
  assign n1378 = mcycle != 3'b001;
  /*# t80.vhd:966:65 */
  assign n1379 = n1378 & n1376;
  /*# t80.vhd:966:97 */
  assign n1380 = {28'b0, tstate};  // uext
  /*# t80.vhd:966:97 */
  assign n1382 = n1380 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:966:112 */
  assign n1384 = mcycle == 3'b001;
  /*# t80.vhd:966:101 */
  assign n1385 = n1384 & n1382;
  /*# t80.vhd:966:86 */
  assign n1386 = n1379 | n1385;
  /*# t80.vhd:966:31 */
  assign n1387 = n1386 & n1372;
  /*# t80.vhd:967:27 */
  assign n1388 = incdec_16[1:0]; // extract
  /*# t80.vhd:968:13 */
  assign n1390 = n1388 == 2'b00;
  /*# t80.vhd:968:23 */
  assign n1392 = n1388 == 2'b01;
  /*# t80.vhd:968:23 */
  assign n1393 = n1390 | n1392;
  /*# t80.vhd:968:30 */
  assign n1395 = n1388 == 2'b10;
  /*# t80.vhd:968:30 */
  assign n1396 = n1393 | n1395;
  /*# t80.vhd:967:13 */
  always @*
    case (n1396)
      1'b1: n1398 = 1'b1;
      default: n1398 = n1369;
    endcase
  /*# t80.vhd:967:13 */
  always @*
    case (n1396)
      1'b1: n1400 = 1'b1;
      default: n1400 = n1371;
    endcase
  /*# t80.vhd:966:9 */
  assign n1401 = n1387 ? n1398 : n1369;
  /*# t80.vhd:966:9 */
  assign n1402 = n1387 ? n1400 : n1371;
  /*# t80.vhd:984:38 */
  assign n1406 = mulu_prod32[31:24]; // extract
  /*# t80.vhd:985:38 */
  assign n1407 = mulu_prod32[23:16]; // extract
  /*# t80.vhd:987:35 */
  assign n1408 = mulu_tmp[15:8]; // extract
  /*# t80.vhd:988:35 */
  assign n1409 = mulu_tmp[7:0]; // extract
  /*# t80.vhd:983:13 */
  assign n1410 = t_res ? n1406 : n1408;
  /*# t80.vhd:983:13 */
  assign n1411 = t_res ? n1407 : n1409;
  /*# t80.vhd:982:9 */
  assign n1412 = i_mulu ? n1410 : save_mux;
  /*# t80.vhd:982:9 */
  assign n1413 = i_mulu ? n1411 : save_mux;
  /*# t80.vhd:992:40 */
  assign n1414 = {28'b0, tstate};  // uext
  /*# t80.vhd:992:40 */
  assign n1416 = n1414 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:992:29 */
  assign n1417 = n1416 & exchangedh;
  /*# t80.vhd:993:30 */
  assign n1418 = regbusb[15:8]; // extract
  /*# t80.vhd:994:30 */
  assign n1419 = regbusb[7:0]; // extract
  /*# t80.vhd:992:9 */
  assign n1420 = n1417 ? n1418 : n1412;
  /*# t80.vhd:992:9 */
  assign n1421 = n1417 ? n1419 : n1413;
  /*# t80.vhd:996:40 */
  assign n1422 = {28'b0, tstate};  // uext
  /*# t80.vhd:996:40 */
  assign n1424 = n1422 == 31'b0000000000000000000000000000100;
  /*# t80.vhd:996:29 */
  assign n1425 = n1424 & exchangedh;
  /*# t80.vhd:997:32 */
  assign n1426 = regbusa_r[15:8]; // extract
  /*# t80.vhd:998:32 */
  assign n1427 = regbusa_r[7:0]; // extract
  /*# t80.vhd:996:9 */
  assign n1428 = n1425 ? n1426 : n1420;
  /*# t80.vhd:996:9 */
  assign n1429 = n1425 ? n1427 : n1421;
  /*# t80.vhd:1001:21 */
  assign n1430 = incdec_16[2]; // extract
  /*# t80.vhd:1001:44 */
  assign n1431 = {28'b0, tstate};  // uext
  /*# t80.vhd:1001:44 */
  assign n1433 = n1431 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1001:59 */
  assign n1435 = mcycle != 3'b001;
  /*# t80.vhd:1001:48 */
  assign n1436 = n1435 & n1433;
  /*# t80.vhd:1001:80 */
  assign n1437 = {28'b0, tstate};  // uext
  /*# t80.vhd:1001:80 */
  assign n1439 = n1437 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1001:95 */
  assign n1441 = mcycle == 3'b001;
  /*# t80.vhd:1001:84 */
  assign n1442 = n1441 & n1439;
  /*# t80.vhd:1001:69 */
  assign n1443 = n1436 | n1442;
  /*# t80.vhd:1001:31 */
  assign n1444 = n1443 & n1430;
  /*# t80.vhd:1002:44 */
  assign n1445 = id16[15:8]; // extract
  /*# t80.vhd:1003:44 */
  assign n1446 = id16[7:0]; // extract
  /*# t80.vhd:1001:9 */
  assign n1447 = n1444 ? n1445 : n1428;
  /*# t80.vhd:1001:9 */
  assign n1448 = n1444 ? n1446 : n1429;
  /*# t80.vhd:1007:9 */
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
    .dir(n1457),
    .doah(\regs.doah ),
    .doal(\regs.doal ),
    .dobh(\regs.dobh ),
    .dobl(\regs.dobl ),
    .doch(\regs.doch ),
    .docl(\regs.docl ),
    .dor(dor));
  /*# t80.vhd:1026:36 */
  assign n1457 = dir[207:80]; // extract
  /*# t80.vhd:1038:13 */
  assign n1462 = set_busb_to == 4'b0111;
  /*# t80.vhd:1041:31 */
  assign n1463 = set_busb_to[0]; // extract
  /*# t80.vhd:1042:36 */
  assign n1464 = regbusb[7:0]; // extract
  /*# t80.vhd:1044:36 */
  assign n1465 = regbusb[15:8]; // extract
  /*# t80.vhd:1041:17 */
  assign n1466 = n1463 ? n1464 : n1465;
  /*# t80.vhd:1040:13 */
  assign n1468 = set_busb_to == 4'b0000;
  /*# t80.vhd:1040:25 */
  assign n1470 = set_busb_to == 4'b0001;
  /*# t80.vhd:1040:25 */
  assign n1471 = n1468 | n1470;
  /*# t80.vhd:1040:34 */
  assign n1473 = set_busb_to == 4'b0010;
  /*# t80.vhd:1040:34 */
  assign n1474 = n1471 | n1473;
  /*# t80.vhd:1040:43 */
  assign n1476 = set_busb_to == 4'b0011;
  /*# t80.vhd:1040:43 */
  assign n1477 = n1474 | n1476;
  /*# t80.vhd:1040:52 */
  assign n1479 = set_busb_to == 4'b0100;
  /*# t80.vhd:1040:52 */
  assign n1480 = n1477 | n1479;
  /*# t80.vhd:1040:61 */
  assign n1482 = set_busb_to == 4'b0101;
  /*# t80.vhd:1040:61 */
  assign n1483 = n1480 | n1482;
  /*# t80.vhd:1046:13 */
  assign n1485 = set_busb_to == 4'b0110;
  /*# t80.vhd:1049:44 */
  assign n1486 = sp[7:0]; // extract
  /*# t80.vhd:1048:13 */
  assign n1488 = set_busb_to == 4'b1000;
  /*# t80.vhd:1051:44 */
  assign n1489 = sp[15:8]; // extract
  /*# t80.vhd:1050:13 */
  assign n1491 = set_busb_to == 4'b1001;
  /*# t80.vhd:1052:13 */
  assign n1493 = set_busb_to == 4'b1010;
  /*# t80.vhd:1054:13 */
  assign n1495 = set_busb_to == 4'b1011;
  /*# t80.vhd:1057:44 */
  assign n1496 = pc[7:0]; // extract
  /*# t80.vhd:1056:13 */
  assign n1498 = set_busb_to == 4'b1100;
  /*# t80.vhd:1059:44 */
  assign n1499 = pc[15:8]; // extract
  /*# t80.vhd:1058:13 */
  assign n1501 = set_busb_to == 4'b1101;
  /*# t80.vhd:1061:47 */
  assign n1503 = ir == 8'b01110001;
  /*# t80.vhd:1061:55 */
  assign n1504 = out0 & n1503;
  /*# t80.vhd:1061:41 */
  assign n1507 = n1504 ? 8'b11111111 : 8'b00000000;
  /*# t80.vhd:1060:13 */
  assign n1509 = set_busb_to == 4'b1110;
  /*# t80.vhd:1037:13 */
  assign n1510 = {n1509, n1501, n1498, n1495, n1493, n1491, n1488, n1485, n1483, n1462};
  /*# t80.vhd:1037:13 */
  always @*
    case (n1510)
      10'b1000000000: n1513 = n1507;
      10'b0100000000: n1513 = n1499;
      10'b0010000000: n1513 = n1496;
      10'b0001000000: n1513 = f;
      10'b0000100000: n1513 = 8'b00000001;
      10'b0000010000: n1513 = n1489;
      10'b0000001000: n1513 = n1486;
      10'b0000000100: n1513 = di_reg;
      10'b0000000010: n1513 = n1466;
      10'b0000000001: n1513 = acc;
      default: n1513 = 8'bX;
    endcase
  /*# t80.vhd:1071:13 */
  assign n1515 = set_busa_to == 4'b0111;
  /*# t80.vhd:1074:31 */
  assign n1516 = set_busa_to[0]; // extract
  /*# t80.vhd:1075:36 */
  assign n1517 = regbusa[7:0]; // extract
  /*# t80.vhd:1077:36 */
  assign n1518 = regbusa[15:8]; // extract
  /*# t80.vhd:1074:17 */
  assign n1519 = n1516 ? n1517 : n1518;
  /*# t80.vhd:1073:13 */
  assign n1521 = set_busa_to == 4'b0000;
  /*# t80.vhd:1073:25 */
  assign n1523 = set_busa_to == 4'b0001;
  /*# t80.vhd:1073:25 */
  assign n1524 = n1521 | n1523;
  /*# t80.vhd:1073:34 */
  assign n1526 = set_busa_to == 4'b0010;
  /*# t80.vhd:1073:34 */
  assign n1527 = n1524 | n1526;
  /*# t80.vhd:1073:43 */
  assign n1529 = set_busa_to == 4'b0011;
  /*# t80.vhd:1073:43 */
  assign n1530 = n1527 | n1529;
  /*# t80.vhd:1073:52 */
  assign n1532 = set_busa_to == 4'b0100;
  /*# t80.vhd:1073:52 */
  assign n1533 = n1530 | n1532;
  /*# t80.vhd:1073:61 */
  assign n1535 = set_busa_to == 4'b0101;
  /*# t80.vhd:1073:61 */
  assign n1536 = n1533 | n1535;
  /*# t80.vhd:1079:13 */
  assign n1538 = set_busa_to == 4'b0110;
  /*# t80.vhd:1082:44 */
  assign n1539 = sp[7:0]; // extract
  /*# t80.vhd:1081:13 */
  assign n1541 = set_busa_to == 4'b1000;
  /*# t80.vhd:1084:44 */
  assign n1542 = sp[15:8]; // extract
  /*# t80.vhd:1083:13 */
  assign n1544 = set_busa_to == 4'b1001;
  /*# t80.vhd:1085:13 */
  assign n1546 = set_busa_to == 4'b1010;
  /*# t80.vhd:1070:13 */
  assign n1547 = {n1546, n1544, n1541, n1538, n1536, n1515};
  /*# t80.vhd:1070:13 */
  always @*
    case (n1547)
      6'b100000: n1550 = 8'b00000000;
      6'b010000: n1550 = n1542;
      6'b001000: n1550 = n1539;
      6'b000100: n1550 = di_reg;
      6'b000010: n1550 = n1519;
      6'b000001: n1550 = acc;
      default: n1550 = 8'bX;
    endcase
  /*# t80.vhd:1090:13 */
  assign n1551 = xybit_undoc ? di_reg : n1513;
  /*# t80.vhd:1090:13 */
  assign n1552 = xybit_undoc ? di_reg : n1550;
  /*# t80.vhd:1105:20 */
  assign n1560 = ~reset_n;
  /*# t80.vhd:1108:35 */
  assign n1562 = ~dirset;
  /*# t80.vhd:1108:41 */
  assign n1563 = cen & n1562;
  /*# t80.vhd:1109:23 */
  assign n1565 = mcycle == 3'b001;
  /*# t80.vhd:1109:44 */
  assign n1566 = {28'b0, tstate};  // uext
  /*# t80.vhd:1109:44 */
  assign n1568 = n1566 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1109:49 */
  assign n1569 = wait_n & n1568;
  /*# t80.vhd:1109:77 */
  assign n1570 = {28'b0, tstate};  // uext
  /*# t80.vhd:1109:77 */
  assign n1572 = n1570 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1109:67 */
  assign n1573 = n1569 | n1572;
  /*# t80.vhd:1109:31 */
  assign n1574 = n1573 & n1565;
  /*# t80.vhd:1109:13 */
  assign n1577 = n1574 ? 1'b0 : 1'b1;
  /*# t80.vhd:1121:15 */
  assign n1583 = ~halt_ff;
  /*# t80.vhd:1122:16 */
  assign n1584 = ~busack;
  /*# t80.vhd:1123:19 */
  assign n1585 = ~intcycle;
  /*# t80.vhd:1134:26 */
  always @*
    n1586_oldnmi_n = n1957; // (isignal)
  initial
    n1586_oldnmi_n = 1'bX;
  /*# t80.vhd:1136:20 */
  assign n1589 = ~reset_n;
  /*# t80.vhd:1155:48 */
  assign n1591 = dir[211]; // extract
  /*# t80.vhd:1156:48 */
  assign n1592 = dir[210]; // extract
  /*# t80.vhd:1158:42 */
  assign n1593 = ~nmi_n;
  /*# t80.vhd:1158:48 */
  assign n1594 = n1586_oldnmi_n & n1593;
  /*# t80.vhd:1158:33 */
  assign n1596 = n1594 ? 1'b1 : nmi_s;
  /*# t80.vhd:1164:53 */
  assign n1597 = ~busrq_n;
  /*# t80.vhd:1170:43 */
  assign n1598 = auto_wait | iorq_i;
  /*# t80.vhd:1166:13 */
  assign n1600 = t_res ? 1'b0 : n1598;
  /*# t80.vhd:1166:13 */
  assign n1602 = t_res ? 1'b0 : auto_wait_t1;
  /*# t80.vhd:1172:40 */
  assign n1603 = ir[4]; // extract
  /*# t80.vhd:1172:34 */
  assign n1604 = ~n1603;
  /*# t80.vhd:1172:52 */
  assign n1605 = f[2]; // extract
  /*# t80.vhd:1172:47 */
  assign n1606 = ~n1605;
  /*# t80.vhd:1172:44 */
  assign n1607 = n1604 | n1606;
  /*# t80.vhd:1172:29 */
  assign n1608 = i_bt & n1607;
  /*# t80.vhd:1173:38 */
  assign n1609 = ir[4]; // extract
  /*# t80.vhd:1173:32 */
  assign n1610 = ~n1609;
  /*# t80.vhd:1173:46 */
  assign n1611 = f[6]; // extract
  /*# t80.vhd:1173:42 */
  assign n1612 = n1610 | n1611;
  /*# t80.vhd:1173:63 */
  assign n1613 = f[2]; // extract
  /*# t80.vhd:1173:58 */
  assign n1614 = ~n1613;
  /*# t80.vhd:1173:55 */
  assign n1615 = n1612 | n1614;
  /*# t80.vhd:1173:27 */
  assign n1616 = i_bc & n1615;
  /*# t80.vhd:1172:63 */
  assign n1617 = n1608 | n1616;
  /*# t80.vhd:1174:39 */
  assign n1618 = ir[4]; // extract
  /*# t80.vhd:1174:33 */
  assign n1619 = ~n1618;
  /*# t80.vhd:1174:47 */
  assign n1620 = f[6]; // extract
  /*# t80.vhd:1174:43 */
  assign n1621 = n1619 | n1620;
  /*# t80.vhd:1174:28 */
  assign n1622 = i_btr & n1621;
  /*# t80.vhd:1173:74 */
  assign n1623 = n1617 | n1622;
  /*# t80.vhd:1175:23 */
  assign n1624 = {28'b0, tstate};  // uext
  /*# t80.vhd:1175:23 */
  assign n1626 = n1624 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1176:17 */
  assign n1628 = setei ? 1'b1 : inte_ff1;
  /*# t80.vhd:1175:13 */
  assign n1630 = n1633 ? 1'b1 : inte_ff2;
  /*# t80.vhd:1180:17 */
  assign n1631 = i_retn ? inte_ff2 : n1628;
  /*# t80.vhd:1175:13 */
  assign n1632 = n1626 ? n1631 : inte_ff1;
  /*# t80.vhd:1175:13 */
  assign n1633 = setei & n1626;
  /*# t80.vhd:1184:23 */
  assign n1634 = {28'b0, tstate};  // uext
  /*# t80.vhd:1184:23 */
  assign n1636 = n1634 == 31'b0000000000000000000000000000011;
  /*# t80.vhd:1184:13 */
  assign n1638 = n1641 ? 1'b0 : n1632;
  /*# t80.vhd:1184:13 */
  assign n1640 = n1642 ? 1'b0 : n1630;
  /*# t80.vhd:1184:13 */
  assign n1641 = setdi & n1636;
  /*# t80.vhd:1184:13 */
  assign n1642 = setdi & n1636;
  /*# t80.vhd:1190:31 */
  assign n1643 = intcycle | nmicycle;
  /*# t80.vhd:1190:13 */
  assign n1645 = n1643 ? 1'b0 : halt_ff;
  /*# t80.vhd:1193:23 */
  assign n1647 = mcycle == 3'b001;
  /*# t80.vhd:1193:42 */
  assign n1648 = {28'b0, tstate};  // uext
  /*# t80.vhd:1193:42 */
  assign n1650 = n1648 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1193:31 */
  assign n1651 = n1650 & n1647;
  /*# t80.vhd:1193:46 */
  assign n1652 = wait_n & n1651;
  /*# t80.vhd:1193:13 */
  assign n1654 = n1652 ? 1'b1 : n1894;
  /*# t80.vhd:1196:31 */
  assign n1655 = busack & busreq_s;
  /*# t80.vhd:1199:27 */
  assign n1656 = {28'b0, tstate};  // uext
  /*# t80.vhd:1199:27 */
  assign n1658 = n1656 == 31'b0000000000000000000000000000010;
  /*# t80.vhd:1199:42 */
  assign n1659 = ~wait_n;
  /*# t80.vhd:1199:31 */
  assign n1660 = n1659 & n1658;
  /*# t80.vhd:1200:17 */
  assign n1662 = n1769 ? 1'b1 : n1645;
  /*# t80.vhd:1211:35 */
  assign n1664 = ir == 8'b00110110;
  /*# t80.vhd:1211:48 */
  assign n1666 = 1'b1 & n1664;
  /*# t80.vhd:1211:29 */
  assign n1668 = n1666 ? 3'b010 : mcycle;
  /*# t80.vhd:1214:79 */
  assign n1670 = mcycle == 3'b111;
  /*# t80.vhd:1214:88 */
  assign n1674 = n1670 | 1'b0;
  /*# t80.vhd:1215:77 */
  assign n1676 = pre_xy_f_m + 3'b001;
  /*# t80.vhd:1216:79 */
  assign n1677 = mcycle == mcycles;
  /*# t80.vhd:1216:90 */
  assign n1678 = n1677 | no_btr;
  /*# t80.vhd:1216:117 */
  assign n1680 = mcycle == 3'b010;
  /*# t80.vhd:1216:125 */
  assign n1681 = i_djnz & n1680;
  /*# t80.vhd:1216:142 */
  assign n1682 = incdecz & n1681;
  /*# t80.vhd:1216:106 */
  assign n1683 = n1678 | n1682;
  /*# t80.vhd:1221:55 */
  assign n1685 = prefix == 2'b00;
  /*# t80.vhd:1221:44 */
  assign n1686 = n1685 & nmi_s;
  /*# t80.vhd:1225:103 */
  assign n1687 = ~int_n;
  /*# t80.vhd:1225:94 */
  assign n1688 = n1687 & inte_ff1;
  /*# t80.vhd:1225:119 */
  assign n1690 = prefix == 2'b00;
  /*# t80.vhd:1225:108 */
  assign n1691 = n1690 & n1688;
  /*# t80.vhd:1225:136 */
  assign n1692 = ~setei;
  /*# t80.vhd:1225:126 */
  assign n1693 = n1692 & n1691;
  /*# t80.vhd:1225:73 */
  assign n1695 = n1693 ? 1'b0 : n1638;
  /*# t80.vhd:1225:73 */
  assign n1697 = n1693 ? 1'b0 : n1640;
  /*# t80.vhd:1225:73 */
  assign n1700 = n1693 ? 1'b1 : 1'b0;
  /*# t80.vhd:1221:29 */
  assign n1702 = n1686 ? 1'b0 : n1695;
  /*# t80.vhd:1221:29 */
  assign n1703 = n1686 ? n1640 : n1697;
  /*# t80.vhd:1216:65 */
  assign n1705 = n1721 ? 1'b0 : n1596;
  /*# t80.vhd:1221:29 */
  assign n1707 = n1686 ? 1'b0 : n1700;
  /*# t80.vhd:1221:29 */
  assign n1711 = n1686 ? 1'b1 : 1'b0;
  /*# t80.vhd:1231:73 */
  assign n1714 = mcycle + 3'b001;
  /*# t80.vhd:1216:65 */
  assign n1716 = n1683 ? 1'b0 : n1654;
  /*# t80.vhd:1216:65 */
  assign n1718 = n1683 ? 3'b001 : n1714;
  /*# t80.vhd:1216:65 */
  assign n1719 = n1683 ? n1702 : n1638;
  /*# t80.vhd:1216:65 */
  assign n1720 = n1683 ? n1703 : n1640;
  /*# t80.vhd:1216:65 */
  assign n1721 = n1686 & n1683;
  /*# t80.vhd:1216:65 */
  assign n1722 = n1683 ? n1707 : intcycle;
  /*# t80.vhd:1216:65 */
  assign n1723 = n1683 ? n1711 : nmicycle;
  /*# t80.vhd:1214:65 */
  assign n1724 = n1674 ? n1654 : n1716;
  /*# t80.vhd:1214:65 */
  assign n1725 = n1674 ? n1676 : n1718;
  /*# t80.vhd:1214:65 */
  assign n1726 = n1674 ? n1638 : n1719;
  /*# t80.vhd:1214:65 */
  assign n1727 = n1674 ? n1640 : n1720;
  /*# t80.vhd:1214:65 */
  assign n1728 = n1674 ? n1596 : n1705;
  /*# t80.vhd:1214:65 */
  assign n1729 = n1674 ? intcycle : n1722;
  /*# t80.vhd:1214:65 */
  assign n1730 = n1674 ? nmicycle : n1723;
  /*# t80.vhd:1208:25 */
  assign n1731 = nextis_xy_fetch ? n1654 : n1724;
  /*# t80.vhd:1208:25 */
  assign n1733 = nextis_xy_fetch ? 3'b110 : n1725;
  /*# t80.vhd:1208:25 */
  assign n1734 = nextis_xy_fetch ? n1638 : n1726;
  /*# t80.vhd:1208:25 */
  assign n1735 = nextis_xy_fetch ? n1640 : n1727;
  /*# t80.vhd:1208:25 */
  assign n1736 = nextis_xy_fetch ? n1596 : n1728;
  /*# t80.vhd:1208:25 */
  assign n1737 = nextis_xy_fetch ? n1668 : pre_xy_f_m;
  /*# t80.vhd:1208:25 */
  assign n1738 = nextis_xy_fetch ? intcycle : n1729;
  /*# t80.vhd:1208:25 */
  assign n1739 = nextis_xy_fetch ? nmicycle : n1730;
  /*# t80.vhd:1204:21 */
  assign n1740 = busreq_s ? n1654 : n1731;
  /*# t80.vhd:1204:21 */
  assign n1742 = busreq_s ? tstate : 3'b001;
  /*# t80.vhd:1204:21 */
  assign n1743 = busreq_s ? mcycle : n1733;
  /*# t80.vhd:1204:21 */
  assign n1744 = busreq_s ? n1638 : n1734;
  /*# t80.vhd:1204:21 */
  assign n1745 = busreq_s ? n1640 : n1735;
  /*# t80.vhd:1204:21 */
  assign n1748 = busreq_s ? 1'b1 : 1'b0;
  /*# t80.vhd:1204:21 */
  assign n1749 = busreq_s ? n1596 : n1736;
  /*# t80.vhd:1204:21 */
  assign n1750 = busreq_s ? pre_xy_f_m : n1737;
  /*# t80.vhd:1204:21 */
  assign n1751 = busreq_s ? intcycle : n1738;
  /*# t80.vhd:1204:21 */
  assign n1752 = busreq_s ? nmicycle : n1739;
  /*# t80.vhd:1235:58 */
  assign n1753 = ~auto_wait_t2;
  /*# t80.vhd:1235:41 */
  assign n1754 = n1753 & auto_wait;
  /*# t80.vhd:1236:37 */
  assign n1756 = iorq_i & 1'b1;
  /*# t80.vhd:1236:71 */
  assign n1757 = ~auto_wait_t1;
  /*# t80.vhd:1236:54 */
  assign n1758 = n1757 & n1756;
  /*# t80.vhd:1235:65 */
  assign n1759 = n1754 | n1758;
  /*# t80.vhd:1235:65 */
  assign n1760 = ~n1759;
  /*# t80.vhd:1237:42 */
  assign n1762 = tstate + 3'b001;
  /*# t80.vhd:1235:21 */
  assign n1763 = n1760 ? n1762 : tstate;
  /*# t80.vhd:1200:17 */
  assign n1764 = t_res ? n1740 : n1654;
  /*# t80.vhd:1200:17 */
  assign n1765 = t_res ? n1742 : n1763;
  /*# t80.vhd:1200:17 */
  assign n1766 = t_res ? n1743 : mcycle;
  /*# t80.vhd:1200:17 */
  assign n1767 = t_res ? n1744 : n1638;
  /*# t80.vhd:1200:17 */
  assign n1768 = t_res ? n1745 : n1640;
  /*# t80.vhd:1200:17 */
  assign n1769 = halt & t_res;
  /*# t80.vhd:1200:17 */
  assign n1771 = t_res ? n1748 : 1'b0;
  /*# t80.vhd:1200:17 */
  assign n1772 = t_res ? n1749 : n1596;
  /*# t80.vhd:1200:17 */
  assign n1773 = t_res ? n1750 : pre_xy_f_m;
  /*# t80.vhd:1200:17 */
  assign n1774 = t_res ? n1751 : intcycle;
  /*# t80.vhd:1200:17 */
  assign n1775 = t_res ? n1752 : nmicycle;
  /*# t80.vhd:1199:17 */
  assign n1776 = n1660 ? n1654 : n1764;
  /*# t80.vhd:1199:17 */
  assign n1777 = n1660 ? tstate : n1765;
  /*# t80.vhd:1199:17 */
  assign n1778 = n1660 ? mcycle : n1766;
  /*# t80.vhd:1199:17 */
  assign n1779 = n1660 ? n1638 : n1767;
  /*# t80.vhd:1199:17 */
  assign n1780 = n1660 ? n1640 : n1768;
  /*# t80.vhd:1199:17 */
  assign n1781 = n1660 ? n1645 : n1662;
  /*# t80.vhd:1199:17 */
  assign n1783 = n1660 ? 1'b0 : n1771;
  /*# t80.vhd:1199:17 */
  assign n1785 = n1660 ? n1596 : n1772;
  /*# t80.vhd:1199:17 */
  assign n1786 = n1660 ? pre_xy_f_m : n1773;
  /*# t80.vhd:1199:17 */
  assign n1787 = n1660 ? intcycle : n1774;
  /*# t80.vhd:1199:17 */
  assign n1788 = n1660 ? nmicycle : n1775;
  /*# t80.vhd:1196:13 */
  assign n1789 = n1655 ? n1654 : n1776;
  /*# t80.vhd:1196:13 */
  assign n1790 = n1655 ? tstate : n1777;
  /*# t80.vhd:1196:13 */
  assign n1791 = n1655 ? mcycle : n1778;
  /*# t80.vhd:1196:13 */
  assign n1792 = n1655 ? n1638 : n1779;
  /*# t80.vhd:1196:13 */
  assign n1793 = n1655 ? n1640 : n1780;
  /*# t80.vhd:1196:13 */
  assign n1794 = n1655 ? n1645 : n1781;
  /*# t80.vhd:1196:13 */
  assign n1795 = n1655 ? busack : n1783;
  /*# t80.vhd:1196:13 */
  assign n1796 = n1655 ? n1596 : n1785;
  /*# t80.vhd:1196:13 */
  assign n1797 = n1655 ? pre_xy_f_m : n1786;
  /*# t80.vhd:1196:13 */
  assign n1798 = n1655 ? intcycle : n1787;
  /*# t80.vhd:1196:13 */
  assign n1799 = n1655 ? nmicycle : n1788;
  /*# t80.vhd:1241:23 */
  assign n1800 = {28'b0, tstate};  // uext
  /*# t80.vhd:1241:23 */
  assign n1802 = n1800 == 31'b0000000000000000000000000000000;
  /*# t80.vhd:1241:13 */
  assign n1804 = n1802 ? 1'b0 : n1789;
  /*# t80.vhd:1163:13 */
  assign n1805 = cen ? n1804 : n1894;
  /*# t80.vhd:1163:13 */
  assign n1806 = cen ? n1790 : tstate;
  /*# t80.vhd:1163:13 */
  assign n1807 = cen ? n1791 : mcycle;
  /*# t80.vhd:1163:13 */
  assign n1808 = cen ? n1792 : inte_ff1;
  /*# t80.vhd:1163:13 */
  assign n1809 = cen ? n1793 : inte_ff2;
  /*# t80.vhd:1163:13 */
  assign n1810 = cen ? n1794 : halt_ff;
  /*# t80.vhd:1163:13 */
  assign n1811 = cen ? n1597 : busreq_s;
  /*# t80.vhd:1163:13 */
  assign n1812 = cen ? n1795 : busack;
  /*# t80.vhd:1163:13 */
  assign n1813 = cen ? n1796 : n1596;
  /*# t80.vhd:1163:13 */
  assign n1814 = cen ? n1797 : pre_xy_f_m;
  /*# t80.vhd:1163:13 */
  assign n1815 = cen ? n1623 : no_btr;
  /*# t80.vhd:1163:13 */
  assign n1816 = cen ? n1600 : auto_wait_t1;
  /*# t80.vhd:1163:13 */
  assign n1817 = cen ? n1602 : auto_wait_t2;
  /*# t80.vhd:1163:13 */
  assign n1818 = cen ? n1798 : intcycle;
  /*# t80.vhd:1163:13 */
  assign n1819 = cen ? n1799 : nmicycle;
  /*# t80.vhd:1154:25 */
  assign n1820 = dirset ? n1894 : n1805;
  /*# t80.vhd:1154:25 */
  assign n1821 = dirset ? tstate : n1806;
  /*# t80.vhd:1154:25 */
  assign n1822 = dirset ? mcycle : n1807;
  /*# t80.vhd:1154:25 */
  assign n1823 = dirset ? n1592 : n1808;
  /*# t80.vhd:1154:25 */
  assign n1824 = dirset ? n1591 : n1809;
  /*# t80.vhd:1154:25 */
  assign n1825 = dirset ? halt_ff : n1810;
  /*# t80.vhd:1154:25 */
  assign n1826 = dirset ? busreq_s : n1811;
  /*# t80.vhd:1154:25 */
  assign n1827 = dirset ? busack : n1812;
  /*# t80.vhd:1154:25 */
  assign n1828 = dirset ? nmi_s : n1813;
  /*# t80.vhd:1154:25 */
  assign n1829 = dirset ? pre_xy_f_m : n1814;
  /*# t80.vhd:1154:25 */
  assign n1830 = dirset ? no_btr : n1815;
  /*# t80.vhd:1154:25 */
  assign n1831 = dirset ? auto_wait_t1 : n1816;
  /*# t80.vhd:1154:25 */
  assign n1832 = dirset ? auto_wait_t2 : n1817;
  /*# t80.vhd:1154:25 */
  assign n1833 = dirset ? intcycle : n1818;
  /*# t80.vhd:1154:25 */
  assign n1834 = dirset ? nmicycle : n1819;
  /*# t80.vhd:1154:25 */
  assign n1835 = dirset ? n1586_oldnmi_n : nmi_n;
  /*# t80.vhd:1249:57 */
  assign n1886 = mcycle == 3'b001;
  /*# t80.vhd:1249:46 */
  assign n1887 = n1886 & intcycle;
  /*# t80.vhd:1249:26 */
  assign n1888 = n1887 ? 1'b1 : 1'b0;
  /*# t80.vhd:148:12 */
  assign n1890 = {\regs.doah , \regs.doal };
  /*# t80.vhd:149:12 */
  assign n1891 = {\regs.dobh , \regs.dobl };
  /*# t80.vhd:150:12 */
  assign n1892 = {\regs.doch , \regs.docl };
  /*# t80.vhd:166:12 */
  assign n1893 = {n1134, n1135};
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1894 <= 1'b1;
    else
      n1894 <= n1820;
  /*# t80.vhd:1107:17 */
  assign n1895 = n1563 ? n1577 : n1896;
  /*# t80.vhd:1107:17 */
  always @(posedge clk_n or posedge n1560)
    if (n1560)
      n1896 <= 1'b1;
    else
      n1896 <= n1895;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1897 <= 16'b0000000000000000;
    else
      n1897 <= n1014;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1898 <= 8'b00000000;
    else
      n1898 <= n1015;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1899 <= 8'b11111111;
    else
      n1899 <= n1016;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1900 <= 8'b11111111;
    else
      n1900 <= n1017;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1901 <= 8'b11111111;
    else
      n1901 <= n1018;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1902 <= 8'b11111111;
    else
      n1902 <= n1019;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1903 <= 8'b00000000;
    else
      n1903 <= n1020;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1904 <= 8'b00000000;
    else
      n1904 <= n1021;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1905 <= 16'b1111111111111111;
    else
      n1905 <= n1022;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1906 <= 16'b0000000000000000;
    else
      n1906 <= n1023;
  /*# t80.vhd:880:17 */
  assign n1907 = clken ? n1173 : regaddra_r;
  /*# t80.vhd:880:17 */
  always @(posedge clk_n)
    n1908 <= n1907;
  /*# t80.vhd:880:17 */
  assign n1909 = clken ? n1187 : regaddrb_r;
  /*# t80.vhd:880:17 */
  always @(posedge clk_n)
    n1910 <= n1909;
  /*# t80.vhd:880:17 */
  assign n1911 = clken ? n1204 : regaddrc;
  /*# t80.vhd:880:17 */
  always @(posedge clk_n)
    n1912 <= n1911;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1913 <= 1'b0;
    else
      n1913 <= n1024;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1914 <= 16'b0000000000000000;
    else
      n1914 <= n1025;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1915 <= 8'b00000000;
    else
      n1915 <= n1026;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1916 <= 2'b00;
    else
      n1916 <= n1027;
  /*# t80.vhd:880:17 */
  assign n1917 = clken ? regbusa : regbusa_r;
  /*# t80.vhd:880:17 */
  always @(posedge clk_n)
    n1918 <= n1917;
  /*# t80.vhd:847:9 */
  assign n1919 = clken ? n1150 : mulu_prod32;
  /*# t80.vhd:847:9 */
  always @(posedge clk_n)
    n1920 <= n1919;
  /*# t80.vhd:847:9 */
  assign n1921 = n1153 ? n1149 : mulu_fakt1;
  /*# t80.vhd:847:9 */
  always @(posedge clk_n)
    n1922 <= n1921;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1923 <= 3'b000;
    else
      n1923 <= n1821;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1924 <= 3'b001;
    else
      n1924 <= n1822;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1925 <= 1'b0;
    else
      n1925 <= n1823;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1926 <= 1'b0;
    else
      n1926 <= n1824;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1927 <= 1'b0;
    else
      n1927 <= n1825;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1928 <= 1'b0;
    else
      n1928 <= n1826;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1929 <= 1'b0;
    else
      n1929 <= n1827;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1930 <= 1'b0;
    else
      n1930 <= n1828;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1931 <= 2'b00;
    else
      n1931 <= n1028;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1932 <= 2'b00;
    else
      n1932 <= n1029;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1933 <= 3'b000;
    else
      n1933 <= n1829;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1934 <= 1'b0;
    else
      n1934 <= n1030;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1935 <= 1'b0;
    else
      n1935 <= n1830;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1936 <= 1'b0;
    else
      n1936 <= n1031;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1937 <= 1'b0;
    else
      n1937 <= n1831;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1938 <= 1'b0;
    else
      n1938 <= n1832;
  /*# t80.vhd:880:17 */
  assign n1939 = clken ? n1230 : incdecz;
  /*# t80.vhd:880:17 */
  always @(posedge clk_n)
    n1940 <= n1939;
  /*# t80.vhd:1035:17 */
  assign n1941 = clken ? n1551 : busb;
  /*# t80.vhd:1035:17 */
  always @(posedge clk_n)
    n1942 <= n1941;
  /*# t80.vhd:1035:17 */
  assign n1943 = clken ? n1552 : busa;
  /*# t80.vhd:1035:17 */
  always @(posedge clk_n)
    n1944 <= n1943;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1945 <= 5'b00000;
    else
      n1945 <= n1032;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1946 <= 1'b0;
    else
      n1946 <= n1033;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1947 <= 1'b0;
    else
      n1947 <= n1034;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1948 <= 4'b0000;
    else
      n1948 <= n1035;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1949 <= 1'b0;
    else
      n1949 <= n1036;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1950 <= 1'b0;
    else
      n1950 <= n1037;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1951 <= 3'b000;
    else
      n1951 <= n1038;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1952 <= 1'b0;
    else
      n1952 <= n1833;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n or posedge n1589)
    if (n1589)
      n1953 <= 1'b0;
    else
      n1953 <= n1834;
  /*# t80.vhd:415:13 */
  always @(posedge clk_n or posedge n308)
    if (n308)
      n1954 <= 1'b0;
    else
      n1954 <= n1039;
  /*# t80.vhd:1134:26 */
  assign n1955 = ~n1589;
  /*# t80.vhd:1152:17 */
  assign n1956 = n1955 ? n1835 : n1586_oldnmi_n;
  /*# t80.vhd:1152:17 */
  always @(posedge clk_n)
    n1957 <= n1956;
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
  wire [7:0] n7822;
  wire [211:0] n7823;
  assign MREQ_n = n166; //(module output)
  assign IORQ_n = n167; //(module output)
  assign RD_n = n168; //(module output)
  assign WR_n = n169; //(module output)
  assign BUSAK_n = busak; //(module output)
  assign A = n13; //(module output)
  assign DO = n7822; //(module output)
  assign REG = n7823; //(module output)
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
    .\do (n7822),
    .mc(mcycle),
    .ts(tstate),
    .intcycle_n(intcycle_n),
    .inte(),
    .stop(),
    .\reg (n7823));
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

