#!/usr/bin/env python3
"""Writes a Java program with random expressions: random.py CLASS SEED COUNT."""
import random
import sys

name, seed, count = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
r = random.Random(seed)
EDGE = [0, 1, -1, 2, 3, 7, 8, 10, 15, 16, 31, 32, 100, 127, 128, -128, 255, 256, 32767, 32768, -32768, 65535, 65536, 2**31 - 1, -2**31, -2**31 + 1]


def number():
    v = r.choice(EDGE) if r.random() < .6 else r.randint(-2**31, 2**31 - 1) >> r.randint(0, 31)
    return "(%d)" % v


def ex(d):
    k = r.random()
    if d == 0 or k < .12:
        return r.choice([number, number, lambda: r.choice(["a", "b", "c", "s", "y", "h", "v[%d]" % r.randint(0, 5), "F", "G"])])()
    if k < .70:
        o = r.choice(["+", "-", "*", "/", "%", "&", "|", "^", "<<", ">>", ">>>"])
        return "(%s %s %s)" % (ex(d - 1), o, ex(d - 1))
    if k < .80:
        return "(%s%s)" % (r.choice(["-", "~", "(byte) ", "(short) ", "(char) "]), ex(d - 1))
    if k < .92:
        return "(%s ? %s : %s)" % (cond(d - 1), ex(d - 1), ex(d - 1))
    return assign(d)


def assign(d):
    v = r.choice(["a", "b", "s", "y", "h", "F", "G", "v[%d]" % r.randint(0, 5)])
    if r.random() < .3:
        return "(%s)" % r.choice([v + "++", v + "--", "++" + v, "--" + v])
    return "(%s %s= %s)" % (v, r.choice(["+", "-", "*", "&", "|", "^", "<<", ">>", ">>>", "/", "%"]), ex(d - 1))


def cond(d):
    k = r.random()
    if d > 0 and k < .3:
        return "(%s %s %s)" % (cond(d - 1), r.choice(["&&", "||", "^", "&", "|"]), cond(d - 1))
    if k < .4:
        return "!" + cond(max(d - 1, 0))
    return "(%s %s %s)" % (ex(max(d, 0)), r.choice(["<", "<=", ">", ">=", "==", "!="]), r.choice([ex(max(d - 1, 0)), "0"]))


print("public class %s {\n    static short F = 9; static int G = -70000; static int a, b; static byte y; static char h; static short s; static int[] v = new int[6];" % name)
print("    static void set() { a = 12345; b = -7; y = 100; h = 65000; s = -300; F = 9; G = -70000; for (int i = 0; i < 6; i++) v[i] = i * i * i * 1000 - 3; }")
print("    static void show(int n, int r) { System.out.println(n + \" \" + r + \" \" + (a ^ b ^ y ^ h ^ s ^ F ^ G ^ v[0] ^ v[3] ^ v[5])); }")
for i in range(count):
    print("    static void f%d() { int c = %d; show(%d, %s); }" % (i, r.randint(-9, 9), i, ex(r.randint(2, 4))))
print("    public static void main(String[] args) {")
for i in range(count):
    print("        set(); try { f%d(); } catch (ArithmeticException e) { System.out.println(\"%d \" + e.getMessage()); }" % (i, i))
print("    }\n}")
