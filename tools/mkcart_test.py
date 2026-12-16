#!/usr/bin/env python3
"""Write a 128 KB ASCII8 test cartridge (an original test program, free to use).

Its init routine (called by the BIOS at boot) sets SCREEN 0, switches
block 3 into 6000-7FFF with LD (6800),A, prints the zero-terminated text found
there with CHPUT, switches block 5 into 8000-9FFF and prints that text too,
then loops forever. The ASCII8 register writes in block 0 make openMSX and
the core guess the mapper.

    python3 tools/mkcart_test.py out.rom
"""
import sys

rom = bytearray(b'\xFF' * 0x20000)
code = bytes([
    0x41, 0x42, 0x10, 0x40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,   # header, init = 4010
    0xCD, 0x6C, 0x00,            # 4010 CALL INITXT
    0x3E, 0x03,                  # 4013 LD A,3
    0x32, 0x00, 0x68,            # 4015 LD (6800),A   block 3 at 6000
    0x21, 0x00, 0x60,            # 4018 LD HL,6000
    0xCD, 0x30, 0x40,            # 401B CALL PRINT
    0x3E, 0x05,                  # 401E LD A,5
    0x32, 0x00, 0x70,            # 4020 LD (7000),A   block 5 at 8000
    0x21, 0x00, 0x80,            # 4023 LD HL,8000
    0xCD, 0x30, 0x40,            # 4026 CALL PRINT
    0xFB,                        # 4029 EI
    0x18, 0xFE,                  # 402A JR $
    0, 0, 0, 0,                  # 402C
    0x7E,                        # 4030 PRINT: LD A,(HL)
    0xB7,                        # 4031 OR A
    0xC8,                        # 4032 RET Z
    0xCD, 0xA2, 0x00,            # 4033 CALL CHPUT
    0x23,                        # 4036 INC HL
    0x18, 0xF7,                  # 4037 JR PRINT
])
rom[0:len(code)] = code
# more ASCII8 register writes (data, never executed) for the type guess
for k in range(6):
    rom[0x100 + 3 * k: 0x103 + 3 * k] = bytes([0x32, 0x00, 0x68])
msg3 = b'ASCII8 MEGAROM IN SLOT 1\r\nBLOCK 3 AT 6000H: OK\r\n\0'
msg5 = b'BLOCK 5 AT 8000H: OK\r\n\0'
rom[3 * 0x2000: 3 * 0x2000 + len(msg3)] = msg3
rom[5 * 0x2000: 5 * 0x2000 + len(msg5)] = msg5
for b in range(16):                 # each block starts with its number otherwise
    if b not in (0, 3, 5):
        rom[b * 0x2000] = b
open(sys.argv[1], 'wb').write(rom)
