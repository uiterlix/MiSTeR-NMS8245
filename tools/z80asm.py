#!/usr/bin/env python3
"""A small two-pass Z80 assembler, just enough for this project.

usage: z80asm.py main.asm out.bin [out.sym]
Labels start in column 0 and end with ':'; '.name' labels are local to the last
normal label. Directives: org equ db dw ds incbin include.
"""
import os, re, sys

R8 = {'b':0,'c':1,'d':2,'e':3,'h':4,'l':5,'(hl)':6,'a':7}
R16 = {'bc':0,'de':1,'hl':2,'sp':3}
R16P = {'bc':0,'de':1,'hl':2,'af':3}
CC = {'nz':0,'z':1,'nc':2,'c':3,'po':4,'pe':5,'p':6,'m':7}
ALU = {'add':0,'adc':1,'sub':2,'sbc':3,'and':4,'xor':5,'or':6,'cp':7}
ROT = {'rlc':0,'rrc':1,'rl':2,'rr':3,'sla':4,'sra':5,'srl':7}
PLAIN = {'nop':[0],'rlca':[7],'rrca':[15],'rla':[0x17],'rra':[0x1f],'daa':[0x27],'cpl':[0x2f],
         'scf':[0x37],'ccf':[0x3f],'halt':[0x76],'exx':[0xd9],'di':[0xf3],'ei':[0xfb],'neg':[0xed,0x44],
         'reti':[0xed,0x4d],'retn':[0xed,0x45],'ldi':[0xed,0xa0],'ldir':[0xed,0xb0],'ldd':[0xed,0xa8],
         'lddr':[0xed,0xb8],'cpi':[0xed,0xa1],'cpir':[0xed,0xb1],'outi':[0xed,0xa3],'otir':[0xed,0xb3],
         'rrd':[0xed,0x67],'rld':[0xed,0x6f],'ini':[0xed,0xa2],'inir':[0xed,0xb2],'ind':[0xed,0xaa],
         'indr':[0xed,0xba],'outd':[0xed,0xab],'otdr':[0xed,0xbb],'cpd':[0xed,0xa9],'cpdr':[0xed,0xb9],
         }


class Error(Exception):
    pass


def split(s, sep=','):
    out, cur, q, depth = [], '', None, 0
    for ch in s:
        if q:
            cur += ch
            if ch == q: q = None
        elif ch in '"\'':
            q = ch; cur += ch
        elif ch == sep and depth == 0:
            out.append(cur.strip()); cur = ''
        else:
            depth += (ch == '(') - (ch == ')')
            cur += ch
    if cur.strip(): out.append(cur.strip())
    return out


def uncomment(s):
    q = None
    for i, ch in enumerate(s):
        if q:
            if ch == q: q = None
        elif ch in '"\'' and s[max(0, i-2):i].lower() != 'af': q = ch
        elif ch == ';': return s[:i]
    return s


