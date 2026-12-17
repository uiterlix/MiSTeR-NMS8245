#!/usr/bin/env python3
"""Write a V9938 test cartridge (32 KB plain ROM at 4000h, original, free to use).

Its init routine (interrupts off, never returns to the BIOS) shows a series
of screens, each for 40 frames, and writes the screen number to I/O port 2Eh
when it starts setting one up:

     1 TEXT1 (SCREEN 0, 40 columns)       7 G4 (SCREEN 5): VDP commands
     2 TEXT2 (80 columns, blink colours)     (LMMV with every logical op,
     3 G1 + sprite mode 1 (magnified,        LINE, LMMM, HMMM, YMMM, PSET),
       16x16, 5th sprite, EC)                custom palette, sprite mode 2
     4 G2 + sprites                        8 G4 scrolled (R23), border colour
     5 MC (SCREEN 3)                       9 G7 (SCREEN 8): 256 colours
     6 G3 + sprite mode 2 (colour         10 G6 (SCREEN 7, 512 wide)
       per line, CC/IC, 9 on a line)      11 G5 (SCREEN 6, 512 wide, 4 colours)
    12 raster: border colour and palette rewritten every line, one T-state
       later each line (the CPU is locked to the raster first)
    13 raster: IM 2 line interrupts changing the border colour from a HALT loop
    14 split screen: line interrupts changing R#23 and R#18, with sprites

Every screen has a white pixel at display position (0,0), the first one
from the top-left (tools/cmp_openmsx.py aligns on it). Screenshots taken a
fixed time after each marker in openMSX and the simulation can be compared
pixel by pixel; see the README.

    python3 tools/mkvdptest.py vdptest.rom
"""
import sys

BASE = 0x4000
out = bytearray()
fix = []            # (offset, label) for 16-bit references
labels = {}

def here():
    return BASE + len(out)

def emit(*bs):
    for b in bs:
        out.append(b & 0xFF)

def w16(v):
    emit(v & 0xFF, v >> 8)

def ref(label):
    fix.append((len(out), label))
    emit(0, 0)

def jr(op, target):
    d = target - (here() + 2)
    assert -128 <= d < 128, d
    emit(op, d & 0xFF)

def label(name):
    labels[name] = here()

# --- small routines, inline ----------------------------------------------------
def wreg(r, v):
    emit(0x3E, v, 0xD3, 0x99, 0x3E, 0x80 | r, 0xD3, 0x99)

def vaddr(addr):
    """VRAM write address (17 bit)"""
    wreg(14, (addr >> 14) & 7)
    emit(0x3E, addr & 0xFF, 0xD3, 0x99, 0x3E, ((addr >> 8) & 0x3F) | 0x40, 0xD3, 0x99)

def fill(addr, count, value):
    vaddr(addr)
    emit(0x01); w16(count)
    top = here()
    emit(0x3E, value, 0xD3, 0x98, 0x0B, 0x78, 0xB1)     # LD A,v / OUT / DEC BC / LD A,B / OR C
    jr(0x20, top)

def copy(addr, src_label, count, src_is_hl=False):
    """count bytes from a ROM table (or from HL) to VRAM"""
    vaddr(addr)
    if not src_is_hl:
        emit(0x21); ref(src_label)
    emit(0x01); w16(count)
    top = here()
    emit(0x7E, 0xD3, 0x98, 0x23, 0x0B, 0x78, 0xB1)      # LD A,(HL) / OUT / INC HL / DEC BC / LD A,B / OR C
    jr(0x20, top)

def table_fill(addr, count, tbl):
    """count bytes from a 256-byte aligned table, repeated, the table rotated
    by one per 256 bytes (so the pattern does not repeat every 256 bytes)"""
    vaddr(addr)
    emit(0x21); ref(tbl)
    emit(0x01); w16(count)
    top = here()
    emit(0x7E, 0xD3, 0x98, 0x2C)                        # LD A,(HL) / OUT / INC L
    emit(0x20, 0x01, 0x2C)                              # JR NZ,+1 / INC L (skip one per round)
    emit(0x0B, 0x78, 0xB1)
    jr(0x20, top)

