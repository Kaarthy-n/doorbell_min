#!/usr/bin/env bash
# 13 package — submission candidate + evidence bundle in out/13_package/ (never in git).
# Names per checklist 10: <silicon no.>_<design>_<ddmmyyyy>_v<n>.gds, _drc.txt for the DRC report, .txt for the MD5.
# The MD5 is generated last, from the exact file that is copied. Env: SILICON_NO DESIGN_NAME VERSION.
set -euo pipefail
D=out/13_package; source scl/scl_cp8d.sh
sn=${SILICON_NO:-SNXXXX}; base="${sn}_${DESIGN_NAME}_$(date +%d%m%Y)_v${VERSION}"
dirty=$(git status --porcelain --untracked-files=no 2>/dev/null || echo "not a git checkout")
if [ -n "$dirty" ] && [ "${ALLOW_DIRTY:-0}" != 1 ]; then
  echo "FAILED: working tree has uncommitted changes; commit first (or ALLOW_DIRTY=1 for a scratch package)"; echo "$dirty" | head; exit 1; fi
rm -rf $D/release; mkdir -p $D/release/evidence
{ git rev-parse HEAD; [ -z "$dirty" ] && echo clean || echo "DIRTY (ALLOW_DIRTY=1)"; } | paste -sd' ' > $D/commit.txt
if [ -n "${SILICON_NO:-}" ]; then
  "$KLAYOUT" -b -r scripts/rename_top.py -rd src="$PWD/out/8_gds/doorbell_chip.gds" -rd dst="$PWD/$D/release/$base.gds" -rd new="$SILICON_NO" > $D/rename_top.log 2>&1 \
    && test -s $D/release/$base.gds || { echo "FAILED: top-cell rename"; cat $D/rename_top.log; exit 1; }
  top=$SILICON_NO
  # Checklist 44/45: SCL DRC and the structure check on the exact release file.
  "$KLAYOUT" -b -r "$scl_drc_deck" -rd input="$PWD/$D/release/$base.gds" -rd top_cell=$top -rd report1="$PWD/$D/release_drc.lyrdb" > $D/release_drc.log 2>&1
  python3 "$REF/11_physical_verification/scripts/summarize_klayout_drc.py" $D/release_drc.lyrdb > $D/release_drc_summary.txt 2>&1 \
    || { echo "FAILED: SCL DRC on the release file"; head -30 $D/release_drc_summary.txt; exit 1; }
  "$KLAYOUT" -b -r scripts/gds_structure.py -rd gds="$PWD/$D/release/$base.gds" -rd top=$top -rd die_um=3000 > $D/release_structure.txt 2>&1
  ! grep -q '^FAIL' $D/release_structure.txt || { echo "FAILED: structure check on the release file"; grep '^FAIL' $D/release_structure.txt; exit 1; }
else
  top=doorbell_chip; cp out/8_gds/doorbell_chip.gds $D/release/$base.gds
fi
{ echo "# DRC report for $base.gds"
  echo "top_cell=$top"
  echo "klayout=$("$KLAYOUT" -v)"; echo "drc_deck_mtime=$(date -r "$scl_drc_deck" -Is)"
  echo "run_date=$(date -r out/9_verify/status.txt -Is)"; echo "gds_md5=$(md5sum $D/release/$base.gds | cut -d' ' -f1)"
  echo "source_commit=$(cat $D/commit.txt)"; echo
  cat out/9_verify/status.txt; echo; cat out/9_verify/drc_summary.txt; echo
  echo "# Per-rule counts (scripts/drc_report.py)"; cat out/9_verify/drc_rules.txt; echo
  echo "# Router stub fix (scripts/fix_m2_stub.py):"; cat out/8_gds/fix_m2_stub.log; } > $D/release/${base}_drc.txt
E=$D/release/evidence
cp out/9_verify/status.txt                $E/drc_lvs_status.txt
cp out/9_verify/drc_summary.txt           $E/drc_summary.txt
cp out/9_verify/drc_rules.txt             $E/drc_rules.txt
cp out/10_sta/summary.txt                 $E/sta_summary.txt
cp out/11_gls/summary.txt                 $E/gls_summary.txt
cp out/12_structure/gds_structure.txt     $E/gds_structure.txt
[ -f $D/release_structure.txt ] && cp $D/release_structure.txt $E/gds_structure_release.txt
[ -f $D/release_drc_summary.txt ] && cp $D/release_drc_summary.txt $E/drc_summary_release_file.txt
cp out/3_floorplan/pg_check.log           $E/power_grid_floorplan.log
cp out/7_finish/pg_check.log              $E/power_grid_routed.log
cp out/8_gds/fix_m2_stub.log              $E/fix_m2_stub.log
cp out/7_finish/chip.v out/7_finish/chip_pwr.v out/6_route/route.def $E/
for f in rtl gate_zero sdf_slow sdf_fast; do cp out/11_gls/$f.log $E/gls_$f.log; done
cp $D/commit.txt $D/release/evidence/source_commit.txt
make -s status > $D/release/evidence/flow_status.txt 2>&1 || true
(cd $D/release && sha256sum "$base.gds" "${base}_drc.txt" evidence/* > SHA256SUMS.txt && md5sum "$base.gds" > "$base.txt")
echo "PACKAGE $D/release/$base.gds md5 $(cut -d' ' -f1 $D/release/$base.txt)"
