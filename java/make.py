#!/usr/bin/env python3
"""Builds a Java program for the MSX2: PROGRAM.rom, a cartridge.

usage: make.py PROGRAM.java [MORE.java ...] [-o DIRECTORY] [-v]

The first file has the class with main. The program starts with the computer;
from BASIC it can be started again with CALL and its name, 14 letters at most.
Needs a JDK, 8 to 21, and nothing else.
"""
import argparse
import glob
import os
import subprocess
import sys
import tempfile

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


def build(files, lib, app, rom, symbols=None, verbose=False):
    os.makedirs(app, exist_ok=True)
    if subprocess.run(JAVAC + ["-bootclasspath", lib, "-d", app, *files]).returncode:
        raise SystemExit(1)
    return link.link(os.path.splitext(os.path.basename(files[0]))[0], app + ":" + lib, rom, symbols, verbose)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("files", nargs="+")
    ap.add_argument("-o", default=".")
    ap.add_argument("-v", action="store_true")
    a = ap.parse_args()
    os.makedirs(a.o, exist_ok=True)
    name = os.path.splitext(os.path.basename(a.files[0]))[0].lower() + ".rom"
    with tempfile.TemporaryDirectory() as tmp:
        lib = os.path.join(tmp, "lib")
        compile_lib(lib)
        code, sym = build(a.files, lib, os.path.join(tmp, "app"), os.path.join(a.o, name), verbose=a.v)
    print("%s: %d of 32768 bytes; for its data and stack %d bytes" % (name, len(code), sym["STACK"] - sym["HEAP"]))


if __name__ == "__main__":
    main()
