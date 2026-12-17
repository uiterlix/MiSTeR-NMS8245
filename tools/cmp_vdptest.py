#!/usr/bin/env python3
"""Compare the screens of a test cartridge run (tools/mkvdptest.py) in the
boot simulation with openMSX screenshots.

    tools/cmp_vdptest.py <sim stdout> <sim marks> <openMSX shot dir> [delay]

sim stdout: tb_boot's output with --every 1 (one line per frame with its
clock); sim marks: tb_boot --marks; openMSX shot dir: from
tools/openmsx_shots.tcl (shot_XX.png taken 'delay' seconds after marker XX,
default 0.55). For each marker the simulation frame that ends first after
the same delay is compared with tools/cmp_openmsx.py --double.
"""
import os, re, subprocess, sys

CLK = 21477270
log, marks, shots = sys.argv[1:4]
delay = float(sys.argv[4]) if len(sys.argv) > 4 else 0.55
frames = []
for l in open(log):
    m = re.search(r'clock (\d+)\s+-> (\S+)', l)
    if m:
        frames.append((int(m.group(1)), m.group(2)))
cmp = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'cmp_openmsx.py')
bad = 0
for l in open(marks):
    clk, mk = l.split()
    shot = os.path.join(shots, f'shot_{mk}.png')
    if not os.path.exists(shot):
        continue
    t = int(clk) + int(delay * CLK)
    fr = next((f for c, f in frames if c >= t), None)
    if fr is None:
        print(f'{mk}: the simulation stopped before {t / CLK:.2f} s')
        bad += 1
        continue
    r = subprocess.run([sys.executable, '-I', cmp, fr, shot, '--double'], capture_output=True, text=True)
    print(f'{mk}: {os.path.basename(fr)}: {(r.stdout + r.stderr).strip()}')
    bad += r.returncode != 0
print('all screens match' if not bad else f'{bad} screen(s) differ')
sys.exit(1 if bad else 0)
