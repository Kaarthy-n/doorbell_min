#!/usr/bin/env bash
# 11 gls — four simulations at a 200 ns clock: RTL, zero-delay gate, SDF slow (-Tmax), SDF fast (-Tmin).
# SDF runs use -ginterconnect so wire delays are annotated (without it Icarus drops every INTERCONNECT entry).
# Icarus cannot evaluate setup/hold timing checks (TIMINGCHECK): those are covered by STA, not here.
set -uo pipefail
D=out/11_gls; CELLS="$PDK_ROOT/$PDK/libs.ref/digital_cp8d/verilog/cp8d.v"; fail=0
sed "s|results/doorbell_chip_|$D/doorbell_chip_|" sim/tb_sdf_slow.v > $D/tb_sdf_slow.v
sed "s|results/doorbell_chip_|$D/doorbell_chip_|" sim/tb_sdf_fast.v > $D/tb_sdf_fast.v
run() {  # name corner extra-flags netlist testbench
    "$IVERILOG" -gspecify $3 $2 -o $D/$1.vvp "$CELLS" sim/power_pad_models.v $4 $5 > $D/$1_build.log 2>&1 || { echo "GLS $1 COMPILE FAIL"; fail=1; return; }
    "$VVP" $D/$1.vvp > $D/$1.log 2>&1
    local n=0 l; for l in 'RESET seg=0111111' 'PRESS1 seg=0000110 led=1' 'PRESS2 seg=1011011 led=1' 'PRESS3 seg=1001111 led=1'; do grep -Fq "$l" $D/$1.log && n=$((n+1)); done
    local e=$(grep -cE 'SDF ERROR|^Error' $D/$1.log)
    echo "GLS $1: $n/4 expected lines, $e SDF/annotation errors"
    [ $n -eq 4 ] && [ $e -eq 0 ] || fail=1
}
run rtl       -Ttyp ""              "rtl/doorbell.v rtl/doorbell_chip.v" sim/tb_vcd_200_disp.v
run gate_zero -Ttyp ""              out/7_finish/chip.v                  sim/tb_vcd_200_disp.v
run sdf_slow  -Tmax -ginterconnect  out/7_finish/chip.v                  $D/tb_sdf_slow.v
run sdf_fast  -Tmin -ginterconnect  out/7_finish/chip.v                  $D/tb_sdf_fast.v
# restructured sleep_fsm vs the original state machine (random activity, reset mid-run); must report errors=0
"$IVERILOG" -o $D/sleep_equiv.vvp rtl/doorbell.v sim/sleep_fsm_old.v sim/tb_sleep_equiv.v > $D/sleep_equiv_build.log 2>&1
"$VVP" $D/sleep_equiv.vvp > $D/sleep_equiv.log 2>&1
grep SLEEP_EQUIV $D/sleep_equiv.log; grep -q 'SLEEP_EQUIV errors=0 ' $D/sleep_equiv.log || fail=1
exit $fail
