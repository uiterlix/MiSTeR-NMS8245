#!/usr/bin/env python3
"""Write a Sound Cartridge (SCC+) test cartridge (16 KB plain ROM at 4000h,
original, free to use).

Put it in cartridge slot 1 and the Sound Cartridge in slot 2 (--real: a
Konami SCC game cartridge in slot 2 instead, SCC part only, Real mode
register map). Its init
routine (interrupts off) copies the test program to C000h and runs it
there; the program maps pages 1 and 2 to slot 2, writes marker 01h to I/O
port 2Eh, exercises the Sound Cartridge and writes every value it reads to
port 2Fh; marker FFh at the end:

  - RAM banking: the mode register (all RAM, banks 1/2/3 RAM, bank 3 only
    in SCC+ mode), bank registers (value & 0Fh), writes to non-RAM banks
  - SCC mode: the waves of channels 1-4, channel 5 (A0-BF) mirroring
    channel 4, every register address read, the deformation register at
    C0-DF and its read side effect, rotation reads at exact times, write
    protection, deformation bits 0/1 (period masks) and 5 (restart)
  - SCC+ mode: the window at B800, a separate channel 5 wave, every
    register address read, back to SCC mode

tools/cmp_sccptest.py compares an openMSX run (with a Sound Cartridge,
subtype "expanded") with a simulation run (cartridge 2 type 7).

    python3 tools/mksccptest.py sccptest.rom
"""
import sys

BASE = 0xC000                                           # the program runs from RAM
out = bytearray()

def here():
    return BASE + len(out)

def emit(*bs):
    for b in bs:
        out.append(b & 0xFF)

def w16(v):
    emit(v & 0xFF, v >> 8)

def jr(op, target):
    d = target - (here() + 2)
    assert -128 <= d < 128, d
    emit(op, d & 0xFF)

def wr(addr, v):                                        # LD A,v / LD (addr),A
    emit(0x3E, v, 0x32); w16(addr)

def rd(addr):                                           # LD A,(addr) / OUT (2Fh),A
    emit(0x3A); w16(addr); emit(0xD3, 0x2F)

def rd_range(start, n):
    """read n bytes from start with a loop (HL), logging each"""
    emit(0x21); w16(start)                              # LD HL,start
    emit(0x06, n & 0xFF)                                # LD B,n
    top = here()
    emit(0x7E, 0xD3, 0x2F, 0x23)                        # LD A,(HL) / OUT (2F),A / INC HL
    jr(0x10, top)                                       # DJNZ

def wr_range(start, n, first, step=1):
    """write first, first+step, ... to n bytes from start"""
    emit(0x21); w16(start)
    emit(0x06, n & 0xFF, 0x3E, first & 0xFF)
    top = here()
    emit(0x77, 0x23, 0xC6, step & 0xFF)                 # LD (HL),A / INC HL / ADD A,step
    jr(0x10, top)

def delay(n):                                           # about n x 14 T (DJNZ)
    emit(0x06, n & 0xFF); top = here(); jr(0x10, top)

def marker(n):
    emit(0x3E, n, 0xD3, 0x2E)

emit(0xDB, 0xA8, 0xE6, 0xC3, 0xF6, 0x28, 0xD3, 0xA8)   # pages 1, 2 -> slot 2
marker(0x01)

REAL = '--real' in sys.argv     # a Konami SCC game cartridge in slot 2 instead (Real mode)
D = 0x98E0 if REAL else 0x98C0  # the deformation register

# --- RAM banking --------------------------------------------------------------
def ram_banking():
    wr(0xBFFE, 0x10)                                        # all banks RAM
    for a, v in ((0x4000, 0x11), (0x6000, 0x22), (0x8000, 0x33), (0xA000, 0x44), (0x5000, 0x77), (0xB000, 0x88)):
        wr(a, v)
    for a in (0x4000, 0x6000, 0x8000, 0xA000, 0x5000, 0xB000):
        rd(a)
    wr(0xBFFF, 0x00)                                        # ROM mode (mirror of BFFE)
    wr(0x4000, 0x99)                                        # not RAM: ignored
    rd(0x4000)
    wr(0x5000, 0x05)                                        # bank 1 = block 5
    wr(0xBFFE, 0x01)                                        # bank 1 RAM
    wr(0x4000, 0x55)
    wr(0x5000, 0x66)                                        # RAM, not the bank register
    wr(0xBFFE, 0x00)
    rd(0x4000); rd(0x5000)
    wr(0x5000, 0x10)                                        # block 0 (value & 0Fh)
    rd(0x4000); rd(0x5000)
    wr(0x5000, 0xF5)                                        # block 5
    rd(0x4000)
    wr(0x7000, 0x07); wr(0xBFFE, 0x02); wr(0x6000, 0x70); wr(0xBFFE, 0x00); rd(0x6000)
    wr(0x7000, 0x01); rd(0x6000)
    wr(0xBFFE, 0x04); wr(0x8000, 0xAB); rd(0x8000)          # bank 3 RAM needs SCC+ mode
    wr(0xBFFE, 0x24); wr(0x8000, 0xAB); rd(0x8000)
    wr(0xBFFE, 0x08); wr(0xA000, 0xCD); rd(0xA000)          # bank 4 never RAM (without bit 4)
    wr(0xBFFE, 0x00)