def font(addr):
    """the BIOS font (CGTBL) to VRAM"""
    emit(0x2A, 0x04, 0x00)                              # LD HL,(0004)
    copy(addr, None, 2048, src_is_hl=True)

def palette(tbl):
    wreg(16, 0)
    emit(0x21); ref(tbl)
    emit(0x06, 32, 0x0E, 0x9A, 0xED, 0xB3)              # LD B,32 / LD C,9A / OTIR

def wait_ce():
    wreg(15, 2)
    top = here()
    emit(0xDB, 0x99, 0x0F)                              # IN A,(99) / RRCA
    jr(0x38, top)
    wreg(15, 0)

cmd_blocks = []

def vdpcmd(sx=0, sy=0, dx=0, dy=0, nx=0, ny=0, clr=0, arg=0, cmd=0):
    """send R32-R46 (the last write starts the command), wait for it first"""
    name = f"cmd{len(cmd_blocks)}"
    cmd_blocks.append((name, [sx & 0xFF, sx >> 8, sy & 0xFF, sy >> 8, dx & 0xFF, dx >> 8, dy & 0xFF, dy >> 8,
                              nx & 0xFF, nx >> 8, ny & 0xFF, ny >> 8, clr, arg, cmd]))
    wait_ce()
    wreg(17, 32)
    emit(0x21); ref(name)
    emit(0x06, 15, 0x0E, 0x9B, 0xED, 0xB3)              # LD B,15 / LD C,9B / OTIR

def wait_frames(n):
    wreg(15, 0)
    emit(0xDB, 0x99)                                    # clear a pending flag
    emit(0x06, n)
    outer = here()
    top = here()
    emit(0xDB, 0x99, 0x07)                              # IN A,(99) / RLCA
    jr(0x30, top)
    jr(0x10, outer)

def marker(n):
    emit(0x3E, n, 0xD3, 0x2E)

def regs(vals):
    for r, v in vals.items():
        wreg(r, v)

BASE_REGS = {8: 0x08, 9: 0x00, 10: 0, 11: 0, 12: 0, 13: 0, 15: 0, 18: 0, 19: 0, 23: 0}

def screen(n, r, mark=True):
    if mark:
        marker(n)
    wreg(1, 0x00)                                       # display off while setting up
    rr = dict(BASE_REGS); rr.update(r)
    rr1 = rr.pop(1)
    regs(rr)
    return rr1

def show(r1):
    wreg(1, r1)
    wait_frames(40)

# --- program -------------------------------------------------------------------
emit(0x41, 0x42); w16(0x4010); emit(*([0] * 12))
emit(0xF3)                                              # DI
emit(0x31); w16(0xF000)                                 # LD SP,F000
emit(0xDB, 0xA8, 0xE6, 0xCF, 0x47)                      # page 2 to this slot
emit(0xDB, 0xA8, 0xE6, 0x0C, 0x87, 0x87, 0xB0, 0xD3, 0xA8)
wait_ce()

# 1 TEXT1: name 0000, patterns 0800
r1 = screen(1, {0: 0x00, 1: 0x50, 2: 0x00, 4: 0x01, 7: 0xF4})
palette('pal_std')
font(0x0800)
table_fill(0x0000, 960, 'tname')
show(r1)

# 2 TEXT2: name 0000, blink table 0800, patterns 1000, blink colours
r1 = screen(2, {0: 0x04, 1: 0x50, 2: 0x03, 3: 0x27, 4: 0x02, 7: 0xF4, 9: 0x80, 12: 0x1A, 13: 0xF0})
font(0x1000)
table_fill(0x0000, 2160, 'tname')
table_fill(0x0800, 270, 'tblink')
emit(0x3E, 0x00, 0xD3, 0x99, 0x3E, 0x48, 0xD3, 0x99, 0x3E, 0x00, 0xD3, 0x98)   # blink byte 0 = 0
show(r1)

# 3 G1 + sprite mode 1: name 1800, colours 2000, patterns 0000, SAT 1B00, SPG 3800
r1 = screen(3, {0: 0x00, 1: 0x43, 2: 0x06, 3: 0x80, 4: 0x00, 5: 0x36, 6: 0x07, 7: 0x04})
font(0x0000)
table_fill(0x1800, 768, 'tname')
copy(0x2000, 'g1col', 32)
copy(0x3800, 'sprpat', 256)
copy(0x1B00, 'sat1', 4 * 9)
show(r1)

