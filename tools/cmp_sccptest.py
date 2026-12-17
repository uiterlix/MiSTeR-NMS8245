#!/usr/bin/env python3
"""Compare two runs of the Sound Cartridge test (tools/mksccptest.py).

    tools/cmp_sccptest.py <openMSX log> <simulation trace>

openMSX log: tools/openmsx_iolog.tcl output (time port value). Simulation
trace: tb_boot --trace (clock IO W port value). Compares the values written
to port 2Fh between markers 01h and FFh, in order.
"""
import sys

def values(rows):
    vals, on = [], False
    for p, v in rows:
        if p == '2E':
            on = v == '01'
        elif p == '2F' and on:
            vals.append(int(v, 16))
    return vals

om = values([(f[1], f[2]) for f in (l.split() for l in open(sys.argv[1])) if len(f) == 3])
sm = values([(f[3], f[4]) for f in (l.split() for l in open(sys.argv[2]))
             if len(f) == 5 and f[1] == 'IO' and f[2] == 'W'])
bad = 0
for i in range(max(len(om), len(sm))):
    a = om[i] if i < len(om) else None
    b = sm[i] if i < len(sm) else None
    if a != b:
        bad += 1
        if bad <= 40:
            print(f"value {i}: openMSX {a if a is None else f'{a:02X}'} sim {b if b is None else f'{b:02X}'}")
print(f"openMSX {len(om)} values, sim {len(sm)}, {bad} differ")
sys.exit(1 if bad or not om else 0)
