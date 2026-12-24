#!/usr/bin/env python3
"""Make an empty save library for the save manager (rtl/ssmgr.sv).

usage: python3 -I tools/mklib.py saves.lib [entries]

The file holds `entries` saves (default 128, at most 128): 32 sectors for
the header and the directory, then 514 sectors per save (33.7 MB for 128).
Copy it to the SD card (e.g. games/MSX-NMS8245/saves.lib) and mount it with
"Mount Save Library". An empty file of the right size works too: the save
manager offers to prepare it.
"""
import sys

if len(sys.argv) < 2:
    sys.exit(__doc__)
n = int(sys.argv[2]) if len(sys.argv) > 2 else 128
if not 1 <= n <= 128:
    sys.exit('entries: 1 to 128')
size = (32 + n * 514) * 512
with open(sys.argv[1], 'wb') as f:
    f.write(b'NMS8245 SAVE LIBRARY\x01'.ljust(512, b'\0'))
    f.truncate(size)
print('%s: %d saves, %d bytes' % (sys.argv[1], n, size))
