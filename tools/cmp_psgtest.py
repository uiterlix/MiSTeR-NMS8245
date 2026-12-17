#!/usr/bin/env python3
"""Compare the PSG test cartridge's output: simulation, openMSX and a model.

    cmp_psgtest.py <sim psg.bin> [<openMSX wav prefix>]

sim psg.bin (tb_boot --psg): from reset to marker FFh, per generator step
the three channel levels (3 x uint16, 0..4095), and the register writes
(FFFFh, register, value) and markers (FFFEh, value, 0) where they happen.

The register writes drive a reference model written after openMSX
AY8910.cc (YM2149) in two versions: 22 (the period counter of the envelope
keeps running on a shape write, envelope period 0 = 1; measured on an NMS
8280) and 18 (the counter restarts, period 0 goes twice as fast). Checks:

  1. sim vs model 22, every step from reset (must match exactly)
  2. with the openMSX record_channels files <prefix>-PSG-ch{1,2,3}_0001.wav
     (recorded from marker 01h, at the same rate): model 18 vs openMSX 18,
     which validates the model. Two phases depend on the time openMSX takes
     to boot, so they are searched first: the noise LFSR's (it runs from
     power-on) and the offset of openMSX's sample grid from the core's step
     clock (a write close to a step lands one step apart).
"""
import copy
import struct
import sys
import wave

LEVELS = [0, 23, 27, 32, 38, 45, 54, 64, 76, 90, 108, 128, 152, 181, 215, 256,
          304, 362, 430, 512, 609, 724, 861, 1024, 1217, 1448, 1722, 2047,
          2435, 2896, 3443, 4095]

class Model:
    def __init__(self, v18):
        self.v18 = v18
        self.r = [0] * 16
        self.r[7] = 0x80
        self.tcnt = [0] * 3; self.tper = [1] * 3; self.tout = [0] * 3
        self.ncnt = 0; self.nper = 2; self.rnd = 1
        self.ecnt = 0; self.eper = 1 if v18 else 2
        self.shape(0)

    def shape(self, v):
        self.attack = 0x1F if v & 4 else 0
        if not v & 8:
            self.hold, self.alt = True, self.attack != 0
        else:
            self.hold, self.alt = bool(v & 1), bool(v & 2)
        self.step = 0x1F
        self.holding = False
        if self.v18:
            self.ecnt = 0

    def write(self, reg, v):
        if reg == 7:
            v = (v & 0x3F) | 0x80
        self.r[reg] = v
        if reg < 6:
            c = reg // 2
            self.tper[c] = max(1, self.r[2 * c] + 256 * (self.r[2 * c + 1] & 15))
            self.tcnt[c] = min(self.tcnt[c], self.tper[c] - 1)
        elif reg == 6:
            self.nper = 2 * max(1, v & 31)
            self.ncnt = min(self.ncnt, self.nper - 1)
        elif reg in (11, 12):
            p = self.r[11] + 256 * self.r[12]
            self.eper = max(1, 2 * p) if self.v18 else 2 * max(1, p)
            self.ecnt = min(self.ecnt, self.eper - 1)
        elif reg == 13:
            self.shape(v)

    def levels(self):
        out = []
        for c in range(3):
            en = self.r[7] >> c
            on = (self.tout[c] or en & 1) and (self.rnd & 1 or en & 8)
            v = self.r[8 + c]
            lv = (self.step ^ self.attack) if v & 0x10 else (2 * (v & 15) + 1 if v & 15 else 0)
            out.append(lv if on else 0)
        return out

    def advance(self):
        for c in range(3):
            self.tcnt[c] += 1
            if self.tcnt[c] >= self.tper[c]:
                self.tcnt[c] = 0
                self.tout[c] ^= 1
        self.ncnt += 1
        if self.ncnt >= self.nper:
            self.ncnt = 0
            b = self.rnd & 1
            self.rnd = (self.rnd >> 1) ^ (b << 13) ^ (b << 16)
        if not self.holding:
            self.ecnt += 2
            if self.ecnt >= self.eper:
                steps = self.ecnt // self.eper
                self.ecnt -= steps * self.eper
                self.step -= steps
                if self.step < 0:
                    if self.hold:
                        if self.alt:
                            self.attack ^= 0x1F
                        self.holding = True
                        self.step = 0
                    else:
                        if self.alt and self.step & 0x10:
                            self.attack ^= 0x1F
                        self.step &= 0x1F
        else:
            self.ecnt = (self.ecnt + 2) % self.eper    # keeps counting (openMSX: no events while holding)

def runs_of(diffs):
    runs = []
    for c, i, a, b in diffs:
        if runs and runs[-1][0] == c and runs[-1][2] == i - 1 and runs[-1][3] == a - b:
            runs[-1][2] = i
        else:
            runs.append([c, i, i, a - b, a, b])
    return runs

def report(name, a, b, start=0, max_runs=12):
    n = min(len(a), len(b))
    diffs = [(c, i, a[i][c], b[i][c]) for i in range(n) for c in range(3) if a[i][c] != b[i][c]]
    print(f"{name}: {n} steps, differing: {len(diffs)}")
    for c, s, e, _, x, y in runs_of(diffs)[:max_runs]:
        print(f"  ch {'ABC'[c]} steps {start + s}..{start + e}: {x} vs {y}")
    return len(diffs)

