#!/usr/bin/env python3
"""Write an interrupt timing test cartridge (32 KB plain ROM at 4000h,
original, free to use).

Each case locks the CPU to the raster (as in mkvdptest.py), clears the
VDP's line interrupt flag, enables interrupts, waits a fixed time plus a
phase of 0..PHASES-1 T-states and jumps into a long run ("sled") of one
kind of instruction. The line interrupt (IM 2) arrives at a fixed time, so
each phase puts it on another T-state of the sled's instructions. The
handler writes to I/O port 2Fh the return address (low, high), F and B, C
of the interrupted code, then goes on with the next case. Each case starts
with its number on port 2Eh. Sleds:

    nop    NOP                   ldai   LD A,I (P/V shows IFF2; NMOS Z80:
    inc    INC HL                       0 when the interrupt follows it)
    exsp   EX (SP),HL            ldir   one LDIR (B, C: the count left)
    ei     EI ... EI, then NOPs  djnz   DJNZ to itself (B: the count left)
    out    OUT (2Dh),A           halt   HALT (interrupt during HALT)

tools/cmp_inttest.py compares an openMSX run with a simulation run.

    python3 tools/mkinttest.py inttest.rom [--calibrate]
"""
import sys

BASE = 0x4000
out = bytearray()
fix = []
labels = {}

def here():
    return BASE + len(out)

def emit(*bs):
    for b in bs:
        out.append(b & 0xFF)

def w16(v):
    emit(v & 0xFF, v >> 8)

def ref(name):
    fix.append((len(out), name))
    emit(0, 0)

def label(name):
    labels[name] = here()

def jr(op, target):
    d = target - (here() + 2)
    assert -128 <= d < 128, d
    emit(op, d & 0xFF)

