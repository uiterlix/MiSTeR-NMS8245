#!/usr/bin/env python3
"""Runs Java programs on an NMS 8245 in openMSX and on the Java of this computer,
and compares what they print.

usage: run.py [-gc] [-jar] [-k DIRECTORY] [PROGRAM.java ...]
-gc: collects garbage for every object. -jar: builds from jars, not from the sources. -k: keeps what it makes there."""
import concurrent.futures
import difflib
import glob
import os
import subprocess
import sys
import tempfile
import zipfile

here = os.path.dirname(os.path.abspath(__file__))
sys.dont_write_bytecode = True
sys.path[:0] = [os.path.join(here, ".."), os.path.join(here, "../../msxlib")]
import bench                                                        # noqa: E402
import make                                                         # noqa: E402

RAM = "{[debug read memory 0] == 0x41 && [debug read memory 1] == 0x42}"


def pack(directory, jar, main):
    with zipfile.ZipFile(jar, "w", zipfile.ZIP_DEFLATED) as z:
        z.writestr("META-INF/MANIFEST.MF", "Manifest-Version: 1.0\r\nMain-Class: %s\r\n\r\n" % main)
        for f in glob.glob(directory + "/**/*.class", recursive=True):
            z.write(f, os.path.relpath(f, directory))


def one(file, lib, tmp, gc, jar):
    name = os.path.splitext(os.path.basename(file))[0]
    d = os.path.join(tmp, name)
    os.makedirs(d + "/pc", exist_ok=True)
    try:
        subprocess.run(["javac", "-nowarn", "-Xlint:-options", "--release", "8", "-d", d + "/pc", file], check=True, capture_output=True)
        if jar:
            pack(d + "/pc", d + "/p.jar", make.main_class(file))
        code, sym = make.build([d + "/p.jar" if jar else file], lib, d + "/msx", d + "/p.rom", d + "/p.sym")
    except (SystemExit, subprocess.CalledProcessError) as e:
        return False, "%s: FAILED to build: %s %s" % (name, e, getattr(e, "stderr", ""))
    want = subprocess.run(["java", "-XX:-ShowCodeDetailsInExceptionMessages", "-cp", d + "/pc", make.main_class(file)],
                          stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True).stdout
    want = "\n".join(l for l in want.split("\n") if not l.startswith(("\tat ", "\t...")))
    extra = "arm\ndebug set_bp 0x%04X %s { puts -nonewline $out \"\\x01[machine_info time]\\x02\"; done }\n" % (sym["jhalt"], RAM)
    if gc and "al_first" in sym:
        extra += "debug set_bp 0x%04X %s { reg PC 0x%04X }\n" % (sym["al_first"], RAM, sym["al_gc"])
    got = bench.run(d + "/p.rom", d + "/p.sym", [], limit=3000 if gc else 600, extra=extra)
    text = got[0][0]
    open(d + "/want", "w").write(want)
    open(d + "/got", "w").write(text)
    if text == want:
        return True, "%s: PASSED, %d lines, %.1f s; %d bytes, %d free" % (name, want.count("\n"), got[0][1], len(code), sym["STACK"] - sym["HEAP"])
    diff = list(difflib.unified_diff(want.split("\n"), text.split("\n"), "Java", "MSX", lineterm="", n=1))
    return False, "%s: DIFFERENT\n%s" % (name, "\n".join(diff[:30]))


def main():
    args, gc, jar, keep = sys.argv[1:], False, False, None
    while args and args[0].startswith("-"):
        a = args.pop(0)
        if a == "-gc":
            gc = True
        elif a == "-jar":
            jar = True
        elif a == "-k":
            keep = args.pop(0)
    files = args or sorted(glob.glob(os.path.join(here, "*.java")))
    with tempfile.TemporaryDirectory() as tmp:
        tmp = keep or tmp
        make.compile_lib(tmp + "/lib")
        with concurrent.futures.ThreadPoolExecutor(os.cpu_count()) as pool:
            done = list(pool.map(lambda f: one(f, tmp + "/lib", tmp, gc, jar), files))
    for ok, text in done:
        print(text)
    sys.exit(not all(ok for ok, _ in done))


if __name__ == "__main__":
    main()
