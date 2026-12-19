#!/usr/bin/env python3
"""Build a flash image for the MegaFlashROM SCC+ SD from a Nextor kernel.

    python3 tools/mkmfrsd.py kernel.rom out.rom [game.rom]

kernel.rom  Nextor-2.x.y.MegaFlashSDSCC.1-slot.ROM or ...2-slots.ROM from
            https://github.com/Konamiman/Nextor/releases (goes to the MegaSD
            part of the flash, 700000h)
game.rom    optional: starts from subslot 1 (flash address 10000h; Konami
            SCC mapper, the state after a reset)

The rest is blank, also the recovery menu in the first 16 KB, which is not
part of Nextor. Without an owner's own flash dump this is enough to use SD
cards.
"""
import sys

if len(sys.argv) < 3: sys.exit(__doc__)
flash = bytearray(b'\xFF' * 0x800000)
def put(path, at, limit):
    d = open(path, 'rb').read()
    if len(d) > limit: sys.exit(f'{path}: too big')
    flash[at:at + len(d)] = d
    return d
k = put(sys.argv[1], 0x700000, 0x100000)
if k[:2] != b'AB': sys.exit('not a kernel ROM (the Recovery version has a header of 512 bytes: use the other one)')
if len(sys.argv) > 3: put(sys.argv[3], 0x10000, 0x6F0000)
open(sys.argv[2], 'wb').write(flash[:0x700000 + len(k)])     # the core fills the rest with FF
