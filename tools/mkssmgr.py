#!/usr/bin/env python3
"""Assemble the save manager (rtl/ssmgr/ssmgr.asm) into rtl/ssmgr/ssmgr.hex
(8 KB, one byte per line, for $readmemh in rtl/ssmgr.sv).

usage: python3 -I tools/mkssmgr.py
"""
import os, subprocess, sys, tempfile

root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
src = os.path.join(root, 'rtl', 'ssmgr', 'ssmgr.asm')
with tempfile.TemporaryDirectory() as d:
    out = os.path.join(d, 'ssmgr.bin')
    subprocess.run([sys.executable, '-I', os.path.join(root, 'tools', 'z80asm.py'), src, out,
                    os.path.join(d, 'ssmgr.sym')], check=True)
    data = open(out, 'rb').read()
if len(data) > 8192:
    sys.exit('the save manager is %d bytes, 8192 fit' % len(data))
data += b'\xff' * (8192 - len(data))
with open(os.path.join(root, 'rtl', 'ssmgr', 'ssmgr.hex'), 'w') as f:
    f.write(''.join('%02X\n' % b for b in data))
print('rtl/ssmgr/ssmgr.hex: %d bytes of code' % len(data.rstrip(b'\xff')))
