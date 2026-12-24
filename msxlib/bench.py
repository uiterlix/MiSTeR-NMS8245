#!/usr/bin/env python3
"""Runs a language on an NMS 8245 in openMSX: gives it lines as if they were typed,
and returns what it shows.

usage: bench.py ROM SYMBOLS [FILE with lines] [DIRECTORY for drive A]"""
import os
import shutil
import subprocess
import sys
import tempfile

OPENMSX = os.environ.get("OPENMSX") or shutil.which("openmsx") or "/Applications/openMSX.app/Contents/MacOS/openmsx"
SCRIPT = """
set save_settings_on_exit off
set renderer none
set throttle off
set mute on
set lines [split [read [set f [open {IN} r]]] "\\n"]; close $f
set out [open {OUT} w]; fconfigure $out -translation binary
set at 0
# 'readline' is where it waits for a line, 'putc' where a character goes. Only with our RAM ("AB") in page 0:
# BASIC has something else there.
debug set_bp READ {[debug read memory 0] == 0x41 && [debug read memory 1] == 0x42} {
  if {$at == [llength $lines]} { done } else {
    arm
    puts -nonewline $out "\\x01[machine_info time]\\x02"
    set l "[encoding convertto iso8859-1 [lindex $lines $at]]\\0"; incr at
    debug write_block memory 0xF55E $l
    reg PC [expr {[debug read memory [reg SP]] + 256 * [debug read memory [expr {[reg SP] + 1}]]}]
    reg SP [expr {[reg SP] + 2}]
    reg HL 0xF55E
    reg F 0
    debug write memory 0xF3DD 1  ;# the cursor: RETURN brings it to the start of a line
  }
}
debug set_bp PUTC {[debug read memory 0] == 0x41 && [debug read memory 1] == 0x42} { puts -nonewline $out [format %c [reg A]] }
proc done {} { global out; close $out; exit }
proc arm {} { global timer; if {[info exists timer]} { after cancel $timer }; set timer [after time LIMIT late] }
proc late {} { global out; puts -nonewline $out "\\nTIMEOUT at PC=[format %04X [reg PC]] SP=[format %04X [reg SP]]\\n"; done }
"""


def run(rom, symbols, lines, disk=None, limit=60, machine="Philips_NMS_8245", extra=""):
    """Limit: the most seconds a line may take. What it shows: first until it asks for a line, then for every line [text, seconds]."""
    sym = dict(reversed(l.split()) for l in open(symbols))
    with tempfile.TemporaryDirectory() as tmp:
        names = [os.path.join(tmp, n) for n in ("in", "out", "run.tcl")]
        with open(names[0], "w", encoding="latin-1") as f:
            f.write("\n".join(lines))
        t = SCRIPT + extra
        for a, b in (("IN}", names[0] + "}"), ("OUT}", names[1] + "}"), ("READ", "0x" + sym["readline"]),
                     ("PUTC", "0x" + sym["putc"]), ("LIMIT", str(limit))):
            t = t.replace(a, b, 1)
        open(names[2], "w").write(t)
        r = subprocess.run([OPENMSX, "-machine", machine, "-carta", rom, "-romtype", "normal"]
                           + (["-diska", disk] if disk else []) + ["-script", names[2]], capture_output=True, text=True)
        if not os.path.exists(names[1]):
            raise SystemExit(r.stdout + r.stderr)
        text = open(names[1], encoding="latin-1", newline="").read().replace("\r", "")
        if r.stderr.strip():
            print(r.stderr.strip(), file=sys.stderr)
    out = []
    for p in text.split("\x01"):
        t, _, p = p.partition("\x02") if "\x02" in p else ("0", "", p)
        out.append([p, float(t)])
    return [[p, (out[i + 1][1] if i + 1 < len(out) else t) - t] for i, (p, t) in enumerate(out)]


if __name__ == "__main__":
    lines = open(sys.argv[3]).read().rstrip("\n").split("\n") if len(sys.argv) > 3 else []
    got = run(sys.argv[1], sys.argv[2], lines, sys.argv[4] if len(sys.argv) > 4 else None)
    print(got[0][0], end="")
    for l, (t, s) in zip(lines, got[1:]):
        print(l + "\n" + t, end="")
    print()
