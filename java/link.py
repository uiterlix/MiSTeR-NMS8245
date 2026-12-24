#!/usr/bin/env python3
"""Turns compiled Java classes into a machine code program for the MSX2.

usage: link.py MAIN-CLASS -cp DIR-OR-JAR[:DIR-OR-JAR...] -o OUT.rom [--sym FILE] [-v]

Starting from main, it takes the methods, fields and classes that can be
used, translates their bytecode to the instructions of vm.asm, and puts that
behind the parts of the machine that they need. What the machine does not have
is an error, with its place in the source.
"""
import argparse
import os
import re
import struct
import sys
import zipfile

here = os.path.dirname(os.path.abspath(__file__))
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(here, "../msxlib"))
import asm                                                          # noqa: E402

OPS = """nop aconst_null iconst_m1 iconst_0 iconst_1 iconst_2 iconst_3 iconst_4 iconst_5 lconst_0 lconst_1 fconst_0
fconst_1 fconst_2 dconst_0 dconst_1 bipush sipush ldc ldc_w ldc2_w iload lload fload dload aload iload_0 iload_1 iload_2
iload_3 lload_0 lload_1 lload_2 lload_3 fload_0 fload_1 fload_2 fload_3 dload_0 dload_1 dload_2 dload_3 aload_0 aload_1
aload_2 aload_3 iaload laload faload daload aaload baload caload saload istore lstore fstore dstore astore istore_0
istore_1 istore_2 istore_3 lstore_0 lstore_1 lstore_2 lstore_3 fstore_0 fstore_1 fstore_2 fstore_3 dstore_0 dstore_1
dstore_2 dstore_3 astore_0 astore_1 astore_2 astore_3 iastore lastore fastore dastore aastore bastore castore sastore
pop pop2 dup dup_x1 dup_x2 dup2 dup2_x1 dup2_x2 swap iadd ladd fadd dadd isub lsub fsub dsub imul lmul fmul dmul idiv
ldiv fdiv ddiv irem lrem frem drem ineg lneg fneg dneg ishl lshl ishr lshr iushr lushr iand land ior lor ixor lxor iinc
i2l i2f i2d l2i l2f l2d f2i f2l f2d d2i d2l d2f i2b i2c i2s lcmp fcmpl fcmpg dcmpl dcmpg ifeq ifne iflt ifge ifgt ifle
if_icmpeq if_icmpne if_icmplt if_icmpge if_icmpgt if_icmple if_acmpeq if_acmpne goto jsr ret tableswitch lookupswitch
ireturn lreturn freturn dreturn areturn return getstatic putstatic getfield putfield invokevirtual invokespecial
invokestatic invokeinterface invokedynamic new newarray anewarray arraylength athrow checkcast instanceof monitorenter
monitorexit wide multianewarray ifnull ifnonnull goto_w jsr_w""".split()
# what goes on as it is, in name or almost
SAME = set("""iaload aaload baload caload saload iastore aastore bastore sastore pop pop2 dup dup_x1 dup_x2 dup2 dup2_x1
swap iadd isub imul idiv irem ineg ishl ishr iushr iand ior ixor i2b i2c i2s arraylength athrow""".split())
ALSO = dict(castore="sastore", ireturn="vreturn", areturn="vreturn", **{"return": "return"})
JUMPS = set("""ifeq ifne iflt ifge ifgt ifle if_icmpeq if_icmpne if_icmplt if_icmpge if_icmpgt if_icmple if_acmpeq
if_acmpne goto ifnull ifnonnull""".split())
VM = "msx/VM"
NATIVE = {VM: "write copy kind name address free exit clone digits".split(),
          "msx/MSX": "key waitKey input stick trig mode color cursor plot line box tone ticks pause peek poke vpeek vpoke in out".split()}
SEEDS = [("java/util/Random", n, "(J)V") for n in ("<init>", "setSeed")]
BOX = dict(I="Integer int", C="Character char", Z="Boolean boolean", B="Byte byte", S="Short short")
THROWS = dict(M_NPE=("npe", "()V"), M_ZERO=("zero", "()V"), M_INDEX=("index", "(II)V"), M_NEG=("neg", "(I)V"),
              M_CAST=("cast", "(Ljava/lang/Object;)V"), M_STORE=("store", "(Ljava/lang/Object;)V"))
KIND = dict(Z=1, B=1, C=2, S=3, I=4)
SIZE = dict(Z=1, B=1, C=2, S=2, I=4)


class Unsupported(Exception):
    pass


def read(place, name):
    """A file from a directory or a jar, None if it is not there."""
    if isinstance(place, zipfile.ZipFile):
        return place.read(name) if name in place.NameToInfo else None
    p = os.path.join(place, name)
    if os.path.exists(p):
        with open(p, "rb") as f:
            return f.read()
    return None


class Method:
    def __init__(self, cls, flags, name, desc, attrs):
        self.cls, self.flags, self.name, self.desc = cls, flags, name, desc
        self.key = (name, desc)
        self.static, self.native, self.abstract = bool(flags & 8), bool(flags & 0x100), bool(flags & 0x400)
        self.code = attrs.get("Code")
        self.args = args(desc) + (0 if self.static else 1)
        self.body = None

    def __str__(self):
        return self.cls.name.replace("/", ".") + "." + self.name


def types(desc):
    """The types in a descriptor."""
    return re.findall(r"\[*(?:[BCDFIJSZV]|L[^;]+;)", desc)


def args(desc):
    a = types(desc[1:desc.index(")")])
    return len(a)


