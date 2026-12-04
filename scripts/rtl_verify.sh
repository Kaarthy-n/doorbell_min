#!/usr/bin/env bash
# 11a rtl verification — self-checking tests on the final RTL (checklist 15-19).
#  1. small-size configuration (DB=3 BL=7 ID=9), Icarus, all tests incl. sleep, several seeds
#  2. mutation check: 20 injected bugs, every one must fail the testbench (scripts/rtl_mutation.py)
#  3. taped-out sizes (16/20/24), Verilator, all tests incl. sleep + 20M random lock-step cycles, line/branch/toggle coverage
# Result table per test ID (date, seed, config, log): out/11a_rtl/results.csv. Fails on any failing test, uncovered function point,
# surviving mutant, branch coverage < 80 %, or a code-coverage hole that is not in tb/coverage_exclusions.txt.
set -uo pipefail
D=out/11a_rtl; rm -rf $D; mkdir -p $D; IV=${IVERILOG:-iverilog}; VV=${VVP:-vvp}; fail=0; today=$(date -Is)
echo "test,config,seed,date,result,log" > $D/results.csv
record() {  # log config seed
    grep -E '^TEST ' "$1" | while read -r _ id res _; do echo "$id,$2,$3,$today,$res,$1" >> $D/results.csv; done; }
# 1 -------------------------------------------------------------------------------------------------------------------
$IV -g2012 -DDB=3 -DBL=7 -DID=9 -DSL=2 -o $D/small.vvp tb/models/pad_stubs.v rtl/doorbell.v rtl/doorbell_chip.v tb/tb_features.v > $D/small_build.log 2>&1 || { echo "RTL small COMPILE FAIL"; exit 1; }
for seed in 1 2 3 4 5; do
    $VV $D/small.vvp +long=1 +rcyc=2000000 +seed=$seed > $D/small_seed$seed.log 2>&1
    record $D/small_seed$seed.log small-3/7/9 $seed
    grep -q 'TB_DONE .* fails=0 ' $D/small_seed$seed.log && grep -q 'COVER 30/30' $D/small_seed$seed.log || { echo "RTL small seed $seed FAIL"; fail=1; }
done
echo "RTL small config: 5 seeds, $(grep -h 'LOCKSTEP' $D/small_seed*.log | awk '{split($2,a,"=");s+=a[2]} END{print s}') lock-step checks, $(grep -h -c 'FAIL' $D/small_seed*.log | paste -sd+ | bc) failing lines"
# 2 -------------------------------------------------------------------------------------------------------------------
python3 scripts/rtl_mutation.py $D/mutants > $D/mutation.txt 2>&1 || fail=1
tail -2 $D/mutation.txt
# 3 -------------------------------------------------------------------------------------------------------------------
verilator --binary --timing --coverage -Wno-fatal -Wno-lint -Wno-style --top-module tb_features -Mdir $D/vl \
    tb/models/pad_stubs.v rtl/doorbell.v rtl/doorbell_chip.v tb/tb_features.v -o vtb > $D/vl_build.log 2>&1 || { echo "Verilator build FAIL"; exit 1; }
( cd $D && ./vl/vtb +long=1 +rcyc=20000000 +seed=1 > full.log 2>&1; mv coverage.dat full_coverage.dat 2>/dev/null )
record $D/full.log full-16/20/24 1
tail -4 $D/full.log | head -3 | grep -E 'LOCKSTEP|COVER|TB_DONE'
grep -q 'TB_DONE .* fails=0 ' $D/full.log && grep -q 'COVER 30/30' $D/full.log || { echo "RTL full-size FAIL"; fail=1; }
verilator_coverage --annotate $D/ann --annotate-all --annotate-min 1 $D/full_coverage.dat > $D/cov_annotate.log 2>&1
python3 - "$D" <<'PY' || fail=1
import re, sys, collections
d = sys.argv[1]; c = collections.defaultdict(lambda: [0, 0])
for l in open(d + '/full_coverage.dat'):
    if not l.startswith('C '): continue
    m = re.search(r"page\x02(\w+)/", l); f = re.search(r"\x01f\x02([^\x01]+)", l)
    if m and f and f.group(1).startswith('rtl/'):
        k = m.group(1)[2:]; c[k][0] += 1; c[k][1] += int(l.rsplit(' ', 1)[1]) > 0
ok = True; out = []
for k in ('line', 'branch', 'expr', 'toggle'):
    n, h = c[k]; out.append('%s %d/%d (%.1f%%)' % (k, h, n, 100.0 * h / max(n, 1)))
print('RTL code coverage (rtl/*.v): ' + ', '.join(out))
excl = [l.split('|') for l in open('tb/coverage_exclusions.txt') if l.strip() and not l.startswith('#')]
holes = []
for f in ('doorbell.v', 'doorbell_chip.v'):
    for l in open('%s/ann/%s' % (d, f)):
        if l.startswith('%00'): holes.append(('rtl/' + f, l[8:].strip()))
unexcluded = [h for h in holes if not any(h[0] == e[0].strip() and e[1].strip() in h[1] for e in excl)]
print('holes: %d, excluded with a reason: %d, unexplained: %d' % (len(holes), len(holes) - len(unexcluded), len(unexcluded)))
for h in unexcluded: print('  UNEXPLAINED HOLE', h)
b = c['branch']; ok = not unexcluded and b[1] * 100.0 / max(b[0], 1) >= 80
print('RTL COVERAGE', 'PASS' if ok else 'FAIL'); sys.exit(0 if ok else 1)
PY
grep -c ',FAIL,' $D/results.csv | xargs -I{} echo "results.csv: {} failing rows of $(($(wc -l < $D/results.csv)-1))"
echo "RTL VERIF $([ $fail -eq 0 ] && echo PASS || echo FAIL)"; exit $fail
