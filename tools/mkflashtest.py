#!/usr/bin/env python3
"""Write a flash cartridge test ROM (an original test program, free to use).

A 64 KB image for a 512 KB MegaFlashROM SCC (Konami SCC banks, AM29F040B).
At every boot it reads the chip's ID, finds the first blank byte in the last
64 KB sector, programs the next letter there and shows the letters: A after
the first boot, AB after the second (when the save file works). With 16
letters there, it erases the sector first.

    python3 tools/mkflashtest.py out.rom
openMSX:  -cart out.rom -romtype MegaFlashRomScc
Core:     Cartridge 1 mapper: MegaFlashROM SCC   (simulation: --cart1-type 62)
"""
import sys

class Asm:
    def __init__(s, org): s.org = org; s.b = bytearray(); s.lab = {}; s.fix = []
    def here(s): return s.org + len(s.b)
    def l(s, n): s.lab[n] = s.here()
    def db(s, *v): s.b += bytes(v)
    def w(s, v):
        if isinstance(v, str): s.fix.append((len(s.b), v, 'w')); v = 0
        s.b += bytes([v & 255, v >> 8])
    def op16(s, *a): s.db(*a[:-1]); s.w(a[-1])
    def jr(s, op, n): s.db(op, 0); s.fix.append((len(s.b) - 1, n, 'r'))
    def done(s):
        for at, n, k in s.fix:
            t = s.lab[n]
            if k == 'w': s.b[at] = t & 255; s.b[at + 1] = t >> 8
            else:
                d = t - (s.org + at + 1); assert -128 <= d < 128; s.b[at] = d & 255
        return bytes(s.b)

RAM = 0xC800                          # the flash routine runs in RAM
ID, LETTERS, ERASED = 0xD800, 0xD810, 0xD802

r = Asm(RAM)
def poke(a, v): r.db(0x3E, v); r.op16(0x32, a)            # LD A,v / LD (a),A
def cmd(c): poke(0x4555, 0xAA); poke(0x42AA, 0x55); poke(0x4555, c)
r.db(0xF3)                                               # DI
r.db(0xAF); r.op16(0x32, ERASED)
cmd(0x90)
r.op16(0x2A, 0x4000); r.op16(0x22, ID)                    # LD HL,(4000) / LD (ID),HL
poke(0x4000, 0xF0)
poke(0x7000, 0x38)                                        # last sector at 6000
r.op16(0x21, 0x6000); r.db(0x06, 16)                      # LD HL,6000 / LD B,16
r.l('find'); r.db(0x7E, 0x3C); r.jr(0x28, 'found')        # LD A,(HL) / INC A / JR Z
r.db(0x23); r.jr(0x10, 'find')                            # INC HL / DJNZ
cmd(0x80); poke(0x4555, 0xAA); poke(0x42AA, 0x55); poke(0x6000, 0x30)
r.l('era'); r.op16(0x3A, 0x6000); r.db(0x3C); r.jr(0x20, 'era')   # until it reads FF
r.db(0x3E, 1); r.op16(0x32, ERASED)
r.op16(0x21, 0x6000)
r.l('found')
cmd(0xA0)
r.db(0x7D, 0xC6, 0x41, 0x77, 0x47)                        # LD A,L / ADD A,'A' / LD (HL),A / LD B,A
r.l('prg'); r.db(0x7E, 0xB8); r.jr(0x20, 'prg')           # LD A,(HL) / CP B / JR NZ
r.op16(0x21, 0x6000); r.op16(0x11, LETTERS); r.op16(0x01, 16); r.db(0xED, 0xB0)
poke(0x7000, 0x01)
r.db(0xFB, 0xC9)                                          # EI / RET
code = r.done()

m = Asm(0x4010)
m.op16(0xCD, 0x006C)                                      # INITXT
m.op16(0x21, 'code'); m.op16(0x11, RAM); m.op16(0x01, len(code)); m.db(0xED, 0xB0)
m.op16(0xCD, RAM)
m.op16(0x21, 't1'); m.op16(0xCD, 'print')
m.op16(0x3A, ID); m.op16(0xCD, 'hex')
m.op16(0x3A, ID + 1); m.op16(0xCD, 'hex')
m.op16(0x21, 't2'); m.op16(0xCD, 'print')
m.op16(0x21, LETTERS); m.db(0x06, 16)
m.l('lp'); m.db(0x7E, 0xFE, 0xFF); m.jr(0x28, 'eol'); m.op16(0xCD, 0x00A2); m.db(0x23); m.jr(0x10, 'lp')
m.l('eol')
m.op16(0x3A, ERASED); m.db(0xB7); m.op16(0x21, 't3'); m.op16(0xC4, 'print')   # CALL NZ
m.l('stop'); m.jr(0x18, 'stop')
m.l('print'); m.db(0x7E, 0xB7, 0xC8); m.op16(0xCD, 0x00A2); m.db(0x23); m.jr(0x18, 'print')
m.l('hex'); m.db(0xF5, 0x0F, 0x0F, 0x0F, 0x0F); m.op16(0xCD, 'nib'); m.db(0xF1)
m.l('nib'); m.db(0xE6, 0x0F, 0xC6, 0x90, 0x27, 0xCE, 0x40, 0x27); m.op16(0xC3, 0x00A2)   # AND/DAA trick, JP CHPUT
m.l('t1'); m.b += b'FLASH CARTRIDGE TEST\r\n\r\nCHIP ID: \0'
m.l('t2'); m.b += b' (01A4 = AM29F040B)\r\nLETTERS: \0'
m.l('t3'); m.b += b'\r\nSECTOR ERASED FIRST\0'
m.l('code'); m.b += code

rom = bytearray(b'\xFF' * 0x10000)
rom[0:16] = bytes([0x41, 0x42, 0x10, 0x40] + [0] * 12)
main = m.done()
rom[0x10:0x10 + len(main)] = main
open(sys.argv[1], 'wb').write(rom)
