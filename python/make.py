#!/usr/bin/env python3
"""Builds Python: python.rom, a cartridge, and python.dsk, a disk with the examples.

usage: make.py [OUTPUT DIRECTORY]"""
import glob
import os
import subprocess
import sys

here = os.path.dirname(os.path.abspath(__file__))
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(here, "../msxlib"))
import asm                                                          # noqa: E402


def main():
    out = sys.argv[1] if len(sys.argv) > 1 else "."
    os.makedirs(out, exist_ok=True)
    rom = os.path.join(out, "python.rom")
    data, sym = asm.build(os.path.join(here, "python.asm"), rom, os.path.join(out, "python.sym"))
    if len(data) > 32768:
        raise SystemExit("%d bytes too long" % (len(data) - 32768))
    with open(rom, "ab") as f:
        f.write(b"\xFF" * (32768 - len(data)))
    print("python.rom: %d bytes used, %d bytes for programs" % (len(data), sym["STACK"] - sym["heap"]))
    files = sorted(glob.glob(os.path.join(here, "examples/*.PY")))
    subprocess.run([sys.executable, os.path.join(here, "../tools/mkdsk.py"), os.path.join(out, "python.dsk"),
                    *("%s=%s" % (os.path.basename(f), f) for f in files)], check=True)


if __name__ == "__main__":
    main()