# 4 G2 + sprites (16x16, not magnified)
r1 = screen(4, {0: 0x02, 1: 0x42, 2: 0x06, 3: 0xFF, 4: 0x03, 5: 0x36, 6: 0x07, 7: 0x05})
table_fill(0x0000, 6144, 'tpat')
table_fill(0x2000, 6144, 'tcol')
table_fill(0x1800, 768, 'tseq')
copy(0x1B00, 'sat1b', 4 * 9)
show(r1)

# 5 MC: name 1800, patterns 0000
r1 = screen(5, {0: 0x00, 1: 0x48, 2: 0x06, 4: 0x00, 5: 0x36, 6: 0x07, 7: 0x06})
table_fill(0x0000, 2048, 'tcol')
table_fill(0x1800, 768, 'tseq')
fill(0x1B00, 1, 0xD0)
show(r1)

# 6 G3 + sprite mode 2: SAT 1E00, sprite colours 1C00
r1 = screen(6, {0: 0x04, 1: 0x42, 2: 0x06, 3: 0xFF, 4: 0x03, 5: 0x3F, 6: 0x07, 7: 0x0D})
table_fill(0x0000, 6144, 'tcol')
table_fill(0x2000, 6144, 'tpat')
table_fill(0x1800, 768, 'tseq')
copy(0x1C00, 'spcol', 16 * 12)
copy(0x1E00, 'sat2', 4 * 13)
show(r1)

# 7 G4: VDP commands, custom palette, sprite mode 2 (SAT 7600, colours 7400, SPG 7800)
r1 = screen(7, {0: 0x06, 1: 0x42, 2: 0x1F, 5: 0xEF, 6: 0x0F, 7: 0x02, 9: 0x80})
palette('pal_cust')
copy(0x7800, 'sprpat', 256)
copy(0x7400, 'spcol', 16 * 12)
copy(0x7600, 'sat2', 4 * 13)
vdpcmd(dx=0, dy=0, nx=256, ny=212, clr=0x44, cmd=0xC0)                      # HMMV background
for i in range(16):                                                          # colour bars
    vdpcmd(dx=i * 16, dy=0, nx=16, ny=110, clr=i, cmd=0x80)                  # LMMV IMP
for i, op in enumerate([0, 1, 2, 3, 4, 8, 9, 10, 11, 12]):                   # logical ops over the bars
    vdpcmd(dx=4 + i * 25, dy=20, nx=19, ny=70, clr=(0 if op >= 8 and i % 2 else (5 + 3 * i) & 15),
           cmd=0x80 | op)
for i, (nx, ny, arg) in enumerate([(60, 20, 0), (20, 60, 1), (50, 50, 4), (40, 10, 8), (70, 33, 12), (5, 40, 13)]):
    vdpcmd(dx=128, dy=160, nx=nx, ny=ny, clr=(9 + i) & 15, arg=arg, cmd=0x70)  # LINE
vdpcmd(sx=0, sy=0, dx=150, dy=120, nx=64, ny=40, arg=0, cmd=0x98)            # LMMM TIMP
vdpcmd(sx=63, sy=50, dx=250, dy=200, nx=40, ny=30, arg=0x0C, cmd=0x92)       # LMMM OR, DIX/DIY
vdpcmd(sx=16, sy=4, dx=10, dy=150, nx=32, ny=40, cmd=0xD0)                   # HMMM
vdpcmd(sy=100, dy=180, dx=200, ny=12, cmd=0xE0)                              # YMMM from x=200
for i in range(8):
    vdpcmd(dx=40 + i * 3, dy=120 + i, clr=i + 8, cmd=0x50 | (i & 3))         # PSET
vdpcmd(dx=0, dy=0, clr=15, cmd=0x50)                                         # white anchor
vdpcmd(dx=0, dy=50, clr=15, cmd=0x50)                                        # for the scroll
show(r1)

# 8 G4 scrolled by 50 lines, other border colour
marker(8)
wreg(23, 50)
wreg(7, 0x07)
wait_frames(40)

