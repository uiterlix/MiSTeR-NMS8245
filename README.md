# Philips NMS 8245 for MiSTer

A replica of one specific machine, the Philips NMS 8245 (European MSX2,
1987), aimed at being faithful to the real hardware rather than being a
generic or "enhanced" MSX. Behaviour is checked against
[openMSX](https://openmsx.org/) and published hardware measurements.

## The machine

| Part | Implementation | Status |
|---|---|---|
| Z80 @ 3.58 MHz + M1 wait | T80 (`rtl/cpu`) | works; needs `z80test` verification |
| S-3527 MSX-ENGINE: PPI, slots, mapper | `rtl/nms8245_core.sv` | done |
| S-3527 PSG (YM2149) | `rtl/sound/ym2149.sv` | done (port directions ignored on read, like the S-3527) |
| 64 KB system ROM (BIOS, sub ROM, disk ROM) | block RAM | done |
| 128 KB RAM, memory mapper | block RAM, read-back of unused bits = 1 | done, incl. measured power-on pattern |
| V9938, 128 KB VRAM | `rtl/vdp/` | display modes, timing, access slots, command engine, sprites (see below) |
| RP5C01 RTC | `rtl/rp5c01.sv` | register file only, clock does not run |
| WD2793 + 720 KB drive | `rtl/fdc_stub.sv` | **stub**: always "no disk" |
| Keyboard (international) | `rtl/keyboard.sv` | done, no ghosting yet |
| Cartridge slots 1 and 2 | | empty |
| Cassette, printer | | not yet |

Memory map (from openMSX `Philips_NMS_8245.xml`):

```
Slot 0     BIOS + BASIC        0000-7FFF  system ROM 0000-7FFF
Slot 1/2   cartridges
Slot 3-0   sub ROM             0000-3FFF  system ROM 8000-BFFF (not mirrored)
Slot 3-1   empty
Slot 3-2   128 KB mapper RAM   0000-FFFF
Slot 3-3   disk ROM            4000-7FFF  system ROM C000-FFFF
           WD2793 registers    7FF8-7FFF and BFF8-BFFF
I/O        90-97 printer, 98-9F VDP, A0-A7 PSG, A8-AF PPI, B4/B5 RTC, FC-FF mapper
```

All memory (64 KB ROM, 128 KB RAM, 128 KB VRAM) lives in FPGA block RAM, so
there is no SDRAM latency to hide and every access has exact timing.

## System ROM

The core needs the 64 KB system ROM of a real NMS 8245. It is copyrighted and
is not part of this repository.

Use `NMS8245SystemROM1.08.bin` (65536 bytes), which openMSX lists with
SHA-1 `cc57c1dcd7249ea9f8e2547244592e7d97308ed0`. Versions 1.06
(`b746192dc333eaf2a725a44777303808a3649d63`) and 1.05 also work, because they
have the same layout.

Copy it to the MiSTer SD card as `games/MSX-PHILIPS-NMS8245/boot.rom` to load it
automatically, or load it from the OSD with "Load System ROM". The CPU stays in
reset until a ROM has been loaded. Keep local copies in `roms/`, which git
ignores.

## Building

- **FPGA:** open `NMS8245.qpf` in Quartus Prime Lite 17.0.x and compile. The
  RBF ends up as `output_files/NMS8245.rbf`. On the MiSTer the core is called
  **MSX-PHILIPS-NMS8245** (set in `CONF_STR`), so release the RBF as
  `MSX-PHILIPS-NMS8245_YYYYMMDD.rbf` (for example in `_Computer/`). Its file name is what the
  MiSTer menu shows.
- **Unit test:** `make -C sim test` checks the board logic with Verilator. The
  testbench plays the CPU: slots, mapper, ROM and RAM decoding, PSG,
  keyboard, RTC, VDP ports, frame timing, interrupts, the M1 wait state, every
  VDP command, and sprites (pixels from a captured frame, priority, CC,
  collision, 5th/9th sprite). Frames it captures go to `frames/test_*.ppm`.
- **VDP timing check:** `make -C sim test-trace OPENMSX=<openMSX source>` logs
  every command engine VRAM access and checks each one against a Python port
  of openMSX's access slot calculator (`tools/check_cmd_timing.py`).
- **Boot simulation:** `make -C sim run-boot` runs the whole machine on the
  system ROM in `roms/` and writes the video output to `frames/*.png`
  (git-ignored). Options: `FRAMES=1000 EVERY=50`, and `TYPE='print 1\n'` to type
  on the keyboard. The bus trace goes to `sim/boot.log` with
  `./obj_boot/Vsim_system --trace boot.log`. The simulation runs about 8x
  slower than the real machine.

  The FPGA build uses T80 (VHDL), which Verilator cannot read, so the
  simulation uses [A-Z80](https://github.com/gdevic/A-Z80) (GPL-2.0-or-later,
  reconstructed from the Z80 die) in `sim/a-z80/`.
- **CI:** `Jenkinsfile` runs on the home Jenkins (job `MiSTeR-NMS8245-branches`,
  one build per branch, repo scan every 5 minutes). It runs the unit test,
  compiles the boot simulation, synthesizes with Quartus 17.0.2, checks timing,
  and archives `MSX-PHILIPS-NMS8245_<date>-<commit>.rbf`.

## Layout

```
NMS8245.sv            MiSTer glue: hps_io, PLL, T80, video mixer, OSD
rtl/nms8245_core.sv   board logic: clocks, wait states, slots, mapper, I/O
rtl/vdp/v9938.sv      video chip: timing, display, CPU access, status
rtl/vdp/vdp_cmd.sv    V9938 command engine
rtl/vdp/vdp_spr.sv    sprites
rtl/vdp/vdp_slots.svh VRAM access slot tables (generated, tools/gen_vdp_slots.py)
rtl/keyboard.sv       PS/2 to MSX keyboard matrix
rtl/rp5c01.sv         real time clock
rtl/fdc_stub.sv       floppy controller placeholder
rtl/sound/ym2149.sv   PSG
rtl/cpu/              T80 Z80 core
sim/                  Verilator unit test, boot simulation, A-Z80 (sim only)
frames/               boot simulation output (git-ignored)
sys/                  MiSTer framework (unchanged)
```

Clocks: `clk_sys` = 21.477270 MHz master clock. The CPU runs at clk/6 and the
VDP at 1368 clocks per line. `clk_vid` = 4 x master clock, for the
scandoubler.

## V9938

The VDP follows the openMSX model, which is built on measurements of real
V9938/V9958 chips:

- **Timing:** 1368 clocks per line; display line counter reset at line
  8 + vertical adjust; display start/end, line interrupt, VR (one line early),
  HR, F/FH (including the windows in which a status read loses the flag), FH
  pulse with IE1 off, blink, even/odd; horizontal and vertical adjust.
- **Display:** TEXT1, TEXT1Q, TEXT2 (blink), MULTICOLOR(Q), G1-G7, planar
  G6/G7, table addressing by register mask (mirroring like the real chip),
  TP, border colours of G5/G7.
- **CPU VRAM access:** through the measured access slot tables; request
  registered 29 clocks after the port access, 16 (18 for late slots) memory
  cycles of lookahead, line padding, tight slots, dummy reads; a request
  arriving while the previous one still waits is lost.
- **Command engine:** all commands, logical operations, clipping; every access
  at the slot openMSX computes (start delays, per-step delays, sprite
  overhead). TR drops until the engine has taken the CPU's byte (real chip;
  openMSX keeps it set).
