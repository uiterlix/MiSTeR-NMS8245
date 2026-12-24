"""Random expressions, and random small functions with loops, if, try, finally,
break, continue and return, on an NMS 8245 in openMSX and in this
computer's Python.
usage: expressions.py SEED HOW_MANY python.rom python.sym GC"""
import random
import sys
import warnings

from compare import compare

warnings.simplefilter("ignore")
R = random.Random()
INTS = [0, 1, 2, 3, 5, 7, 10, 100, 127, 128, 255, 256, 1000, 32767, 32768, 65535, 65536, 99999, 2**31, 10**12, 2**64 - 1, 10**20 + 7]
WORDS = ["", "a", "b", "abc", "hello", " x ", "A,b", "it's", 'q"', "\n", "zz\\"]


class Fail(Exception):
    pass


def small(v):
    return isinstance(v, int) and -32768 <= v <= 32767


def size(v):
    if isinstance(v, int):
        return abs(v) < 1 << 700
    if isinstance(v, str):
        return len(v) < 200
    if isinstance(v, (list, tuple)):
        return len(v) < 40 and all(size(x) for x in v)
    return not isinstance(v, dict) or len(v) < 20 and all(size(x) for x in v.values())


def join(form, *parts):
    """The expression, with what it is worth; not when the two may differ on purpose."""
    if "startswith" in form and isinstance(parts[1][1], tuple) or "type" in form and parts[0][1] is None:
        return atom()               # what it does not have: one of several, NoneType
    if "*" in form and any(isinstance(p[1], (str, list, tuple)) for p in parts) and any(isinstance(p[1], int) and abs(p[1]) > 999 for p in parts):
        return atom()
    text = form.format(*(("(" + p[0] + ")") for p in parts))
    try:
        v = eval(form.format(*("p[%d]" % i for i in range(len(parts)))), {"p": [p[1] for p in parts]})
    except Exception as e:
        if "unhashable" in str(e) and isinstance(parts[0][1], tuple):
            return atom()           # a list in a tuple as key: this one does not look
        raise Fail(text, type(e))
    if not size(v):
        return atom()
    return text, v


def atom():
    k = R.randrange(10)
    if k < 5:
        v = R.choice(INTS) if R.random() < .5 else R.randrange(-40, 40)
        v = -v if R.random() < .3 else v
    elif k < 7:
        v = R.choice(WORDS)
    elif k == 7:
        v = R.choice([True, False, None])
    elif k == 8:
        v = [R.randrange(9) for _ in range(R.randrange(4))]
    else:
        v = tuple(R.choice("abc") for _ in range(R.randrange(4)))
    return repr(v), v


ONE = ["-{}", "~{}", "+{}", "not {}", "str({})", "repr({})", "len({})", "bool({})", "int({})", "list({})", "tuple({})", "[{}]", "({},)", "sorted({})", "abs({})", "{}[0]", "{}[-1]", "{}[1:]", "{}[::-1]", "{}[:2]", "{{{}: 1}}", "min({})", "max({})", "sum({})", "[x for x in {}]", "{}.upper()", "{}.split()", "f'{{{}}}'", "type({}) == int", "isinstance({}, (str, int))", "list(reversed({}))", "list(enumerate({}))", "all({})", "any({})"]
TWO = ["{} + {}", "{} - {}", "{} * {}", "{} // {}", "{} % {}", "{} == {}", "{} != {}", "{} < {}", "{} <= {}", "{} > {}", "{} >= {}", "{} and {}", "{} or {}", "{} in {}", "{} not in {}", "[{}, {}]", "({}, {})", "{{'a': {}, 'b': {}}}", "{}[{}]", "{}.count({})", "{}.index({})", "{}.find({})", "min({}, {})", "max({}, {})", "list(zip({}, {}))", "{}.split({})", "{}.join({})", "{}.startswith({})", "[(x, y) for x in {} for y in {}]"]
SMALL = ["{} & {}", "{} | {}", "{} ^ {}"]


