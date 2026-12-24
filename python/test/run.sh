#!/bin/sh
# Builds Python and compares it, on an NMS 8245 in openMSX, with this computer's
# Python 3: programs, the same while garbage is collected for every new object,
# and random expressions and functions; and what it says when memory is full.
#   python/test/run.sh [expressions in each of 6 runs]
# openMSX needs the machine Philips_NMS_8245 with its system ROMs.
cd "$(dirname "$0")" || exit 1
OUT=${OUT:-$(mktemp -d)}; mkdir -p "$OUT"; rm -f "$OUT"/log.*
export PYTHONDONTWRITEBYTECODE=1 PYTHONWARNINGS=ignore
python3 ../make.py "$OUT" || exit 1
RUN="$OUT/python.rom $OUT/python.sym"
pids=
for gc in 0 1; do for f in language library fractions; do
    python3 compare.py $RUN $gc < $f.py > "$OUT/log.$f.$gc" 2>&1 & pids="$pids $!"
done; done
for s in 1 2 3 4 5 6; do
    python3 expressions.py $s ${1:-500} $RUN $((s % 2)) > "$OUT/log.random.$s" 2>&1 & pids="$pids $!"
done
{ python3 ../../msxlib/bench.py $RUN memory.txt | diff - memory.out && echo PASSED; } > "$OUT/log.memory" 2>&1 & pids="$pids $!"
rc=0; for p in $pids; do wait "$p" || rc=1; done
for f in "$OUT"/log.*; do echo "${f##*/log.}: $(cat "$f")"; done; exit $rc
