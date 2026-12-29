#!/bin/bash
# Full reproduction suite for the relhemi-v4 supplement from a fresh unpack.
# usage: run_suite.sh <unpack-root> <outdir> <python>
set -u
ROOT="$1"; OUT="$2"; PY="${3:-python3}"
mkdir -p "$OUT"
cd "$ROOT/relhemi-v4" || exit 1
echo "== SHA256SUMS $(sha256sum -c SHA256SUMS 2>&1 | grep -c ': OK') / $(wc -l < SHA256SUMS) OK"
sha256sum -c SHA256SUMS > "$OUT/sha256sums.log" 2>&1; echo "sha_rc=$?"

run() { # name, cmd...
  local name="$1"; shift
  local t0=$(date +%s)
  ( "$@" ) > "$OUT/$name.log" 2>&1
  local rc=$?; local t1=$(date +%s)
  echo "$name rc=$rc s=$((t1-t0))" >> "$OUT/timings.txt"
  tail -n 2 "$OUT/$name.log" | sed "s/^/[$name] /"
}

cd "$ROOT/relhemi-v4/code/general_q"
for a in "1 2" "1 3" "2 2" "2 3" "3 2"; do run "torus_${a// /_}" $PY torus_check.py $a; done
for a in "1 3" "2 2" "2 3" "3 2"; do run "even_${a// /_}" $PY even_check.py $a; done
run gen_counts_q2 $PY gen_counts_q2.py

cd "$ROOT/relhemi-v4/code/v4_checks"
for a in "1,2,0" "1,3,0" "1,3,1" "2,2,0" "2,2,1" "1,4,0" "1,5,0" "3,2,0"; do run "spectrum_${a//,/}" $PY spectrum_from_points.py $a; done
run new_checks $PY new_checks.py 1 2 1 3 1 4 2 2
run new_checks_inter $PY new_checks.py inter

cd "$ROOT/relhemi-v4/code/q2_and_q4_v1"
run relhemi_2_3 $PY relhemi.py 2 3
run relhemi_2_4 $PY relhemi.py 2 4
run solve_rel_2_3 $PY solve_rel.py 2 3 60
run solve_rel_2_4 $PY solve_rel.py 2 4 60
for n in 2 4 6; do run even_construction_$n $PY even_construction.py $n; done
for n in 2 4; do run direct_check_$n $PY direct_check.py $n; done
run buildq4_2 $PY buildq4.py 2
run buildq4_3 $PY buildq4.py 3
run exactq4_2 $PY exactq4.py 2
run exactq4_3 $PY exactq4.py 3
run sat5fast_2 $PY sat5fast.py 2
run sat5fast_3 $PY sat5fast.py 3
run defcheck_q4 $PY defcheck_q4.py
run posctl $PY posctl.py
for m in 2 3 4 5; do run mkmat_$m $PY mkmat.py $m; done
for m in 3 4 5; do run sat3fast_q2_$m $PY sat3fast_q2.py $m; done
# GAP replacements (integer kernels via python-flint): same mathematical checks as check.g / q4check.g / exportK.g
run vn_repro $PY "$ROOT/vn_repro.py"
run splitcheck $PY splitcheck.py
echo SUITE_DONE
