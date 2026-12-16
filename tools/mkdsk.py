#!/usr/bin/env python3
"""Make a 720 KB MSX disk image (FAT12, 2 sides, 9 sectors/track) with the
given files in the root directory. The boot sector's boot routine is a RET,
so the machine starts Disk BASIC (which runs AUTOEXEC.BAS if present).

Usage: mkdsk.py out.dsk [FILE=path | FILE=@text] ...
  NAME=@text   the file's content is the text, lines ending in CR LF and a
               final ^Z (an ASCII BASIC program)"""
import sys, struct

SECTORS, SPC, RESERVED, FATS, ROOT_ENTRIES, FAT_SECTORS = 1440, 2, 1, 2, 112, 3
img = bytearray(SECTORS * 512)

boot = bytearray(512)
boot[0:3] = b'\xEB\xFE\x90'
boot[3:11] = b'NMS8245 '
struct.pack_into('<HBHBHHBHHHH', boot, 11, 512, SPC, RESERVED, FATS, ROOT_ENTRIES,
                 SECTORS, 0xF9, FAT_SECTORS, 9, 2, 0)
boot[0x1E] = 0xC9                       # boot routine: RET
img[0:512] = boot

fat = bytearray(FAT_SECTORS * 512)
def set_fat(n, v):
    o = n * 3 // 2
    if n & 1: fat[o] = (fat[o] & 0x0F) | ((v << 4) & 0xF0); fat[o+1] = v >> 4
    else:     fat[o] = v & 0xFF; fat[o+1] = (fat[o+1] & 0xF0) | (v >> 8)
set_fat(0, 0xFF9); set_fat(1, 0xFFF)

root_start = RESERVED + FATS * FAT_SECTORS
data_start = root_start + ROOT_ENTRIES * 32 // 512
cluster = 2
root = bytearray(ROOT_ENTRIES * 32)
for i, spec in enumerate(sys.argv[2:]):
    name, src = spec.split('=', 1)
    if src.startswith('@'):
        body = (src[1:].replace('\\n', '\n').replace('\n', '\r\n') + '\x1a').encode('ascii')
    else:
        body = open(src, 'rb').read()
    base, _, ext = name.upper().partition('.')
    n = max(1, -(-len(body) // (SPC * 512)))
    first = cluster
    for c in range(first, first + n):
        set_fat(c, 0xFFF if c == first + n - 1 else c + 1)
        off = (data_start + (c - 2) * SPC) * 512
        chunk = body[(c - first) * SPC * 512:(c - first + 1) * SPC * 512]
        img[off:off + len(chunk)] = chunk
    cluster += n
    entry = base.ljust(8).encode() + ext.ljust(3).encode() + bytes([0x20]) + bytes(10)
    entry += struct.pack('<HHHI', 0, 0x5A21, first, len(body))   # 1 Jan 2025
    root[i*32:(i+1)*32] = entry

for k in range(FATS):
    o = (RESERVED + k * FAT_SECTORS) * 512
    img[o:o + len(fat)] = fat
img[root_start * 512:root_start * 512 + len(root)] = root
open(sys.argv[1], 'wb').write(img)