if not REAL:
    ram_banking()

# --- SCC mode -----------------------------------------------------------------
wr(0x9000, 0x3F)                                        # SCC at 9800-9FFF
wr_range(0x9800, 128, 0x00, 3)                          # waves of channels 1-4
rd_range(0x9800, 0xC0)                                  # waves, 80-9F, channel 5 (mirror)
if not REAL:
    rd_range(0x98E0, 0x20)                              # E0-FF: nothing in SCC mode
else:
    rd_range(0x98C0, 0x20)                              # C0-DF: nothing in Real mode
rd(0x9F05)                                              # mirrored window
for a, v in ((0x9880, 0x20), (0x9881, 0x00), (0x9882, 0x40), (0x9883, 0x00), (0x9884, 0x09),
             (0x9886, 0x31), (0x9888, 0x08), (0x9889, 0x00)):
    wr(a, v)                                            # periods 20, 40, 9, 31, 8
wr(D, 0x40)                                        # deformation: rotate all, read-only
for d in (0, 1, 3, 7, 20):
    delay(d) if d else None
    for a in (0x9800, 0x9820, 0x9840, 0x9860, 0x98A0):
        rd(a)
wr(0x9805, 0xEE); rd(0x9805)                            # write protected
wr(D, 0x80)                                        # Real mode: channels 4, 5 rotate; else bit 7 ignored
rd(0x9800); rd(0x9860); wr(0x9805, 0xEE); rd(0x9805)
wr(D, 0xC0)                                        # = 40h
rd(0x9800); rd(0x9860)
wr(D, 0x00)
rd(D + 3)                                              # read C0-DF: deformation FF (= 40h)
rd(0x9800); rd(0x9820); rd(0x98A0)
wr(D, 0x20)                                        # restart on a period write
wr(0x9880, 0x30); wr(D, 0x60)
for d in (0, 2, 5):
    delay(d) if d else None
    rd(0x9800); rd(0x9820)
wr(D, 0x00)
wr(0x9805, 0x05)

# --- SCC+ mode ----------------------------------------------------------------
def scc_plus():
    wr(0xBFFE, 0x20)                                        # SCC+ mode
    wr(0xB000, 0x80)                                        # SCC+ at B800-BFFF
    wr_range(0xB880, 32, 0xA0, 1)                           # channel 5, separate
    wr(0xB860, 0x5A)                                        # channel 4 only
    rd_range(0xB800, 0xC0)
    rd_range(0xB8E0, 0x1E)                                  # (BFFE/BFFF are the mode register)
    wr(0xB8A0, 0x40); wr(0xB8A1, 0x00); wr(0xB8C0, 0x40)    # SCC+ periods at A0, deformation at C0
    rd(0xB800); delay(3); rd(0xB800)
    wr(0xB8C0, 0x00)
    rd(0xB8C7)                                              # deformation FF
    rd(0xB880)
    wr(0xB8C0, 0x00)
    wr(0xBFFE, 0x00)                                        # back to SCC mode
    rd_range(0x98A0, 0x20)                                  # channel 5 keeps the SCC+ wave
    wr(0x9860, 0x11); rd(0x98A0)                            # mirrored again

if not REAL:
    scc_plus()

marker(0xFF)
top = here()
jr(0x18, top)

prog = bytes(out)
rom = bytearray([0x41, 0x42, 0x10, 0x40] + [0] * 12)
rom += bytes([0xF3, 0x31, 0x00, 0xF0])                  # DI / LD SP,F000h
start = 0x4000 + len(rom) + 14                         # after the 11-byte copy and the 3-byte JP
rom += bytes([0x21, start & 0xFF, start >> 8, 0x11, 0x00, 0xC0,
              0x01, len(prog) & 0xFF, len(prog) >> 8, 0xED, 0xB0])   # copy to C000h
rom += bytes([0xC3, 0x00, 0xC0])                        # JP C000h
assert len(rom) == start - 0x4000, (len(rom), start - 0x4000)
rom += prog
assert len(rom) <= 0x4000, len(rom)
open(sys.argv[1], 'wb').write(bytes(rom) + b'\xFF' * (0x4000 - len(rom)))
print(f"{len(prog)} bytes of program")
