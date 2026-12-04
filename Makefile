# doorbell_chip RTL -> GDS, SCL CP8D 0.8 um, 3 mm frame.
#   make            full flow          make <stage>    up to and including that stage
#   make status     what is done       make clean      delete out/
# Each stage writes out/<N_stage>/ and a .ok stamp only when its checks pass. A stage reruns when its
# inputs or its script change; everything after it reruns too. A failed stage leaves earlier ones intact.
include env.mk
include release.env
export SILICON_NO DESIGN_NAME VERSION SN_GDS SN_X_UM SN_Y_UM LOGO_GDS LOGO_X_UM LOGO_Y_UM
SHELL := /bin/bash
.SHELLFLAGS := -eo pipefail -c
O := out

# ok <log> : fail if the log has an error line
define ok
	! grep -nE '^\[ERROR|^Error:|^ERROR|Traceback' $(1) | head -5 | grep . || (echo "FAILED: see $(1)"; exit 1)
endef

all: package

# 1 ---------------------------------------------------------------- PDK-derived views
prep: $(O)/1_prep/.ok
$(O)/1_prep/.ok: scripts/prep.py scripts/pin_fixes.py
	@mkdir -p $(@D)
	python3 scripts/prep.py $(@D) | tee $(@D)/prep.log
	OUT_TCL=$(@D)/pin_fixes.tcl $(KLAYOUT) -b -r scripts/pin_fixes.py 2>&1 | tee -a $(@D)/prep.log
	@touch $@

# 2 ---------------------------------------------------------------- synthesis
synth: $(O)/2_synth/.ok
$(O)/2_synth/.ok: $(O)/1_prep/.ok scripts/synth.ys rtl/doorbell.v rtl/doorbell_chip.v
	@mkdir -p $(@D)
	$(YOSYS) -s scripts/synth.ys > $(@D)/synth.log 2>&1 || (tail -20 $(@D)/synth.log; exit 1)
	$(call ok,$(@D)/synth.log)
	@! grep -q 'did not match any module' $(@D)/synth.log || (echo 'FAILED: yosys selection warning (stray argument)'; exit 1)
	@! grep -qE 'VDDCON|VSSCON' $(@D)/mapped.v || (echo "FAILED: tie cells in netlist"; exit 1)
	@grep -E 'Chip area|cells$$|DFCL11' $(@D)/stat.txt | head -4
	@touch $@

# 3 ---------------------------------------------------------------- floorplan + power grid
floorplan: $(O)/3_floorplan/.ok
$(O)/3_floorplan/.ok: $(O)/2_synth/.ok scripts/frame_pads.py scripts/floorplan.tcl scripts/power_ties.tcl scripts/common.tcl scripts/pg_check.tcl
	@mkdir -p $(@D)
	FRAME=$(FRAME_GDS) PAD_TCL=$(@D)/frame_pads.tcl GEOMETRY_TCL=$(@D)/frame_geometry.tcl POWER_TCL=$(@D)/frame_power_geometry.tcl \
	  $(KLAYOUT) -b -r scripts/frame_pads.py > $(@D)/frame_pads.log 2>&1 || (tail $(@D)/frame_pads.log; exit 1)
	$(OR) -no_splash -exit scripts/floorplan.tcl > $(@D)/floorplan.log 2>&1 || true
	$(call ok,$(@D)/floorplan.log)
	@grep -q FLOORPLAN_DONE $(@D)/floorplan.log
	ODB=$(@D)/floorplan.odb OUTDIR=$(@D) $(OR) -no_splash -exit scripts/pg_check.tcl > $(@D)/pg_check.log 2>&1
	@grep '^PG' $(@D)/pg_check.log; test $$(grep -c '^PG .* OK$$' $(@D)/pg_check.log) -eq 2 || (echo 'FAILED: power grid not connected'; exit 1)
	@touch $@

# 4 ---------------------------------------------------------------- placement
place: $(O)/4_place/.ok
$(O)/4_place/.ok: $(O)/3_floorplan/.ok scripts/place.tcl scripts/place_pad_drivers.tcl
	@mkdir -p $(@D)
	$(OR) -no_splash -exit scripts/place.tcl > $(@D)/place.log 2>&1 || true
	$(call ok,$(@D)/place.log)
	@grep -q PLACE_DONE $(@D)/place.log
	@grep -E 'GPL-1004|DPL-0009' $(@D)/place.log | sed 's/^/  /'
	@touch $@

