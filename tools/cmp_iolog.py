#!/usr/bin/env python3
"""Compare the I/O writes of the boot simulation with openMSX's.

    tools/cmp_iolog.py <openMSX log (tools/openmsx_iolog.tcl)> <sim trace (tb_boot --trace)>

Both sequences are aligned on their first write. VDP status register
selects (00/02 then 8F on port 99, the polling loops) are left out, so a
command that takes a little longer only shifts the time. Prints how many
writes match and every point where the time offset jumps.

openMSX logs the start of the writing instruction, the simulation the
I/O cycle: an OUT (n),A writes 9 T-states after its start, OUT (C),r,
OUTI/OTIR 11 T-states, so with the first write being an OUT (n),A those
show up 2 T-states (0.56 us) late in the comparison.
"""
import sys

# simulation clocks to openMSX time at openMSX's master clock: for runs that
# use the disk drive or the RTC (real time), build the simulation with
# make boot CLK_HZ=21477270 (the NMS 8245 itself has 21.328125 MHz)
CLK_MHZ = 21.47727

def strip(seq):
    out, i = [], 0
    while i < len(seq):
        if (i + 1 < len(seq) and seq[i][1] == '99' and seq[i + 1][1] == '99'
                and seq[i + 1][2] == '8F' and seq[i][2] in ('00', '02')):
            i += 2
            continue
        out.append(seq[i])
        i += 1
    return out

om = [l.split() for l in open(sys.argv[1]) if l.strip()]
om = strip([(float(t) * 1e6, p, v) for t, p, v in om])
sm = []
for l in open(sys.argv[2]):
    f = l.split()
    if len(f) == 5 and f[1] == 'IO' and f[2] == 'W':
        sm.append((int(f[0]), f[3], f[4]))
c0 = sm[0][0]
sm = strip([((c - c0) / CLK_MHZ, p, v) for c, p, v in sm])
t0 = om[0][0]

n = min(len(om), len(sm))
prev, mis = 0.0, None
for i in range(n):
    if (om[i][1], om[i][2]) != (sm[i][1], sm[i][2]):
        mis = i
        break
    d = sm[i][0] + t0 - om[i][0]
    if abs(d - prev) > 0.3:
        print(f"  #{i} at {om[i][0] / 1e6:.6f} s: offset {prev:+.2f} -> {d:+.2f} us (port {om[i][1]} {om[i][2]})")
    prev = d
print(f"{mis if mis is not None else n} writes match (openMSX {len(om)}, simulation {len(sm)})")
if mis is not None:
    print(f"first difference at #{mis}, {om[mis][0] / 1e6:.6f} s:")
    for k in range(max(0, mis - 3), min(n, mis + 4)):
        print(f"  openMSX {om[k][1]} {om[k][2]}   simulation {sm[k][1]} {sm[k][2]}")