class Class:
    def __init__(self, data):
        self.d, self.p = data, 0
        if self.u4() != 0xCAFEBABE:
            raise Unsupported("a file that is no class file")
        self.version = (self.u4() & 0xFFFF) - 44
        if self.version > 8:
            raise Unsupported("a class for Java %d: compile it with javac --release 8" % self.version)
        n = self.u2()
        self.cp = [None] * n
        i = 1
        while i < n:
            t = self.u1()
            if t == 1:
                k = self.u2()
                raw = self.d[self.p:self.p + k]
                self.p += k
                self.cp[i] = raw.replace(b"\xC0\x80", b"\0").decode("utf-8", "surrogatepass")
            elif t in (3, 4):
                raw = self.u4()
                self.cp[i] = ("int", struct.unpack(">i", struct.pack(">I", raw))[0]) if t == 3 else ("float", raw)
            elif t in (5, 6):
                self.cp[i] = ("long" if t == 5 else "double", self.u4() << 32 | self.u4())
                i += 1
            elif t in (7, 8, 16, 19, 20):
                self.cp[i] = ({7: "class", 8: "string"}.get(t, "other"), self.u2())
            elif t in (9, 10, 11, 12, 17, 18):
                self.cp[i] = ({12: "nt", 18: "indy"}.get(t, "ref"), self.u2(), self.u2())
            elif t == 15:
                self.cp[i] = ("handle", self.u1(), self.u2())
            else:
                raise SystemExit("constant of type %d" % t)
            i += 1
        self.flags = self.u2()
        self.name = self.cls(self.u2())
        s = self.u2()
        self.super = self.cls(s) if s else None
        self.interfaces = [self.cls(self.u2()) for _ in range(self.u2())]
        self.iface, self.abstract = bool(self.flags & 0x200), bool(self.flags & 0x400)
        self.fields, self.consts = {}, {}
        for _ in range(self.u2()):
            f, name, desc = self.u2(), self.cp[self.u2()], self.cp[self.u2()]
            a = self.attrs()
            self.fields[name] = (bool(f & 8), desc)
            if "ConstantValue" in a and f & 8:
                self.consts[name] = self.cp[struct.unpack(">H", a["ConstantValue"])[0]]
        self.methods = {}
        for _ in range(self.u2()):
            f, name, desc = self.u2(), self.cp[self.u2()], self.cp[self.u2()]
            m = Method(self, f, name, desc, self.attrs())
            self.methods[m.key] = m
        a = self.attrs()
        self.boots = a.get("BootstrapMethods")
        self.source = self.cp[struct.unpack(">H", a["SourceFile"])[0]] if "SourceFile" in a else self.name

    def u1(self):
        self.p += 1
        return self.d[self.p - 1]

    def u2(self):
        self.p += 2
        return self.d[self.p - 2] << 8 | self.d[self.p - 1]

    def u4(self):
        return self.u2() << 16 | self.u2()

    def attrs(self):
        out = {}
        for _ in range(self.u2()):
            name = self.cp[self.u2()]
            k = self.u4()
            out[name] = self.d[self.p:self.p + k]
            self.p += k
        return out

    def cls(self, i):
        return self.cp[self.cp[i][1]]

    def add(self, *what):
        """A new constant: a class, or a method or field with its descriptor."""
        n = len(self.cp)
        if len(what) == 1:
            self.cp += [what[0], ("class", n)]
            return n + 1
        self.cp += [what[0], ("class", n), what[1], what[2], ("nt", n + 2, n + 3), ("ref", n + 1, n + 4)]
        return n + 5

    def boot(self, k):
        """The method and the arguments of a bootstrap method."""
        d, p = self.boots, 2
        while True:
            ref, n = struct.unpack(">HH", d[p:p + 4])
            if k == 0:
                return self.ref(self.cp[ref][2]), struct.unpack(">%dH" % n, d[p + 4:p + 4 + 2 * n])
            k, p = k - 1, p + 4 + 2 * n

    def ref(self, i):
        _, c, nt = self.cp[i]
        _, n, t = self.cp[nt]
        return self.cls(c), self.cp[n], self.cp[t]


class Made(Class):
    """A class that link.py makes itself."""
    def __init__(self, name, interfaces, source):
        self.cp, self.name, self.super, self.interfaces = [None], name, "java/lang/Object", interfaces
        self.iface = self.abstract = False
        self.fields, self.consts, self.methods, self.source = {}, {}, {}, source

    def method(self, flags, name, desc, ins):
        m = Method(self, flags, name, desc, {})
        m.body = Body(ins, m.args + 6, m.args)
        self.methods[m.key] = m
        return m


class Body:
    def __init__(self, ins, stack, locals_):
        self.ins, self.stack, self.locals = [(i,) + x for i, x in enumerate(ins)], stack, locals_
        self.table, self.end = [], len(ins)

    def line(self, at):
        return 0


