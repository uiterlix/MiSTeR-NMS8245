#!/usr/bin/env python3
"""Write a Z80 instruction test cartridge (32 KB plain ROM, original, free to use).

Its init routine (called by the BIOS at boot, interrupts off) runs nearly
every Z80 instruction (main, CB, ED, DD/FD incl. undocumented IXH/IXL forms,
DDCB/FDCB) once, each in its own test case:

    LD SP,F000 / AF = case value / CALL setup (other registers, then
    OUT (2Eh),A = start marker) / instruction / CALL log

log writes A, F, H, L, B, C, D, E, IXh, IXl, IYh, IYl, SPh, SPl to port 2Fh.
Comparing the I/O writes of two machines (tools/cmp_z80test.py) gives, per
instruction, any difference in the result (registers, all flag bits) and
in the time from the start marker to the first log write (the instruction's
T-states, the rest being the same code).

Left out: HALT, EI, RST (they leave the test), and LD A,R is run right
after LD R,A (R depends on the whole boot otherwise).

    python3 tools/mkz80test.py [--memptr] z80test.rom [cases.txt]

--memptr writes a second cartridge with only the MEMPTR cases (instructions
that set MEMPTR, each followed by BIT 0,(HL)); they do not fit in the first.
"""
import sys

MEMPTR_MODE = '--memptr' in sys.argv
ARGS = [a for a in sys.argv[1:] if a != '--memptr']

BASE = 0x4000
rom = bytearray(b'\xFF' * 0x8000)
pc = BASE
out = bytearray()

def emit(*bs):
    out.extend(bs)

def here():
    return BASE + len(out)

# --- header ------------------------------------------------------------------
emit(0x41, 0x42, 0x10, 0x40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)

# --- init: page 2 to this slot, test memory, shadow registers ------------------
# (addresses of setup/log/data are patched in after the cases are generated)
patch = {}
def emit16(v):
    emit(v & 0xFF, v >> 8)
def emit_ref(name):
    patch.setdefault(name, []).append(len(out))
    emit(0, 0)

emit(0xF3)                                  # DI
emit(0x31); emit16(0xF000)                  # LD SP,F000
emit(0xDB, 0xA8)                            # IN A,(A8)
emit(0xE6, 0xCF)                            # AND CF
emit(0x47)                                  # LD B,A
emit(0xDB, 0xA8)                            # IN A,(A8)
emit(0xE6, 0x0C)                            # AND 0C   (page 1 slot)
emit(0x87, 0x87)                            # ADD A,A ; ADD A,A -> page 2
emit(0xB0)                                  # OR B
emit(0xD3, 0xA8)                            # OUT (A8),A
emit(0x21); emit_ref('data')                # LD HL,data
emit(0x11); emit16(0xE000)                  # LD DE,E000
emit(0x01); emit16(0x0300)                  # LD BC,0300
emit(0xED, 0xB0)                            # LDIR (test memory E000-E2FF)
emit(0xD9)                                  # EXX
emit(0x01); emit16(0x1F2E)
emit(0x11); emit16(0x3D4C)
emit(0x21); emit16(0x5B6A)
emit(0xD9)                                  # EXX
emit(0x08)                                  # EX AF,AF'
emit(0x21); emit16(0x7988)
emit(0xE5, 0xF1)                            # PUSH HL / POP AF
emit(0x08)                                  # EX AF,AF'

# --- test cases ----------------------------------------------------------------
cases = []