def expr(d):
    if d == 0 or R.random() < .1:
        return atom()
    k = R.random()
    if k < .35:
        a = expr(d - 1)
        f = R.choice(ONE)
        if "%" in repr(a[1]) or f.startswith("f'") and any(c in a[0] for c in "'\"\\{"):
            return a
        if f.startswith("~") and isinstance(a[1], str) or f == "int({})" and isinstance(a[1], str) and "_" in a[1]:
            return a
        return join(f, a)
    if k < .9:
        a, b = expr(d - 1), expr(d - 1)
        f = R.choice(TWO)
        if "%" in f and isinstance(a[1], str):
            return a
        return join(f, a, b)
    a, b = expr(d - 1), expr(d - 1)
    if small(a[1]) and small(b[1]) and R.random() < .6:
        return join(R.choice(SMALL), a, b)
    if isinstance(a[1], int) and small(b[1]) and 0 <= b[1] < 200:
        return join(R.choice(["{} << {}", "{} >> {}"]), a, b)
    c = expr(d - 1)
    return join("{} if {} else {}", a, b, c)


def expression():
    while True:
        try:
            t = expr(R.choice([1, 2, 3, 4]))[0]
        except Fail as e:
            t = e.args[0]
        if len(t) < 200 and "\n" not in t and not any(0xF0 & ord(c) == 0xF0 for c in t):
            return [t], []


def arith(d, names):
    """Without brackets, for the precedence of operators: only numbers that stay small."""
    if d == 0:
        return R.choice(names + [str(R.randrange(12)) for _ in range(3)])
    k = R.randrange(9)
    a, b = arith(d - 1, names), arith(d - 1, names)
    if k == 0:
        return "(" + a + ")"
    if k == 1:
        return R.choice(["-{}", "~{}", "+{}", "(not {})"]).format(a) if d == 1 else "(" + a + ")"
    if k == 2:
        return "(" + a + " if " + b + " else " + arith(d - 1, names) + ")"
    return a + " " + R.choice(["+", "-", "*", "%", "//", "+", "-", "<", ">", "==", "!=", "<=", ">=", "and", "or", "&", "|", "^"]) + " " + b


def body(d, ind, loop, names):
    out = []
    for _ in range(R.randrange(1, 4)):
        k = R.randrange(14)
        p = " " * ind
        if d == 0 or k < 4:
            v = R.choice(names)
            e = "(" + arith(2, names) + ") % 97"
            out.append(p + R.choice([v + " = " + e, v + " += " + e, "print(" + e + ")", "r.append(" + e + ")", R.choice(names) + ", " + v + " = " + v + ", " + e]))
        elif k < 6:
            out += [p + "if " + arith(2, names) + ":"] + body(d - 1, ind + 1, loop, names)
            if R.random() < .3:
                out += [p + "elif " + arith(1, names) + ":"] + body(d - 1, ind + 1, loop, names)
            if R.random() < .5:
                out += [p + "else:"] + body(d - 1, ind + 1, loop, names)
        elif k < 8:
            out += [p + "for " + R.choice(names) + " in range(" + str(R.randrange(4)) + "):"] + body(d - 1, ind + 1, True, names)
            if R.random() < .4:
                out += [p + "else:"] + body(d - 1, ind + 1, loop, names)
        elif k < 11:
            out += [p + "try:"] + body(d - 1, ind + 1, loop, names)
            fin = R.random() < .5
            if not fin or R.random() < .6:
                out += [p + R.choice(["except ZeroDivisionError:", "except (KeyError, ZeroDivisionError) as e:", "except:", "except ValueError:"])] + body(d - 1, ind + 1, loop, names)
                if R.random() < .3:
                    out += [p + "else:"] + body(d - 1, ind + 1, loop, names)
            if fin:
                out += [p + "finally:"] + body(d - 1, ind + 1, loop, names)
        elif k == 11 and loop:
            out.append(p + R.choice(["break", "continue"]))
        elif k == 12:
            out.append(p + R.choice(["return " + arith(1, names), "raise ValueError(" + arith(1, names) + ")", "1 // 0"]))
        else:
            out.append(p + "h = lambda q, " + names[0] + "=" + names[1] + ": q + " + names[0] + " + " + names[2])
            out.append(p + "r.append([h(i) for i in range(" + str(R.randrange(3)) + ")])")
    return out


def function():
    names = ["a", "b", "c"]
    while True:
        b = body(3, 1, False, names)
        if len(b) < 26 and max(map(len, b)) < 200:
            break
    used = ["def f(a, b=2, c=3):", " r = []"] + b + [" return a, b, c, r"]
    return [(used, []), (["f(1)"], []), (["f(5, c=0)"], [])]


if __name__ == "__main__":
    R.seed(int(sys.argv[1]))
    n = int(sys.argv[2])
    todo = [expression() for _ in range(n)]
    for _ in range(n // 10):
        todo += function()
    sys.exit(compare(todo, sys.argv[3:]) != 0)
