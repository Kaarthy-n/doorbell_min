#!/usr/bin/env bash
# 11b gate-level verification (checklist 20, 23) on the synthesised netlist (out/2_synth/mapped.v) and the final routed netlist
# with pads (out/7_finish/chip.v), zero delay, SCL cell models:
#  1. tb_features at the taped-out sizes (tests T01-T06, T08, and the sleep tests T07, T07b, T08s; LONG=0 skips the sleep tests)
#  2. RTL-vs-gate lock-step compare of the outputs and every flop (tb_cmp), 3 seeds; seed 1 adds the sleep phase (LONG=1, the default; it must enter sleep at least once or the run fails)
#  3. negative control: 8 mutated gates in the routed netlist, the compare must catch each one
# SDF timing runs (slow/fast) stay in gls.sh. Results per test ID in out/11b_gls/results.csv.
set -uo pipefail
D=out/11b_gls; rm -rf $D; mkdir -p $D; CELLS="$PDK_ROOT/$PDK/libs.ref/digital_cp8d/verilog/cp8d.v"; IV=${IVERILOG:-iverilog}; VV=${VVP:-vvp}
fail=0; today=$(date -Is); LONG=${LONG:-1}; RCYC=${RCYC:-1000000}
echo "test,netlist,seed,date,result,log" > $D/results.csv
declare -A NET=( [synth]=out/2_synth/mapped.v [routed]=out/7_finish/chip.v )
sed 's/^module doorbell_chip\b/module doorbell_chip_rtl/' rtl/doorbell_chip.v > $D/rtl_chip.v
for n in synth routed; do
    python3 scripts/gen_cmp.py ${NET[$n]} $D/cmp_flops_$n.vh || { echo "GLS $n flop matching FAIL"; exit 1; }
    sed -E 's/^module doorbell_chip\b/module doorbell_chip_gate/' ${NET[$n]} > $D/gate_$n.v
    mkdir -p $D/$n; cp $D/cmp_flops_$n.vh $D/$n/cmp_flops.vh
    $IV -g2012 -gspecify -Ttyp -DGATE -o $D/feat_$n.vvp "$CELLS" sim/power_pad_models.v ${NET[$n]} tb/tb_features.v > $D/feat_${n}_build.log 2>&1 || { echo "GLS $n features COMPILE FAIL"; fail=1; }
    $IV -g2012 -gspecify -Ttyp -I$D/$n -o $D/cmp_$n.vvp "$CELLS" sim/power_pad_models.v rtl/doorbell.v $D/rtl_chip.v $D/gate_$n.v tb/tb_cmp.v > $D/cmp_${n}_build.log 2>&1 || { echo "GLS $n compare COMPILE FAIL"; fail=1; }
done
tests="T01 T02 T03 T04 T05 T06 T08"; [ "$LONG" = 1 ] && tests="$tests T07 T07b T08s"
pids=()
for n in synth routed; do
    for t in $tests; do ( $VV $D/feat_$n.vvp +test=$t +seed=1 > $D/feat_${n}_$t.log 2>&1 ) & pids+=($!); done
    for s in 1 2 3; do ( $VV $D/cmp_$n.vvp +rcyc=$RCYC +seed=$s +long=$([ "$LONG" = 1 ] && [ $s = 1 ] && echo 1 || echo 0) > $D/cmp_${n}_s$s.log 2>&1 ) & pids+=($!); done
done
( cp $D/cmp_flops_routed.vh $D/cmp_flops.vh; python3 scripts/netlist_mutation.py out/7_finish/chip.v $D/mutants 8 > $D/netlist_mutation.txt 2>&1 ) & pids+=($!)
wait "${pids[@]}"
for n in synth routed; do
    for t in $tests; do
        l=$D/feat_${n}_$t.log; r=$(grep -E "^TEST $t " $l | awk '{print $3}'); [ -z "$r" ] && r=NORESULT
        grep -q 'LOCKSTEP checks=[0-9]* mismatches=0' $l || r=FAIL
        echo "$t,$n,1,$today,$r,$l" >> $D/results.csv; [ "$r" = PASS ] || { echo "GLS $n $t: $r"; fail=1; }
    done
    for s in 1 2 3; do
        l=$D/cmp_${n}_s$s.log; r=PASS; grep -q 'CMP_DONE mismatches=0' $l || r=FAIL
        [ "$LONG" = 1 ] && [ $s = 1 ] && { grep -q 'sleeps=[1-9]' $l || { r=FAIL; echo "GLS $n compare: the sleep phase never entered sleep"; }; }
        echo "CMP,$n,$s,$today,$r,$l" >> $D/results.csv; [ $r = PASS ] || { echo "GLS $n compare seed $s FAIL"; fail=1; }
    done
    echo "GLS $n: $(grep -h 'CMP flops' $D/cmp_${n}_s*.log | awk '{c+=substr($3,8)} END{print c}') cycles compared over 3 seeds, $(grep -h 'CMP flops' $D/cmp_${n}_s1.log | sed 's/CMP flops=\([0-9]*\).*/\1/') flops + outputs, sleep entered $(grep -h 'CMP flops' $D/cmp_${n}_s1.log | sed 's/.*sleeps=\([0-9]*\).*/\1/') time(s); features: $(grep -v "^CMP" $D/results.csv | grep -c ",$n,.*PASS")/$(echo $tests | wc -w) tests PASS; flops toggled in the compare: $(grep -h "TOGGLE flops_toggled" $D/cmp_${n}_s1.log | sed "s/.*=//")"
done
tail -2 $D/netlist_mutation.txt; grep -q 'NETLIST MUTATION PASS' $D/netlist_mutation.txt || fail=1
echo "GLS VERIF $([ $fail -eq 0 ] && echo PASS || echo FAIL)"; exit $fail