def case(name, instr, af=0x5A00, pre=(), push_next=False, override=(), next_ref=None, post=()):
    """instr: list of bytes; next_ref: offsets in instr (relative) that get
    the address after the instruction (jump targets)."""
    if name.startswith('MEMPTR') != MEMPTR_MODE:
        return
    cases.append(name)
    emit(0x31); emit16(0xF000)              # LD SP,F000
    if push_next:
        # return address = after the instruction; patched below
        emit(0x21); pos_ret = len(out); emit16(0)
        emit(0xE5)                          # PUSH HL
    emit(0x21); emit16(af)                  # LD HL,af
    emit(0xE5, 0xF1)                        # PUSH HL / POP AF
    emit(0xCD); emit_ref('setup')           # CALL setup
    pos_ov = []
    for ov in override:                     # register overrides (after the marker)
        if ov == 'HL=next':
            emit(0x21); pos_ov.append(len(out)); emit16(0)
        elif ov == 'IX=next':
            emit(0xDD, 0x21); pos_ov.append(len(out)); emit16(0)
        elif ov == 'IY=next':
            emit(0xFD, 0x21); pos_ov.append(len(out)); emit16(0)
        else:
            emit(*ov)
    start = len(out)
    emit(*instr)
    nxt = here()
    for r in (next_ref or []):
        out[start + r] = nxt & 0xFF
        out[start + r + 1] = nxt >> 8
    for p in pos_ov:
        out[p] = nxt & 0xFF
        out[p + 1] = nxt >> 8
    if push_next:
        out[pos_ret] = nxt & 0xFF
        out[pos_ret + 1] = nxt >> 8
    emit(*post)
    emit(0xCD); emit_ref('log')             # CALL log

NN = 0xE030                                 # memory operand
SPNN = None                                 # address of a word F000 (for LD SP,(nn))
CC = [(0x00, 'nz'), (0x00, 'z')]

# main opcodes
IMM8 = {0x06, 0x0E, 0x16, 0x1E, 0x26, 0x2E, 0x36, 0x3E, 0xC6, 0xCE, 0xD6, 0xDE, 0xE6, 0xEE, 0xF6, 0xFE}
REL = {0x10, 0x18, 0x20, 0x28, 0x30, 0x38}
JPCALL = {0xC2, 0xC3, 0xC4, 0xCA, 0xCC, 0xCD, 0xD2, 0xD4, 0xDA, 0xDC, 0xE2, 0xE4, 0xEA, 0xEC, 0xF2, 0xF4, 0xFA, 0xFC}
NNMEM = {0x22, 0x2A, 0x32, 0x3A}
IMM16 = {0x01: 0xE010, 0x11: 0xE020, 0x21: 0xE000, 0x31: 0xF000}
RETS = {0xC0, 0xC8, 0xC9, 0xD0, 0xD8, 0xE0, 0xE8, 0xF0, 0xF8}
COND = {0x20, 0x28, 0x30, 0x38, 0xC0, 0xC2, 0xC4, 0xC8, 0xCA, 0xCC, 0xD0, 0xD2, 0xD4, 0xD8, 0xDA, 0xDC,
        0xE0, 0xE2, 0xE4, 0xE8, 0xEA, 0xEC, 0xF0, 0xF2, 0xF4, 0xF8, 0xFA, 0xFC}
SKIP = {0x76, 0xFB, 0xCB, 0xDD, 0xED, 0xFD} | {0xC7, 0xCF, 0xD7, 0xDF, 0xE7, 0xEF, 0xF7, 0xFF}
ALU = set(range(0x80, 0xC0)) | {0xC6, 0xCE, 0xD6, 0xDE, 0xE6, 0xEE, 0xF6, 0xFE, 0x27, 0x2F, 0x37, 0x3F,
                                 0x07, 0x0F, 0x17, 0x1F} | {0x04, 0x05, 0x0C, 0x0D, 0x14, 0x15, 0x1C, 0x1D,
                                 0x24, 0x25, 0x2C, 0x2D, 0x34, 0x35, 0x3C, 0x3D, 0x09, 0x19, 0x29, 0x39}

