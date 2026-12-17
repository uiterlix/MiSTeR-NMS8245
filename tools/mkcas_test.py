#!/usr/bin/env python3
"""Write a .CAS test tape with an ASCII BASIC program (original, free to use).

Load it with RUN"CAS:" (or LOAD"CAS:",R).

    python3 tools/mkcas_test.py out.cas
"""
import sys

CAS_HEADER = bytes([0x1F, 0xA6, 0xDE, 0xBA, 0xCC, 0x13, 0x7D, 0x74])
program = (b'10 PRINT "LOADED FROM TAPE"\r\n'
           b'20 FOR I=1 TO 3:PRINT I*111:NEXT\r\n'
           b'30 PRINT "CAS PLAYER OK"\r\n')

cas = bytearray()
cas += CAS_HEADER + b'\xEA' * 10 + b'TEST  '          # ASCII file, name TEST
data = program + b'\x1A'                              # end of file
data += b'\x1A' * ((-len(data)) % 256)               # whole blocks of 256
for i in range(0, len(data), 256):
    cas += CAS_HEADER + data[i:i + 256]
open(sys.argv[1], 'wb').write(cas)
