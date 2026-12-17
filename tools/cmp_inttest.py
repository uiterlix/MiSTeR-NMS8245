#!/usr/bin/env python3
"""Compare two runs of the interrupt timing test cartridge (tools/mkinttest.py).

    tools/cmp_inttest.py <openMSX log> <simulation trace> [-v]

openMSX log: tools/openmsx_iolog.tcl output (time port value). Simulation
trace: tb_boot --trace (clock IO W port value). Per case (sled kind and
phase) it compares the five values the handler wrote: the return address,
F, B and C. With -v it prints every case: the interrupted instruction as
its index in the sled, and the values.
"""
import sys

KINDS = ['nop', 'inc', 'exsp', 'ldai', 'ldir', 'ei', 'djnz', 'out', 'halt']
SIZE = {'nop': 1, 'inc': 1, 'exsp': 1, 'ldai': 2, 'ldir': 2, 'ei': 1, 'djnz': 2, 'out': 2, 'halt': 1}
PHASES = 24

def groups(rows):
    gs, cur = {}, None
    for p, v in rows:
        if p == '2E':
            cur = int(v, 16)
            gs[cur] = []
        elif p == '2F' and cur is not None:
            gs[cur].append(int(v, 16))
    return gs

om = groups([(f[1], f[2]) for f in (l.split() for l in open(sys.argv[1])) if len(f) == 3])
sm = groups([(f[3], f[4]) for f in (l.split() for l in open(sys.argv[2]))
             if len(f) == 5 and f[1] == 'IO' and f[2] == 'W'])

verbose = '-v' in sys.argv
bad = 0
case = 0
first = {}
for kind in KINDS:
    for p in range(PHASES):
        case += 1
        a, b = om.get(case), sm.get(case)
        if a is None or b is None or len(a) < 5 or len(b) < 5:
            print(f"{kind:5} phase {p:2}: missing (openMSX {a}, sim {b})")
            bad += 1
            continue
        ret_a, ret_b = a[0] | a[1] << 8, b[0] | b[1] << 8
        first.setdefault(kind, min(ret_a, ret_b))
        same = a[:5] == b[:5]
        bad += not same
        if verbose or not same:
            def fmt(v, r):
                return f"ret {r:04X} (+{(r - first[kind]) // SIZE[kind]:3}) F {v[2]:02X} BC {v[3]:02X}{v[4]:02X}"
            print(f"{kind:5} phase {p:2}: openMSX {fmt(a, ret_a)}   sim {fmt(b, ret_b)}{'' if same else '   DIFFERENT'}")
print(f"{case} cases, {bad} differ")
sys.exit(1 if bad else 0)
