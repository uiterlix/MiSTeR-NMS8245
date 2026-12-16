#!/usr/bin/env python3
"""Check command engine slot timing against openMSX's slot calculator.

Reads the CMDSTART / CMDGO lines that the simulation prints when built with
CMD_TRACE (make -C sim test-trace), and checks that every command access
happens at exactly the slot openMSX's VDPAccessSlots::Calculator would pick:
the first slot whose distance from the previous access (or from the command
start), counted in memory cycles, is at least the step.

Usage: tools/check_cmd_timing.py <openMSX>/src/video/VDPAccessSlots.cc trace.log
"""
import re
import sys

TICKS = 1368
NAMES = {0: 'slotsScreenOff', 1: 'slotsSpritesOff', 2: 'slotsSpritesOn'}
PADS = {0: {1334: 2, 1344: 2}, 1: {1332: 2, 1342: 2}, 2: {1330: 2, 1337: 1, 1348: 1}}

src = open(sys.argv[1]).read()
tables = {}
for k, cname in NAMES.items():
    body = re.sub(r'//.*', '', re.search(r'%s\s*=\s*\{(.*?)\};' % cname, src, re.S).group(1))
    vals = sorted(eval(t.strip()) for t in body.split(',') if t.strip())
    slots = sorted({v % TICKS for v in vals})
    tight = {s for i, s in enumerate(vals) if i > 0 and s < TICKS and vals[i - 1] + 6 == s}
    tables[k] = (slots, tight)

OFFSET = 0   # absolute tick of a line start, from the trace

def mem(t, tab):
    """Memory-cycle time of absolute tick t (minus the padding completed so far)."""
    line, pos = divmod(t - OFFSET, TICKS)
    pad_line = sum(PADS[tab].values())
    return t - line * pad_line - sum(c for a, c in PADS[tab].items() if pos >= a)

def expected(prev, step, tab, prev_tight):
    slots, _ = tables[tab]
    ref = prev + 1 if prev_tight else prev
    t = prev + 1
    while True:
        if (t - OFFSET) % TICKS in slots and mem(t, tab) - mem(ref, tab) >= step:
            return t
        t += 1

ok = bad = 0
prev = None
prev_tight = False
for line in open(sys.argv[2]):
    f = line.split()
    if not f:
        continue
    if f[0] == 'CMDSTART':
        prev, prev_tight = int(f[1]), False
    elif f[0] == 'CMDGO' and prev is not None:
        t, h, step, tab, tight = (int(x) for x in f[1:6])
        OFFSET = (t - h) % TICKS
        if tab in tables:
            e = expected(prev, step, tab, prev_tight)
            if e == t:
                ok += 1
            else:
                bad += 1
                if bad <= 10:
                    print('mismatch: access at %d (h=%d), expected %d, step %d, table %d, from %d'
                          % (t, h, e, step, tab, prev))
        prev, prev_tight = t, bool(tight)
print('%d accesses checked, %d mismatches' % (ok + bad, bad))
sys.exit(1 if bad else 0)