# 9 G7: 256 colours, sprites SAT FA00, SPG F000
r1 = screen(9, {0: 0x0E, 1: 0x42, 2: 0x1F, 5: 0xF7, 11: 0x01, 6: 0x1E, 7: 0x1C, 9: 0x80})
copy(0xF000, 'sprpat', 256)
copy(0xF800, 'spcol', 16 * 12)
copy(0xFA00, 'sat2', 4 * 13)
for y in range(16):
    for x in range(16):
        vdpcmd(dx=x * 16, dy=y * 13, nx=16, ny=13, clr=(y * 16 + x) & 0xFF, cmd=0xC0)   # HMMV
for i in range(6):
    vdpcmd(dx=10 + i * 40, dy=5, nx=200 - i * 30, ny=190, clr=0x24 * i + 3, arg=(i & 1), cmd=0x70 | (i % 4))
vdpcmd(sx=0, sy=0, dx=128, dy=100, nx=100, ny=80, cmd=0x93)                 # LMMM XOR
vdpcmd(dx=0, dy=0, clr=0xFF, cmd=0x50)
show(r1)

# 10 G6 (512 x 212, 16 colours)
r1 = screen(10, {0: 0x0A, 1: 0x42, 2: 0x1F, 5: 0xF7, 11: 0x01, 6: 0x1E, 7: 0x03, 9: 0x80})
palette('pal_std')
vdpcmd(dx=0, dy=0, nx=512, ny=212, clr=0x12, cmd=0xC0)
for i in range(16):
    vdpcmd(dx=i * 32 + 1, dy=10, nx=29, ny=90, clr=i, cmd=0x80)
for i in range(8):
    vdpcmd(dx=256, dy=150, nx=200 - i * 25, ny=i * 9, clr=(i + 7) & 15, arg=(i & 1) | ((i & 2) << 1), cmd=0x70)
vdpcmd(sx=1, sy=10, dx=20, dy=110, nx=300, ny=30, cmd=0x9A)                 # LMMM TOR
vdpcmd(dx=0, dy=0, clr=15, cmd=0x50)
show(r1)

# 11 G5 (512 x 212, 4 colours; colour 3 white for the anchor)
r1 = screen(11, {0: 0x08, 1: 0x42, 2: 0x1F, 5: 0xF7, 11: 0x01, 6: 0x1E, 7: 0x01, 9: 0x80})
palette('pal_g5')
vdpcmd(dx=0, dy=0, nx=512, ny=212, clr=0x1B, cmd=0xC0)
for i in range(12):
    vdpcmd(dx=i * 40 + 3, dy=20 + i * 5, nx=33, ny=80, clr=i & 3, cmd=0x80 | [0, 1, 2, 3, 4, 8][i % 6])
for i in range(8):
    vdpcmd(dx=100, dy=200, nx=300 - i * 30, ny=i * 20, clr=(i & 3), arg=8, cmd=0x70)
vdpcmd(dx=0, dy=0, clr=3, cmd=0x50)
show(r1)

# --- raster screens: the CPU is locked to the VDP first --------------------------
# T-states on an MSX (one wait state per M1): NOP 5, INC HL 7, LD r,n 8,
# OUT (n),A / IN A,(n) 12, JR 13 (8 not taken), DJNZ 14 (9 on exit), JP cc 11.

def filler(n):
    """exactly n T-states of NOP (5), INC HL (7) and LD D,n (8)"""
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
        emit(0x06, 0x00); top = here(); jr(0x10, top)   # LD B,0 / DJNZ $: 8 + 14*255 + 9
        n -= 8 + 14 * 255 + 9
    k = (n - 3 - 12) // 14
    if k >= 1:
        emit(0x06, k & 0xFF); top = here(); jr(0x10, top)
        n -= 14 * k + 3
    filler(n)

LINE = 228                                              # T-states per line (1368 / 6)
FRAME = 262 * LINE                                      # NTSC (R#9 bit 1 = 0)

