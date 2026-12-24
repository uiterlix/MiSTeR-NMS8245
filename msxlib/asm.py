#!/usr/bin/env python3
"""The assembler for the languages: tools/z80asm.py, and
  a : b           two instructions on one line
  j label         jr if it is near enough, else jp; also j cc,label
  var name, size  room for a variable, from the address set with varorg on
  dh "text"       text with bit 7 of its last character on
usage: asm.py main.asm out.bin [out.sym]"""
import os
import re
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../tools"))
import z80asm                                                       # noqa: E402
from z80asm import Error, split                                     # noqa: E402


def parts(t):
    """The instructions on a line."""
    out, cur, q, i = [], "", None, 0
    while i < len(t):
        c = t[i]
        if q:
            if c == q:
                q = None
        elif c in "\"'" and t[max(0, i - 2):i].lower() != "af":
            q = c
        elif t.startswith(" : ", i):
            out.append(cur)
            cur, i = " ", i + 3
            continue
        cur += c
        i += 1
    out.append(cur)
    m = re.match(r"(\w+:?)\s+(?!equ\b)(\S.*)", out[0], re.I) # a label on a line of its own
    return [m.group(1), " " + m.group(2)] + out[1:] if m else out


class Asm(z80asm.Asm):
    def val(self, e):
        return super().val(re.sub(r"'(.)'", lambda m: str(ord(m.group(1))), e) if "'" in e else e)

    def run(self, path):
        self.load(path)
        self.lines = [(f, n, p) for f, n, t in self.lines for p in parts(t) if p.strip()]
        there = {}
        for f, n, t in self.lines:      # a label that is there twice only gives strange errors later
            m = re.match(r"([A-Za-z_]\w*)|\s+var\s+(\w+)", t)
            if m:
                k = m.group(1) or m.group(2)
                if k in there:
                    sys.exit("%s:%d: %s is there already, %s:%d" % (f, n, k, *there[k]))
                there[k] = f, n
        self.short, turn = set(), 0
        while True:
            turn += 1
            out, before = self.turn(turn > 2 and same), dict(self.sym)
            if turn > 2 and same:
                return out
            n = len(self.short)
            if turn > 1:
                self.short |= {k for k, to, pc in self.jumps if -120 <= to - pc <= 120}
            same = turn > 2 and n == len(self.short) and before == last
            last = before

    def turn(self, final):
        self.last, self.pc, self.scope, self.unknown = final, 0, "", False
        self.jumps, self.vpc = [], 0
        out = bytearray()
        for self.at, (f, n, t) in enumerate(self.lines):
            try:
                self.line(os.path.dirname(f), t, out)
            except (Error, KeyError, ValueError, SyntaxError, TypeError, NameError, IndexError) as e:
                sys.exit("%s:%d: %s\n    %s" % (f, n, e, t.strip()))
        return out

    def line(self, base, t, out):
        p = t.split(None, 1)
        if t[0].isspace() and p[0] in ("j", "var", "varorg", "dh"):
            a = split(p[1])
            if p[0] == "varorg":
                self.vpc = self.val(a[0])
            elif p[0] == "var":
                self.sym[a[0]] = self.vpc
                self.vpc += self.val(a[1])
            elif p[0] == "dh":
                b = a[0][1:-1].encode()
                out += b[:-1] + bytes([b[-1] | 128])
                self.pc += len(b)
            else:
                to = self.val(a[-1])
                if len(a) == 1 or a[0].lower() in ("z", "nz", "c", "nc"):
                    self.jumps.append((self.at, to, self.pc))
                b = self.encode("jr" if self.at in self.short else "jp", a)
                out += bytes(b)
                self.pc += len(b)
            return
        super().line(base, t, out)


def build(main, binary, symbols=None):
    z = Asm()
    data = z.run(main)
    with open(binary, "wb") as f:
        f.write(data)
    if symbols:
        with open(symbols, "w") as f:
            f.write("".join("%04X %s\n" % (v & 0xFFFF, k) for k, v in sorted(z.sym.items(), key=lambda i: i[1])))
    return data, z.sym


if __name__ == "__main__":
    build(*sys.argv[1:])
