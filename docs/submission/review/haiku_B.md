# Second-check report (reviewer B): items 54, 73, 81, 88, 89, 91, 92, 98, 99, 100, 102

Repo: /home/kaarthy/Projects/doorbell_min (read-only review; no flow stage run, nothing modified).

---

## Item 54 (section 7)
Wording (first 80): "Database unit 0.001 um. Origin at (0,0), and the top-right corner at an even whole micron equal to the die s"
Checked:
- out/12_structure/gds_structure.txt: "PASS database unit 0.001 um", "PASS bounding box (0,0;3000,3000) (expected (0,0;3000,3000))".
- Makefile:134 hard-codes `-rd die_um=3000`; die size is real, from out/3_floorplan/frame_pads.log: "SCL frame: frame3mmx3mm 3000.0 x 3000.0 um" and frame_geometry.tcl "set DIE_W 3000.000".
- My own read-only KLayout run (scratchpad script) on out/8_gds/doorbell_chip.gds and out/13_package/release/SNXXXX_doorbell_03122026_v0.gds: dbu 0.001, top cells ['doorbell_chip'], bbox (0,0;3000,3000).
Verdict: PASS. Origin (0,0), dbu 0.001, top-right (3000,3000) = die 3000x3000 from the SCL frame, an even whole micron.

## Item 73 (section 10, DRC report)
Wording (first 80): "The DRC report states the deck version and date, the KLayout version, the run date, the file MD5, the item"
Checked: out/13_package/release/SNXXXX_doorbell_03122026_v0_drc.txt
- Present: "klayout=KLayout 0.30.14", "run_date=2026-12-03T14:25:28+05:30", "gds_md5=08fe6a3c86410a6fb061744bf79fa2f8" (matches md5sum of the release GDS), "drc_deck_sha256=7348...86" (matches sha256sum of the deck), "drc_deck_mtime=2026-12-02T18:31:27+05:30".
- Deck version/date not stated in the report: the deck header (~/PDKs/scl_cp8d/libs.tech/klayout/tech/drc/drc.lydrc, lines 25-27) reads "Version 1.1, 16/09/2026". The report gives only a sha256 and a file mtime; neither is the deck's stated version or date.
- Items per rule not stated: the report gives only "KLayout DRC rule violations: 0" and "guideline findings: 0". Out/9_verify/drc.lyrdb has an empty <items></items> block (no per-rule breakdown).
- Explanation for remaining items: 0 remaining; the M2 stub fix is explained.
Verdict: FAIL. Missing: (a) the deck's stated version (1.1) and date (16/09/2026); (b) items per rule (report gives only a total of 0).