def lock():
    """lock to the raster: scan HR with a 229-T loop until it is seen rising,
    then read VR once per line (228 T) at that point until it is set; ends
    33 T after the IN that saw VR, at the right border of the first line
    with VR = 1"""
    wreg(15, 2)
    top = here()
    emit(0xDB, 0x99, 0xE6, 0x20); jr(0x20, top)         # wait for HR = 0
    scan = here()
    emit(0xDB, 0x99, 0xE6, 0x20)                        # IN 12, AND 8
    emit(0x20, 0x00); jfound = len(out) - 1             # JR NZ,found: 8 / 13
    filler(229 - 41)
    jr(0x18, scan)                                      # 13
    out[jfound] = (here() - (BASE + jfound + 1)) & 0xFF
    filler(LINE - 33)                                   # next IN exactly one line later
    vl = here()
    emit(0xDB, 0x99, 0xE6, 0x40)
    emit(0x20, 0x00); jv = len(out) - 1
    filler(LINE - 41)
    jr(0x18, vl)
    out[jv] = (here() - (BASE + jv + 1)) & 0xFF

def setreg_t(r, v):                                     # 40 T
    wreg(r, v)

# 12 G4: border colour (R#7) and palette entry 1 rewritten every line, one
# T-state later each line
r1 = screen(0x0C, {0: 0x06, 1: 0x40, 2: 0x1F, 7: 0x04, 8: 0x0A, 9: 0x80}, mark=False)
palette('pal_std')
vdpcmd(dx=0, dy=0, nx=256, ny=212, clr=0x11, cmd=0xC0)  # colour 1 everywhere
vdpcmd(dx=0, dy=0, nx=128, ny=106, clr=0x77, cmd=0xC0)  # a quarter in colour 7
vdpcmd(dx=0, dy=0, clr=15, cmd=0x50)                    # white anchor
wait_ce()
wreg(1, r1)
lock()                                                  # t = 0: 33 T after the VR read
marker(0x0C)                                            # after the lock: the screenshot is phase-locked too  20
emit(0x1E, 40)                                          # LD E,40 (frames)      8
t = 33 + 20 + 8
delay(40 * LINE - t)                                    # to 40 lines after the VR line
frame = here()                                          # frame loop: exactly FRAME T
emit(0x06, 192, 0x0E, 0x20)                             # LD B,192 / LD C,20h   16
line = here()
emit(0x79, 0xE6, 0x0E)                                  # LD A,C / AND 0Eh (never white) 5+8
emit(0xD3, 0x99, 0x3E, 0x87, 0xD3, 0x99)                # R#7                   12+8+12
emit(0x3E, 0x01, 0xD3, 0x99, 0x3E, 0x90, 0xD3, 0x99)    # R#16 = 1              40
emit(0x79, 0xD3, 0x9A, 0xD3, 0x9A)                      # palette 1 = C, C      5+12+12
emit(0x0C)                                              # INC C                 5
filler(229 - 133)
jr(0x10, line)                                          # DJNZ                  14 / 9
delay(FRAME - 16 - (192 * 229 - 5) - 16)
emit(0x1D)                                              # DEC E                 5
emit(0xC2); w16(frame)                                  # JP NZ,frame           11
wreg(15, 0)

# 13 G4: IM 2 line interrupts at seven lines, the handler sets the border colour;
# the main program HALTs
LINES = [30, 61, 92, 123, 154, 185, 205]
r1 = screen(0x0D, {0: 0x16, 1: 0x40, 2: 0x1F, 7: 0x04, 8: 0x0A, 9: 0x80, 19: LINES[0]}, mark=False)
wait_ce()
emit(0x21); ref('isr')                                  # vector at F1FF -> isr
emit(0x22); w16(0xF1FF)
emit(0xAF, 0x32); w16(0xF300)                           # index = 0
emit(0x3E, 40, 0x32); w16(0xF301)                       # frames to go
emit(0x3E, 0xF1, 0xED, 0x47, 0xED, 0x5E)                # LD I,F1h / IM 2
wreg(1, r1)
lock()
marker(0x0D)
wreg(15, 1)                                             # S#1 for the handler
emit(0x3E, 0x99, 0xDB, 0x99)                            # clear FH
emit(0xFB)                                              # EI
hl = here()
emit(0x76, 0x3A); w16(0xF301)                           # HALT / LD A,(F301)
emit(0xB7); jr(0x20, hl)                                # OR A / JR NZ,loop
emit(0xF3)                                              # DI
wreg(0, 0x06)                                           # IE1 off
wreg(15, 0)
emit(0xED, 0x56)                                        # IM 1

