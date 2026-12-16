#!/bin/sh
# Convert the FPGA's T80 CPU (rtl/cpu/*.vhd) to a Verilog netlist for the
# Verilator simulation (sim/t80/t80pa_ghdl.v), with GHDL in a container.
#
# Two changes are made to a temporary copy of the VHDL, not to rtl/cpu/:
#  - instances of entities without the 'entity' keyword (Quartus accepts
#    this, GHDL does not) get the keyword;
#  - 'ioq and x"7"' (9 bits AND 4 bits, the block I/O P flag) becomes
#    'ioq and "000000111"', which is what it means (Z80: ((HL+n) & 7) ^ B).
#
# Usage: tools/gen_t80_verilog.sh            (needs docker)
set -e
cd "$(dirname "$0")/.."
work=$(mktemp -d)
cp rtl/cpu/t80_alu.vhd rtl/cpu/t80_mcode.vhd rtl/cpu/t80_reg.vhd rtl/cpu/t80.vhd rtl/cpu/t80pa.vhd "$work/"
sed -i.bak -e 's/: work\.T80_/: entity work.T80_/' -e 's/: work\.T80$/: entity work.T80/' \
    -e 's/ioq := (ioq and x"7") xor/ioq := (ioq and "000000111") xor/' "$work/t80.vhd" "$work/t80pa.vhd"
docker run --rm -v "$work:/work" -w /work hdlc/ghdl:yosys sh -c '
  ghdl -a --std=08 -fsynopsys -frelaxed t80_alu.vhd t80_mcode.vhd t80_reg.vhd t80.vhd t80pa.vhd &&
  ghdl --synth --std=08 -fsynopsys -frelaxed --latches -gMode=0 -gR800_MULU=0 --out=verilog T80pa > t80pa_ghdl.v'
{
  echo "// GENERATED - do not edit. Regenerate with tools/gen_t80_verilog.sh."
  echo "//"
  echo "// Verilog netlist of T80pa (rtl/cpu/*.vhd, generics Mode=0, R800_MULU=0),"
  echo "// made with GHDL --synth for the Verilator simulation, so that the"
  echo "// simulation runs the same CPU as the FPGA build. The T80 copyright notice:"
  echo "//"
  sed -n 2,57p rtl/cpu/t80.vhd | sed 's/^--/\/\//'
  echo ""
  cat "$work/t80pa_ghdl.v"
} > sim/t80/t80pa_ghdl.v
rm -rf "$work"
echo "wrote sim/t80/t80pa_ghdl.v"