raw = open(sys.argv[1], 'rb').read()
recs = struct.unpack(f'<{len(raw) // 2}H', raw[:len(raw) // 2 * 2])
events, sim, mark01 = [], [], None          # ('s',) step, ('w', reg, phase, value), ('m', value)
for k in range(0, len(recs) - 2, 3):
    a, b, c = recs[k:k + 3]
    if a == 0xFFFF:
        events.append(('w', b & 15, b >> 8, c))
    elif a == 0xFFFE:
        events.append(('m', b))
        if b == 1 and mark01 is None:
            mark01 = len(sim)
    else:
        events.append(('s',))
        sim.append([LEVELS.index(a), LEVELS.index(b), LEVELS.index(c)])

def lfsr_steps(model, n):
    for _ in range(n):
        x = model.rnd & 1
        model.rnd = (model.rnd >> 1) ^ (x << 13) ^ (x << 16)

def run(model, first=0, grid=0, noise_shift=0, stop=None):
    """drive a model with the sim's writes from event index 'first'. A write
    lands 'grid' clocks (-95..95) later than in the sim: in the next step if
    it passes 96, in the step before if it goes below 0. noise_shift: LFSR
    steps added at marker 01h. Returns the levels per step, and the (step,
    rnd, ncnt) of the first noise-only stretch on B."""
    outs, late, noise_b, early = [], [], None, set()
    end = len(events) if stop is None else stop
    for k in range(first, end):
        e = events[k]
        if e[0] == 's' and grid < 0:
            j = k + 1                               # writes of this step that land before it
            while j < end and events[j][0] != 's':
                if events[j][0] == 'w' and events[j][2] + grid < 0:
                    model.write(events[j][1], events[j][3])
                    early.add(j)
                j += 1
        if e[0] == 'w':
            if k in early:
                pass
            elif e[2] + grid >= 96:
                late.append(e)
            else:
                model.write(e[1], e[3])
        elif e[0] == 'm':
            if e[1] == 1 and noise_shift:
                lfsr_steps(model, noise_shift)
        else:
            outs.append(model.levels())
            if noise_b is None and model.r[9] and (model.r[7] & 0x12) == 0x02:
                noise_b = (len(outs) - 1, model.rnd, model.ncnt)
            model.advance()
            for w in late:
                model.write(w[1], w[3])
            late = []
    return outs, noise_b

o22, _ = run(Model(False))
bad = report("1. sim vs model (openMSX 22)", sim, o22)

if len(sys.argv) > 2:
    ref = []
    for c in range(3):
        w = wave.open(f'{sys.argv[2]}-PSG-ch{c + 1}_0001.wav')
        ref.append(struct.unpack(f'<{w.getnframes()}h', w.readframes(w.getnframes())))
    full = max(max(ch) for ch in ref)
    def lvl(v):
        x = v * 4095 / full
        return min(range(32), key=lambda i: abs(LEVELS[i] - x))
    ref = [[lvl(ref[c][i]) for c in range(3)] for i in range(len(ref[0]))]

    # snapshot of the model 18 about 0.2 s before marker 01h (before the
    # cartridge silences the PSG), from where the phases are searched
    snap_step = mark01 - 45000
    m18 = Model(True)
    k, steps = 0, 0
    while steps < snap_step:
        e = events[k]
        if e[0] == 'w':
            m18.write(e[1], e[3])
        elif e[0] == 's':
            m18.advance()
            steps += 1
        k += 1
    snap_k = k

    # align on the first sound of channel A after marker 01h (at grid 0;
    # other grids may move it by one step)
    o, _ = run(copy.deepcopy(m18), snap_k)
    off0 = next(i for i in range(mark01 - snap_step, len(o)) if o[i][0]) - \
           next(i for i in range(len(ref)) if ref[i][0])

    def score(grid, noise_shift, limit=None):
        o, nb = run(copy.deepcopy(m18), snap_k, grid, noise_shift)
        best = None
        for off in (off0 - 1, off0, off0 + 1):
            n = 0
            for i in range(min(len(ref), len(o) - off)):
                if o[off + i] != ref[i]:
                    n += 1
                    if limit is not None and n > limit:
                        break
            if best is None or n < best[0]:
                best = (n, o, off, nb)
        return best

    # noise phase: find openMSX's LFSR bits of the first noise-only stretch
    # on channel B in the LFSR sequence
    seq, x = [], 1
    for _ in range(131071 + 600):
        seq.append('1' if x & 1 else '0')
        b = x & 1; x = (x >> 1) ^ (b << 13) ^ (b << 16)
    seq = ''.join(seq)
    _, o, off, (t0, rnd0, ncnt0) = score(0, 0, 0)
    idx0 = seq.index(''.join('1' if (rnd0 >> i) & 1 else '0' for i in range(17)))
    for g in (0, 1):
        p = seq.find(''.join('1' if ref[t0 - off + g + 2 * i][1] else '0' for i in range(1, 300)))
        if p >= 0:
            break
    shift0 = (p - 1 - idx0 - (1 if g + ncnt0 >= 2 else 0)) % 131071
    best = None
    for shift in (shift0 - 1, shift0, shift0 + 1):
        r = score(0, shift % 131071, None if best is None else best[0])
        if best is None or r[0] < best[0]:
            best = (r[0], 0, shift % 131071, r[1], r[2])
    # sample grid: every offset
    for grid in range(-95, 96):
        if best[0] == 0:
            break
        r = score(grid, best[2], best[0])
        if r[0] < best[0]:
            best = (r[0], grid, best[2], r[1], r[2])
    n, grid, shift, o18, off = best
    print(f"openMSX: noise LFSR {shift} steps ahead, writes land {grid} clocks later in its sample grid")
    bad += report("2. model (openMSX 18) vs openMSX 18", o18[off:], ref, snap_step + off)
sys.exit(1 if bad else 0)