# 14 G4: split screen: line interrupts change R#23 (vertical scroll) and R#18
# (adjust) mid-screen over a bar pattern with mode 2 sprites; a vblank
# interrupt restores them every frame and counts the frames
SPLITS = [(40, 30, 0x03), (80, 100, 0xFD), (120, 7, 0x00), (160, 200, 0x0A), (190, 60, 0x00)]   # (R#19, R#23, R#18)
r1 = screen(0x0E, {0: 0x16, 1: 0x62, 2: 0x1F, 5: 0xEF, 6: 0x0F, 7: 0x05, 8: 0x08, 9: 0x80, 19: SPLITS[0][0]},
            mark=False)
copy(0x7800, 'sprpat', 256)
copy(0x7400, 'spcol', 16 * 12)
copy(0x7600, 'sat3', 4 * 13)
vdpcmd(dx=0, dy=0, nx=256, ny=256, clr=0x44, cmd=0xC0)  # the whole page, also the lines scrolled in
for i in range(16):
    vdpcmd(dx=i * 16, dy=0, nx=8, ny=256, clr=(i * 0x11) if i != 15 else 0xEE, cmd=0xC0)
for y in range(4, 256, 12):
    vdpcmd(dx=0, dy=y, nx=256, ny=2, clr=0x99 if (y // 12) % 2 else 0x22, cmd=0xC0)
vdpcmd(dx=0, dy=0, clr=15, cmd=0x50)                    # white anchor
wait_ce()
emit(0x21); ref('isr2')
emit(0x22); w16(0xF1FF)
emit(0xAF, 0x32); w16(0xF300)
emit(0x3E, 40, 0x32); w16(0xF301)
emit(0x3E, 0xF1, 0xED, 0x47, 0xED, 0x5E)                # I = F1h, IM 2
wreg(1, r1 & 0xDF)                                      # display on, IE0 still off
lock()
marker(0x0E)
wreg(15, 1)
emit(0x3E, 0x99, 0xDB, 0x99)                            # clear FH
wreg(15, 0)
emit(0xDB, 0x99)                                        # clear F
wreg(15, 1)
wreg(1, r1)                                             # IE0 on (R#1 bit 5)
emit(0xFB)
hl2 = here()
emit(0x76, 0x3A); w16(0xF301)
emit(0xB7); jr(0x20, hl2)
emit(0xF3)
wreg(0, 0x06)
wreg(1, 0x42)
wreg(15, 0)
wreg(23, 0)
wreg(18, 0)
emit(0xED, 0x56)

marker(0xFF)
emit(0x18, 0xFE)                                        # JR $

# screen 14 handler: FH -> next split; F -> restore and count the frame
label('isr2')
emit(0xF5, 0xE5)
emit(0xDB, 0x99, 0x0F)                                  # IN A,(99) (S#1) / RRCA
jl = len(out); emit(0x38, 0)                            # JR C,line
for v, r in ((0, 15),):
    pass
emit(0x3E, 0x00, 0xD3, 0x99, 0x3E, 0x8F, 0xD3, 0x99)    # R#15 = 0
emit(0xDB, 0x99)                                        # S#0: clears F
emit(0x3E, 0x01, 0xD3, 0x99, 0x3E, 0x8F, 0xD3, 0x99)    # R#15 = 1
for r, v in ((23, 0), (18, 0), (19, SPLITS[0][0]), (0, 0x16)):
    emit(0x3E, v, 0xD3, 0x99, 0x3E, 0x80 | r, 0xD3, 0x99)
emit(0xAF, 0x32); w16(0xF300)                           # index = 0
emit(0x21); w16(0xF301); emit(0x35)                     # frames - 1
emit(0xE1, 0xF1, 0xFB, 0xED, 0x4D)
out[jl + 1] = (here() - (BASE + jl + 2)) & 0xFF
# line: wait for the next line's left border, so R#23 changes before that
# line's display and sprite scan (a change in the middle of a line is where
# openMSX 18 and 22 differ, and openMSX checks sprites at the end of a line)
filler(100)
# entry = table + 3 * index: R#23, R#18, next R#19
emit(0x3A); w16(0xF300)
emit(0x6F, 0x87, 0x85, 0xC6); r2lo = len(out); emit(0)  # LD L,A / ADD A,A / ADD A,L / ADD A,low
emit(0x6F, 0x26); r2hi = len(out); emit(0)
for r in (23, 18, 19):
    emit(0x7E, 0xD3, 0x99, 0x3E, 0x80 | r, 0xD3, 0x99, 0x23)   # LD A,(HL) / OUT / LD A,r / OUT / INC HL
emit(0x3A); w16(0xF300)
emit(0x3C, 0x32); w16(0xF300)                           # index + 1
emit(0xFE, len(SPLITS)); jr(0x20, here() + 2 + 8)       # last split: IE1 off until vblank
emit(0x3E, 0x06, 0xD3, 0x99, 0x3E, 0x80, 0xD3, 0x99)
emit(0xE1, 0xF1, 0xFB, 0xED, 0x4D)

# IM 2 handler: border = colour of this entry, R#19 = next line; after the
# last line of a frame count the frames down
label('isr')
emit(0xF5, 0xE5)                                        # PUSH AF / PUSH HL
emit(0xDB, 0x99)                                        # IN A,(99): S#1, clears FH
emit(0x3A); w16(0xF300)                                 # LD A,(index)
emit(0x87, 0xC6); ref_lo = len(out); emit(0)            # ADD A,A / ADD A,low(table)
emit(0x6F, 0x26); ref_hi = len(out); emit(0)            # LD L,A / LD H,high(table)
emit(0x7E, 0xD3, 0x99, 0x3E, 0x87, 0xD3, 0x99)          # R#7 = colour
emit(0x23, 0x7E, 0xD3, 0x99, 0x3E, 0x93, 0xD3, 0x99)    # R#19 = next line
emit(0x3A); w16(0xF300)
emit(0x3C, 0xFE, len(LINES)); jr(0x20, here() + 2 + 1 + 3 + 1)   # INC A / CP n / JR NZ,store
emit(0xAF)                                              # XOR A (wrap)
emit(0x21); w16(0xF301); emit(0x35)                     # LD HL,F301 / DEC (HL)
emit(0x32); w16(0xF300)                                 # store: LD (index),A
emit(0xE1, 0xF1, 0xFB, 0xED, 0x4D)                      # POP HL / POP AF / EI / RETI

# --- data ------------------------------------------------------------------------
def align256():
    while here() & 0xFF:
        emit(0xFF)

align256()
label('tname')                                          # characters; block (DB) first
emit(*[(0xDB + i * 7) & 0xFF for i in range(256)])
label('tblink')
emit(*[[0x00, 0xFF, 0xAA, 0x0F, 0x3C][i % 5] for i in range(256)])
label('tpat')                                           # pattern bytes; FF first
emit(*([0xFF] + [((i * 73) ^ (i >> 2) ^ 0x5A) & 0xFF for i in range(1, 256)]))
label('tcol')                                           # colour bytes; white on dark first
emit(*([0xF4] + [(((i * 11) & 0xF0) | ((i * 5 + 3) & 0x0F)) for i in range(1, 256)]))
label('tseq')
emit(*range(256))

label('g1col')
emit(*[0xF4, 0x1E, 0x2D, 0x3C, 0x4B, 0x5A, 0x69, 0x78, 0x87, 0x96, 0xA5, 0xB4, 0xC3, 0xD2, 0xE1, 0xF0,
       0x71, 0x82, 0x93, 0xA4, 0xB5, 0xC6, 0xD7, 0xE8, 0x19, 0x2A, 0x3B, 0x4C, 0x5D, 0x6E, 0x7F, 0xF1])
label('sprpat')                                         # 8 patterns of 32 bytes
for p in range(8):
    for i in range(32):
        emit([0xFF, 0x81, 0xA5, 0x3C, 0x18 << (i & 3), (i * 37 + p * 11) & 0xFF, 0xF0 >> (i & 3), 0x55 ^ i][p] & 0xFF)
label('sat1')                                           # mode 1: y x pattern colour
for (y, x, pat, col) in [(20, 30, 0, 15), (40, 70, 4, 8), (40, 110, 8, 9), (40, 150, 12, 10), (45, 190, 16, 11),
                         (40, 230, 20, 12), (100, 20, 24, 0x8D), (120, 250, 28, 3)]:
    emit(y, x, pat, col)
emit(0xD0)
label('sat1b')
for (y, x, pat, col) in [(60, 10, 4, 15), (60, 50, 8, 2), (62, 90, 12, 3), (64, 130, 16, 4), (66, 170, 20, 5),
                         (150, 100, 0, 0x86), (170, 248, 28, 7), (191, 0, 24, 9)]:
    emit(y, x, pat, col)
emit(0xD0)
label('spcol')                                          # mode 2: colour per line, 12 sprites
for s in range(12):
    for l in range(16):
        c = (s + l) & 15 or 1
        if s == 3:
            c |= 0x40                                   # CC: ORed with sprite 2
        if s == 5 and l >= 8:
            c |= 0x80                                   # EC on the lower half
        if s == 7:
            c |= 0x20                                   # IC
        emit(c)
label('sat2')
for (y, x, pat) in [(30, 40, 0), (30, 60, 4), (35, 64, 8), (35, 66, 12), (80, 10, 16), (80, 40, 20), (80, 70, 24),
                    (82, 100, 28), (84, 130, 0), (86, 160, 4), (88, 190, 8), (90, 220, 12)]:
    emit(y, x, pat, 0)
emit(0xD8)

def pal_bytes(rgb):
    b = []
    for r, g, bl in rgb:
        b += [(r << 4) | bl, g]
    return b

label('pal_std')
emit(*pal_bytes([(0, 0, 0), (0, 0, 0), (1, 6, 1), (3, 7, 3), (1, 1, 7), (2, 3, 7), (5, 1, 1), (2, 6, 7),
                 (7, 1, 1), (7, 3, 3), (6, 6, 1), (6, 6, 4), (1, 4, 1), (6, 2, 5), (5, 5, 5), (7, 7, 7)]))
label('pal_g5')
emit(*pal_bytes([(1, 1, 3), (7, 2, 0), (0, 5, 2), (7, 7, 7)] + [(i // 2, 7 - i // 2, i % 8) for i in range(12)]))
label('pal_cust')
emit(*pal_bytes([(0, 0, 0), (7, 0, 0), (0, 7, 0), (0, 0, 7), (7, 7, 0), (0, 7, 7), (7, 0, 7), (3, 3, 3),
                 (5, 2, 0), (2, 5, 0), (0, 2, 5), (4, 1, 6), (6, 4, 1), (1, 6, 4), (2, 2, 2), (7, 7, 7)]))
align256()
label('isrtab')                                         # colour, next line
for i, ln in enumerate(LINES):
    emit([0x0F, 0x08, 0x02, 0x0A, 0x05, 0x0D, 0x0E][i], LINES[(i + 1) % len(LINES)])
out[ref_lo] = labels['isrtab'] & 0xFF
out[ref_hi] = labels['isrtab'] >> 8
align256()
label('isr2tab')
for i, (l, v23, v18) in enumerate(SPLITS):
    emit(v23, v18, SPLITS[(i + 1) % len(SPLITS)][0])
out[r2lo] = labels['isr2tab'] & 0xFF
out[r2hi] = labels['isr2tab'] >> 8
label('sat3')
for (y, x, pat) in [(10, 20, 0), (36, 60, 4), (78, 100, 8), (118, 140, 12), (150, 180, 16), (185, 220, 20),
                    (60, 30, 24), (100, 70, 28), (140, 110, 0), (170, 150, 4), (200, 190, 8), (25, 230, 12)]:
    emit(y, x, pat, 0)
emit(0xD8)
for name, b in cmd_blocks:
    label(name)
    emit(*b)

for off, name in fix:
    if name is None:
        continue
    a = labels[name]
    out[off] = a & 0xFF
    out[off + 1] = a >> 8

if len(out) > 0x8000:
    sys.exit(f"too big: {len(out)} bytes")
rom = bytes(out) + b'\xFF' * (0x8000 - len(out))
open(sys.argv[1], 'wb').write(rom)
print(f"{len(out)} bytes, {len(cmd_blocks)} VDP commands")
