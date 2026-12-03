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
FRAME="$FRAME_GDS" CHIP="$PWD/$D/chip_unframed.gds" OUT="$PWD/$D/doorbell_chip.gds" \
    "$KLAYOUT" -b -r scripts/merge_frame.py > $D/merge_frame.log 2>&1
test -s $D/doorbell_chip.gds
echo "GDS_DONE $(stat -c %s $D/doorbell_chip.gds) bytes"