def main_instr(op, prefix=()):
    """bytes of a main instruction (with an optional DD/FD prefix), next-ref offsets,
    push_next, overrides"""
    p = list(prefix)
    idx = bool(prefix)
    hlmem = op in (0x34, 0x35, 0x36) or (0x40 <= op < 0x80 and (op & 7 == 6 or op & 0xF8 == 0x70)) \
        or (0x80 <= op < 0xC0 and op & 7 == 6)
    hlmem = hlmem and op != 0x76
    b = p + [op]
    if idx and hlmem:
        b.append(0x05)                      # (IX+5)
    nref, push, ov = [], False, []
    if op in IMM8:
        b.append(0x5C)
    elif op in REL:
        b.append(0x00)
    elif op in IMM16:
        b += [IMM16[op] & 0xFF, IMM16[op] >> 8]
    elif op in NNMEM:
        b += [NN & 0xFF, NN >> 8]
    elif op in JPCALL:
        nref.append(len(b)); b += [0, 0]
    elif op == 0xD3 or op == 0xDB:
        b.append(0x2C)
    if op in RETS:
        push = True
    if op == 0xE9:
        ov.append('IX=next' if prefix == (0xDD,) else 'IY=next' if prefix == (0xFD,) else 'HL=next')
    return b, nref, push, ov

def afs(op):
    if op in COND:
        return [0x5A00, 0x5AFF]
    if op == 0x27:                          # DAA
        return [0x9A00, 0x9A10, 0x0F02, 0x9913, 0x4A12, 0xFF03]
    if op in ALU:
        return [0x5A00, 0xA5FF, 0x8001]
    return [0x5A00]

for op in range(256):
    if op in SKIP:
        continue
    b, nref, push, ov = main_instr(op)
    for af in afs(op):
        case(f"{op:02X} AF={af:04X}", b, af=af, push_next=push, override=ov, next_ref=nref)

# CB
for op in range(256):
    case(f"CB {op:02X}", [0xCB, op], af=0x5A01)

# ED
ED_OPS = [o for o in range(0x40, 0x80)] + [0xA0, 0xA1, 0xA2, 0xA3, 0xA8, 0xA9, 0xAA, 0xAB,
          0xB0, 0xB1, 0xB2, 0xB3, 0xB8, 0xB9, 0xBA, 0xBB, 0x00, 0x3F, 0x80, 0xA4, 0xBC, 0xC0, 0xFF]
for op in ED_OPS:
    b = [0xED, op]
    push, ov, pre = False, [], []
    if op in (0x43, 0x4B, 0x53, 0x5B, 0x63, 0x6B, 0x73):
        b += [NN & 0xFF, NN >> 8]
    elif op == 0x7B:
        b += [0, 0]                         # patched: a word F000
    if op in (0x45, 0x4D, 0x55, 0x5D, 0x65, 0x6D, 0x75, 0x7D):
        push = True                         # RETN / RETI
    if op in (0xB0, 0xB1, 0xB8, 0xB9, 0xA0, 0xA1, 0xA8, 0xA9):
        ov.append((0x01, 0x03, 0x00))       # LD BC,0003
    if op in (0xB2, 0xB3, 0xBA, 0xBB, 0xA2, 0xA3, 0xAA, 0xAB):
        ov.append((0x01, 0x2C, 0x03))       # LD BC,032C
    if op == 0x5F:
        ov.append((0xED, 0x4F))             # LD R,A first
    for af in ([0x5A00, 0x80FF] if op in (0x44, 0x42, 0x4A, 0x52, 0x5A, 0x62, 0x6A, 0x72, 0x7A, 0x67, 0x6F,
                                         0xA1, 0xB1, 0xA9, 0xB9) else [0x5A00]):
        n0 = len(out)
        case(f"ED {op:02X} AF={af:04X}", b, af=af, push_next=push, override=ov)
        if op == 0x7B and not MEMPTR_MODE:
            patch.setdefault('spword', []).append(None)
            # find the operand: after the instruction bytes ED 7B
            i = out.index(bytes([0xED, 0x7B]), n0)
            patch['spword'].append(i + 2)

# DD / FD
for pfx in (0xDD, 0xFD):
    for op in range(256):
        if op in SKIP:
            continue
        b, nref, push, ov = main_instr(op, (pfx,))
        case(f"{pfx:02X} {op:02X}", b, af=0x5A00, push_next=push, override=ov, next_ref=nref)
    for op in range(256):
        case(f"{pfx:02X} CB 05 {op:02X}", [pfx, 0xCB, 0x05, op], af=0x5A01)

