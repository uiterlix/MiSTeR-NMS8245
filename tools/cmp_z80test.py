#!/usr/bin/env python3
"""Compare two runs of the Z80 test cartridge (tools/mkz80test.py).

    tools/cmp_z80test.py <cases.txt> <openMSX log> <simulation trace>

openMSX log: tools/openmsx_iolog.tcl output (time port value), ports
2C-2F at least. Simulation trace: tb_boot --trace (clock IO W port value).
Per case it compares the 14 logged values (A F H L B C D E IX IY SP) and
the time from the start marker to the first log write, in T-states.
"""
import sys

REGS = ['A', 'F', 'H', 'L', 'B', 'C', 'D', 'E', 'IXh', 'IXl', 'IYh', 'IYl', 'SPh', 'SPl']
T_US = 1 / 3.579545

def groups(rows):
    gs, cur = [], None
    for t, p, v in rows:
        if p == '2E':
            if cur:
                gs.append(cur)
            cur = [t, [], None]
        elif p == '2F' and cur is not None:
            if cur[2] is None:
                cur[2] = t
            cur[1].append(v)
    if cur:
        gs.append(cur)
    return gs

cases = [l.strip() for l in open(sys.argv[1]) if l.strip()]
om = []
for l in open(sys.argv[2]):
    f = l.split()
    if len(f) == 3:
        om.append((float(f[0]) * 1e6, f[1], f[2]))
sm = []
for l in open(sys.argv[3]):
    f = l.split()
    if len(f) == 5 and f[1] == 'IO' and f[2] == 'W':
        sm.append((int(f[0]) / 21.47727, f[3], f[4]))
go, gs = groups(om)[:len(cases)], groups(sm)[:len(cases)]
bad_val = bad_t = 0
for i, name in enumerate(cases):
    if i >= len(go) or i >= len(gs):
        print(f"missing case {i} {name}")
        break
    (to, vo, fo), (ts, vs, fs) = go[i], gs[i]
    dto = round((fo - to) / T_US) if fo else None
    dts = round((fs - ts) / T_US) if fs else None
    diffs = [f"{REGS[k]} {vo[k]}/{vs[k]}" for k in range(min(len(vo), len(vs), 14)) if vo[k] != vs[k]]
    if len(vo) != len(vs):
        diffs.append(f"{len(vo)}/{len(vs)} values")
    if diffs:
        bad_val += 1
        print(f"{name:22s} values (openMSX/sim): " + ", ".join(diffs))
    if dto != dts:
        bad_t += 1
        print(f"{name:22s} T-states openMSX {dto} sim {dts}")
print(f"{len(cases)} cases: {bad_val} with different values, {bad_t} with different timing")
