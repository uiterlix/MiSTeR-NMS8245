# Simulation targets
#
#   make test                 board-logic unit test (testbench plays the CPU)
#   make boot                 build the full-system simulation (A-Z80 + core)
#   make run-boot             boot the system ROM and write ../frames/*.png
#        ROM=../roms/NMS8245SystemROM1.08.bin FRAMES=300 EVERY=25 TYPE='print "hello"\n'

ROM    ?= ../roms/NMS8245SystemROM1.08.bin
FRAMES ?= 300
EVERY  ?= 25
TYPE   ?=

CORE = ../rtl/nms8245_core.sv \
       ../rtl/keyboard.sv \
       ../rtl/rp5c01.sv \
       ../rtl/fdc_stub.sv \
       ../rtl/vdp/vdp_spr.sv \
       ../rtl/vdp/vdp_cmd.sv \
       ../rtl/vdp/v9938.sv \
       ../rtl/sound/ym2149.sv

AZ80_DIRS  = toplevel control alu registers bus
AZ80_FILES = $(filter-out a-z80/toplevel/%,$(wildcard $(addprefix a-z80/,$(addsuffix /*.v,$(AZ80_DIRS))))) \
             a-z80/toplevel/z80_top_direct_n.v
AZ80_INC   = $(addprefix -Ia-z80/,$(AZ80_DIRS))

INC  = -I../rtl/vdp
WARN = -Wno-fatal -Wno-WIDTHEXPAND -Wno-WIDTHTRUNC -Wno-CASEINCOMPLETE

.PHONY: all test test-trace boot run-boot clean

all: test

obj_test/Vnms8245_core: $(CORE) tb_core.cpp
	verilator --cc --exe --build -j 0 -O2 --Mdir obj_test --top-module nms8245_core $(WARN) $(INC) $(CORE) tb_core.cpp

test: obj_test/Vnms8245_core
	./obj_test/Vnms8245_core

# Command engine timing against openMSX's slot calculator (needs an openMSX
# source tree: make test-trace OPENMSX=/path/to/openMSX)
OPENMSX ?= ../../openMSX
obj_trace/Vnms8245_core: $(CORE) tb_core.cpp
	verilator --cc --exe --build -j 0 -O2 --Mdir obj_trace --top-module nms8245_core $(WARN) $(INC) +define+CMD_TRACE $(CORE) tb_core.cpp

test-trace: obj_trace/Vnms8245_core
	./obj_trace/Vnms8245_core > trace.log
	python3 -I ../tools/check_cmd_timing.py $(OPENMSX)/src/video/VDPAccessSlots.cc trace.log

obj_boot/Vsim_system: $(CORE) $(AZ80_FILES) sim_system.sv tb_boot.cpp
	verilator --cc --exe --build -j 0 -O3 --x-assign fast --x-initial fast --Mdir obj_boot \
	    --top-module sim_system $(WARN) -Wno-lint -Wno-style -Wno-UNOPTFLAT -Wno-TIMESCALEMOD \
	    $(AZ80_INC) $(INC) -LDFLAGS -lz $(CORE) $(AZ80_FILES) sim_system.sv tb_boot.cpp

boot: obj_boot/Vsim_system

run-boot: obj_boot/Vsim_system
	./obj_boot/Vsim_system --rom $(ROM) --frames $(FRAMES) --every $(EVERY) --out ../frames $(if $(TYPE),--type '$(TYPE)')

clean:
	rm -rf obj_test obj_boot obj_trace obj_dir trace.log