# MEMPTR: each instruction that sets it, then BIT 0,(HL), whose X/Y flags are
# MEMPTR bits 11 and 13 (two register sets, two values of A)
MP = [('LD A,(BC)', [0x0A]), ('LD A,(DE)', [0x1A]), ('LD (BC),A', [0x02]), ('LD (DE),A', [0x12]),
      ('LD A,(nn)', [0x3A, 0x30, 0xE0]), ('LD (nn),A', [0x32, 0x30, 0xE0]),
      ('LD HL,(nn)', [0x2A, 0x30, 0xE0]), ('LD (nn),HL', [0x22, 0x30, 0xE0]),
      ('LD BC,(nn)', [0xED, 0x4B, 0x30, 0xE0]), ('LD DE,(nn)', [0xED, 0x5B, 0x30, 0xE0]),
      ('LD (nn),BC', [0xED, 0x43, 0x30, 0xE0]), ('LD (nn),SP', [0xED, 0x73, 0x30, 0xE0]),
      ('LD IX,(nn)', [0xDD, 0x2A, 0x30, 0xE0]), ('LD (nn),IY', [0xFD, 0x22, 0x30, 0xE0]),
      ('JP nn', [0xC3, 0, 0], [1]), ('JP NZ,nn', [0xC2, 0, 0], [1]), ('JP Z,nn', [0xCA, 0, 0], [1]),
      ('CALL nn', [0xCD, 0, 0], [1]), ('CALL NZ,nn', [0xC4, 0, 0], [1]), ('CALL Z,nn', [0xCC, 0, 0], [1]),
      ('JR', [0x18, 0]), ('JR NZ', [0x20, 0]), ('JR Z', [0x28, 0]), ('DJNZ', [0x10, 0]),
      ('RET', [0xC9], None, True), ('RET NZ', [0xC0], None, True), ('RET Z', [0xC8], None, True),
      ('RETN', [0xED, 0x45], None, True), ('RETI', [0xED, 0x4D], None, True),
      ('EX (SP),HL', [0xE3]), ('EX (SP),IX', [0xDD, 0xE3]),
      ('ADD HL,BC', [0x09]), ('ADD HL,SP', [0x39]), ('ADD IX,DE', [0xDD, 0x19]), ('ADD IY,IY', [0xFD, 0x29]),
      ('ADC HL,BC', [0xED, 0x4A]), ('SBC HL,DE', [0xED, 0x52]),
      ('IN A,(n)', [0xDB, 0x2C]), ('OUT (n),A', [0xD3, 0x2C]),
      ('IN B,(C)', [0xED, 0x40]), ('IN F,(C)', [0xED, 0x70]), ('OUT (C),A', [0xED, 0x79]), ('OUT (C),0', [0xED, 0x71]),
      ('LDI', [0xED, 0xA0]), ('LDD', [0xED, 0xA8]), ('LDIR', [0xED, 0xB0]), ('LDDR', [0xED, 0xB8]),
      ('CPI', [0xED, 0xA1]), ('CPD', [0xED, 0xA9]), ('CPIR', [0xED, 0xB1]), ('CPDR', [0xED, 0xB9]),
      ('INI', [0xED, 0xA2]), ('IND', [0xED, 0xAA]), ('OUTI', [0xED, 0xA3]), ('OUTD', [0xED, 0xAB]),
      ('INIR', [0xED, 0xB2]), ('OTDR', [0xED, 0xBB]),
      ('RLD', [0xED, 0x6F]), ('RRD', [0xED, 0x67]),
      ('LD A,(IX+5)', [0xDD, 0x7E, 0x05]), ('LD (IY+5),A', [0xFD, 0x77, 0x05]),
      ('INC (IX-3)', [0xDD, 0x34, 0xFD]), ('LD (IX+5),n', [0xDD, 0x36, 0x05, 0x77]),
      ('BIT 0,(IX+5)', [0xDD, 0xCB, 0x05, 0x46]), ('SET 1,(IY-7)', [0xFD, 0xCB, 0xF9, 0xCE]),
      ('LD A,I', [0xED, 0x57]), ('NOP', [0x00])]
