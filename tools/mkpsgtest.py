#!/usr/bin/env python3
"""Write a PSG test cartridge (32 KB plain ROM at 4000h, original, free to use).

Its init routine (interrupts off, never returns to the BIOS) silences the
PSG, writes marker 01h to I/O port 2Eh, plays a fixed sequence of PSG
register writes with exact T-state delays, silences the PSG again and
writes marker FFh. The sequence covers:

  - three tones at once, fixed volumes
  - a fast period sweep (the period changes while the counter runs)
  - period 0 (= 1), the noise generator at several periods, tone + noise
  - every fixed volume level
  - all 16 envelope shapes, envelope period 0, a slow envelope
  - envelope shape rewrites faster than one envelope period
  - period writes that clamp the tone, noise and envelope counters, some
    in the same clock as a generator step

Recorded per channel in openMSX (record_channels, at the generator rate:
PSG clock / 8) and in the simulation (tb_boot --psg), the two can be
compared step by step with tools/cmp_psgtest.py; see the README.

    python3 tools/mkpsgtest.py psgtest.rom
"""
import sys

BASE = 0x4000
out = bytearray()

def here():
    return BASE + len(out)

def emit(*bs):
    for b in bs:
        out.append(b & 0xFF)

def jr(op, target):
    d = target - (here() + 2)
    assert -128 <= d < 128, d
    emit(op, d & 0xFF)

# T-states on an MSX (one wait state per M1): NOP 5, INC HL 7, LD r,n 8,
# OUT (n),A 12, DJNZ 14 (9 on exit).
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

def psg(r, v):                                          # 40 T
    emit(0x3E, r, 0xD3, 0xA0, 0x3E, v, 0xD3, 0xA1)

def marker(n):
    emit(0x3E, n, 0xD3, 0x2E)

MS = 3580                                               # T-states per ms (about)

def silence():
    for r in range(14):
        psg(r, 0xB8 if r == 7 else 0)

# --- header and init -----------------------------------------------------------
emit(0x41, 0x42, 0x10, 0x40, *([0] * 12))
emit(0xF3)                                              # DI
silence()
delay(20 * MS)
marker(0x01)
delay(2 * MS)

# three tones, fixed volumes
psg(0, 0xFD); psg(1, 0x01); psg(2, 0xFE); psg(3, 0x00); psg(4, 0x2A); psg(5, 0x00)
psg(8, 15); psg(9, 12); psg(10, 8)
psg(7, 0xB8)
delay(30 * MS)

# fast period sweep on A (period rewritten every 1000 T, counter running)
psg(9, 0); psg(10, 0)
for i in range(120):
    psg(0, (200 - i) & 0xFF)
    delay(1000 - 40)
delay(5 * MS)

# period 0 (= 1), then 1, 2
for p in (0, 1, 2):
    psg(0, p); psg(1, 0)
    delay(4 * MS)

# noise: B noise only, at several periods; C tone + noise
psg(8, 0); psg(9, 13); psg(10, 10)
psg(4, 0x40)
psg(7, 0b10_001_011)                                    # noise on B and C, tone on C
for p in (0, 1, 5, 17, 31):
    psg(6, p)
    delay(15 * MS)

# fixed volume levels on A, tone and noise off
psg(9, 0); psg(10, 0); psg(7, 0xBF)
for v in range(16):
    psg(8, v)
    delay(MS)

# all envelope shapes on A (tone off), envelope period 3
psg(11, 3); psg(12, 0)
psg(8, 0x10)
for shape in range(16):
    psg(13, shape)
    delay(6 * MS)

# envelope period 0 (= 1), shape 0Eh (/\/\) on A with a tone
psg(0, 0x30); psg(1, 0); psg(7, 0xBE)
psg(11, 0); psg(13, 0x0E)
delay(6 * MS)

# slow envelope on B with a tone, shape 0Ah (\/\/), period 200h
psg(8, 0); psg(2, 0x80); psg(3, 0); psg(9, 0x10); psg(7, 0xBD)
psg(11, 0x00); psg(12, 0x02); psg(13, 0x0A)
delay(60 * MS)

# envelope rewrites faster than one period (period 40h = 1024 T-states per level)
psg(11, 0x40); psg(12, 0)
for i in range(60):
    psg(13, 0x0C)
    delay(600 - 40)
delay(5 * MS)

# envelope period change while it runs: 80h, then 10h halfway
psg(11, 0x80); psg(13, 0x08)
delay(3 * MS)
psg(11, 0x10)
delay(6 * MS)

# period writes that clamp the counters, drifting by one T-state per write
# so that some land in the same clock as a generator step (every 16 T)
psg(8, 15); psg(9, 15); psg(10, 0x10); psg(7, 0b10_101_000)   # A, B tone; B, C noise; C envelope
psg(13, 0x0E)
for i in range(64):
    psg(0, 3 if i & 1 else 150); psg(1, 0)
    psg(6, 1 if i & 1 else 31)
    psg(11, 1 if i & 1 else 0x60)
    delay(300 + i - 3 * 40)
delay(2 * MS)

silence()
delay(5 * MS)
marker(0xFF)
top = here()
emit(0x18, 0xFE)                                        # JR $

if len(out) > 0x8000:
    sys.exit(f"too big: {len(out)} bytes")
open(sys.argv[1], 'wb').write(bytes(out) + b'\xFF' * (0x8000 - len(out)))
print(f"{len(out)} bytes")
