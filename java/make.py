#!/usr/bin/env python3
"""Builds a Java program for the MSX2: PROGRAM.rom, a cartridge.

usage: make.py PROGRAM.java [MORE.java ...] [LIBRARY.jar ...] [-o DIRECTORY] [-v]
       make.py PROGRAM.jar [LIBRARY.jar ...] [--main CLASS] [-o DIRECTORY] [-v]

The first file has the class with main; of a jar its manifest says which one it
is, or --main. The classes in a jar must be for Java 8 (javac --release 8). The program starts with the computer;
from BASIC it can be started again with CALL and its name, 14 letters at most.
Needs a JDK, 8 to 21, and nothing else.
"""
import argparse
import glob
import os
import re
import subprocess
import sys
import tempfile
import zipfile

here = os.path.dirname(os.path.abspath(__file__))
sys.dont_write_bytecode = True
sys.path.insert(0, here)
import link                                                         # noqa: E402

JAVAC = ["javac", "-source", "8", "-target", "8", "-g:source,lines", "-Xlint:-options", "-nowarn", "-proc:none", "-encoding", "UTF-8"]


def compile_lib(out):
    os.makedirs(out, exist_ok=True)
    sources = glob.glob(os.path.join(here, "lib/**/*.java"), recursive=True)
    if subprocess.run(JAVAC + ["-bootclasspath", "", "-d", out, *sources]).returncode:
        raise SystemExit(1)


def main_class(file):
    """The class with main of a program: what its manifest says, or the only one there is; of a source, by its name."""
    if not file.endswith(".jar"):
        name = os.path.splitext(os.path.basename(file))[0]
        with open(file, encoding="utf-8") as f:
            package = re.search(r"(?m)^\s*package\s+([\w.]+)\s*;", f.read())
        return package[1] + "." + name if package else name
    with zipfile.ZipFile(file) as z:
        if "META-INF/MANIFEST.MF" in z.namelist():
            text = re.sub(r"\r\n?", "\n", z.read("META-INF/MANIFEST.MF").decode("utf-8", "replace")).replace("\n ", "")
            m = re.search(r"(?mi)^Main-Class:\s*(\S+)", text.split("\n\n")[0])
            if m:
                return m[1]
        found = []
        for n in z.namelist():
            if n.endswith(".class") and not n.startswith("META-INF/") and not n.endswith("-info.class"):
                try:
                    m = link.Class(z.read(n)).methods.get(("main", "([Ljava/lang/String;)V"))
                except link.Unsupported as e:
                    raise SystemExit("%s: error: %s: %s" % (file, n, e))
                if m and m.static:
                    found.append(n[:-6].replace("/", "."))
    if len(found) == 1:
        return found[0]
    raise SystemExit("%s: error: %s; choose one with --main" % (file, "more than one class has a main: " + ", ".join(sorted(found)))
                     if found else file + ": error: no class has a main(String[])")


def build(files, lib, app, rom, symbols=None, verbose=False, main=None):
    sources, jars = ([f for f in files if f.endswith(".jar") == j] for j in (False, True))
    for f in files:
        if not os.path.isfile(f):
            raise SystemExit(f + ": error: there is no such file")
    for f in jars:
        if not zipfile.is_zipfile(f):
            raise SystemExit(f + ": error: this is no jar")
    main = main or main_class(files[0])
    # Our library goes before a jar: it may have an msx.MSX of its own, to try the program on a computer.
    path = [lib, *jars]
    if sources:
        os.makedirs(app, exist_ok=True)
        if subprocess.run(JAVAC + ["-bootclasspath", lib, "-cp", ":".join(jars) or app, "-d", app, *sources]).returncode:
            raise SystemExit(1)
        path = [app, *path]
    return link.link(main, ":".join(path), rom, symbols, verbose)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("files", nargs="+")
    ap.add_argument("-o", default=".")
    ap.add_argument("--main")
    ap.add_argument("-v", action="store_true")
    a = ap.parse_args()
    os.makedirs(a.o, exist_ok=True)
    name = os.path.splitext(os.path.basename(a.files[0]))[0].lower() + ".rom"
    with tempfile.TemporaryDirectory() as tmp:
        lib = os.path.join(tmp, "lib")
        compile_lib(lib)
        code, sym = build(a.files, lib, os.path.join(tmp, "app"), os.path.join(a.o, name), verbose=a.v, main=a.main)
    print("%s: %d of 32768 bytes; for its data and stack %d bytes" % (name, len(code), sym["STACK"] - sym["HEAP"]))


if __name__ == "__main__":
    main()