class Code:
    """The instructions of a method: place, name, operand."""

    def __init__(self, m):
        d, self.ins = m.code, []
        self.stack, self.locals, n = struct.unpack(">HHI", d[:8])
        code, p = d[8:8 + n], 8 + n
        k = struct.unpack(">H", d[p:p + 2])[0]
        self.table = [struct.unpack(">HHHH", d[p + 2 + 8 * i:p + 10 + 8 * i]) for i in range(k)]
        p += 2 + 8 * k
        self.lines = []
        for _ in range(struct.unpack(">H", d[p:p + 2])[0]):
            name, size = struct.unpack(">HI", d[p + 2:p + 8])
            if m.cls.cp[name] == "LineNumberTable":
                a = d[p + 8:p + 8 + size]
                self.lines += [struct.unpack(">HH", a[2 + 4 * i:6 + 4 * i]) for i in range(len(a) // 4)]
            p += 6 + size
        s2 = lambda q: struct.unpack(">h", code[q:q + 2])[0]        # noqa: E731
        s4 = lambda q: struct.unpack(">i", code[q:q + 4])[0]        # noqa: E731
        i = 0
        while i < n:
            at, op = i, OPS[code[i]] if code[i] < len(OPS) else "op%d" % code[i]
            i += 1
            arg = None
            if op == "wide":
                op = OPS[code[i]]
                arg = s2(i + 1) & 0xFFFF
                i += 3
                if op == "iinc":
                    arg = (arg, s2(i))
                    i += 2
            elif re.fullmatch(r"[ilfda](load|store)_\d", op):
                op, arg = op[:-2], int(op[-1])
            elif re.fullmatch(r"[ilfda](load|store)|ret|ldc|newarray", op):
                arg = code[i]
                i += 1
            elif op == "bipush":
                arg = struct.unpack("b", code[i:i + 1])[0]
                i += 1
            elif op == "sipush":
                arg = s2(i)
                i += 2
            elif op == "iinc":
                arg = (code[i], struct.unpack("b", code[i + 1:i + 2])[0])
                i += 2
            elif op in JUMPS or op == "jsr":
                arg = at + s2(i)
                i += 2
            elif op == "goto_w":
                op, arg = "goto", at + s4(i)
                i += 4
            elif op in ("tableswitch", "lookupswitch"):
                i = (i + 3) // 4 * 4
                default = at + s4(i)
                if op == "tableswitch":
                    lo, hi = s4(i + 4), s4(i + 8)
                    arg = (default, lo, [at + s4(i + 12 + 4 * j) for j in range(hi - lo + 1)])
                    i += 12 + 4 * (hi - lo + 1)
                else:
                    c = s4(i + 4)
                    arg = (default, [(s4(i + 8 + 8 * j), at + s4(i + 12 + 8 * j)) for j in range(c)])
                    i += 8 + 8 * c
            elif op in ("invokeinterface", "invokedynamic"):
                arg = s2(i) & 0xFFFF
                i += 4
            elif op == "multianewarray":
                arg = (s2(i) & 0xFFFF, code[i + 2])
                i += 3
            elif op in ("ldc_w", "ldc2_w", "getstatic", "putstatic", "getfield", "putfield", "invokevirtual", "new",
                        "invokespecial", "invokestatic", "anewarray", "checkcast", "instanceof"):
                arg = s2(i) & 0xFFFF
                i += 2
            self.ins.append((at, "ldc" if op == "ldc_w" else op, arg))
        self.end = n
        for i in range(1, len(self.ins)):
            if self.ins[i][1] in ("invokespecial", "invokevirtual") and m.cls.ref(self.ins[i][2]) in SEEDS:
                self.seed(m.cls, i)

    def seed(self, cls, i):
        """Java's Random gets its seed as a long, ours as an int: the same if it was one."""
        at, op, arg = self.ins[i - 1]
        v = cls.cp[arg][1] if op == "ldc2_w" else int(op[-1]) if op in ("lconst_0", "lconst_1") else None
        if op == "i2l":
            new = ("nop", None)
        elif v is not None and -1 << 31 <= (v ^ 1 << 63) - (1 << 63) < 1 << 31:
            cls.cp.append(("int", (v ^ 1 << 63) - (1 << 63)))
            new = ("ldc", len(cls.cp) - 1)
        else:
            return
        self.ins[i - 1] = (at, *new)
        at, op, arg = self.ins[i]
        self.ins[i] = (at, op, cls.add(*cls.ref(arg)[:2], "(I)V"))

    def line(self, at):
        return max([(p, n) for p, n in self.lines if p <= at], default=(0, 0))[1]


class Linker:
    def __init__(self, path, main):
        self.path = [zipfile.ZipFile(p) if os.path.isfile(p) else p for p in path.split(":")]
        self.classes, self.strings, self.arrays = {}, {}, {}
        self.todo, self.done = [], []           # methods
        self.seen = set()
        self.live = []                          # classes that objects are made of
        self.used = []                          # classes with something in the program
        self.virtual, self.ifcalls = {}, {}     # (class, name, desc) of calls
        self.statics, self.inits, self.grids = {}, {}, {}
        self.out, self.ops, self.made = [], {}, []
        self.at = None
        self.main = main.replace(".", "/")
        self.labels = 0

    # ----------------------------------------------------------- classes
    def get(self, name):
        if name not in self.classes:
            for d in self.path:
                data = read(d, name + ".class")
                if data:
                    self.classes[name] = Class(data)
                    break
            else:
                raise Unsupported("there is no class " + name.replace("/", "."))
        return self.classes[name]

    def chain(self, name):
        while name:
            c = self.get(name)
            yield c
            name = c.super

    def all_interfaces(self, name):
        out = []

        def add(n):
            if n not in out:
                out.append(n)
                for k in self.get(n).interfaces:
                    add(k)
        for c in self.chain(name):
            for i in c.interfaces:
                add(i)
        return out

    def is_a(self, name, other):
        return any(c.name == other for c in self.chain(name)) or other in self.all_interfaces(name)

    def find(self, name, key):
        """The method that a class has for this name and descriptor."""
        for c in self.chain(name):
            if key in c.methods:
                return c.methods[key]
        best = None
        for i in self.all_interfaces(name):
            m = self.get(i).methods.get(key)
            if m and not m.abstract and (best is None or self.is_a(i, best.cls.name)):
                best = m
        if best is None:
            for i in [name] + self.all_interfaces(name):
                if key in self.get(i).methods:
                    return self.get(i).methods[key]
        return best

    def field(self, name, field):
        for c in self.chain(name):
            if field in c.fields:
                return c
            for i in self.all_interfaces(c.name):
                if field in self.get(i).fields:
                    return self.get(i)
        raise Unsupported("there is no field " + field)

    # ----------------------------------------------------- what is needed
    def use(self, m):
        if m is None:
            raise Unsupported("there is no such method")
        if m not in self.seen:
            self.seen.add(m)
            self.todo.append(m)
        return m

    def make(self, name):
        """Objects of this class are made."""
        if name.startswith("["):
            return self.array(name)
        self.touch(name)
        if name not in self.live:
            self.live.append(name)
            self.string(name.replace("/", "."))         # its name, for Object.toString and errors
            for c, key in list(self.virtual) + list(self.ifcalls):
                self.reach(c, key, name)

    def touch(self, name):
        if name.startswith("["):
            return self.array(name)
        if name not in self.used:
            c = self.get(name)
            if c.super:
                self.touch(c.super)
            for i in c.interfaces:
                self.touch(i)
            self.used.append(name)

    def array(self, desc):
        if desc not in self.arrays:
            self.arrays[desc] = None
            self.touch("java/lang/Object")
            e = desc[1:]
            if e[0] in "JFD":
                raise Unsupported("no arrays of long, float or double")
            if e[0] == "L":
                self.touch(e[1:-1])
            elif e[0] == "[":
                self.array(e)
            self.string(desc.replace("/", "."))
            if "[" not in self.live:
                self.live.append("[")
                for c, key in self.virtual:
                    self.reach(c, key, "[")

    def reach(self, c, key, name):
        if name == "[":
            if c == "java/lang/Object":
                self.use(self.find(c, key))
        elif self.is_a(name, c):
            self.use(self.find(name, key))

    def call(self, table, c, key):
        if (c, key) not in table:
            table[c, key] = None
            for name in list(self.live):
                self.reach(c, key, name)

    def string(self, s):
        if s not in self.strings:
            for ch in s:
                if ord(ch) > 255:
                    raise Unsupported("a character that is not in Latin-1: %r" % ch)
            self.strings[s] = "S_%d" % len(self.strings)
            self.touch("java/lang/String")
            self.array("[B")
        return self.strings[s]

    def init(self, name, m):
        """The class that must be initialised before this one is used in m, or None."""
        cs = [c for c in ([self.get(name)] if self.get(name).iface else self.chain(name)) if ("<clinit>", "()V") in c.methods]
        if not cs:
            return None
        if any(cs[0].name == c.name for c in self.chain(m.cls.name)):
            return None                         # it runs: it has been done
        for c in cs:
            self.inits[c.name] = [d.name for d in cs[cs.index(c) + 1:cs.index(c) + 2]]
            self.use(c.methods["<clinit>", "()V"])
            self.touch(c.name)
        return cs[0].name

    def scan(self, m):
        """What the method m needs."""
        if m.native:
            if m.name not in NATIVE.get(m.cls.name, []):
                raise Unsupported("a native method")
            return
        cls = m.cls
        if m.name == "valueOf" and cls.super == "java/lang/Enum" and m.desc == "(Ljava/lang/String;)L%s;" % cls.name:
            m.body = Body([             # javac's asks for the class as an object
                ("invokestatic", cls.add(cls.name, "values", "()[L%s;" % cls.name)), ("aload", 0),
                ("invokestatic", cls.add("java/lang/Enum", "named", "([Ljava/lang/Enum;Ljava/lang/String;)Ljava/lang/Enum;")),
                ("areturn", None)], 2, 1)
        if m.body is None:
            if m.code is None:
                raise Unsupported("an abstract method")
            m.body = Code(m)
        c = m.body
        for i, (at, op, arg) in enumerate(c.ins):
            if op == "invokedynamic":
                self.at = (m, c, at)
                c.ins[i] = (at, "invokestatic", self.function(cls, arg))
        for _, _, _, t in c.table:
            if t:
                self.touch(cls.cls(t))
        for at, op, arg in c.ins:
            self.at = (m, c, at)
            if op == "ldc":
                k = cls.cp[arg]
                if k[0] == "string":
                    self.string(cls.cp[k[1]])
                    self.make("java/lang/String")
                elif k[0] == "class":
                    raise Unsupported("no classes as objects (X.class, assert)")
                elif k[0] != "int":
                    raise Unsupported("no " + k[0])
            elif op in ("getstatic", "putstatic"):
                n, f, t = cls.ref(arg)
                o = self.field(n, f)
                self.statics[o.name, f] = t
                if f in o.consts and o.consts[f][0] == "string":
                    self.string(o.cp[o.consts[f][1]])
                    self.make("java/lang/String")
                self.init(o.name, m)
                self.type(t)
            elif op in ("getfield", "putfield"):
                n, f, t = cls.ref(arg)
                self.type(t)
                self.touch(self.field(n, f).name)
            elif op.startswith("invoke"):
                n, name, desc = cls.ref(arg)
                for t in types(desc):
                    self.type(t)
                if n[0] == "[":
                    if name == "clone":
                        self.use(self.get(VM).methods["clone", "(Ljava/lang/Object;)Ljava/lang/Object;"])
                        continue
                    n = "java/lang/Object"
                if op == "invokestatic":
                    t = self.use(self.find(n, (name, desc)))
                    self.init(t.cls.name, m)
                elif op == "invokespecial":
                    self.use(self.find(n, (name, desc)))
                else:
                    if self.find(n, (name, desc)) is None:
                        raise Unsupported("there is no method %s.%s" % (n, name))
                    self.call(self.ifcalls if self.get(n).iface else self.virtual, n, (name, desc))
            elif op == "new":
                self.init(cls.cls(arg), m)
                self.make(cls.cls(arg))
            elif op == "newarray":
                self.array("[" + {4: "Z", 5: "C", 6: "F", 7: "D", 8: "B", 9: "S", 10: "I", 11: "J"}[arg])
            elif op == "anewarray":
                self.array("[" + (cls.cls(arg) if cls.cls(arg)[0] == "[" else "L" + cls.cls(arg) + ";"))
            elif op == "multianewarray":
                d = cls.cls(arg[0])
                for k in range(arg[1]):
                    self.array(d[k:])
                self.grids[d, arg[1]] = None
            elif op in ("checkcast", "instanceof"):
                self.touch(cls.cls(arg))
            elif not (op in SAME or op in ALSO or op in JUMPS or op in ("nop", "aconst_null", "bipush", "sipush", "iinc",
                      "tableswitch", "lookupswitch", "monitorenter", "monitorexit")
                      or re.fullmatch(r"iconst_.*|[ia](load|store)", op)):
                t = {"l": "long", "f": "float", "d": "double"}.get(op[0], op)
                if "2" in op and op[:3] in ("i2l", "i2f", "i2d"):
                    t = {"l": "long", "f": "float", "d": "double"}[op[2]]
                raise Unsupported("no " + t + (" (%s)" % op if t != op else ""))
            for k in self.traps(op):
                self.use(self.get(VM).methods[THROWS[k]])

    def function(self, cls, arg):
        """A lambda or method reference: makes a class for it. What to call for an object of it."""
        _, boot, nt = cls.cp[arg]
        name, desc = (cls.cp[i] for i in cls.cp[nt][1:])
        (owner, how, _), a = cls.boot(boot)
        if (owner, how) != ("java/lang/invoke/LambdaMetafactory", "metafactory"):
            raise Unsupported("no %s.%s" % (owner.replace("/", "."), how))
        sam, real = cls.cp[cls.cp[a[0]][1]], cls.cp[cls.cp[a[2]][1]]
        _, kind, ref = cls.cp[a[1]]
        to, tname, tdesc = cls.ref(ref)
        for t in types(sam) + types(tdesc):
            self.type(t)
        iface = desc[desc.index(")") + 2:-1]
        c = Made("%s$$Lambda%d" % (cls.name, len(self.made) + 1), [iface], cls.source)
        self.made.append(c)
        self.classes[c.name] = c
        captured = types(desc)[:-1]
        c.fields = {"c%d" % i: (False, t) for i, t in enumerate(captured)}
        load = lambda t, i: ("aload" if t[0] in "[L" else "iload", i)       # noqa: E731
        ins = [("new", c.add(c.name))]
        for i, t in enumerate(captured):
            ins += [("dup", None), load(t, i), ("putfield", c.add(c.name, "c%d" % i, t))]
        c.method(8, "make", desc, ins + [("areturn", None)])
        want, res = types(tdesc)[:-1], types(tdesc)[-1]
        if kind in (5, 7, 9):
            want = ["L%s;" % to if to[0] != "[" else to] + want
        ins = []
        if kind == 8:
            ins, res = [("new", c.add(to)), ("dup", None)], "L%s;" % to
        for i, t in enumerate(captured):
            ins += [("aload", 0), ("getfield", c.add(c.name, "c%d" % i, t))]
        for i, (s, r) in enumerate(zip(types(sam)[:-1], types(real)[:-1])):
            ins += [load(s, i + 1)] + self.convert(c, s, r, want[len(captured) + i])
        call = {5: "invokevirtual", 6: "invokestatic", 7: "invokespecial", 8: "invokespecial", 9: "invokeinterface"}[kind]
        ins.append((call, c.add(to, tname, tdesc)))
        out = types(sam)[-1]
        if out == "V":
            ins += ([("pop", None)] if res != "V" else []) + [("return", None)]
        else:
            ins += self.convert(c, res, res, out) + [("areturn", None)]
        c.method(1, name, sam, ins)
        return cls.add(c.name, "make", desc)

    def convert(self, c, t, real, to):
        """Instructions that make a value of type t, that is really of type real, one of type to."""
        ref, toref = t[0] in "[L", to[0] in "[L"
        if ref and toref:
            return [] if to in (t, "Ljava/lang/Object;") else [("checkcast", c.add(to if to[0] == "[" else to[1:-1]))]
        if ref:
            for k in BOX.values():
                w, p = k.split()
                if real == "Ljava/lang/%s;" % w:
                    x = [k for k in BOX if BOX[k].startswith(w)][0]
                    return [("checkcast", c.add("java/lang/" + w)), ("invokevirtual", c.add("java/lang/" + w, p + "Value", "()" + x))]
            raise Unsupported("no lambda that needs a number of " + real)
        if toref:
            w = "java/lang/" + BOX[t].split()[0]
            return [("invokestatic", c.add(w, "valueOf", "(%s)L%s;" % (t, w)))]
        return []

    def type(self, t):
        for a, b in (("J", "long"), ("F", "float"), ("D", "double")):
            if t.lstrip("[") == a:
                raise Unsupported("no " + b)

    def traps(self, op):
        if op in ("idiv", "irem"):
            return ["M_ZERO"]
        if op.endswith("newarray"):
            return ["M_NEG"]
        if re.fullmatch(r"[iabcs]aload|[iabcs]astore", op):
            return ["M_NPE", "M_INDEX"] + (["M_STORE"] if op == "aastore" else [])
        if op in ("monitorenter", "arraylength", "athrow", "getfield", "putfield", "invokevirtual", "invokespecial", "invokeinterface"):
            return ["M_NPE"]
        return ["M_CAST"] if op == "checkcast" else []

    def collect(self):
        m = self.get(self.main).methods.get(("main", "([Ljava/lang/String;)V"))
        if not m:
            raise SystemExit("error: %s has no main(String[])" % self.main.replace("/", "."))
        self.at = None
        self.use(m)
        self.start = m
        for n in ("java/lang/Object", "java/lang/String", "java/lang/StackOverflowError", "java/lang/OutOfMemoryError"):
            self.make(n)
        self.array("[Ljava/lang/String;")
        self.string("Java heap space")
        self.use(self.get(VM).methods["uncaught", "(Ljava/lang/Throwable;)V"])
        self.boot = Method(self.get(VM), 8, "boot", "()V", {})
        self.main_init = self.init(self.main, self.boot)
        while self.todo:
            m = self.todo.pop()
            self.at = (m, None, 0)
            self.scan(m)
            self.done.append(m)

    # ----------------------------------------------------------- output
    def layout(self):
        """Where the fields are, and the numbers of the methods."""
        self.offset, self.size, self.refs = {}, {}, {}
        for n in self.used:
            c = self.get(n)
            at = self.size[c.super] if c.super else 2
            refs = list(self.refs[c.super]) if c.super else []
            for f, (static, t) in c.fields.items():
                if not static:
                    self.offset[n, f] = at
                    if t[0] in "[L":
                        refs.append(at)
                    at += SIZE.get(t[0], 2)
            if at > 250:
                raise SystemExit(n + ": too many fields")
            self.size[n], self.refs[n] = at, refs
        # a method that is called on a class gets a place in it and in those that extend it
        self.slots = {n: [] for n in self.used}
        self.slotof = {}
        for (c, key) in self.virtual:
            if len(self.targets(c, key)) > 1:
                top = [k.name for k in self.chain(c) if key in k.methods]
                self.slotof[c, key] = top[-1] if top else c
        for n in self.used:                     # a class comes behind the one it extends
            c = self.get(n)
            if not c.iface:
                self.slots[n] = list(self.slots[c.super]) if c.super else []
                for key in sorted({k for (d, k), top in self.slotof.items() if top == n}):
                    self.slots[n].append(key)
        self.ifnum = {}
        for (c, key) in self.ifcalls:
            if len(self.targets(c, key)) > 1:
                self.ifnum.setdefault(key, len(self.ifnum) + 1)

    def targets(self, c, key):
        t = []
        for n in self.live:
            m = None
            if n == "[":
                if c == "java/lang/Object":
                    m = self.find(c, key)
            elif self.is_a(n, c):
                m = self.find(n, key)
            if m and m not in t:
                t.append(m)
        return t

    def lab(self, x):
        return "X_" + re.sub(r"\W", lambda m: "_%X" % ord(m.group(0)), x)

    def mlab(self, m):
        return self.lab(m.cls.name + "." + m.name + m.desc)

    def alab(self, desc):
        return self.lab("A" + desc)

    def clab(self, n):
        return self.alab(n) if n[0] == "[" else self.lab("C" + n)

    def emit(self, op, *data):
        self.ops[op] = None
        self.out.append("        db O_%s" % op)
        for d in data:
            self.out.append("        " + d)

    def translate(self, m):
        c, cls, out = m.body, m.cls, self.out
        name = self.mlab(m)
        L = lambda at: "%s.%s" % (name, "x" if at < 0 else at)                         # noqa: E731
        if c.locals > 63:
            raise Unsupported("more than 63 local variables")
        out.append("%s dw %d" % (name, 4 * (c.stack + c.locals - m.args) + 8))
        out.append("        db %d, %d" % (4 * m.args, 4 * c.locals))
        out.append("        dw %s" % (L(-1) if c.table else 0))
        if c.table:
            self.tables.append("%s" % L(-1) + "".join("\n        dw %s, %s, %s, %s" % (
                L(a), L(b), L(h), self.clab(cls.cls(t)) if t else 0) for a, b, h, t in c.table) + "\n        dw 0")
        need = {t for _, op, a in c.ins for t in self.jumps(op, a)} | {x for t in c.table for x in t[:3]}
        for at, op, arg in c.ins:
            self.at = (m, c, at)
            if at in need:
                out.append(L(at))
            self.one(m, cls, op, arg, L)
        if c.end in need:
            out.append(L(c.end))

    def jumps(self, op, a):
        if op in JUMPS:
            return [a]
        if op == "tableswitch":
            return [a[0]] + a[2]
        if op == "lookupswitch":
            return [a[0]] + [t for _, t in a[1]]
        return []

    def number(self, v):
        if v in (0, 1):
            self.emit("push%d" % v)
        elif -128 <= v < 128:
            self.emit("push8", "db %d" % (v & 255))
        elif -32768 <= v < 32768:
            self.emit("push16", "dw %d" % (v & 0xFFFF))
        else:
            self.emit("push32", "dw %d, %d" % (v & 0xFFFF, v >> 16 & 0xFFFF))

    def initialise(self, n, m):
        k = self.init(n, m)
        if k:
            self.emit("initclass", "dw " + self.lab("I" + k))
            self.ops["skip2"] = None

    def one(self, m, cls, op, arg, L):
        e = self.emit
        if op in ("nop",):
            return
        if op in SAME or op in ALSO:
            e(ALSO.get(op, op))
        elif op in JUMPS:
            e(op, "dw " + L(arg))
        elif op == "aconst_null":
            e("push0")
        elif op.startswith("iconst"):
            self.number(-1 if op[-2:] == "m1" else int(op[-1]))
        elif op in ("bipush", "sipush"):
            self.number(arg)
        elif op == "ldc":
            k = cls.cp[arg]
            if k[0] == "int":
                self.number(k[1])
            else:
                e("pushref", "dw " + self.string(cls.cp[k[1]]))
        elif op in ("iload", "aload", "istore", "astore"):
            if op[1:] == "load" and arg < 4:
                e("load%d" % arg)
            else:
                e(op[1:], "db %d" % (252 - 4 * arg))
        elif op == "iinc":
            if -128 <= arg[1] < 128:
                e("iinc", "db %d, %d" % (252 - 4 * arg[0], arg[1] & 255))
            else:
                e("load", "db %d" % (252 - 4 * arg[0]))
                self.number(arg[1])
                e("iadd")
                e("store", "db %d" % (252 - 4 * arg[0]))
        elif op in ("getstatic", "putstatic"):
            n, f, t = cls.ref(arg)
            o = self.field(n, f)
            self.initialise(o.name, m)
            k = {"Z": "b", "B": "b", "C": "c", "S": "s", "I": "i"}.get(t[0], "a")
            e("gs" + k if op[0] == "g" else "ps%d" % SIZE.get(t[0], 2), "dw " + self.lab("F" + o.name + "." + f))
        elif op in ("getfield", "putfield"):
            n, f, t = cls.ref(arg)
            o = self.offset[self.field(n, f).name, f]
            k = {"Z": "b", "B": "b", "C": "c", "S": "s", "I": "i"}.get(t[0], "a")
            e("get" + k if op[0] == "g" else "put%d" % SIZE.get(t[0], 2), "db %d" % o)
        elif op.startswith("invoke"):
            n, name, desc = cls.ref(arg)
            key = (name, desc)
            if n[0] == "[":
                if name == "clone":
                    e("static", "dw " + self.mlab(self.get(VM).methods["clone", "(Ljava/lang/Object;)Ljava/lang/Object;"]))
                    return
                n = "java/lang/Object"
            if op == "invokestatic":
                t = self.find(n, key)
                self.initialise(t.cls.name, m)
                e("static", "dw " + self.mlab(t))
            elif op == "invokespecial":
                t = self.find(n, key)
                if t.key == ("<init>", "()V") and len(t.body.ins) == (1 if t.cls.super is None else 0):
                    e("pop")                    # new Object() does nothing
                    return
                e("special", "dw " + self.mlab(t))
            else:
                t = self.targets(n, key)
                off = 4 * args(desc)
                if len(t) == 1:
                    e("special", "dw " + self.mlab(t[0]))
                elif not t:
                    e("special", "dw 0")       # no such object: always null
                elif self.get(n).iface:
                    e("interface", "db %d" % off, "dw %d" % self.ifnum[key])
                else:
                    e("virtual", "db %d, %d" % (14 + 2 * self.slots[n].index(key), off))
        elif op == "new":
            self.initialise(cls.cls(arg), m)
            e("new", "dw " + self.clab(cls.cls(arg)))
        elif op == "newarray":
            e("newarray", "dw " + self.alab("[" + {4: "Z", 5: "C", 8: "B", 9: "S", 10: "I"}[arg]))
        elif op == "anewarray":
            n = cls.cls(arg)
            e("newarray", "dw " + self.alab("[" + (n if n[0] == "[" else "L" + n + ";")))
        elif op == "multianewarray":
            e("static", "dw " + self.lab("G%d%s" % (arg[1], cls.cls(arg[0]))))
        elif op in ("checkcast", "instanceof"):
            if cls.cls(arg) != "java/lang/Object" or op[0] == "i":
                e(op, "dw " + self.clab(cls.cls(arg)))
        elif op == "tableswitch":
            d, lo, a = arg
            e(op, "dw %d, %d, %d, %s" % (lo & 0xFFFF, lo >> 16 & 0xFFFF, len(a), L(d)), *["dw " + L(x) for x in a])
        elif op == "lookupswitch":
            d, a = arg
            e(op, "dw %d, %s" % (len(a), L(d)), *["dw %d, %d, %s" % (v & 0xFFFF, v >> 16 & 0xFFFF, L(x)) for v, x in a])
        elif op in ("monitorenter", "monitorexit"):
            e("monitor")
        else:
            raise Unsupported(op)

    def grid(self, desc, dims):
        """A method that makes an array of arrays: new T[a][b] and so on."""
        # locals: the lengths, then the array and a counter
        name, e = self.lab("G%d%s" % (dims, desc)), self.emit
        v = lambda n: "db %d" % (252 - 4 * n)                      # noqa: E731
        self.out += ["%s dw %d" % (name, 4 * (2 + dims + 3) + 8), "        db %d, %d" % (4 * dims, 4 * dims + 8), "        dw 0"]
        e("load", v(0))
        e("newarray", "dw " + self.alab(desc))
        e("store", v(dims))
        e("push0")
        e("store", v(dims + 1))
        self.out.append(name + ".1")
        e("load", v(dims + 1))
        e("load", v(0))
        e("if_icmpge", "dw %s.2" % name)
        e("load", v(dims))
        e("load", v(dims + 1))
        for k in range(1, dims):
            e("load", v(k))
        if dims == 2:
            e("newarray", "dw " + self.alab(desc[1:]))
        else:
            e("static", "dw " + self.lab("G%d%s" % (dims - 1, desc[1:])))
        e("aastore")
        e("iinc", "db %d, 1" % (252 - 4 * (dims + 1)))
        e("goto", "dw %s.1" % name)
        self.out.append(name + ".2")
        e("load", v(dims))
        e("vreturn")

    def program(self):
        self.collect()
        self.layout()
        out, self.tables = self.out, []
        out.append("BOOT    dw 60")
        out.append("        db 0, 0")
        out.append("        dw BOOTX")
        out.append("BOOT1")
        if self.main_init:
            self.emit("initclass", "dw " + self.lab("I" + self.main_init))
            self.ops["skip2"] = None
        self.emit("pushref", "dw OBJ_ARGS")
        self.emit("static", "dw " + self.mlab(self.start))
        out.append("BOOT2")
        self.emit("halt")
        self.emit("static", "dw " + self.mlab(self.get(VM).methods["uncaught", "(Ljava/lang/Throwable;)V"]))
        self.emit("halt")
        out.append("BOOTX   dw BOOT1, BOOT2, BOOT2 + 1, 0, 0")
        for (d, n) in list(self.grids):
            for k in range(n, 1, -1):
                self.grids[d[n - k:], k] = None
        for d, n in self.grids:
            self.grid(d, n)
        for m in sorted(self.done, key=lambda m: self.mlab(m)):
            if m.native:
                out.append("%s dw 0" % self.mlab(m))
                out.append("        db %d, 0" % (4 * m.args))
                out.append("        dw n_" + m.name)
            else:
                self.translate(m)
        out += self.tables
        self.data()

    def data(self):
        out, w = self.out, lambda *a: self.out.append("        dw " + ", ".join(str(x) for x in a))
        obj = self.clab("java/lang/Object")
        for n in self.used:
            c = self.get(n)
            ifs = self.all_interfaces(n)
            lab = self.clab(n)
            if self.refs[n]:
                out.append("%s.r db %s, 0" % (lab, ", ".join(map(str, self.refs[n]))))
            if ifs:
                out.append(lab + ".i")
                w(*[self.clab(i) for i in ifs], 0)
            live = n in self.live
            tab = [(k, i) for k, i in self.ifnum.items()
                   if live and any(self.is_a(n, d) for d, k2 in self.ifcalls if k2 == k)]
            if tab:
                out.append(lab + ".t")
                for k, i in tab:
                    w(i, self.mlab(self.find(n, k)))
                w(0)
            out.append(lab)
            w(self.clab(c.super) if c.super else 0, self.size[n], lab + ".r" if self.refs[n] else 0,
              lab + ".i" if ifs else 0, lab + ".t" if tab else 0,
              self.string(n.replace("/", ".")) if live else 0)
            out.append("        db %d, 0" % (0x40 if c.iface else 0))
            if live and not c.iface:
                for key in self.slots[n]:
                    m = self.find(n, key)
                    w(self.mlab(m) if m in self.seen else 0)
        for d in self.arrays:
            e = d[1:]
            out.append(self.alab(d))
            w(obj, 0, self.clab(e if e[0] == "[" else e[1:-1]) if e[0] in "[L" else 0, 0, 0, self.string(d.replace("/", ".")))
            out.append("        db %d, 0" % KIND.get(e[0], 5))
            for key in self.slots["java/lang/Object"]:
                w(self.mlab(self.find("java/lang/Object", key)))
        bytes_, val = self.alab("[B"), self.offset["java/lang/String", "value"]
        assert self.size["java/lang/String"] == 4 and val == 2
        for s, lab in self.strings.items():
            out.append(lab)
            w(self.clab("java/lang/String"), lab + ".v")
            out.append(lab + ".v")
            w(bytes_, len(s))
            for i in range(0, len(s), 24):
                out.append("        db " + ", ".join(str(ord(x)) for x in s[i:i + 24]))
        for lab, n, msg in (("OBJ_SO", "java/lang/StackOverflowError", None), ("OBJ_OOM", "java/lang/OutOfMemoryError", "Java heap space")):
            out.append(lab)
            f = [0] * ((self.size[n] - 2) // 2)
            if msg:
                f[(self.offset["java/lang/Throwable", "message"] - 2) // 2] = self.string(msg)
            w(self.clab(n), *f)
        out.append("OBJ_ARGS")
        w(self.alab("[Ljava/lang/String;"), 0)
        for n, sup in self.inits.items():
            out.append(self.lab("I" + n) + " db 0")
            w(self.mlab(self.get(n).methods["<clinit>", "()V"]), self.lab("I" + sup[0]) if sup else 0)
        refs = [(k, t) for k, t in self.statics.items() if t[0] in "[L"]
        out.append("STATICS")
        for (n, f), t in refs + [(k, t) for k, t in self.statics.items() if t[0] not in "[L"]:
            if ((n, f), t) == next(iter([(k, u) for k, u in self.statics.items() if u[0] not in "[L"]), None):
                out.append("STATEND")
            out.append(self.lab("F" + n + "." + f))
            c = self.get(n)
            v = c.consts.get(f)
            if t[0] in "[L":
                w(self.string(c.cp[v[1]]) if v else 0)
            else:
                v = v[1] if v else 0
                out.append("        db " + ", ".join(str(v >> 8 * i & 255) for i in range(SIZE[t[0]])))
        if len(refs) == len(self.statics):
            out.append("STATEND")
        for k, (n, d) in THROWS.items():
            m = self.get(VM).methods[n, d]
            out.append("%s equ %s" % (k, self.mlab(m) if m in self.seen else 0))

    def machine(self):
        """The parts of vm.asm that are needed: from the instructions on, by the names in them."""
        text = open(os.path.join(here, "vm.asm")).read()
        head, *parts = re.split(r"(?m)^;: .*\n", text)
        where, words = {}, []
        for i, p in enumerate(parts):
            code = re.sub(r";.*", "", p)
            for n in re.findall(r"(?m)^(\w+)", code):
                if n in where:
                    raise SystemExit("double label " + n)
                where[n] = i
            words.append(set(re.findall(r"[A-Za-z_]\w*", code)))
        natives = {"n_" + m.name for m in self.done if m.native}
        need = {where["next"], where["main"]}
        todo = [where["o_" + op] for op in self.ops] + [where[n] for n in natives] + list(need)
        while todo:
            i = todo.pop()
            need.add(i)
            todo += [where[w] for w in words[i] if w in where and where[w] not in need]
        ops = sorted(self.ops)
        if len(ops) > 127:
            raise SystemExit("too many kinds of instructions")
        lib = os.path.join(here, "../msxlib")
        name = self.main.split("/")[-1].upper()[:14]
        parts = [parts[i] for i in sorted(need)]
        inc = ["boot", "console"] + (["draw"] if any(re.search(r"\b(draw\w+|tone)\b", p) for p in parts) else [])
        return "\n".join('        include "%s.asm"' % os.path.join(lib, i) for i in inc) + '\ncmdname: db "%s",0\n' % name + (
            head + "\n".join("O_%s equ %d" % (o, 2 * i) for i, o in enumerate(ops)) + "\n" + "".join(parts)
            + "\n        ds (256-($&255))&255\noptab:\n" + "\n".join("        dw o_" + o for o in ops) + "\n")


def link(main, path, out, symbols=None, verbose=False):
    k = Linker(path, main)
    try:
        k.program()
    except Unsupported as e:
        if k.at is None:
            raise SystemExit("error: %s" % e)
        m, c, at = k.at
        raise SystemExit("%s:%s error: %s, in %s" % (m.cls.source, "%d:" % c.line(at) if c and c.line(at) else "", e, m))
    prog = re.sub(r"(?<=\w)\.(?=\w)", "__", "\n".join(k.out))         # the assembler has other plans with .
    with open(out + ".asm", "w") as f:
        f.write(k.machine() + "PROGSTART:\n" + prog + "\nHEAPAT:\nHEAP    equ (HEAPAT + 3) / 4 * 4\n")
    code, s = asm.build(out + ".asm", out, symbols)
    if verbose:
        print("%d bytes: machine %d, program %d (%d methods, %d classes, %d strings); %d bytes for its data and stack" % (
            len(code), s["PROGSTART"], len(code) - s["PROGSTART"], len(k.done), len(k.used), len(k.strings), s["STACK"] - s["HEAP"]))
    if len(code) > 32768:
        raise SystemExit("error: the program is %d bytes too large" % (len(code) - 32768))
    with open(out, "ab") as f:
        f.write(b"\xFF" * (32768 - len(code)))
    os.remove(out + ".asm")
    return code, s


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("main")
    ap.add_argument("-cp", required=True)
    ap.add_argument("-o", required=True)
    ap.add_argument("--sym")
    ap.add_argument("-v", action="store_true")
    a = ap.parse_args()
    link(a.main, a.cp, a.o, a.sym, a.v)


if __name__ == "__main__":
    main()
