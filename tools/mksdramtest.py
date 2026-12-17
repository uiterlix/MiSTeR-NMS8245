#!/usr/bin/env python3
"""SDRAM read test cartridge (plain 16 KB ROM at 4000h).

The cartridge image lives in the MiSTer's SDRAM. This test copies its loop to
RAM at C000h, then keeps summing its own 16 KB (4000-7FFF) and shows:

    SDRAM READ TEST
    EXPECT xxxx       the sum of the image, computed by this script
    SUM    xxxx       the sum of the last pass
    PASS   xxxx       passes done
    BAD    xxxx       passes whose sum differed from EXPECT

so flaky SDRAM reads show up as BAD > 0, and a wrong but stable read as
SUM != EXPECT with BAD = PASS.

usage: mksdramtest.py out.rom
"""
import sys

CHPUT, INITXT, POSIT = 0x00A2, 0x006C, 0x00C6
RAM = 0xC000
code = bytearray()
fix = []

def here():
    return RAM + len(code)

def emit(*bs):
    code.extend(bs)

def w16(v):
    return (v & 0xFF, v >> 8)

def call(label):
    emit(0xCD); fix.append((len(code), label)); emit(0, 0)

def ld_hl(label):
    emit(0x21); fix.append((len(code), label)); emit(0, 0)

labels = {}
VARS = 0xD000          # PASS (2), BAD (2), SUM (2)

# --- runs at C000h -------------------------------------------------------------
emit(0xCD, *w16(INITXT))
emit(0x21, 0, 0, 0x22, *w16(VARS), 0x22, *w16(VARS + 2))      # PASS = BAD = 0
labels['loop'] = here()
# sum 4000-7FFF into DE
emit(0x21, 0x00, 0x40, 0x11, 0x00, 0x00, 0x01, 0x00, 0x40)  # LD HL,4000h / LD DE,0 / LD BC,4000h
labels['sum'] = here()
emit(0x7E, 0x83, 0x5F, 0x30, 0x01, 0x14)                     # LD A,(HL) / ADD A,E / LD E,A / JR NC,+1 / INC D
emit(0x23, 0x0B, 0x78, 0xB1, 0x20, 0xF4)                     # INC HL / DEC BC / LD A,B / OR C / JR NZ,sum
emit(0xED, 0x53, *w16(VARS + 4))                             # LD (SUM),DE
emit(0x2A, *w16(VARS), 0x23, 0x22, *w16(VARS))               # PASS++
emit(0x21); fix.append((len(code), 'expect')); emit(0, 0)    # LD HL,EXPECT (patched)
emit(0xB7, 0xED, 0x52)                                       # OR A / SBC HL,DE
emit(0x28, 0x07)                                             # JR Z,ok
emit(0x2A, *w16(VARS + 2), 0x23, 0x22, *w16(VARS + 2))       # BAD++
labels['ok'] = here()
# print
emit(0x26, 1, 0x2E, 1, 0xCD, *w16(POSIT))                    # cursor to 1,1
ld_hl('msg'); call('puts')
emit(0x21); fix.append((len(code), 'expect')); emit(0, 0)
call('hex16')
ld_hl('msg_sum'); call('puts')
emit(0x2A, *w16(VARS + 4)); call('hex16')
ld_hl('msg_pass'); call('puts')
emit(0x2A, *w16(VARS)); call('hex16')
ld_hl('msg_bad'); call('puts')
emit(0x2A, *w16(VARS + 2)); call('hex16')
emit(0xC3); fix.append((len(code), 'loop')); emit(0, 0)

labels['puts'] = here()
emit(0x7E, 0xB7, 0xC8, 0xCD, *w16(CHPUT), 0x23, 0x18, 0xF7)
labels['hex16'] = here()                                     # print HL
emit(0x7C); call('hex8'); emit(0x7D)                         # LD A,H / CALL hex8 / LD A,L (falls into hex8)
labels['hex8'] = here()
emit(0xF5, 0x0F, 0x0F, 0x0F, 0x0F); call('nib'); emit(0xF1)
labels['nib'] = here()
emit(0xE6, 0x0F, 0xC6, 0x90, 0x27, 0xCE, 0x40, 0x27, 0xC3, *w16(CHPUT))
labels['msg'] = here();      code.extend(b"SDRAM READ TEST\r\n\r\nEXPECT \x00")
labels['msg_sum'] = here();  code.extend(b"\r\nSUM    \x00")
labels['msg_pass'] = here(); code.extend(b"\r\nPASS   \x00")
labels['msg_bad'] = here();  code.extend(b"\r\nBAD    \x00")

# --- the ROM: header, copy loop, the code above, padding with a pattern ---
LOADER_LEN = 19
start = 0x4010 + LOADER_LEN
loader = bytearray([0xF3, 0x31, 0x00, 0xF0,                  # DI / LD SP,F000h
                    0x21, *w16(start), 0x11, *w16(RAM), 0x01, *w16(len(code)),
                    0xED, 0xB0, 0xFB, 0xC3, *w16(RAM)])      # LDIR / EI / JP C000h
assert len(loader) == LOADER_LEN

for pos, lab in fix:
    if lab != 'expect':
        code[pos:pos + 2] = bytes(w16(labels[lab]))
exp_pos = [0x10 + LOADER_LEN + pos for pos, lab in fix if lab == 'expect']

def build(seed):
    rom = bytearray(b'AB' + bytes(w16(0x4010)) + bytes(12)) + loader + code
    rom += bytes((i * 37 + (i >> 8) + seed) & 0xFF for i in range(len(rom), 0x4000))
    return rom

# EXPECT is stored twice inside the summed image: find a padding for which
# writing the sum into those bytes leaves the sum unchanged
for seed in range(256):
    rom = build(seed)
    for _ in range(50):
        s16 = sum(rom) & 0xFFFF
        for p in exp_pos: rom[p:p + 2] = bytes(w16(s16))
        if sum(rom) & 0xFFFF == s16: break
    if sum(rom) & 0xFFFF == int.from_bytes(rom[exp_pos[0]:exp_pos[0] + 2], 'little'):
        break
else:
    sys.exit("no fixed point for EXPECT")
open(sys.argv[1], 'wb').write(rom)
print(f"expect {sum(rom) & 0xFFFF:04X}, {len(code)} bytes of code")