# 5 ---------------------------------------------------------------- clock tree
cts: $(O)/5_cts/.ok
$(O)/5_cts/.ok: $(O)/4_place/.ok scripts/cts.tcl scripts/clock_parity.tcl
	@mkdir -p $(@D)
	$(OR) -no_splash -exit scripts/cts.tcl > $(@D)/cts.log 2>&1 || true
	$(call ok,$(@D)/cts.log)
	@grep -q CTS_DONE $(@D)/cts.log
	ODB=$(@D)/cts.odb $(OR) -no_splash -exit scripts/clock_parity.tcl > $(@D)/clock_parity.log 2>&1
	@grep CLKPARITY $(@D)/clock_parity.log; grep -q 'odd=0 other=0' $(@D)/clock_parity.log || (echo 'FAILED: clock polarity'; exit 1)
	@grep -E 'CTS-0005|CTS-0007|CTS-0010|CTS-0015|CTS-0018|CTS-0098|setup skew' $(@D)/cts.log | sed 's/^/  /' | head -8
	@touch $@

# 6 ---------------------------------------------------------------- routing
route: $(O)/6_route/.ok
$(O)/6_route/.ok: $(O)/5_cts/.ok scripts/route.tcl scripts/skip_port_nets.tcl
	@mkdir -p $(@D)
	$(OR) -no_splash -exit scripts/route.tcl > $(@D)/route.log 2>&1 || true
	$(call ok,$(@D)/route.log)
	@grep -q ROUTE_DONE $(@D)/route.log
	@echo "  violations per iteration: $$(grep -oP 'Number of violations = \K[0-9]+' $(@D)/route.log | paste -sd' ')"
	@test $$(grep -c 'violation type' $(@D)/drc.rpt || true) -eq 0 || (echo 'FAILED: detailed route has violations'; exit 1)
	@touch $@

# 7 ---------------------------------------------------------------- netlists + routed power-grid check
finish: $(O)/7_finish/.ok
$(O)/7_finish/.ok: $(O)/6_route/.ok scripts/finish.tcl scripts/pg_check.tcl
	@mkdir -p $(@D)
	$(OR) -no_splash -exit scripts/finish.tcl > $(@D)/finish.log 2>&1 || true
	$(call ok,$(@D)/finish.log)
	@grep -q FINISH_DONE $(@D)/finish.log
	ODB=$(O)/6_route/route.odb OUTDIR=$(@D) $(OR) -no_splash -exit scripts/pg_check.tcl > $(@D)/pg_check.log 2>&1
	@grep '^PG' $(@D)/pg_check.log; test $$(grep -c '^PG .* OK$$' $(@D)/pg_check.log) -eq 2 || (echo 'FAILED: power grid'; exit 1)
	@touch $@

# 8 ---------------------------------------------------------------- GDS
gds: $(O)/8_gds/.ok
$(O)/8_gds/.ok: $(O)/7_finish/.ok scripts/gds.sh scripts/fix_m2_stub.py scripts/patch_streamout.py scripts/merge_frame.py release.env $(SN_GDS) $(LOGO_GDS)
	@mkdir -p $(@D)
	bash scripts/gds.sh
	@grep -vE 'No mapping for|FOREIGN name' $(@D)/streamout.log | grep -iE 'error|warning' && exit 1 || true
	@touch $@

# 9 ---------------------------------------------------------------- DRC + LVS (SCL decks)
verify: $(O)/9_verify/.ok
$(O)/9_verify/.ok: $(O)/8_gds/.ok scripts/verify.sh scripts/drc_report.py
	@mkdir -p $(@D)
	bash scripts/verify.sh | tee $(@D)/status.txt
	@grep -q 'DRC PASS' $(@D)/status.txt && grep -q 'DRC RULES PASS' $(@D)/status.txt && grep -q 'LVS PASS' $(@D)/status.txt
	@touch $@

# 10 --------------------------------------------------------------- STA, wire RC x0.5 .. x2.0
sta: $(O)/10_sta/.ok
$(O)/10_sta/.ok: $(O)/7_finish/.ok scripts/sta.tcl scripts/sta_summary.py
	@mkdir -p $(@D)
	@for s in 0.5 1.0 1.5 2.0; do RC_SCALE=$$s $(OR) -no_splash -exit scripts/sta.tcl > $(@D)/sta_$$s.log 2>&1; grep -q STA_DONE $(@D)/sta_$$s.log || { echo "STA x$$s failed"; exit 1; }; done
	python3 scripts/sta_summary.py $(@D) | tee $(@D)/summary.txt
	@touch $@

# 10b -------------------------------------------------------------- async reset recovery / removal (checklist 42)
# DFCL11 t_rem / t_rec from SPICE (ngspice, SCL level-49 models, SCL extracted cell); takes a few minutes
spice: $(O)/14_spice/.ok
$(O)/14_spice/.ok: scripts/spice_trem.py
	@mkdir -p $(@D)
	python3 scripts/spice_trem.py $(@D) | tee $(@D)/summary.txt
	@touch $@

