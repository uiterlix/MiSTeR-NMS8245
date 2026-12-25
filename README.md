# Philips NMS 8245 for MiSTer

A replica of one specific machine, the Philips NMS 8245 (European MSX2,
1987), aimed at being faithful to the real hardware rather than being a
generic or "enhanced" MSX. Behaviour is checked against
[openMSX](https://openmsx.org/) and published hardware measurements.

## The machine

| Part | Implementation | Status |
|---|---|---|
| Z80 @ 3.55 MHz + M1 wait (Zilog Z0840004PSC) | T80 (`rtl/cpu`) | works; every instruction gives the same registers, flags and T-states as openMSX (see below), after fixes to T80 |
| S-3527 MSX-ENGINE: M1 wait, I/O decoding, slot selects, PPI, printer interface | `rtl/s3527.sv` | done |
| M60003A gate array: memory mapper, ROM control, RTC control, floppy drive control (FDC select, side/drive/motor latches, DRQ/INTRQ status) | `rtl/m60003a.sv` | done |
| S-3527 PSG (YM2149) | `rtl/sound/psg.sv` | done, after openMSX: the same output as openMSX step for step (see below); port directions ignored, like the S-3527 |
| 64 KB system ROM (BIOS, sub ROM, disk ROM) | SDRAM at 6.5 MB | done |
| 128 KB RAM (mapper in the gate array) | block RAM, read-back of unused bits = 1 | done, incl. measured power-on pattern (`rtl/ram_init.mif`) |
| V9938, 128 KB VRAM | `rtl/vdp/` | display modes, timing, access slots, command engine, sprites (see below) |
| RP5C01 RTC | `rtl/rp5c01.sv` | done: time keeping after openMSX, set from the MiSTer clock at power-up; settings memory not saved yet |
| WD2793 + 3.5" DS drive | `rtl/fdc/` | done: openMSX timing, .dsk images read/write (see below) |
| Keyboard (international) | `rtl/keyboard.sv` | done, with key ghosting (SHIFT/GRAPH/CODE protected) |
| Cartridge slots 1 and 2 | `rtl/cart/`, `rtl/sdram.sv` | the cartridge types of openMSX (75, see below), with SRAM, flash, SCC, PSG and DAC; auto-detected or chosen in the OSD; Konami Sound Cartridge (SCC+) |
| Mouse | `rtl/mouse.sv` | MSX mouse protocol like openMSX, from the MiSTer's USB/PS2 mouse, on port 1 or 2 (OSD) |
| Cassette | `rtl/cas_player.sv` | .CAS images played like openMSX (see below) |
| Printer | | not connected (reads BUSY) |

Memory map (from openMSX `Philips_NMS_8245.xml`):

```
Slot 0     BIOS + BASIC        0000-7FFF  system ROM 0000-7FFF
Slot 1/2   cartridges (ROM images in SDRAM)
Slot 3-0   sub ROM             0000-3FFF  system ROM 8000-BFFF (not mirrored)
Slot 3-1   empty
Slot 3-2   128 KB mapper RAM   0000-FFFF
Slot 3-3   disk ROM            4000-7FFF  system ROM C000-FFFF
           WD2793 registers    7FF8-7FFF and BFF8-BFFF
I/O        90-97 printer, 98-9F VDP, A0-A7 PSG, A8-AF PPI, B4/B5 RTC, FC-FF mapper
```

The 128 KB RAM and 128 KB VRAM live in FPGA block RAM. The 64 KB system ROM
and cartridge images are in SDRAM: a read starts with MREQ and its data is
ready at most 9 clocks later, before the Z80 samples it (12 clocks after
MREQ at the earliest), so no wait state is added and timing stays exact.
Keeping the ROM out of block RAM leaves room for the MiSTer video scaler
(the block RAM was 98% used).

## System ROM

The core needs the 64 KB system ROM of a real NMS 8245. It is copyrighted and
is not part of this repository.

Use `NMS8245SystemROM1.08.bin` (65536 bytes), which openMSX lists with
SHA-1 `cc57c1dcd7249ea9f8e2547244592e7d97308ed0`. Versions 1.06
(`b746192dc333eaf2a725a44777303808a3649d63`) and 1.05 also work, because they
have the same layout.

Copy it to the MiSTer SD card as `games/MSX-NMS8245/boot.rom` to load it
automatically, or load it from the OSD with "Load System ROM". The CPU stays in
reset until a ROM has been loaded. Keep local copies in `roms/`, which git
ignores.

## Building

- **FPGA:** open `NMS8245.qpf` in Quartus Prime Lite 17.0.x and compile. The
  RBF ends up as `output_files/NMS8245.rbf`. On the MiSTer the core is called
  **MSX-NMS8245** (set in `CONF_STR`), so release the RBF as
  `MSX-NMS8245_YYYYMMDD.rbf` (for example in `_Computer/`). Its file name is what the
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
  on the keyboard. `./obj_boot_t80/Vsim_system --disk disks/x.dsk
  [--disk-out out.dsk]` inserts a disk image; `--trace boot.log` writes a bus
  trace. The simulation runs about 15x slower than the real machine.

  The simulation runs the FPGA's own T80: `sim/t80/t80pa_ghdl.v` is
  `rtl/cpu` converted to Verilog with GHDL (`tools/gen_t80_verilog.sh`).
  `CPU=az80` uses [A-Z80](https://github.com/gdevic/A-Z80) instead
  (GPL-2.0-or-later, reconstructed from the Z80 die, `sim/a-z80/`).
- **Comparing with openMSX:** `tools/cmp_openmsx.py sim.png openmsx.png`
  compares a simulator frame with an openMSX `screenshot -raw`.
  `tools/mkdsk.py` makes 720 KB disk images (FAT12) with files, e.g. an
  `AUTOEXEC.BAS`.
- **CI:** `Jenkinsfile` runs on the home Jenkins (job `MiSTeR-NMS8245-branches`,
  one build per branch, repo scan every 5 minutes). It runs the unit test,
  compiles the boot simulation, synthesizes with Quartus 17.0.2, checks timing,
  and archives `MSX-NMS8245_<date>-<commit>.rbf`.

## Layout

```
NMS8245.sv            MiSTer glue: hps_io, PLL, T80, video mixer, OSD
rtl/nms8245_core.sv   main board: chip wiring, slot contents, memories,
                      SDRAM, audio mixing
rtl/s3527.sv          S-3527 MSX-ENGINE: M1 wait, I/O decoding, slot selects (with
                      the slot 3 expansion), PPI, PSG with the joystick port
                      switch, printer interface
rtl/m60003a.sv        M60003A gate array: memory mapper, ROM control, RTC address
                      latch and select, floppy drive control (FDC select,
                      side/drive/motor latches 7FFC/7FFD, DRQ/INTRQ at 7FFF)
rtl/vdp/v9938.sv      video chip: timing, display, CPU access, status, CPUCLK
                      (the Z80 clock, XTAL / 6)
rtl/vdp/vram.sv       the 128 KB VRAM (four 64K x 4 DRAMs on the board)
rtl/vdp/vdp_cmd.sv    V9938 command engine
rtl/vdp/vdp_spr.sv    sprites
rtl/vdp/vdp_slots.svh VRAM access slot tables (generated, tools/gen_vdp_slots.py)
rtl/keyboard.sv       PS/2 to MSX keyboard matrix
rtl/rp5c01.sv         real time clock (address pins A0-A3, 4-bit data)
rtl/fdc/philips_fdc.sv WD2793 and drive mechanics (one module: the controller
                      reads the track by position, as in openMSX, not through
                      drive pins); gets SIDE-SL, DS0, MOTOR-ON from the gate array
rtl/fdc/fdd_image.sv  track buffer, .dsk image on the SD card
rtl/sound/psg.sv      PSG (after openMSX AY8910.cc)
rtl/savestate.sv      save states (not part of the machine): takes and puts back
                      the state of the CPU, the chips, RAM and VRAM
rtl/ssmgr.sv          save manager: library controller, program ROM
rtl/ssmgr/ssmgr.asm   save manager program (tools/mkssmgr.py builds ssmgr.hex)
rtl/cpu/              T80 Z80 core
sim/                  Verilator unit test, boot simulation, A-Z80 (sim only)
frames/               boot simulation output (git-ignored)
sys/                  MiSTer framework (unchanged)
```

Clocks: `clk_sys` = 21.328125 MHz master clock, the NMS 8245's own crystal
(see *Hardware sources*), not the 21.477270 MHz of most MSX computers. The
CPU runs at clk/6 (3.5547 MHz) and the VDP at 1368 clocks per line, so a PAL
frame takes 1/49.8 s. `clk_vid` = 4 x master clock, for the scandoubler. The
RTC, the disk drive, the cassette and the mouse keep real time
(`CLK_HZ` parameter of `nms8245_core`).

## Hardware sources

What the core is checked against besides openMSX:

- **Philips NMS8245/00/16 service manual** (1987; scanned by Hans Otten,
  [archive.org](https://archive.org/details/philipsnms8245sm)). Parts
  list: Z80A, S-3527 MSX-ENGINE, V9938, WD2793 (`2793`), RP5C01, eight
  41464 64Kx4 DRAMs (128 KB RAM + 128 KB VRAM), PAL encoder, 3.5" 1 MB
  drive: the same as the core. Crystals: X1 4 MHz (FDC), X2 32.768 kHz
  (RTC), **X3 21.328125 MHz**, with the VDP's CPU clock output adjusted
  to "3.554.685 ± 200 Hz". That makes the CPU 0.7% slower than on other
  MSX computers. An NMS 8245 owner measured 3.55 MHz
  ([msx.org](https://www.msx.org/forum/msx-talk/hardware/msx-z80-clock-frequency)).
  openMSX runs every machine at 3.58 MHz, so the core differs from it here
  by design. For the lockstep comparisons with openMSX, build the
  simulation with `make boot CLK_HZ=21477270` (objects in
  `obj_boot_t80_omsx`).
- **openMSX's machine file** `Philips_NMS_8245.xml`, which records
  measurements on real machines: the S-3527 port mirrors, mapper read-back
  (unused bits 1), PSG port directions ignored, the power-up RAM pattern,
  the sub ROM without mirrors, and the disk ROM in page 1 only with FDC
  registers in pages 1 and 2. The core follows all of them.
- **Functional diagram in the same service manual** (pages 10-12): which
  block sits in which chip. The S-3527 has the clock buffer, wait, memory
  control, page and slot selection (ROMCS, SLTSL1/2, SLT30, SLT33), PPI,
  PSG, joystick, cassette and printer interfaces; the M60003A gate array
  (U2) has the memory mapper, the DRAM row/column address selector, ROM
  control, RTC control and floppy drive control (FDC-CS, side, motor,
  drive selects, read data, INTRQ/DRQ); the V9938 gets the 21.328125 MHz
  crystal and drives the VRAM (U16-U19) and the CPU clock (through a
  buffer to the S-3527's clock input); the WD2793 reaches the drive only
  through STEP/DIR/WG/WD and the drive's status lines. The core's modules
  follow these boundaries.
- **msx.org wiki**: Zilog Z8400APS CPU, keyboard variants (/00 Dutch
  QWERTY, /16 Spanish with Ñ, /19 French AZERTY; the Phonola NMS 8245 is
  a rebadged /00).
- **Photo of a main board (PPPCG2011B)**: Zilog **Z0840004PSC** Z80 (date
  code 8701; the msx.org wiki's Z8400APS may be another production run),
  Yamaha S3527 (revision 3527B), Kyocera M60003A gate array, eight
  MB81464-12 / TMS4464-12 DRAMs, system ROM RP23102 "PHILIPS V1.06
  INT/SPAIN". The CPU decides the SCF/CCF flags (see *Instruction
  test*).

## V9938

The VDP follows the openMSX model, which is built on measurements of real
V9938/V9958 chips:

- **Timing:** 1368 clocks per line; display line counter reset at line
  8 + vertical adjust; display start/end, line interrupt, VR (one line early),
  HR, F/FH (including the windows in which a status read loses the flag), FH
  pulse with IE1 off, blink, even/odd; horizontal and vertical adjust.
- **Display:** TEXT1, TEXT1Q, TEXT2 (blink), MULTICOLOR(Q), G1-G7, planar
  G6/G7, table addressing by register mask (mirroring like the real chip),
  TP (colour 0 is always opaque in G7 and always transparent in TEXT1/2 and
  MULTICOLOR), border colours of G5/G7.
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

A status read takes its value, and has its side effects (F/FH cleared,
sprite status reset), at the start of the I/O cycle, where openMSX puts the
read and from where the flag-lost windows were measured.

### Screen test

`tools/mkvdptest.py` builds a cartridge that shows eleven screens: TEXT1,
TEXT2 with blink, G1 and G2 with mode 1 sprites (magnified, 5th sprite, EC),
MC, G3 with mode 2 sprites (colour per line, CC/IC, 9 on a line), G4 with
every logical operation and LINE/LMMM/HMMM/YMMM/PSET, a custom palette and
R#23 scrolling, G7 (256 colours), G6 and G5, and two raster screens: the
CPU locks itself to the raster (HR scanned with a 229-T-state loop, then VR
once per line), then rewrites the border colour and a palette entry every
line one T-state later each line, or takes IM 2 line interrupts from a HALT
loop that change the border colour, and a split screen whose line interrupts
change R#23 and R#18 over a bar pattern with sprites. It writes a marker to I/O port
2Eh as each screen starts; screenshots are taken a fixed time after each
marker on both sides and compared pixel by pixel (512 per line):

    python3 tools/mkvdptest.py vdptest.rom
    SHOTDIR=shots openmsx -machine Philips_NMS_8245 -cart vdptest.rom -script tools/openmsx_shots.tcl
    sim/obj_boot_t80/Vsim_system --rom ... --cart1 vdptest.rom --frames 1050 --every 1 \
        --out simframes --marks marks.log > sim.txt
    python3 tools/cmp_vdptest.py sim.txt marks.log shots

All fourteen screens match openMSX 18.0 with 0 differing pixels, after these
fixes: colour 0 in G7 was transparent, the G5 border colours were on the
wrong pixels, and mid-line changes now land where openMSX puts them (the
palette is looked up 3 clocks after a pixel's colour index is known and R#7
2 clocks after it was written; in the 256-dot modes the display area changes
per dot, a dot taking the colour of its second half). Interrupt acceptance
and line interrupt timing matched from the start. A new R#18 takes effect
where the processing of a line starts (144 + adjust ticks into it), as in
openMSX.

Two differences are by design, so the split screen changes R#23 during
horizontal blanking: an R#23 change in the middle of a line shows from the
first 8-pixel group that starts at least 16 ticks later (openMSX 22, which
the core follows; 18 switches earlier), and the core selects the sprites of
the next line during the line, at the attribute-scan slots, while openMSX
checks a whole line at its end (an approximation, its source says). (The screens change later in the simulation than in
openMSX 18: the test waits 40 frames by polling S#0, and in the core one of
three of those reads falls in the window that loses F, as openMSX 22 models
from measurements; openMSX 18 has no such window.)

### PSG test

`rtl/sound/psg.sv` follows openMSX `AY8910.cc` in YM2149 mode: tone, noise
and envelope counters step at the PSG clock / 8 (223.7 kHz), count up to the
period (0 counts as 1) and keep their count, clamped, when the period
changes; the noise is a 17-bit LFSR at half the tone rate; the envelope has
32 levels, its period counter keeps running on a shape write (openMSX 22,
measured on an NMS 8280); levels are 1.5 dB apart (12-bit linear output);
all register bits read back.

`tools/mkpsgtest.py` builds a cartridge that plays tones, a fast period
sweep, period 0, noise at several periods, every volume level, all 16
envelope shapes, envelope period 0, a slow envelope, shape rewrites faster
than the envelope period, an envelope period change, and period writes that
clamp the running counters, drifting by one T-state each so that some land
in the same clock as a generator step. openMSX records the
three channels at the generator rate; the simulation writes the channel
levels at each step and the register writes:

    python3 tools/mkpsgtest.py psgtest.rom
    SHOTDIR=rec openmsx -machine Philips_NMS_8245 -cart psgtest.rom -script tools/openmsx_psg.tcl
    sim/obj_boot_t80/Vsim_system --rom ... --cart1 psgtest.rom --frames 320 --psg psg.bin
    python3 tools/cmp_psgtest.py psg.bin rec/psg

`cmp_psgtest.py` drives a reference model, written after `AY8910.cc`, with the
simulation's register writes. The core gives the same level as the model
(openMSX 22 rules) at every one of the 1,286,650 steps from reset to the
end of the test, and the model with the openMSX 18 envelope rules (counter
restarted by a shape write, period 0 twice as fast) gives the same level as
openMSX 18.0 at every one of the 83,116 recorded samples. Two phases depend
on how long the machine takes to boot and are searched first: the noise
LFSR's (it runs from power-on) and the offset of openMSX's sample grid from
the core's step clock (here 13 to 18 clocks: a write that close after a step
lands one step earlier in openMSX).

While the envelope holds, openMSX stops its period counter only between the
blocks of samples it generates, so the counter's phase after a hold has no
defined value there; the core keeps it running.

## Disk drive

Mount a `.dsk` image (360 or 720 KB) as drive A from the OSD ("Mount Drive
A:"). Writes go back to the image.

The WD2793 and the drive follow openMSX (`WD2793.cc`, `RealDrive.cc`,
`SectorBasedDisk.cc`) command by command, in microseconds:

- 300 rpm, index pulse 4 ms; the track under the head is a raw 6250-byte MFM
  track (gaps, address marks, CRCs) synthesised from the image's sectors, so
  sector positions, read/write track and read address behave as on a disk
  formatted by the NMS 8245 (32 us per byte)
- step rates 6/12/20/30 ms, E delay 30 ms, head load and 3 s unload,
  record not found after 5 index pulses, lost data when the CPU is late,
  the read-track quirk, force interrupt (immediate and on index)
- Philips signals: track 0, index and write protect need the motor on;
  disk-changed bit; INTRQ/DRQ only on 7FFF (not on the Z80 interrupt)
- write track (format) is decoded back into sectors like openMSX does

Booting a disk that writes and reads a file gives the same screen as openMSX
and the same disk image (apart from the file's time stamp, which comes from
the clock), and the
disk ROM's accesses come within a few hundred microseconds of openMSX's.
The MiSTer's SD card is slower than a real track read; if the controller
needs a track that is still loading, its time stands still (the CPU sees
the disk turn slightly slower).

## Cartridges

Load a ROM image with *Load Cartridge 1/2* in the OSD (the machine is held in
reset while it loads, as if switched off to insert it). The images go to
SDRAM (8 MB per slot), so an SDRAM module is needed. The mapper follows the
OSD choice, or on *Auto* is guessed while loading the way openMSX does
without its software database:

- smaller than 64 KB: plain ROM, mirrored, placed by the routine pointers
  of its "AB" header (BASIC ROMs of at most 16 KB: page 2 only)
- 64 KB without a header: plain
- otherwise the mapper whose registers are written most by `LD (nnnn),A`
  instructions in the image: ASCII8, ASCII16, Konami, Konami SCC or, without
  any, generic 8 KB

Games that openMSX only recognises from its database may need the mapper
set in the OSD.

**All mapper types.** The OSD lists the ROM cartridge types of openMSX
(`src/memory/Rom*.cc`), each one built after the openMSX class of the
same name:

- plain: *Plain* (mirrored, placed by the header), *Normal/Mirrored
  0000/4000/8000/C000*, *Page 2 (8000)*
- bank switching: *ASCII 8K/16K*, *ASCII8 reversed*, *Konami*, *Konami SCC*,
  *Generic 8K/16K*, *MSX-DOS2*, *MSX-Write*, *Padial 8K/16K*, *R-Type*,
  *Cross Blaim*, *Harry Fox*, *Super Lode Runner* (switches on a write to
  0000 in any slot), *Super Swangi*, *Namco*, *Wonder Kid*, *Neo-8*,
  *Neo-16*, *Matra Compilation*, *Holy Quran* and *Holy Quran 2* (the data
  bus scrambling after the first opcode fetch), *Dooly* (data conversion)
- multi-game: *Zemina 25/80/90/126-in-1* (90-in-1: port 77h), *Korean
  128-in-1*, *Al-Alamiah 30-in-1* (ports 00-07h), *RetroHard 31-in-1* (port
  94h), *MultiRom* (the next game at every reset)
- with SRAM (saved as .sav): the ASCII8/ASCII16/Koei/Wizardry types below,
  *ASCII8 32K SRAM*, *Game Master 2* (8 KB), *Halnote* (16 KB, with its
  2 KB sub-mapper), *RAM File* (16 KB, unlocked by an opcode sequence)
- with more on the board: *Konami SCC*, *Sound Cart SCC+*, *Majutsushi DAC*
  and *Synthesizer DAC* (8-bit DAC), *MSXtra* (2 KB RAM), *Arc* (protection
  at port 7Fh)
- *Keyboard Master*, *PlayBall*, *Nettou Yakyuu*: the mapping works, but the
  speech is missing. openMSX plays it from separate sample files (PlayBall,
  Nettou Yakyuu) or with a VLM5030 emulation (Keyboard Master), so these
  games run without speech here. Keyboard Master's port 00h reads "not busy".

Not in the list: the types openMSX uses for machine-internal ROMs (Panasonic,
National, FS-A1FM, Mitsubishi ML-TS2, DRAM) and ColecoVision (not MSX).

**Flash cartridges.** The flash chip is a module of its own
(`rtl/cart/amd_flash.sv`, after openMSX `AmdFlash.cc`): the command
sequences, autoselect IDs, CFI table, status bits, suspend, write buffer and
the program and erase times of the AM29F040B, AM29F016D, M29W800DB,
M29W640GB, S29GL064N and S29GL064S. The boards around it are in
`rtl/cart/flash_board.sv`:

| OSD type | flash | also on the board |
|---|---|---|
| *MegaFlashROM SCC* | 512 KB | SCC |
| *Manbow 2*, *Manbow 2 (v2)* | 512 KB, the last 64 KB writable | SCC; v2: PSG at 10h |
| *Hamaraja Night* | 512 KB, 128 KB writable | SCC, PSG |
| *RBSC 2MB Flash* | 2 MB | |
| *MegaFlashROM SCC+* | 1 MB | SCC-I, PSG, five mapper modes, subslots |
| *Konami Ultimate* (Collection) | 8 MB | SCC-I, DAC |
| *Repro Cart V1*, *V2* | 8 MB | SCC-I, PSG; V2: second PSG, volume control, four mapper modes |
| *Yamanooto* | 8 MB | SCC-I (mono here), PSG |
| *ASCII16-X* | 8 MB | |
| *Matra INK* | 512 KB | |
| *MegaFlash SCC+ SD* (MegaFlashROM SCC+ SD) | 8 MB | SCC-I, PSG, 512 KB memory mapper, two SD slots, subslots |
| *ROM Hunter Mk2* | none: 256 KB RAM, not saved | |

Choose the type in the OSD, then reset. The image may be smaller than the
chip; the rest is blank (FFh). What a program writes to the flash goes to the
cartridge's .sav file like SRAM does (*Save SRAM*, *Autosave SRAM*). The file
is the writable part of the chip from its start, cut off after the last
changed block, and replaces that part of the image at the next load, so
delete it when you replace the ROM file by another one of the same name.
Later saves only write changed blocks. Wait for a save to finish before you
load another cartridge: the first save of a large flash can take a while.

**SD cards (MegaFlashROM SCC+ SD).** The cartridge has two SD card slots and
runs Nextor, which uses FAT12/FAT16 partitions. Its flash content is needed:
a dump of your own cartridge, or an image built from a Nextor 2.1 release
(file `Nextor-2.1.x.MegaFlashSDSCC.2-slots.ROM` of
https://github.com/Konamiman/Nextor/releases):

    python3 tools/mkmfrsd.py Nextor-2.1.4.MegaFlashSDSCC.2-slots.ROM mfrsd.rom
    python3 tools/mksdimg.py card.vhd 512 files/dirs...  # an SD card image

Load `mfrsd.rom` as cartridge 1 with the mapper type *MegaFlash SCC+ SD*,
choose the image with *Mount SD Card 1* (it stays mounted the next time) and
reset. Nextor takes over from the built-in disk ROM; the floppy drive keeps
working. Without the owner's dump there is no recovery menu.

To start a card from the MiSTer menu without changing the mapper type for
other cartridges, use an MGL file with its own set name, which gets its own
settings (choose the type once and save the settings):

    <mistergamedescription>
        <rbf>_Computer/MSX-NMS8245</rbf>
        <setname same_dir="1">NMS8245-NEXTOR</setname>
        <file delay="2" type="s" index="2" path="card.vhd"/>
        <file delay="2" type="f" index="2" path="mfrsd.rom"/>
    </mistergamedescription>

A card with NEXTOR.SYS, COMMAND2.COM and SofaRun can flash and start games:
SofaRun knows this cartridge. It notes in SROM.FLH which game is in the
flash; delete that file in AUTOEXEC.BAT, because the flash is only saved when
the OSD opens.

`rtl/cart/mmc_spi.sv` is an SDHC card in SPI mode, after the SD
specification. The cartridge's SD port returns the byte of the previous
access; that is inferred from its driver, not measured. With this cartridge
in both slots, the one in slot 1 has the cards.

**Battery-backed SRAM.** Mapper types *ASCII8 8K SRAM*, *ASCII8 2K SRAM*,
*ASCII8 32K SRAM*, *Koei 8K/32K SRAM*, *Wizardry*, *ASCII16 2K SRAM* and *ASCII16 8K SRAM*
follow openMSX `RomAscii8_8` and `RomAscii16_2`. They can't be guessed,
because openMSX finds these games in its database, so set them in the OSD.
Saving works the usual MiSTer way: loading a cartridge mounts
`saves/MSX-NMS8245/<rom name>.sav`. Its contents are loaded into the
SRAM (the machine stays in reset meanwhile). A missing file means blank SRAM (FFh, like openMSX),
and the file is created on the first save. The SRAM is saved with
*Save SRAM*, or whenever the OSD opens (*Autosave SRAM*, on by default), but
only if the game wrote to it. *Reload SRAM* loads the file again. MiSTer
mounts one save file at a time: it belongs to the cartridge loaded last.
The SRAM is in SDRAM at 6 MB (slot 1) and 7 MB (slot 2), the system ROM at 6.5 MB. Drive A is MiSTer
block device 1, because Main always uses device 0 for save files. The Konami SCC cartridge has its sound chip (`rtl/cart/scc.sv`,
after openMSX `SCC.cc`).

**Sound Cartridge (SCC+).** Cartridge mapper type *Sound Cart SCC+* puts
Konami's Sound Cartridge (SCC-I) in the slot, no image needed: 128 KB RAM
(openMSX subtype "expanded", so both Snatcher and SD Snatcher work), bank
registers, the mode register at BFFE/BFFF, SCC mode at 9800 and SCC+ mode
(five independent waves) at B800, after openMSX `MSXSCCPlusCart.cc` and
`SCC.cc`. The RAM is not cleared at power-up (openMSX clears it).
`tools/mksccptest.py` builds a test cartridge for slot 1 that exercises it in
slot 2 (RAM banking, every register in both modes, deformation with rotation
reads at exact times, write protection) and logs every value read; with an
"expanded" Sound Cartridge extension in openMSX, all 542 values match.
`--real` builds the SCC part for a Konami SCC game cartridge in slot 2
(Real mode map; a dummy 128 KB ROM, type Konami SCC, on both sides): all
266 values match.

    python3 tools/mksccptest.py sccptest.rom
    IOLOG=omsx.log openmsx -machine Philips_NMS_8245 -cart sccptest.rom -ext <expanded SCC+> -script tools/openmsx_iolog.tcl
    sim/obj_boot_t80/Vsim_system --rom ... --cart1 sccptest.rom --cart2-type 7 --frames 300 --trace sim.log
    python3 tools/cmp_sccptest.py omsx.log sim.log

It led to three SCC fixes: rotation runs for every period (openMSX reads
use ticks / (period + 1) also for periods of 8 or less), channel 4 rotates
with channel 5's period only when the unmasked deformation register is
01xxxxxx, and an SCC read takes its value (and its side effect on the
deformation register) one CPU clock after the read starts, where openMSX
puts it relative to writes.

Sound levels are openMSX's for this machine and a ROM cartridge: PSG
channel 21000, key click 16000 (an 8-bit DAC stepping from 80h to FFh), SCC
9000 (x 1/128); with openMSX's 1.0 at 8192, a PSG channel peaks at 5246,
the click at 3969 and an SCC channel at 2090. The MiSTer framework removes
DC, as openMSX's mixer does.

`tools/mkcart_test.py` writes a small ASCII8 test cartridge; booting it gives
the same screen as openMSX.

## Python, JavaScript and Java

Three small languages for the MSX2, written for this project after those for the Epson HX-20. Each is a
32 KB cartridge image of its own; none of them changes the core. A program that looks for divisors runs almost
four times as fast in Python and JavaScript as in MSX BASIC with `DEFINT`; fractions go at the speed of BASIC, because it is the MSX's own
calculating part that does them, with its 14 decimal digits.

| | Build | Load Cartridge 1 | Disk with examples |
|---|---|---|---|
| Python | `python/make.py disks/` | `python.rom` | `python.dsk` |
| JavaScript | `js/make.py disks/` | `js.rom` | `js.dsk` |
| Java | `java/make.py java/examples/Worm.java -o disks/` | `worm.rom` | not needed |

The builds need only Python 3 (and a JDK, 8 to 21, for Java). The cartridge starts by itself. `exit()`, or
the end of a Java program, goes to BASIC, and `CALL PYTHON`, `CALL JS` or `CALL` and the name of the Java
program starts it again. CTRL+STOP stops a program.

At its start the cartridge copies itself to RAM, in the place of the BIOS, so that page 1 and 2 are free
for programs: 18 KB for Python, 20 KB for JavaScript. `mem()` gives what is free.

Python and JavaScript have a prompt, and run programs from disk: `files()` lists the names, `run('SNAKE.PY')`
runs one, and `AUTOEXEC.PY` or `AUTOEXEC.JS` runs at the start. They cannot save programs: write those on
another computer, and `tools/mkdsk.py` puts them on a disk image.

Both have the same functions for the machine:

- `cls()`, `locate(x, y)`, `screen(mode)`, `color(text, back, border)`
- `plot(x, y, colour)`, `line(x1, y1, x2, y2, colour)`, `box(...)`, filled, in SCREEN 5 to 8
- `sound(channel, hz, volume)`, `beep()`, `psg(register, value)`
- `key()` (what is pressed, or `''`), `stick(n)`, `trig(n)`, `ticks()` (50 a second), `sleep(ms)`
- `peek`, `poke`, and `vpeek`, `vpoke` for the video memory

### Python

```
>>> def fac(n):
...  return n * fac(n - 1) if n else 1
...
>>> fac(30)
265252859812191058636308480000000
>>> [sqrt(x) for x in (2, 9)]
[1.414213562373, 3.0]
```

It has:

- `if`, `while` and `for` (with `else`), `break`, `continue`, `def` with default values and `name=value`,
  `lambda`, `global`, `nonlocal`, `return`, `del`, `pass`, `assert`; `try`, `except`, `else`, `finally`,
  `raise`; comprehensions for lists and dictionaries; f-strings, also with a width or `.2f`
- whole numbers of any size up to 600 digits, `float`, `bool`, `None`, strings, lists, tuples,
  dictionaries, `range`, slices, and their usual methods
- `abs`, `all`, `any`, `bool`, `chr`, `dict`, `enumerate`, `filter`, `float`, `hex`, `input`, `int`,
  `isinstance`, `len`, `list`, `map`, `max`, `min`, `ord`, `print`, `range`, `repr`, `reversed`, `round`,
  `sorted`, `str`, `sum`, `tuple`, `type`, `zip`
- without `import`: `sqrt`, `sin`, `cos`, `tan`, `atan`, `exp`, `log`, `random`, `randint`

Not there: classes, `import`, generators, `with`, sets, `*args`, decorators, and `%` on strings. The other
differences:

- fractions have 14 digits and stay below 1e63; what is too big is an `OverflowError`
- `map`, `filter`, `zip`, `enumerate`, `reversed`, `keys` and comprehensions in round brackets give a list
- `&`, `|` and `^` work on numbers of 16 bits; a bigger one is an error
- a list that contains itself cannot be shown; running out of memory cannot be caught

### JavaScript

```
> let count = () => { let n = 0; return () => ++n }, c = count()
> c(); c()
2
> [3, 1, 2].sort().map(x => `${x}: ${(x / 7).toFixed(3)}`)
[ '1: 0.143', '2: 0.286', '3: 0.429' ]
```

A line that is not complete goes on after a dot. It has:

- `let`, `const`, `var`, `if`, `while`, `do`, `for` (also `of` and `in`), `switch`, `break`, `continue`,
  `throw`, `try`, `catch`, `finally`; all operators but `?.` and `instanceof`; template strings
- functions, also with `=>` and default parameters, that keep the variables around them; `this`, `new`
- numbers, booleans, `null`, `undefined`, strings, objects and arrays. Bit operations have 32 bits
- arrays: `push`, `pop`, `shift`, `unshift`, `slice`, `splice`, `concat`, `reverse`, `fill`, `join`,
  `indexOf`, `includes`, `forEach`, `map`, `filter`, `some`, `every`, `find`, `findIndex`, `reduce`, `sort`
- strings: `slice`, `substring`, `substr`, `charAt`, `charCodeAt`, `indexOf`, `lastIndexOf`, `includes`,
  `startsWith`, `endsWith`, `toUpperCase`, `toLowerCase`, `trim`, `repeat`, `padStart`, `padEnd`, `split`,
  `replace`, `replaceAll`; numbers: `toFixed`, `toString`
- `Math` (`abs`, `max`, `min`, `sign`, `floor`, `ceil`, `round`, `trunc`, `random`, `sqrt`, `pow`, `sin`,
  `cos`, `tan`, `atan`, `atan2`, `exp`, `log`, `PI`, `E`), `Object.keys`, `values`, `entries`,
  `Array.isArray`, `String.fromCharCode`, `Number.isInteger`, `parseInt`, `parseFloat`, `isNaN`,
  `isFinite`, `Error`, `TypeError`, `RangeError`, `print`, `console.log`, `input`

Not there: classes, prototypes, destructuring, `...`, getters, regular expressions, `async` and modules. The
other differences:

- fractions have 14 digits, from 1e63 on it is `Infinity`, and there is no `-0`
- `var` works only at the top level of a function; a function must be there before it is used; a variable
  may be declared again; a `case` needs `{ }` around it for a `let`
- places in an array that were never filled are `undefined`; a function has no properties of its own
- the texts of errors are shorter and do not name the line; running out of memory cannot be caught

### Java

`javac` compiles a program on your computer, `java/link.py` takes the classes and methods that it uses and
puts them, translated, behind a small Java machine in Z80 code. The result is a cartridge with that
program. It has:

- the language of Java 8: classes, inheritance, interfaces with default methods, inner and anonymous
  classes, generics, enums, lambdas and method references, exceptions, `switch` on strings
- `int` with all its 32 bits, `short`, `byte`, `char`, `boolean`, arrays, and garbage collection
- a small library: `String`, `StringBuilder`, `Integer`, `Character`, `Math`, `System.out`, exceptions,
  `ArrayList`, `ArrayDeque`, `HashMap`, `HashSet`, `Arrays`, `Collections`, `Comparator`, `Random`, and the
  most used interfaces of `java.util.function`
- `msx.MSX` for the machine itself (see `java/lib/msx/MSX.java`)

It takes jars too:

```
java/make.py game.jar -o disks/
java/make.py Program.java library.jar -o disks/
```

The manifest of the first jar says which class has `main`, or `--main CLASS` does. The jar must be compiled for
Java 8 (`javac --release 8`), and use nothing but what is there: other files in it, as pictures, are
left out. To try a program on your computer, give it an `msx.MSX` of your own; for the MSX the real one is
taken.

Not there: `long`, `float`, `double`, threads, `X.class`, streams, `String.format`, files, and what came
after Java 8. You hear about it when you build. The smallest program takes 6 KB; the program and the Java
machine together have at most 32 KB, and the program's data at least 16 KB.

### Tests

`python/test/run.sh`, `js/test/run.sh` and `java/test/run.py` run programs and random expressions on an
NMS 8245 in openMSX and compare the answers with Python, Node and Java on this computer, also with a garbage
collection for every new object (`java/test/run.py -gc`; with `-jar` it
builds from jars). They need openMSX with the system ROM.
What the three share is in `msxlib/`, with a small Z80 assembler (`asm.py`).

## Cassette

*Load Cassette* puts a .CAS image in the cassette player (SDRAM, 2 MB; the
machine keeps running), *Rewind Cassette* winds it back. The image is
played into the cassette input the way openMSX converts it: 3744 baud FSK
(the BIOS adapts to the speed of the header tone), 2 s of silence and a long
header tone before each file, 1 s and a short tone before data blocks. The
tape only moves while the motor relay is on, so `RUN"CAS:"`, `BLOAD"CAS:",R`
and `CLOAD` work as on the real machine, with the same timing as openMSX.
The user LED is on while the tape moves.

`tools/mkcas_test.py` writes a test tape (an ASCII BASIC program); loading
it with `RUN"CAS:"` gives the same screen as openMSX.

## Save states

Not part of the NMS 8245: the core can take the state of the machine and
put it back later, for games without a save option. There are two ways:

| | Save manager | MiSTer save states |
|---|---|---|
| Works with | any game: cartridge, disk, tape or BASIC | a cartridge loaded from the OSD |
| Places | up to 128 in a library, with a name and date | 4 for each cartridge |
| Preparation | a library file, once | none |

### Save manager, step by step

**Once: make a library.**

1. On your computer, make an empty library for 128 saves (34 MB):

       python3 tools/mklib.py saves.lib

2. Copy it to the MiSTer (the user is `root`):

       scp saves.lib root@<address of the MiSTer>:/media/fat/games/MSX-NMS8245/

**Save a game.**

1. In the OSD choose *Mount Save Library* and then `saves.lib`. Do this each
   time you start the core: it does not remember the library.
2. Start the game and play. Wait until the disk drive or tape is quiet.
3. In the OSD choose *Save manager*. The game stops and the manager appears:

   ```
    NMS 8245 SAVE MANAGER
   ----------------------------------------
   >  1 Nemesis 2 stage 4    21-12-26 14:03
      2 -
    RET load  S save  D delete  ESC back
   ```

4. Choose a place with the up and down keys and press S. If the place is in
   use, the manager asks whether to replace that save (Y/N).
5. Type a name of at most 20 characters and press RETURN. Wait for `Saved.`
6. Press ESC to go on with the game.

**Load a game.**

1. Mount the library, as above.
2. Load the same cartridge, or mount the same disk or tape, as when you saved.
3. In the OSD choose *Save manager*, choose the save and press RETURN. The
   game goes on where you saved it. What was running before is lost, unless
   you saved it first.

| Key | In the list |
|---|---|
| Up, down | choose a place |
| RETURN | load this save |
| S | save the game here |
| D | delete this save (asks Y/N) |
| ESC | back to the game; while typing a name: do not save |

| Message | What to do |
|---|---|
| `No library: mount one, then a key.` | mount the library in the OSD and press a key, or ESC to go back |
| `New library: prepare it? (Y/N)` | the file is not a library yet. Y makes it one and **overwrites what is in it**: press N if you mounted another image by mistake |
| `This save is damaged.` | this place cannot be loaded; the game that was running is still there |
| `Library error. ESC: back to the game` | reading or writing the file failed; any other key tries again |

### MiSTer save states, step by step

1. Load a cartridge from the OSD.
2. Choose a slot, 1 to 4, with *Save state slot*.
3. *Save state* takes the state into that slot, *Restore state* puts it back.

MiSTer writes the slots to `savestates/MSX-NMS8245/<cartridge>_<1-4>.ss`,
named after the cartridge loaded last, and reads them again when that
cartridge is loaded.

### Please note

- **Wait until the drive is quiet.** A disk access that is going on when the
  state is taken does not go on after loading.
- **Use the same cartridge, disk or tape.** They are not in the save. The
  drive and the cassette player keep their own state, so a tape is not wound
  back to where it was.
- **What a game saves itself is not in the state:** cartridge SRAM, flash
  memory and the SD cards and memory of the MegaFlashROM SCC+ SD stay as they
  are now.
- A reset, or loading a cartridge, leaves the manager and the game that was
  open.

### How it works

The CPU clock is stopped in T2 of an opcode fetch (the
previous instruction finished, PC on the opcode; not after a prefix byte,
in an interrupt acknowledge, with an interrupt about to be taken or with
the VDP command engine running). The chips give their registers
(`ss_q`/`ss_d`/`ss_ld` ports: S-3527 slots, PPI and PSG, M60003A mapper and
latches, RP5C01 mode and memory, V9938 registers, palette, latches and
command registers, cartridge mappers, SCC, flash boards and their PSGs),
T80 its registers (`REG`), and RAM and VRAM are read through their CPU
ports; all of it, 257 KB, goes to DDR3. To put a state back the chips and
the CPU are reset, everything is loaded, T80 gets its registers with
`DIRSet` and starts with the opcode fetch. The time of the RTC stays the
MiSTer's; the floppy controller and the drive keep their own state (the
disk belongs to the drive), as does the cassette player.

Also not in a state: the position of the VDP in its frame and its sprite
status, and the tone counters of the PSG and SCC, which restart.

The save manager runs on the machine itself in *manager mode*: slot 0
shows its program (8 KB, `rtl/ssmgr/ssmgr.asm`) in 0000-3FFF and the BIOS
in 4000-7FFF, whose font it borrows. It talks to the library controller
through I/O ports 40h-48h, which copies a state between DDR3 and the
library, 514 sectors per save. Library layout: sector 0 the header,
sectors 1-16 the directory (128 entries of 64 bytes: used, date, name),
save k at sector 32 + 514k in the format of a MiSTer .ss file. A place is
empty in the directory until its state is written, and the manager checks
that there is a state before it loads one.

In the simulation: `--ss-save`, `--ss-load`, `--ss-in`, `--ss-out`,
`--ss-mgr`, `--lib` (see `sim/tb_boot.cpp`). The unit test puts the chips in
a state, takes it, changes everything and puts it back, compares the whole
state bit by bit, and tries the library controller
(`sim/obj_test/Vnms8245_core ss` runs only that part).

## Comparing the boot with openMSX

`tools/openmsx_iolog.tcl` logs every I/O write of an openMSX run with its
time; `tools/cmp_iolog.py` compares that with the boot simulation's
`--trace` log (aligned on the first write, VDP status polling left out).
With openMSX 18.0 and an empty RTC memory on both sides (start openMSX with
`OPENMSX_HOME` pointing to an empty directory), the first 48,531 writes
(3.46 s: BIOS, logo, disk ROM) come in the same order with the same values,
and every instruction takes the same time as in openMSX: the time offset is
0 except where a VDP command finishes a poll iteration earlier or later.
openMSX 22.0, which this core's command engine follows, changed command
timing (start delays, LMMM/YMMM), so those differences are expected against
18.0. (openMSX logs the start of the writing instruction, the simulation
the I/O cycle, so `OUT (C),r` writes show 2 T-states later than `OUT (n),A`
ones.) Once the offset is a few tens of microseconds, an interrupt arrives
at a different instruction and the runs part.

### Instruction test

`tools/mkz80test.py` writes a cartridge that runs nearly every Z80
instruction (main, CB, ED, DD/FD with the undocumented IXH/IXL forms,
DDCB/FDCB: 1,827 cases) and writes the registers after each one to I/O
ports; `tools/cmp_z80test.py` compares an openMSX run with a simulation run
case by case, values and T-states:

    python3 tools/mkz80test.py z80test.rom cases.txt
    IOLOG=omsx.log IOLOG_SECONDS=6 openmsx -machine Philips_NMS_8245 -cart z80test.rom -script tools/openmsx_iolog.tcl
    sim/obj_boot_t80/Vsim_system --rom ... --cart1 z80test.rom --frames 290 --trace sim.log
    python3 tools/cmp_z80test.py cases.txt omsx.log sim.log

`--memptr` builds a second cartridge (268 cases) with every instruction that
sets MEMPTR, each followed by `BIT 0,(HL)`, whose X/Y flags show MEMPTR bits
11 and 13, with two register sets and two values of A.

It found these T80 bugs, now fixed in `rtl/cpu`: `INC/DEC DE` with a DD/FD
prefix changed BC, `RET`/`JP nn`, `LD A,(BC)`, `LD A,(DE)`, `LD A,(nn)` and
`RLD`/`RRD` did not set MEMPTR (seen in the X/Y flags of `BIT n,(HL)`), and ED 77
and ED 7E were swapped (NOP / IM 2). All values match, except SCF and CCF
by design: the NMS 8245 has a Zilog Z0840004PSC (photo of the main board),
which takes their X/Y flags from A only, like a NEC NMOS Z80 (measured by
azesmbog in 2022, see the redcode/Z80 notes); openMSX uses `F | A`, other
Zilog parts `(Q ^ F) | A`. The core follows the chip. The 9 undocumented
`ED xx` NOPs take 10 T-states in the core (two M1 cycles, as on a Z80) and 5
in openMSX, which counts only one.

### Interrupt test

`tools/mkinttest.py` writes a cartridge that locks the CPU to the raster,
enables a VDP line interrupt (IM 2) and jumps, a fixed time later plus a
phase of 0-23 T-states, into a long run of one kind of instruction: NOP,
INC HL, EX (SP),HL, LD A,I, LDIR, EI (a chain), DJNZ, OUT (n),A, HALT. The
interrupt therefore lands on every T-state of each instruction; the handler
logs the return address, F, B and C (216 cases):

    python3 tools/mkinttest.py inttest.rom
    IOLOG=omsx.log IOLOG_SECONDS=16 openmsx -machine Philips_NMS_8245 -cart inttest.rom -script tools/openmsx_iolog.tcl
    sim/obj_boot_t80/Vsim_system --rom ... --cart1 inttest.rom --frames 530 --trace sim.log
    python3 tools/cmp_inttest.py omsx.log sim.log [-v]

Every case is interrupted at the same instruction as in openMSX, with the
same registers. This needed one T80 change: on an NMOS Z80, an interrupt
accepted right after `LD A,I` or `LD A,R` leaves P/V at 0 instead of IFF2
(openMSX models it; maskable interrupts only).

## Roadmap

1. **Boot to BASIC.** Test on hardware with the 1.08 ROM: the MSX2 logo
   (drawn by the command engine), then the TEXT1 prompt.
2. **Z80 accuracy.** Instruction results and timing match openMSX (see
   above), MEMPTR included, and interrupts are accepted at the same
   T-state.
3. **V9938.** Done except the items above; every screen mode compared with
   openMSX screenshots, raster effects and split screens included (see
   above).
4. **WD2793 + drive.** Done. Possible: a second drive, DMK images.
5. **RTC.** Done: the time is set from the MiSTer clock at power-up and
   kept by the RP5C01 (files get the right date). Its battery-backed memory
   (blocks 2 and 3: screen settings, password, prompt) is not saved by
   choice: it starts blank at power-up and the BIOS uses its defaults.
6. **Cartridges and cassette** done (common mappers, SCC, Sound Cartridge
   SCC+, SRAM mappers with .sav files, .CAS). Next: saving to tape,
   printer.
7. **Lockstep verification.** I/O write timelines match openMSX 18.0 (see
   above); next: compare with openMSX 22.0, and beyond the first interrupt
   that lands differently.

## References

- openMSX machine config: `share/machines/Philips_NMS_8245.xml`
- openMSX VDP: `src/video/VDP*.cc`, `SpriteChecker.cc`, `VDPAccessSlots.cc`
- Yamaha V9938 Technical Data Book
- Grauw MSX Assembly Page: VDP timing measurements

## License

GPL-2.0-or-later, like the MiSTer framework and the reused T80 sources (see
their file headers).
