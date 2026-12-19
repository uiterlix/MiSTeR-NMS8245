#!/usr/bin/env python3
"""Write an SD card image: an MBR with one FAT16 partition (Nextor, PCs).

    python3 tools/mksdimg.py out.vhd <size in MB, 8-2000> [files...]

The files go to the root directory (8.3 names).
"""
import os, struct, sys

if len(sys.argv) < 3: sys.exit(__doc__)
out, mb, files = sys.argv[1], int(sys.argv[2]), sys.argv[3:]
total = mb * 2048
start = 2048
n = min(total - start, 4194303)
spc = 1
while (n // spc) > 65000: spc *= 2
if n // spc < 4300: sys.exit('too small for FAT16')
root = 512
fatsz = (n // spc + 2 + 255) // 256
data0 = 1 + 2 * fatsz + root // 16
clusters = (n - data0) // spc

mbr = bytearray(512)
mbr[446:462] = struct.pack('<B3sB3sII', 0x80, b'\xFE\xFF\xFF', 6 if n >= 65536 else 4, b'\xFE\xFF\xFF', start, n)
mbr[510:] = b'\x55\xAA'
bs = bytearray(512)
bs[0:3] = b'\xEB\x3C\x90'
bs[3:11] = b'MSDOS5.0'
struct.pack_into('<HBHBHHBHHHII', bs, 11, 512, spc, 1, 2, root, n if n < 65536 else 0, 0xF8, fatsz, 63, 255, start,
                 n if n >= 65536 else 0)
struct.pack_into('<BBBI11s8s', bs, 36, 0x80, 0, 0x29, 0x12345678, b'NMS8245    ', b'FAT16   ')
bs[510:] = b'\x55\xAA'

fat = [0xFFF8, 0xFFFF]
dirs = bytearray()
data = bytearray()
for f in files:
    d = open(f, 'rb').read()
    name, _, ext = os.path.basename(f).upper().partition('.')
    if len(name) > 8 or len(ext) > 3: sys.exit(f'{f}: not an 8.3 name')
    c = (len(d) + spc * 512 - 1) // (spc * 512)
    first = len(fat) if c else 0
    for i in range(c): fat.append(len(fat) + 1 if i < c - 1 else 0xFFFF)
    data += d + bytes(c * spc * 512 - len(d))
    dirs += struct.pack('<8s3sB10sHHHI', name.ljust(8).encode(), ext.ljust(3).encode(), 0x20, b'\0' * 10,
                        0, (2026 - 1980) << 9 | 12 << 5 | 19, first, len(d))
if len(fat) - 2 > clusters or len(files) > root: sys.exit('files do not fit')
fb = struct.pack(f'<{len(fat)}H', *fat).ljust(fatsz * 512, b'\0')
with open(out, 'wb') as o:
    o.write(mbr); o.seek(start * 512)
    o.write(bs + fb + fb + dirs.ljust(root * 32, b'\0') + data)
    o.truncate(total * 512)
