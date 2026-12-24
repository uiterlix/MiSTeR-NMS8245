# Simulation targets
#
#   make test                 board-logic unit test (testbench plays the CPU)
#   make boot                 build the full-system simulation (CPU + core)
#   make run-boot             boot the system ROM and write ../frames/*.png
#        ROM=../roms/NMS8245SystemROM1.08.bin FRAMES=300 EVERY=25 TYPE='print "hello"\n'
#        CPU=t80  (default) the FPGA's T80, converted to Verilog with GHDL
#        CPU=az80 A-Z80 (die-derived Z80), as a second opinion
#
#   CLK_HZ=21477270           build at openMSX's master clock for the lockstep
#                             comparisons with openMSX (default: the NMS 8245's
#                             21.328125 MHz crystal); objects go to *_omsx

ROM    ?= ../roms/NMS8245SystemROM1.08.bin
FRAMES ?= 300
EVERY  ?= 25
TYPE   ?=
CPU    ?= t80
CLK_HZ ?= 21328125
SUF    = $(if $(filter 21328125,$(CLK_HZ)),,_omsx)
CLKDEF = -GCLK_HZ=$(CLK_HZ) -CFLAGS -DCLK_HZ=$(CLK_HZ)

CORE = ../rtl/nms8245_core.sv \
       ../rtl/keyboard.sv \
       ../rtl/rp5c01.sv \
       ../rtl/fdc/fdd_image.sv \
       ../rtl/fdc/philips_fdc.sv \
       ../rtl/sdram.sv ../rtl/cart/scc.sv ../rtl/cart/amd_flash.sv ../rtl/cart/flash_board.sv ../rtl/cart/mmc_spi.sv ../rtl/cart/cart_slot.sv ../rtl/cart/sram_save.sv ../rtl/cas_player.sv ../rtl/mouse.sv \
       ../rtl/vdp/vdp_spr.sv \
       ../rtl/vdp/vdp_cmd.sv \
       ../rtl/vdp/v9938.sv \
       ../rtl/vdp/vram.sv \
       ../rtl/s3527.sv \
       ../rtl/m60003a.sv \
       ../rtl/sound/psg.sv \
       ../rtl/savestate.sv \
       ../rtl/ssmgr.sv

AZ80_DIRS  = toplevel control alu registers bus
AZ80_FILES = $(filter-out a-z80/toplevel/%,$(wildcard $(addprefix a-z80/,$(addsuffix /*.v,$(AZ80_DIRS))))) \
             a-z80/toplevel/z80_top_direct_n.v
AZ80_INC   = $(addprefix -Ia-z80/,$(AZ80_DIRS))

ifeq ($(CPU),az80)
CPU_FILES = $(AZ80_FILES)
CPU_FLAGS = $(AZ80_INC) +define+SIM_AZ80
else
CPU_FILES = t80/t80pa_ghdl.v
CPU_FLAGS =
endif
BOOT = obj_boot_$(CPU)$(SUF)/Vsim_system

INC  = -I../rtl/vdp
WARN = -Wno-fatal -Wno-WIDTHEXPAND -Wno-WIDTHTRUNC -Wno-CASEINCOMPLETE

.PHONY: all test test-trace boot run-boot clean

all: test

obj_test$(SUF)/Vnms8245_core: $(CORE) tb_core.cpp sd_image.h sdram_model.h
	verilator --cc --exe --build -j 0 -O2 --Mdir obj_test$(SUF) --top-module nms8245_core $(WARN) $(INC) $(CLKDEF) $(CORE) tb_core.cpp

test: obj_test$(SUF)/Vnms8245_core
	./obj_test$(SUF)/Vnms8245_core

# Command engine timing against openMSX's slot calculator (needs an openMSX
# source tree: make test-trace OPENMSX=/path/to/openMSX)
OPENMSX ?= ../../openMSX
obj_trace/Vnms8245_core: $(CORE) tb_core.cpp sd_image.h sdram_model.h
	verilator --cc --exe --build -j 0 -O2 --Mdir obj_trace --top-module nms8245_core $(WARN) $(INC) $(CLKDEF) +define+CMD_TRACE $(CORE) tb_core.cpp

test-trace: obj_trace/Vnms8245_core
	./obj_trace/Vnms8245_core > trace.log
	python3 -I ../tools/check_cmd_timing.py $(OPENMSX)/src/video/VDPAccessSlots.cc trace.log

$(BOOT): $(CORE) $(CPU_FILES) sim_system.sv tb_boot.cpp sd_image.h sdram_model.h
	verilator --cc --exe --build -j 0 -O3 --x-assign fast --x-initial fast --Mdir obj_boot_$(CPU)$(SUF) \
	    --top-module sim_system $(WARN) -Wno-lint -Wno-style -Wno-UNOPTFLAT -Wno-TIMESCALEMOD \
	    $(CPU_FLAGS) $(INC) $(CLKDEF) -LDFLAGS -lz $(CORE) $(CPU_FILES) sim_system.sv tb_boot.cpp

boot: $(BOOT)

run-boot: $(BOOT)
	./$(BOOT) --rom $(ROM) --frames $(FRAMES) --every $(EVERY) --out ../frames $(if $(TYPE),--type '$(TYPE)')

clean:
	rm -rf obj_test obj_test_omsx obj_boot obj_boot_t80 obj_boot_az80 obj_boot_t80_omsx obj_boot_az80_omsx obj_trace obj_dir trace.log