## Item 81 (section 10a, never in git)
Wording (first 80): "Never in git: the PDK, any file derived from it (LEF copies, GDS, DEF, routed or synthesised netlists, gen"
Checked:
- `git ls-files` = 48 files, including: rtl/, scripts/, sim/, scl/ (scl_cp8d.tcl is a project-written PDK view that says "Nothing here is copied from the PDK"), docs, Makefile, release.env, two PDFs. No *.gds/*.def/*.odb/*.lef/*.lib/*.spef/*.sdf/*.cdl/*.lyrdb/*.vcd, no frame_pads.tcl, no mapped.v/route_output*.v tracked. sim/power_pad_models.v holds only empty cell stubs (CORNER, PVDD01, PVSS01).
- .gitignore: /out/, *.gds, *.def, *.odb, *.lef, *.lib, *.spef, *.sdf, *.vcd, *.vvp. out/1_prep/pads_cp8d_snapped.lef is git-ignored (`git check-ignore`).
- `git status --short` is empty; HEAD = bff92bd.
- `bash scripts/pdk_guard.sh --all` -> "pdk_guard: ok (48 files checked)", exit 0. The builder's note says "all 46 files" on 2026-12-03; the count now is 48. The result (ok) is what matters, but the note's count is stale.
- Secret scan of tracked files (grep for keys/tokens/passwords/MACRO/SIZE/cell( markers): only code-comment hits, no secret values. release.env holds only the naming variables (not printed in full here).
Verdict: PASS. Caveat: the note's file count (46) does not match the current guard output (48).

## Item 88 (section 11, pdngen duplicate vias)
Wording (first 80): "pdngen duplicate vias: ring vias get placed twice on grids about 0.125 um apart, which shows up as hundreds"
Checked:
- out/8_gds/route.streamout.def SPECIALNETS: 336 via instances, 0 exact duplicate coordinates (my own parse).
- out/9_verify/drc.lyrdb: rules 9.1.1 "Exact via width = 1.5um" and 9.2.1 "Minimum via to via spacing violations = 1.5um" are listed; the file has an empty <items></items> block (0 items). out/9_verify/status.txt: "DRC PASS", "LVS PASS".
- Clean-up of the DEF was not done (no DEF dedup step in scripts/); it is not needed because the DEF has no duplicates. Cross-net clashes: LVS PASS (out/9_verify/status.txt, lvs.log).
Verdict: PASS. The defect is absent (verified: 0 duplicate vias, 0 via-width/spacing items), the DEF clean-up is therefore a no-op, and LVS PASS covers cross-net clashes.

## Item 89 (section 11, LEF without poly)
Wording (first 80): "LEF without poly: the router drops vias over cell poly and you get via-to-poly errors. Use a via blockage ov"
Checked:
- scripts/route.tcl line 27 calls scl_add_cell_via_keepouts (scl/physical_rules.tcl:56). Log: out/6_route/route.log "CP8D via keepouts: 409 poly-bearing cell interiors protected". This is an in-memory OpenROAD keepout on the cut layer, not a LEF blockage.
- scripts/prep.py adds no OBS to the project LEF (grep for OBS in prep.py: no hits). out/1_prep/pads_cp8d_snapped.lef has 22 OBS occurrences from the SCL pad LEF, not a project-added via blockage over poly.
- Route DRC: Makefile:82 fails the stage if out/6_route/drc.rpt has violations; out/6_route/drc.rpt and out/9_verify/drc_summary.txt show 0 violations after the final route.
Verdict: FAIL. Missing: the wording asks for "a via blockage over poly in the project LEF"; the evidence is an in-memory router keepout in route.tcl. Its effect may be equivalent, but the stated mechanism (project LEF) is not met. "Rerun DRC after every reroute" is supported by the Makefile route check, but only the final-route DRC is cited.

## Item 91 (section 11, off-grid pad LEF pins, DRT-0416)
Wording (first 80): "Off-grid pad LEF pins (DRT-0416): use a snapped project copy of the pad LEF."
Checked:
- scripts/prep.py (docstring and line 55): writes out/1_prep/pads_cp8d_snapped.lef; log: "pads_cp8d_snapped.lef : 4548 shapes snapped to 0.01 um".
- scripts/common.tcl:6 sets pad_lef = out/1_prep/pads_cp8d_snapped.lef; floorplan.tcl:14 reads it with read_lef $pad_lef. No flow script reads libs.ref/.../pads_cp8d.lef directly.
- My check: all 18,326 numeric tokens in the snapped LEF are on the 0.01 um grid.
- DRT-0416: 0 occurrences in out/6_route/route.log.
Verdict: PASS.

## Item 92 (section 11, unusable pad power pins)
Wording (first 80): "Unusable pad power pins in the LEF: connect power through straps to the frame metal and the frame buses, the"
Checked:
- scripts/power_ties.tcl header: GROUND pad -> ring 10 um metal2 straps from PVSS01 pads; corner VDD pin -> frame VDD band via + metal2 + via. floorplan.tcl:75 sources it.
- floorplan.log: "TIE GROUND u_pad_vss0 strap x 289.9..572.8 y 1820.6..1830.6"; "TIE VDD IO_CORNER_SOUTH_WEST_INST ..." (4 corners).
- Independent-ish checks: out/3_floorplan/pg_check.log and out/7_finish/pg_check.log: "PG VDD OK", "PG GROUND OK" (OpenROAD check_power_grid, which is the same tool family as routing). LVS (KLayout, SCL deck): PASS.
Verdict: PASS. The "independent check" is LVS PASS (KLayout, separate from OpenROAD) plus the grid check.

## Item 98 (section 11, set_wire_rc before CTS and repair)
Wording (first 80): "No set_wire_rc before CTS and repair: slews blow up at realistic wire cap."
Checked:
- scripts/cts.tcl lines 15-16: set_wire_rc -signal / -clock set, then line 17 estimate_parasitics, then line 25 clock_tree_synthesis. out/5_cts/cts.log: "CTS settings: wire RC x1.5".
- Repair: no repair_design / repair_timing command exists in scripts/ or scl/ (grep). The "repair" part of the wording therefore does not apply to this flow.
Verdict: PASS. RC is set before CTS (verified ordering). No repair step exists in the flow.

## Item 99 (section 11, STA defaults)
Wording (first 80): "STA defaults: stale wire-cap files and default periods give misleading numbers."
Checked:
- scripts/sta.tcl lines 12-16: RC computed in-script from SCL tech numbers and set with set_wire_rc / set_layer_rc (no wire-cap file read).
- sdc/doorbell.sdc line 5: "create_clock -name clk -period 200 [get_ports clk]" (explicit 200 ns period).
Verdict: PASS.

## Item 100 (section 11, off-grid or odd SCL names)
Wording (first 80): "Off-grid or odd names that come from SCL: frame labels, pad cells and the logo are as delivered. Report the"
Checked:
- Reported: out/12_structure/gds_structure.txt: "WARN top-cell shape/label points off the 0.005 um grid: 7 of 3517 shapes (frame geometry as delivered by SCL is reported, not edited)"; out/8_gds/streamout.log: "Warning: FOREIGN name SPAD00 differs from MACRO ASPAD00 (... pads_cp8d.lef)".
- Not edited: scripts/merge_frame.py only reads names and checks GROUND/VDD labels; fix_m2_stub.py extends router metal2 stubs in the top cell (its header says SCL cells are not touched). Not a full proof that no frame label was edited.
- Logo: NO evidence. No logo cell, layer or name appears in the scripts, the reports, or the GDS cell list checked. scripts/fill_checklist.py:86 itself says "NOT DONE: orientation logo position not checked".
Verdict: FAIL. Missing: any evidence about the logo (it is not identified or checked, and the repo's own checklist says the logo is not checked). The builder's claim "logo names untouched" has no supporting evidence.

## Item 102 (section 11, frame pitch next to power pads)
Wording (first 80): "Frame pitch next to power pads: below 350 um, as delivered by SCL. Already raised with eChipHub."
Checked:
- No pitch measurement in the repo's evidence; scripts/merge_frame.py uses the stock frame without modification (not a pitch measurement).
- Pad placements from out/3_floorplan/floorplan.log (for orientation only): vdd0 y 1050.00-1201.20, vss0 y 1750.00-1901.20, seg3 y 700.00-890.00 on the west edge; the start-to-start spacing between seg3 and vdd0 is 350.00 um, not shown to be below 350 um.
- "Already raised with eChipHub": no record anywhere in the repo (grep for echiphub in docs/ and scripts/ shows only gds_structure.py and fill_checklist.py "confirm with eChipHub" as NOT DONE).
Verdict: FAIL. Missing: (a) no measured pitch shows below 350 um (the measurable adjacent spacing is 350.00 um); (b) no evidence the issue has been raised with eChipHub.

---

RESULT 54 PASS bbox (0,0;3000,3000) = SCL frame 3000x3000 um, dbu 0.001 (gds_structure.txt; re-read the GDS with KLayout)
RESULT 73 FAIL DRC report lacks the deck's stated version (1.1) and date (16/09/2026; only sha256 and mtime given) and per-rule item counts (only total 0)
RESULT 81 PASS pdk_guard --all ok (48 files); no PDK-derived or secret file tracked (note's "46 files" is stale)
RESULT 88 PASS no duplicate vias in route.streamout.def (0 of 336), DRC 9.1.1/9.2.1 have 0 items, LVS PASS; DEF cleanup is a no-op
RESULT 89 FAIL via blockage over poly is an in-memory router keepout (route.tcl), not in the project LEF as the wording requires
RESULT 91 PASS prep.py writes pads_cp8d_snapped.lef (all numbers on 0.01 um grid), common.tcl/floorplan.tcl use it, DRT-0416 absent
RESULT 92 PASS power_ties.tcl ties GROUND/VDD pads to frame bands; pg_check OK both nets; LVS PASS
RESULT 98 PASS set_wire_rc set at cts.tcl:15-16 before clock_tree_synthesis; no repair step exists in the flow
RESULT 99 PASS sta.tcl sets RC explicitly (no wire-cap file); sdc create_clock period 200 ns explicit
RESULT 100 FAIL logo not identified or checked anywhere (fill_checklist.py:86 says logo position NOT DONE); "logo untouched" unevidenced
RESULT 102 FAIL no measured frame pitch below 350 um (adjacent pad spacing measured 350.00 um), and no evidence it was raised with eChipHub