- **Sprites:** mode 1 and 2, checked one line ahead (Y + 1), attribute scan at
  clock 182/226 + 32n, 4/8 per line, 5th/9th flag timing, collision with
  coordinates, CC/IC/EC, G5 split colours and the fixed G7 sprite palette.

Also the undocumented fast blink (R#1 bit 2). Not yet: superimpose/digitize,
light pen/mouse.

## Roadmap

1. **Boot to BASIC.** Test on hardware with the 1.08 ROM: the MSX2 logo
   (drawn by the command engine), then the TEXT1 prompt.
2. **Z80 accuracy.** Run `zexall` and Patrik Rak's `z80test` (MEMPTR, Q flag,
   interrupt timing). Fix T80 or switch to a die-derived core.
3. **V9938.** Done except the items above; next is comparing whole frames
   with openMSX screenshots of test programs.
4. **WD2793 + drive.** Port a controller (candidate: MSX1_MiSTer
   `rtl/peripheral/FDC/WD279x`) and model the drive's rotation, index pulse and
   step rate.
5. **RTC.** Time keeping, initialisation from the MiSTer clock, and saving the
   battery-backed memory.
6. **Cartridges, cassette, printer.**
7. **Lockstep verification.** Have openMSX log every bus cycle, have the
   simulation log the same, and diff the two.

## References

- openMSX machine config: `share/machines/Philips_NMS_8245.xml`
- openMSX VDP: `src/video/VDP*.cc`, `SpriteChecker.cc`, `VDPAccessSlots.cc`
- Yamaha V9938 Technical Data Book
- Grauw MSX Assembly Page: VDP timing measurements

## License

GPL-2.0-or-later, like the MiSTer framework and the reused T80 and YM2149
sources (see their file headers).