class Asm:
    def __init__(self):
        self.sym, self.lines = {}, []

    def load(self, path):
        for n, l in enumerate(open(path), 1):
            t = uncomment(l.rstrip())
            m = re.match(r'\s+include\s+"(.+)"', t)
            if m: self.load(os.path.join(os.path.dirname(path), m.group(1)))
            elif t.strip(): self.lines.append((path, n, t))

    def val(self, e):
        e = e.strip()
        if re.fullmatch(r'"."', e): return ord(e[1])
        e = re.sub(r'\b([0-9][0-9a-fA-F]*)[hH]\b', lambda m: str(int(m.group(1), 16)), e)
        e = re.sub(r'\$', str(self.pc), e)
        def name(m):
            k = m.group(0)
            if k.startswith('.'): k = self.scope+k
            if k in self.sym: return str(self.sym[k])
            if self.last: raise Error('unknown symbol '+k)
            self.unknown = True
            return str(self.pc)
        e = re.sub(r'(?<![\w.])\.?[A-Za-z_]\w*(?:\.\w+)?', name, e).replace('/', '//')
        v = eval(e, {'__builtins__': {}})
        if not isinstance(v, int): raise Error('not a whole number (labels cannot start with a digit): '+e)
        return v

    def byte(self, e):
        v = self.val(e)
        if self.last and not -128 <= v <= 255: raise Error('byte out of range: %s = %d' % (e, v))
        return v & 255

    def word(self, e):
        v = self.val(e) & 0xffff
        return [v & 255, v >> 8]

    def rel(self, e):
        d = self.val(e)-(self.pc+2)
        if self.last and not -128 <= d <= 127: raise Error('jump too far: '+e)
        return d & 255

    def indexed(self, op, a):
        """IX: as the same instruction with HL, after DDh, with the distance."""
        m = next((re.fullmatch(r'\(\s*ix\s*([+-].+)?\)', x, re.I) for x in a if re.match(r'\(\s*ix', x, re.I)), None)
        b = ['(hl)' if re.match(r'\(\s*ix', x, re.I) else 'hl' if x.lower() == 'ix' else x for x in a]
        c = self.encode(op, b)
        if m:
            d = self.val('0'+(m.group(1) or '+0'))
            if self.last and not -128 <= d <= 127: raise Error('too far from ix')
            c = [c[0], d & 255]+c[1:]
        return [0xdd]+c

    def encode(self, op, a):
        if any(re.match(r'\(?\s*ix\b', x, re.I) for x in a): return self.indexed(op, a)
        l = [x.lower() for x in a]
        n = len(a)
        mem = lambda i: l[i].startswith('(') and l[i].endswith(')')
        if op in PLAIN and n == 0: return PLAIN[op]
        if op == 'im': return [0xed, {0:0x46,1:0x56,2:0x5e}[int(a[0])]]
        if op == 'ex':
            return {('de','hl'):[0xeb], ('af',"af'"):[8], ('(sp)','hl'):[0xe3]}[tuple(l)]
        if op == 'ld':
            d, s = l
            if (d, s) == ('a', 'r'): return [0xed, 0x5f]
            if (d, s) == ('r', 'a'): return [0xed, 0x4f]
            if d in R8 and s in R8 and not (d == s == '(hl)'): return [0x40 | R8[d] << 3 | R8[s]]
            if d == 'a' and s in ('(bc)', '(de)'): return [0x0a if s == '(bc)' else 0x1a]
            if s == 'a' and d in ('(bc)', '(de)'): return [0x02 if d == '(bc)' else 0x12]
            if d == 'sp' and s == 'hl': return [0xf9]
            if d == 'a' and mem(1): return [0x3a]+self.word(a[1])
            if s == 'a' and mem(0): return [0x32]+self.word(a[0])
            if d == 'hl' and mem(1): return [0x2a]+self.word(a[1])
            if s == 'hl' and mem(0): return [0x22]+self.word(a[0])
            if d in R16 and mem(1): return [0xed, 0x4b | R16[d] << 4]+self.word(a[1])
            if s in R16 and mem(0): return [0xed, 0x43 | R16[s] << 4]+self.word(a[0])
            if d in R8 and not mem(1): return [6 | R8[d] << 3, self.byte(a[1])]
            if d in R16: return [1 | R16[d] << 4]+self.word(a[1])
        if op in ('inc', 'dec') and n == 1:
            k = op == 'dec'
            if l[0] in R8: return [4+k | R8[l[0]] << 3]
            if l[0] in R16: return [(0x0b if k else 3) | R16[l[0]] << 4]
        if op in ALU:
            if n == 2 and l[0] == 'hl' and l[1] in R16:
                r = R16[l[1]] << 4
                return {'add':[9 | r], 'adc':[0xed, 0x4a | r], 'sbc':[0xed, 0x42 | r]}[op]
            if n == 2 and l[0] == 'a': a, l = a[1:], l[1:]
            if len(a) == 1:
                if l[0] in R8: return [0x80 | ALU[op] << 3 | R8[l[0]]]
                return [0xc6 | ALU[op] << 3, self.byte(a[0])]
        if op in ROT: return [0xcb, ROT[op] << 3 | R8[l[0]]]
        if op in ('bit', 'res', 'set'):
            return [0xcb, {'bit':0x40,'res':0x80,'set':0xc0}[op] | self.val(a[0]) << 3 | R8[l[1]]]
        if op in ('push', 'pop'): return [(0xc5 if op == 'push' else 0xc1) | R16P[l[0]] << 4]
        if op == 'jp':
            if l[0] == '(hl)': return [0xe9]
            return [0xc3]+self.word(a[0]) if n == 1 else [0xc2 | CC[l[0]] << 3]+self.word(a[1])
        if op == 'call': return [0xcd]+self.word(a[0]) if n == 1 else [0xc4 | CC[l[0]] << 3]+self.word(a[1])
        if op == 'ret': return [0xc9] if n == 0 else [0xc0 | CC[l[0]] << 3]
        if op == 'jr': return [0x18, self.rel(a[0])] if n == 1 else [0x20 | CC[l[0]] << 3, self.rel(a[1])]
        if op == 'djnz': return [0x10, self.rel(a[0])]
        if op == 'rst': return [0xc7 | self.val(a[0])]
        if op == 'in': return [0xdb, self.byte(a[1])] if l[1] != '(c)' else [0xed, 0x40 | R8[l[0]] << 3]
        if op == 'out': return [0xd3, self.byte(a[0])] if l[0] != '(c)' else [0xed, 0x41 | R8[l[1]] << 3]
        raise Error('cannot assemble: %s %s' % (op, ', '.join(a)))

    def run(self, path):
        self.load(path)
        for self.last in (False, False, True):
            self.pc, self.scope, self.unknown = 0, '', False
            out, self.start = bytearray(), None
            for f, n, t in self.lines:
                try: self.line(os.path.dirname(f), t, out)
                except (Error, KeyError, ValueError, SyntaxError, TypeError, NameError) as e:
                    sys.exit('%s:%d: %s\n    %s' % (f, n, e, t.strip()))
        return out

    def line(self, base, t, out):
        m = re.match(r'(\.?\w+):?(?:\s+|$)(.*)', t) if not t[0].isspace() else None
        if m:
            name, t = m.group(1), m.group(2).strip()
            eq = re.match(r'equ\s+(.+)', t, re.I)
            full = self.scope+name if name[0] == '.' else name
            if eq: self.sym[full] = self.val(eq.group(1)); return
            if name[0] != '.': self.scope = name
            if self.last and self.sym.get(full) != self.pc: raise Error('label moved: '+full)
            self.sym[full] = self.pc
            if not t: return
        p = t.strip().split(None, 1)
        op, a = p[0].lower(), split(p[1]) if len(p) > 1 else []
        if op == 'org':
            v = self.val(a[0])
            self.pc = v; return
        if op == 'db':
            b = []
            for x in a:
                if len(x) > 3 and x[0] == '"': b += x[1:-1].encode()
                else: b.append(self.byte(x))
        elif op == 'dw': b = sum((self.word(x) for x in a), [])
        elif op == 'ds': b = [self.byte(a[1]) if len(a) > 1 else 0]*self.val(a[0])
        elif op == 'incbin': b = open(os.path.join(base, a[0].strip('"')), 'rb').read()
        else: b = self.encode(op, a)
        out += bytes(b)
        self.pc += len(b)


if __name__ == '__main__':
    z = Asm()
    data = z.run(sys.argv[1])
    open(sys.argv[2], 'wb').write(data)
    if len(sys.argv) > 3:
        open(sys.argv[3], 'w').write(''.join('%04X %s\n' % (v & 0xffff, k) for k, v in sorted(z.sym.items(), key=lambda i: i[1])))
