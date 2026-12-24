#!/bin/sh
# Builds JavaScript and compares it, on an NMS 8245 in openMSX, with Node: programs,
# the same while garbage is collected for every new object, and random expressions;
# and what it says when memory is full, and program files.
#   js/test/run.sh [expressions in each of 6 runs]
# openMSX needs the machine Philips_NMS_8245 with its system ROMs.
cd "$(dirname "$0")" || exit 1
OUT=${OUT:-$(mktemp -d)}; mkdir -p "$OUT"; rm -f "$OUT"/log.*
export PYTHONDONTWRITEBYTECODE=1
python3 ../make.py "$OUT" || exit 1
RUN="$OUT/js.rom $OUT/js.sym"
pids=
for gc in 0 1; do for f in language objects library memory numbers extra; do
    node compare.mjs $RUN $gc < $f.js > "$OUT/log.$f.$gc" 2>&1 & pids="$pids $!"
done; done
for s in 1 2 3 4 5 6; do
    FUZZ=$s,${1:-500} node compare.mjs $RUN $((s % 2)) > "$OUT/log.random.$s" 2>&1 & pids="$pids $!"
done
{ python3 ../../msxlib/bench.py $RUN memory.txt files | diff - memory.out && echo PASSED; } > "$OUT/log.files" 2>&1 & pids="$pids $!"
rc=0; for p in $pids; do wait "$p" || rc=1; done
for f in "$OUT"/log.*; do echo "${f##*/log.}: $(cat "$f")"; done; exit $rc