resetcheck: $(O)/10b_reset/.ok
$(O)/10b_reset/.ok: $(O)/7_finish/.ok $(O)/14_spice/.ok scripts/sta_reset_check.tcl scripts/reset_check.py scripts/spice_reset_driver.py sdc/doorbell.sdc
	@mkdir -p $(@D)
	@for sc in slow fast; do for s in 0.5 1.0 1.5 2.0; do SCENE=$$sc RC_SCALE=$$s $(OR) -no_splash -exit scripts/sta_reset_check.tcl > $(@D)/reset_$${sc}_$$s.log 2>&1; grep -q RSTCHK_DONE $(@D)/reset_$${sc}_$$s.log || { echo "reset check $$sc x$$s failed"; exit 1; }; done; done
	python3 scripts/spice_reset_driver.py $(@D) $(O)/14_spice/models | tee $(@D)/driver_summary.txt
	python3 scripts/reset_check.py $(@D) $(O)/14_spice/spice_trem.json $(@D)/spice_driver.json | tee $(@D)/summary.txt
	@touch $@

# 11 --------------------------------------------------------------- SDF + simulations
gls: $(O)/11_gls/.ok
$(O)/11_gls/.ok: $(O)/7_finish/.ok scripts/write_sdf.tcl scripts/gls.sh $(wildcard sim/*.v) rtl/doorbell.v rtl/doorbell_chip.v
	@mkdir -p $(@D)
	$(OR) -no_splash -exit scripts/write_sdf.tcl > $(@D)/write_sdf.log 2>&1 || true
	$(call ok,$(@D)/write_sdf.log)
	@grep -q SDF_DONE $(@D)/write_sdf.log
	bash scripts/gls.sh | tee $(@D)/summary.txt
	@touch $@

# 11a -------------------------------------------------------------- RTL verification (checklist 15-19): tests, mutation check, coverage
rtlverif: $(O)/11a_rtl/.ok
$(O)/11a_rtl/.ok: rtl/doorbell.v rtl/doorbell_chip.v tb/tb_features.v tb/models/pad_stubs.v tb/coverage_exclusions.txt scripts/rtl_verify.sh scripts/rtl_mutation.py
	@mkdir -p $(O)
	bash scripts/rtl_verify.sh | tee $(O)/rtlverif_summary.txt
	@grep -q 'RTL VERIF PASS' $(O)/rtlverif_summary.txt
	@touch $@

# 11b -------------------------------------------------------------- gate-level verification (checklist 20, 23): features + RTL-vs-gate compare
glsverif: $(O)/11b_gls/.ok
$(O)/11b_gls/.ok: $(O)/7_finish/.ok $(O)/2_synth/.ok tb/tb_features.v tb/tb_cmp.v scripts/gls_verify.sh scripts/gen_cmp.py scripts/netlist_mutation.py
	@mkdir -p $(O)
	bash scripts/gls_verify.sh | tee $(O)/glsverif_summary.txt
	@grep -q 'GLS VERIF PASS' $(O)/glsverif_summary.txt
	@touch $@

# 12 --------------------------------------------------------------- GDS structure (checklist 7)
structure: $(O)/12_structure/.ok
$(O)/12_structure/.ok: $(O)/9_verify/.ok scripts/gds_structure.py
	@mkdir -p $(@D)
	$(KLAYOUT) -b -r scripts/gds_structure.py -rd gds=$(CURDIR)/$(O)/8_gds/doorbell_chip.gds -rd top=doorbell_chip -rd die_um=3000 > $(@D)/gds_structure.txt 2>&1 || true
	@cat $(@D)/gds_structure.txt | grep -E '^(PASS|WARN|FAIL)'
	@grep -q '^PASS' $(@D)/gds_structure.txt && ! grep -q '^FAIL' $(@D)/gds_structure.txt || (echo 'FAILED: GDS structure'; exit 1)
	@touch $@

# 13 --------------------------------------------------------------- submission package (checklist 10)
package: $(O)/13_package/.ok
$(O)/13_package/.ok: $(O)/12_structure/.ok $(O)/10_sta/.ok $(O)/11_gls/.ok scripts/package.sh release.env
	@mkdir -p $(@D)
	bash scripts/package.sh | tee $(@D)/package.log
	@touch $@

status:
	@for s in 1_prep 2_synth 3_floorplan 4_place 5_cts 6_route 7_finish 8_gds 9_verify 10_sta 11_gls 12_structure 13_package; do \
	  if [ -f $(O)/$$s/.ok ]; then echo "done  $$s  $$(date -r $(O)/$$s/.ok '+%H:%M:%S')"; \
	  elif [ -d $(O)/$$s ]; then echo "FAIL  $$s"; else echo "-     $$s"; fi; done

clean:
	rm -rf $(O)

.PHONY: all prep synth floorplan place cts route finish gds verify sta spice resetcheck gls rtlverif glsverif structure package status clean