# T-states on an MSX (one wait state per M1): NOP 5, INC HL 7, LD r,n 8,
# OUT (n),A / IN A,(n) 12, JR 13 (8 not taken), DJNZ 14 (9 on exit).
def filler(n):
    assert n == 0 or n >= 10 and n != 11, n
    for c in range(n // 8 + 1):
        for b in range(n // 7 + 1):
            r = n - 8 * c - 7 * b
            if r >= 0 and r % 5 == 0:
                emit(*([0x16, 0] * c + [0x23] * b + [0x00] * (r // 5)))
                return
    raise ValueError(n)

def delay(n):
    """exactly n T-states (uses B)"""
    while n > 14 * 256 + 3 + 12:
        emit(0x06, 0x00); top = here(); jr(0x10, top)
        n -= 8 + 14 * 255 + 9
    k = (n - 3 - 12) // 14
    if k >= 1:
        emit(0x06, k & 0xFF); top = here(); jr(0x10, top)
        n -= 14 * k + 3
    filler(n)

def wreg(r, v):                                         # 40 T
    emit(0x3E, v, 0xD3, 0x99, 0x3E, 0x80 | r, 0xD3, 0x99)

def marker(n):
    emit(0x3E, n, 0xD3, 0x2E)

LINE = 228

def lock():
    """lock to the raster (as in mkvdptest.py, but waiting for VR = 0 before
    VR = 1, so it always finds the start of vertical blanking): ends 33 T
    after the IN that saw VR, at the right border of the first line with
    VR = 1"""
    wreg(15, 2)
    top = here()
    emit(0xDB, 0x99, 0xE6, 0x20); jr(0x20, top)
    scan = here()
    emit(0xDB, 0x99, 0xE6, 0x20)
    emit(0x20, 0x00); jfound = len(out) - 1
    filler(229 - 41)
    jr(0x18, scan)
    out[jfound] = (here() - (BASE + jfound + 1)) & 0xFF
    filler(LINE - 33)
    v0 = here()                                         # once per line: wait for VR = 0
    emit(0xDB, 0x99, 0xE6, 0x40)
    emit(0x28, 0x00); jz = len(out) - 1
    filler(LINE - 41)
    jr(0x18, v0)
    out[jz] = (here() - (BASE + jz + 1)) & 0xFF
    filler(LINE - 33)
    vl = here()                                         # then for VR = 1
    emit(0xDB, 0x99, 0xE6, 0x40)
    emit(0x20, 0x00); jv = len(out) - 1
    filler(LINE - 41)
    jr(0x18, vl)
    out[jv] = (here() - (BASE + jv + 1)) & 0xFF

CALIBRATE = '--calibrate' in sys.argv
INT_LINE = 4                       # R#19
WAIT = 11650                       # T-states from the EI to the sled (calibrated: about 600 T before the interrupt)
PHASES = 24
SLED_T = 1200                      # each sled covers this many T-states at least

# --- header and set-up ----------------------------------------------------------
emit(0x41, 0x42, 0x10, 0x40, *([0] * 12))
emit(0xF3)                                              # DI
emit(0x31); w16(0xF0F0)                                 # LD SP,F0F0h
emit(0xDB, 0xA8, 0xE6, 0xCF, 0x47)                      # page 2 to this cartridge's slot
emit(0xDB, 0xA8, 0xE6, 0x0C, 0x87, 0x87, 0xB0, 0xD3, 0xA8)
emit(0x21); ref('isr'); emit(0x22); w16(0xF1FF)         # IM 2 vector at F1FFh
emit(0x3E, 0xF1, 0xED, 0x47, 0xED, 0x5E)                # LD I,F1h / IM 2
for r, v in ((0, 0x00), (1, 0x40), (9, 0x80), (19, INT_LINE), (23, 0)):
    wreg(r, v)                                          # G1, display on, NTSC, IE1 off

KINDS = ['ldir'] if CALIBRATE else ['nop', 'inc', 'exsp', 'ldai', 'ldir', 'ei', 'djnz', 'out', 'halt']
case = 0
for kind in KINDS:
    for p in range(1 if CALIBRATE else PHASES):
        case += 1
        marker(case)
        emit(0x21); ref(f'cont{case}'); emit(0x22); w16(0xF302)   # where the handler goes on
        if kind == 'ldir':
            emit(0x21); w16(0x4000); emit(0x11); w16(0xC000); emit(0x01); w16(0x0800)
        elif kind == 'djnz':
            emit(0x06, 0x00)
        wreg(0, 0x10)                                   # IE1 on
        emit(0xCD); ref('lock')                         # CALL lock: returns at a fixed raster time
        wreg(15, 1)
        emit(0xDB, 0x99)                                # read S#1: clear FH
        emit(0xFB)                                      # EI
        delay(WAIT + p)
        emit(0xC3); ref(f'sled_{kind}')                 # JP sled (11 T)
        label(f'cont{case}')
        wreg(0, 0x00)                                   # IE1 off
        wreg(15, 0)
marker(0xFF)
top = here()
jr(0x18, top)

label('lock')
lock()
emit(0xC9)                                              # RET

# --- the handler: return address, F, B, C to port 2Fh, then the next case ------
label('isr')
emit(0xF5, 0xD1)                                        # PUSH AF / POP DE: E = F
emit(0xE1)                                              # POP HL: return address
emit(0x7D, 0xD3, 0x2F, 0x7C, 0xD3, 0x2F)                # L, H
emit(0x7B, 0xD3, 0x2F, 0x78, 0xD3, 0x2F, 0x79, 0xD3, 0x2F)   # F, B, C
emit(0x3E, 0x01, 0xD3, 0x99, 0x3E, 0x8F, 0xD3, 0x99)    # R#15 = 1
emit(0xDB, 0x99)                                        # clear FH
emit(0x2A); w16(0xF302); emit(0xE9)                     # LD HL,(F302h) / JP (HL)

# --- sleds ----------------------------------------------------------------------
def sled(kind, code, t):
    label(f'sled_{kind}')
    for _ in range(SLED_T // t + 1):
        emit(*code)

sled('nop', [0x00], 5)
sled('inc', [0x23], 7)
sled('exsp', [0xE3], 20)
sled('ldai', [0xED, 0x57], 11)
label('sled_ldir'); emit(0xED, 0xB0); top = here(); jr(0x18, top)
sled('ei', [0xFB], 5); emit(*([0x00] * 20))
label('sled_djnz'); top = here(); jr(0x10, top); top = here(); jr(0x18, top)
sled('out', [0xD3, 0x2D], 12)
label('sled_halt'); emit(0x76); top = here(); jr(0x18, top)

for off, name in fix:
    a = labels[name]
    out[off] = a & 0xFF
    out[off + 1] = a >> 8
if len(out) > 0x8000:
    sys.exit(f"too big: {len(out)} bytes")
open(sys.argv[1], 'wb').write(bytes(out) + b'\xFF' * (0x8000 - len(out)))
print(f"{len(out)} bytes, {case} cases")