REGSETS = [('E0', []), ('08', [(0x01, 0x2C, 0x08), (0x11, 0x20, 0x28), (0x21, 0x00, 0x18),
                               (0xDD, 0x21, 0x00, 0x38), (0xFD, 0x21, 0x00, 0x2F)])]
for rs, rov in REGSETS:
    for m in MP:
        name, b = m[0], m[1]
        nref = m[2] if len(m) > 2 else None
        push = m[3] if len(m) > 3 else False
        ov = list(rov)
        if name in ('LDIR', 'LDDR', 'CPIR', 'CPDR'):
            ov.append((0x01, 0x03, 0x00))
        if name in ('INIR', 'OTDR'):
            ov.append((0x01, 0x2C, 0x03))
        for af in (0x5A00, 0xA5FF):
            case(f"MEMPTR {name} regs {rs} AF={af:04X}", list(b), af=af, push_next=push, override=ov,
                 next_ref=nref, post=(0xCB, 0x46))

# end: interrupts back on, return to the BIOS
emit(0x31); emit16(0xF000)
emit(0x3E, 0xFF, 0xD3, 0x2E)                # end marker
emit(0xFB, 0x18, 0xFE)                      # EI / JR $

# --- setup: registers (not AF), then the start marker -------------------------
setup = here()
emit(0x01); emit16(0xE02C)                  # BC: (BC) in RAM, C = port 2C
emit(0x11); emit16(0xE020)
emit(0x21); emit16(0xE000)
emit(0xDD, 0x21); emit16(0xE100)
emit(0xFD, 0x21); emit16(0xE200)
emit(0xD3, 0x2E)                            # OUT (2E),A  start marker
emit(0xC9)

# --- log: A F H L B C D E IXh IXl IYh IYl SPh SPl to port 2F -------------------
log = here()
emit(0xD3, 0x2F)                            # A (first write: end of the measured time)
emit(0xE5)                                  # PUSH HL
emit(0xF5, 0xE1)                            # PUSH AF / POP HL
emit(0x7D, 0xD3, 0x2F)                      # F
emit(0xE1)                                  # POP HL
emit(0x7C, 0xD3, 0x2F, 0x7D, 0xD3, 0x2F)    # H L
emit(0x78, 0xD3, 0x2F, 0x79, 0xD3, 0x2F)    # B C
emit(0x7A, 0xD3, 0x2F, 0x7B, 0xD3, 0x2F)    # D E
emit(0xDD, 0xE5, 0xE1)                      # PUSH IX / POP HL
emit(0x7C, 0xD3, 0x2F, 0x7D, 0xD3, 0x2F)
emit(0xFD, 0xE5, 0xE1)                      # PUSH IY / POP HL
emit(0x7C, 0xD3, 0x2F, 0x7D, 0xD3, 0x2F)
emit(0x21, 0, 0, 0x39)                      # LD HL,0 / ADD HL,SP
emit(0x7C, 0xD3, 0x2F, 0x7D, 0xD3, 0x2F)
emit(0xC9)

# --- data: test memory contents, the SP word ----------------------------------
spword = here()
emit16(0xF000)
data = here()
for i in range(0x300):
    emit((i * 37 + 11) & 0xFF)

for name, addr in (('setup', setup), ('log', log), ('data', data)):
    for p in patch.get(name, []):
        out[p] = addr & 0xFF
        out[p + 1] = addr >> 8
for p in patch.get('spword', []):
    if p is not None:
        out[p] = spword & 0xFF
        out[p + 1] = spword >> 8

if len(out) > len(rom):
    sys.exit(f"too big: {len(out)} bytes")
rom[:len(out)] = out
open(ARGS[0], 'wb').write(rom)
if len(ARGS) > 1:
    open(ARGS[1], 'w').write('\n'.join(cases) + '\n')
print(f"{len(cases)} cases, {len(out)} bytes")
