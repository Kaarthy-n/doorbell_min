#!/usr/bin/env bash
# 9 verify — SCL's own KLayout DRC deck on the framed GDS; SCL LVS deck against the routed netlist with power pins.
set -uo pipefail
D=out/9_verify; source scl/scl_cp8d.sh
gds=$PWD/out/8_gds/doorbell_chip.gds; top=doorbell_chip
scl_require "$scl_drc_deck" "$scl_lvs_deck" "$scl_cell_cdl" "$scl_verilog2spice"
"$KLAYOUT" -b -r "$scl_drc_deck" -rd input="$gds" -rd top_cell=$top -rd report1="$PWD/$D/drc.lyrdb" > $D/drc.log 2>&1
python3 "$REF/11_physical_verification/scripts/summarize_klayout_drc.py" $D/drc.lyrdb > $D/drc_summary.txt 2>&1 \
    && echo "DRC PASS" || { echo "DRC FAIL"; head -30 $D/drc_summary.txt; }
python3 scripts/drc_report.py "$scl_drc_deck" $D/drc.lyrdb > $D/drc_rules.txt 2>&1 \
    && echo "DRC RULES PASS ($(grep -oP 'rules_in_report=\K[0-9]+' $D/drc_rules.txt) rules, deck v$(grep -oP 'deck_version=\K\S+' $D/drc_rules.txt))" \
    || { echo "DRC RULES FAIL"; grep -vE '^ +0  ' $D/drc_rules.txt | head -30; }
cp "$scl_cell_cdl" $D/
python3 "$scl_verilog2spice" -spice "$D/$(basename "$scl_cell_cdl")" -verilog out/7_finish/chip_pwr.v \
    -output $D/$top.cdl -pos_pwr "$scl_power_net" -neg_pwr "$scl_ground_net" -delimiter > $D/verilog2spice.log 2>&1
# The SCL frame's unused pad slots keep the frame's SPAD00/ASPAD00 (nothing from the frame is dropped): add them.
python3 - "$D/$top.cdl" out/8_gds/frame_dummy_pads.cdl <<'PY'
import sys
cdl, add = sys.argv[1:]; L = open(cdl).read().split("\n"); extra = open(add).read().rstrip("\n")
i = max(k for k, l in enumerate(L) if l.upper().startswith(".ENDS"))
L[i:i] = [extra]; open(cdl, "w").write("\n".join(L))
PY
"$KLAYOUT" -b -r "$scl_lvs_deck" -rd input="$gds" -rd top_cell=$top -rd schematic1="$PWD/$D/$top.cdl" \
    -rd target_netlist1="$PWD/$D/${top}_extracted.cir" -rd report="$PWD/$D/$top.lvsdb" > $D/lvs.log 2>&1
grep -q "Congratulations! Netlists match." $D/lvs.log && echo "LVS PASS" || echo "LVS FAIL"
