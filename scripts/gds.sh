#!/usr/bin/env bash
# 8 gds — routed DEF -> GDS with SCL's cell, pad and corner GDS (reference streamout.py, patched), then merged
# into the SCL 3 mm frame. The DEF is out/6_route/route.def, the same database STA and LVS use.
set -euo pipefail
D=out/8_gds; ref="$PDK_ROOT/$PDK/libs.ref/digital_cp8d"; tech="$PDK_ROOT/$PDK/libs.tech"
python3 scripts/patch_streamout.py "$REF/10_gds/streamout.py" $D/streamout.py
cp "$tech/klayout/tech/scl_cp8d.map" $D/layer.map
awk '$1=="NAME"{split($2,r,"/"); print "NAME " r[1] "/PIN " $3 " " $4}' "$tech/klayout/tech/scl_cp8d.map" >> $D/layer.map
"$KLAYOUT" -b -r $D/streamout.py -rd input_def="$PWD/out/6_route/route.def" -rd output_gds="$PWD/$D/chip_unframed.gds" \
    -rd tech_lef="$tech/openlane/digital_cp8d/lef/tech_cp8d.lef" -rd cell_lef="$ref/lef/core_cp8d.lef" \
    -rd cell_gds="$ref/gds/std_cells_cp8d.gds" -rd layer_map="$PWD/$D/layer.map" -rd work_dir="$PWD/$D" \
    -rd top_cell=doorbell_chip > $D/streamout.log 2>&1
# SCL DRC 10.2.1 diagonal-width markers on router wire stubs: extend the stub (scripts/fix_m2_stub.py), logged.
source scl/scl_cp8d.sh
"$KLAYOUT" -b -r "$scl_drc_deck" -rd input="$PWD/$D/chip_unframed.gds" -rd top_cell=doorbell_chip -rd report1="$PWD/$D/pre_drc.lyrdb" > $D/pre_drc.log 2>&1
"$KLAYOUT" -b -r scripts/fix_m2_stub.py -rd SRC="$PWD/$D/chip_unframed.gds" -rd DST="$PWD/$D/chip_fixed.gds" -rd RDB="$PWD/$D/pre_drc.lyrdb" > $D/fix_m2_stub.log 2>&1 || true
cat $D/fix_m2_stub.log
test -s $D/chip_fixed.gds && mv $D/chip_fixed.gds $D/chip_unframed.gds
rm -f "$PWD/$D/doorbell_chip.gds" "$PWD/$D/doorbell_chip.gds.err"   # a refused merge must not leave a stale GDS behind
FRAME="$FRAME_GDS" DUMMY_CDL="$PWD/$D/frame_dummy_pads.cdl" SN_GDS="${SN_GDS:-}" SN_X_UM="${SN_X_UM:-}" SN_Y_UM="${SN_Y_UM:-}" LOGO_GDS="${LOGO_GDS:-}" LOGO_X_UM="${LOGO_X_UM:-}" LOGO_Y_UM="${LOGO_Y_UM:-}" CHIP="$PWD/$D/chip_unframed.gds" OUT="$PWD/$D/doorbell_chip.gds" \
    "$KLAYOUT" -b -r scripts/merge_frame.py > $D/merge_frame.log 2>&1
if [ -s "$D/doorbell_chip.gds.err" ]; then echo "GDS FAILED: $(cat $D/doorbell_chip.gds.err)"; exit 1; fi
test -s $D/doorbell_chip.gds || { echo "GDS FAILED: merge_frame wrote no GDS, see $D/merge_frame.log"; tail -5 $D/merge_frame.log; exit 1; }
echo "GDS_DONE $(stat -c %s $D/doorbell_chip.gds) bytes"
