#!/usr/bin/env python3
"""Compare a simulator frame (frames/frame_NNNN.png, 2 pixels per dot, one row
per line) with an openMSX screenshot taken with 'screenshot -raw' (320x240,
one pixel per dot). Both are aligned on the first pixel of the colour given
by --anchor (default: the top-left white pixel), then the 256x212 display
area is compared. Usage: cmp_openmsx.py sim.png openmsx.png [--rows 212]

--double: the openMSX screenshot was taken with 'screenshot -raw -doublesize'
(640x480: 2 pixels per dot, 2 rows per line); the comparison is then done
at 512 pixels per line, so the 512-wide modes (G5, G6, TEXT2) are compared
in full."""
import sys, zlib, struct

def read_png(path):
    data = open(path, 'rb').read()
    assert data[:8] == b'\x89PNG\r\n\x1a\n', path
    pos, idat, w, h, ct = 8, b'', 0, 0, 0
    while pos < len(data):
        n, = struct.unpack('>I', data[pos:pos+4]); typ = data[pos+4:pos+8]
        body = data[pos+8:pos+8+n]; pos += 12 + n
        if typ == b'IHDR':
            w, h, bd, ct = struct.unpack('>IIBB', body[:10]); assert bd == 8
        elif typ == b'IDAT':
            idat += body
    bpp = {2: 3, 6: 4}[ct]
    raw = zlib.decompress(idat); stride = w * bpp
    rows, prev, i = [], bytearray(stride), 0
    for _ in range(h):
        f = raw[i]; line = bytearray(raw[i+1:i+1+stride]); i += 1 + stride
        for x in range(stride):
            a = line[x-bpp] if x >= bpp else 0; b = prev[x]; c = prev[x-bpp] if x >= bpp else 0
            if f == 1: line[x] = (line[x] + a) & 255
            elif f == 2: line[x] = (line[x] + b) & 255
            elif f == 3: line[x] = (line[x] + (a + b) // 2) & 255
            elif f == 4:
                p = a + b - c; pa, pb, pc = abs(p-a), abs(p-b), abs(p-c)
                line[x] = (line[x] + (a if pa <= pb and pa <= pc else b if pb <= pc else c)) & 255
        rows.append([tuple(line[x*bpp:x*bpp+3]) for x in range(w)]); prev = line
    return w, h, rows

def first_white(rows, step):
    for y, r in enumerate(rows):
        for x in range(0, len(r), step):
            if min(r[x]) > 200: return x, y
    raise SystemExit('no white pixel')

sim, ref = sys.argv[1], sys.argv[2]
nrows = int(sys.argv[sys.argv.index('--rows')+1]) if '--rows' in sys.argv else 212
_, _, a = read_png(sim); _, _, b = read_png(ref)
if '--double' in sys.argv:
    b = b[0::2]
    ax, ay = first_white(a, 1); bx, by = first_white(b, 1)
    diff = 0; first = None
    for y in range(-by, nrows - by):
        for x in range(-bx, 512 - bx):
            if not (0 <= ay+y < len(a) and 0 <= ax+x < len(a[0]) and 0 <= by+y < len(b) and 0 <= bx+x < len(b[0])):
                continue
            pa, pb = a[ay+y][ax+x], b[by+y][bx+x]
            if max(abs(pa[i]-pb[i]) for i in range(3)) > 24:
                diff += 1
                if first is None: first = (x+bx, y+by, pa, pb)
    print(f'anchor sim {ax},{ay} openMSX {bx},{by}; differing pixels: {diff}' + (f', first at {first}' if first else ''))
    sys.exit(1 if diff else 0)
ax, ay = first_white(a, 2); bx, by = first_white(b, 1)
diff = 0; first = None
for y in range(-by, nrows - by):
    for x in range(-bx, 256 - bx):
        if not (0 <= ay+y < len(a) and 0 <= ax+2*x < len(a[0]) and 0 <= by+y < len(b) and 0 <= bx+x < len(b[0])):
            continue
        pa, pb = a[ay+y][ax+2*x], b[by+y][bx+x]
        if max(abs(pa[i]-pb[i]) for i in range(3)) > 24:
            diff += 1
            if first is None: first = (x+bx, y+by, pa, pb)
print(f'anchor sim {ax//2},{ay} openMSX {bx},{by}; differing pixels: {diff}' + (f', first at {first}' if first else ''))
sys.exit(1 if diff else 0)
