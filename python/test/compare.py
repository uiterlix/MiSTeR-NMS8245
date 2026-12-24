"""Types a program in on an NMS 8245 in openMSX and compares what Python says with
what this computer's Python says.
usage: compare.py python.rom python.sym GC < program   (GC 1: garbage is collected for every new object)
Lines "#< text" are what input() gets. Of errors only the type is compared."""
import builtins
import contextlib
import io
import math
import os
import re
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../msxlib"))
import bench                                                        # noqa: E402


def chunks(lines):
    """Statements at the prompt: [lines], [lines for input]."""
    out = []
    for l in lines:
        if l.startswith("#< "):
            out[-1][1].append(l[3:])
        elif not l.strip() or l.startswith("#"):
            continue
        elif out and (l[0] == " " or l.split(" ")[0].rstrip(":") in ("else", "elif", "except", "finally") or out[-1][0][-1].endswith("\\n")):
            out[-1][0].append(l)
        else:
            out.append(([l], []))
    return out


def mac(todo):
    space = {"__name__": "x", **{n: getattr(math, n) for n in ("sqrt", "sin", "cos", "tan", "atan", "exp", "log")}}
    result = []
    for text, given in todo:
        given = list(given)

        def ask(prompt=""):
            print(prompt, end="")
            return given.pop(0)
        space["input"] = ask
        s = io.StringIO()
        with contextlib.redirect_stdout(s):
            try:
                exec(compile("\n".join(text) + "\n", "x", "single"), space)
            except BaseException as e:
                print("!" + type(e).__name__)
        result.append(s.getvalue())
    return result


def msx(todo, args):
    rom, symbols, gc = args[0], args[1], int(args[2])
    typed, counts = [], []
    for text, given in todo:
        a = text + ([""] if len(text) > 1 or text[0].rstrip().endswith(":") or text[0].split(" ")[0] in ("if", "for", "while", "def", "try") else []) + given
        typed += a
        counts.append(len(a))
    sym = dict(reversed(l.split()) for l in open(symbols))
    parts = [p[0] for p in bench.run(rom, symbols, typed, limit=900 if gc else 60, extra=GC % sym if gc else "")[1:]]
    result = []
    for c in counts:
        result.append("".join(p[:-4] if p.endswith((">>> ", "... ")) else p for p in parts[:c]))
        parts = parts[c:]
    return result


# As if memory were full, for every new object.
GC = """
debug set_bp 0x%(al_first)s {([debug read ioports 168] & 3) != 0 && [debug read memory 0x%(comp)s] == 0} { reg F [expr {[reg F] | 1}] }
debug set_bp 0x%(ae_first)s {([debug read ioports 168] & 3) != 0 && [debug read memory 0x%(comp)s] == 0 && [debug read memory 0x%(retry)s] == 0} { reg F [expr {[reg F] | 1}] }
"""
FRAC = re.compile(r"-?\d+(?:\.\d+(?:e[-+]\d+)?|e[-+]\d+)")


def near(x, y):
    """The same, but for the last digits of fractions: 14 digits here."""
    a, b = FRAC.findall(x), FRAC.findall(y)
    return len(a) == len(b) > 0 and FRAC.sub("#", x) == FRAC.sub("#", y) and all(math.isclose(float(p), float(q), rel_tol=1e-12, abs_tol=1e-13) for p, q in zip(a, b))


def same(a, b):
    if "!" in a:                # an error starts on a line of its own here
        a = re.sub(r"(?<=[^\n])(!\w+\n)$", r"\n\1", a)
    a, b = a.split("\n"), b.split("\n")
    if len(a) != len(b):
        return False
    for x, y in zip(a, b):
        if "!" in x and x.split("!")[-1].isidentifier() and x.split("!")[-1].endswith(("Error", "Exception", "Interrupt")):
            x, e = x.rsplit("!", 1)
            if not y.startswith(x + e):
                return False
        elif x != y and not near(x, y):
            return False
    return True


def compare(todo, args):
    want = mac(todo)
    got = msx(todo, args)
    bad = 0
    for (text, _), w, g in zip(todo, want, got):
        if not same(w, g):
            bad += 1
            if bad <= int(os.environ.get("SHOW", 12)):
                print("\n".join(text) + "\n--- must be\n" + w + "--- is\n" + g)
    print("PASSED: %d statements" % len(todo) if not bad else "FAILED: %d of %d" % (bad, len(todo)))
    return bad


def part(todo):
    """PART=2/4: the second quarter. The definitions in the parts before it come along."""
    k, n = map(int, os.environ.get("PART", "1/1").split("/"))
    a, b = len(todo) * (k - 1) // n, len(todo) * k // n
    return todo[a:b]


if __name__ == "__main__":
    sys.exit(compare(part(chunks(sys.stdin.read().split("\n"))), sys.argv[1:]) != 0)
