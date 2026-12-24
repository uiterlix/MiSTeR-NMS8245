"""For compare.mjs: types the lines on standard input (JSON) in, and gives what the MSX
shows for each. usage: type.py ROM SYMBOLS GC FROM   (GC 1: garbage is collected for every new
object, from line FROM on)"""
import json
import os
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../msxlib"))
import bench                                                        # noqa: E402

GC = """
debug set_bp 0x%(al_first)s {[debug read memory 0] == 0x41 && [debug read memory 1] == 0x42 && $::at > FROM && [debug read memory 0x%(comp)s] == 0} { reg F [expr {[reg F] | 1}] }
debug set_bp 0x%(ae_first)s {[debug read memory 0] == 0x41 && [debug read memory 1] == 0x42 && $::at > FROM && [debug read memory 0x%(comp)s] == 0 && [debug read memory 0x%(retry)s] == 0} { reg F [expr {[reg F] | 1}] }
"""
rom, symbols, gc, first = sys.argv[1:]
sym = dict(reversed(l.split()) for l in open(symbols))
lines = json.load(sys.stdin)
got = [p[0] for p in bench.run(rom, symbols, lines, limit=900 if gc == "1" else 60, extra=(GC % sym).replace("FROM", first) if gc == "1" else "")[1:]]
json.dump(got + [""] * (len(lines) - len(got)), sys.stdout)
