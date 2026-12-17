#!/usr/bin/env python3
"""SRAM save test cartridge: a 32 KB ASCII8 ROM for mapper type
"ASCII8 8K SRAM" (the SRAM bit is 04h: four 8 KB ROM blocks).

At start-up it maps the SRAM at 8000h, prints the boot counter kept in SRAM
byte 0, increments it and prints the new value:

    SRAM SAVE TEST
    COUNT 00 -> 01

Run it, save the SRAM (OSD open with Autosave, or Save SRAM), reload the
cartridge: the counter goes up by one per run that was saved.

usage: mksramtest.py out.rom
"""
import sys

BASE = 0x4010
code = bytearray()
fix = {}

def here():
    return BASE + len(code)

def emit(*bs):
    code.extend(bs)

def w16(v):
    return (v & 0xFF, v >> 8)

CHPUT, INITXT = 0x00A2, 0x006C

emit(0xCD, *w16(INITXT))                         # CALL INITXT (screen 0)
emit(0xDB, 0xA8, 0xE6, 0xCF, 0xF6, 0x10, 0xD3, 0xA8)   # page 2 -> slot 1
emit(0x3E, 0x04, 0x32, 0x00, 0x70)               # LD (7000h),04h: SRAM at 8000h
emit(0x21); fix['msg1'] = len(code); emit(0, 0)  # LD HL,msg1
emit(0xCD); fix['puts1'] = len(code); emit(0, 0) # CALL puts
emit(0x3A, 0x00, 0x80)                           # LD A,(8000h)
emit(0xCD); fix['hex1'] = len(code); emit(0, 0)  # CALL hex
emit(0x21); fix['msg2'] = len(code); emit(0, 0)  # LD HL,msg2
emit(0xCD); fix['puts2'] = len(code); emit(0, 0) # CALL puts
emit(0x3A, 0x00, 0x80, 0x3C, 0x32, 0x00, 0x80)   # LD A,(8000h) / INC A / LD (8000h),A
emit(0x3A, 0x00, 0x80)                           # read it back
emit(0xCD); fix['hex2'] = len(code); emit(0, 0)  # CALL hex
emit(0xFB, 0x18, 0xFE)                           # EI / JR $

puts = here()
emit(0x7E, 0xB7, 0xC8, 0xCD, *w16(CHPUT), 0x23, 0x18, 0xF7)   # LD A,(HL) / OR A / RET Z / CALL CHPUT / INC HL / JR

hexr = here()
emit(0xF5, 0x0F, 0x0F, 0x0F, 0x0F)               # PUSH AF / RRCA x4
emit(0xCD); fix['nib'] = len(code); emit(0, 0)   # CALL nib
emit(0xF1)                                       # POP AF
nib = here()
emit(0xE6, 0x0F, 0xC6, 0x90, 0x27, 0xCE, 0x40, 0x27, 0xC3, *w16(CHPUT))

msg1 = here(); code.extend(b"SRAM SAVE TEST\r\n\r\nCOUNT \x00")
msg2 = here(); code.extend(b" -> \x00")

for k, v in (('msg1', msg1), ('puts1', puts), ('hex1', hexr), ('msg2', msg2),
             ('puts2', puts), ('hex2', hexr), ('nib', nib)):
    code[fix[k]:fix[k] + 2] = bytes(w16(v))

rom = bytearray(b'AB' + bytes(w16(BASE)) + bytes(12)) + code
rom += b'\xFF' * (0x8000 - len(rom))
open(sys.argv[1], 'wb').write(rom)
print(f"{len(code)} bytes of code")
