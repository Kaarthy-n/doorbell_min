#!/usr/bin/env bash
# 13 package — submission candidate + evidence bundle in out/13_package/ (never in git).
# Names per checklist 10: <silicon no.>_<design>_<ddmmyyyy>_v<n>.gds, _drc.txt for the DRC report, .txt for the MD5.
# The MD5 is generated last, from the exact file that is copied. Env: SILICON_NO DESIGN_NAME VERSION.
set -euo pipefail
D=out/13_package; source scl/scl_cp8d.sh
sn=${SILICON_NO:-SNXXXX}; base="${sn}_${DESIGN_NAME}_$(date +%d%m%Y)_v${VERSION}"
rm -rf $D/release; mkdir -p $D/release/evidence
cp out/8_gds/doorbell_chip.gds $D/release/$base.gds
{ echo "# DRC report for $base.gds"
  echo "top_cell=doorbell_chip   (checklist 7: must be renamed to the silicon number before upload)"
  echo "drc_deck=$scl_drc_deck"; echo "drc_deck_sha256=$(sha256sum "$scl_drc_deck" | cut -d' ' -f1)"
  echo "drc_deck_mtime=$(date -r "$scl_drc_deck" -Is)"; echo "klayout=$("$KLAYOUT" -v)"
  echo "run_date=$(date -r out/9_verify/status.txt -Is)"; echo "gds_md5=$(md5sum $D/release/$base.gds | cut -d' ' -f1)"; echo
  cat out/9_verify/status.txt; echo; cat out/9_verify/drc_summary.txt; echo
  echo "# Router stub fix (scripts/fix_m2_stub.py):"; cat out/8_gds/fix_m2_stub.log; } > $D/release/${base}_drc.txt
E=$D/release/evidence
cp out/9_verify/status.txt                $E/drc_lvs_status.txt
cp out/9_verify/drc_summary.txt           $E/drc_summary.txt
cp out/10_sta/summary.txt                 $E/sta_summary.txt
cp out/11_gls/summary.txt                 $E/gls_summary.txt
cp out/12_structure/gds_structure.txt     $E/gds_structure.txt
cp out/3_floorplan/pg_check.log           $E/power_grid_floorplan.log
cp out/7_finish/pg_check.log              $E/power_grid_routed.log
cp out/8_gds/fix_m2_stub.log              $E/fix_m2_stub.log
cp out/7_finish/chip.v out/7_finish/chip_pwr.v out/6_route/route.def $E/
for f in rtl gate_zero sdf_slow sdf_fast; do cp out/11_gls/$f.log $E/gls_$f.log; done
(git rev-parse HEAD 2>/dev/null || echo "not a git checkout"; git status --porcelain 2>/dev/null | head -5) > $D/release/evidence/source_commit.txt
make -s status > $D/release/evidence/flow_status.txt 2>&1 || true
(cd $D/release && sha256sum "$base.gds" "${base}_drc.txt" evidence/* > SHA256SUMS.txt && md5sum "$base.gds" > "$base.txt")
echo "PACKAGE $D/release/$base.gds md5 $(cut -d' ' -f1 $D/release/$base.txt)"
