# Independent review, items 22 25 26 28 31 35 37 39 42 46 49 50 (reviewer A)

## 22 (section 3): "Synthesis log reviewed: no unmapped cells, no black boxes, latches only where intended (mapped with the latch map), and the cell count and area recorded."
- Checked: out/2_synth/synth.log, out/2_synth/stat.txt, out/2_synth/mapped.v, scripts/synth.ys, rtl/doorbell.v.
- Evidence: stat.txt "413 cells", "Chip area for module '\doorbell_chip': 3543.360000". Cell count and area are recorded (true).
- Unmapped/black box: `check -assert` in synth.ys; log "Found and reported 0 problems". grep for blackbox/black box returns nothing. mapped.v contains 0 generic `$_` cells. The "unmapped dff cell" lines in the log are the yosys DFF-type listing for types the design does not use, not leftovers.
- Latches: mapped.v has 0 latch cells (no DLL/DLH/LATCH matches). rtl/doorbell.v:432-441 has a latch in clock_gate_icg, but that module is removed as unused (synth.log:81-82 "Removing unused module `\clock_gate_icg'"). So the netlist has no latches, which is consistent with "only where intended".
- Missing: the wording requires latches to be mapped "with the latch map". No latch map exists in the repo (no latch-mapping file in out/1_prep, scripts/, sdc/; grep for "latch" finds only rtl/doorbell.v). The note does not mention latches at all.
- Verdict: FAIL. The count, area, black-box and unmapped parts hold; the latch part (and the latch-map mapping) is not covered by the evidence.

## 25 (section 3): "Only SCL standard cells and pad cells are in the netlist, with no cells from another library."
- Checked: out/7_finish/chip.v, out/7_finish/chip_pwr.v, SCL LEFs core_cp8d.lef, corner_cp8d.lef, pads_cp8d.lef under ~/PDKs/scl_cp8d/libs.ref/digital_cp8d/lef/.
- Evidence: chip.v instantiates 31 distinct masters: ADNR00 AND201 AND300 AND400 AND500 CORNER DFCL11 INVR01 INVR02 INVR05 MX2100 NND200-600 NOR200-600 OAI400 OR2100 OR4100 ORND00 OTPD01 PVDD01 PVSS01 SPAD00 XNR200 XOR200. A parse against the LEF MACRO names found 0 missing (core: 28 masters, corner: CORNER, pads: OTPD01/PVDD01/PVSS01/SPAD00). chip_pwr.v lists the same master set.
- Verdict: PASS.

## 26 (section 3): "The chip-top netlist instantiates every pad of the frame in the right slot, and the power pads match the frame."
- Checked: out/8_gds/merge_frame.log, scripts/merge_frame.py, scripts/frame_pads.py, out/3_floorplan/frame_pads.log and frame_pads.tcl, out/7_finish/chip.v, the SCL frame GDS (env.mk: ~/Projects/frame_work/Padframe_database/pad_frame_gds/frame3mmx3mm.gds).
- Evidence: merge_frame.log "SCL IO instances: CORNER=4 SPAD00=3 OTPD01=9 PVDD01=2 PVSS01=2". merge_frame.py:16-20 checks these counts only. Power pads: frame has PVDD01=2, PVSS01=2, so the count matches.
- Slot: merge_frame.py does not check slots. Slot choice is in frame_pads.py (bbox-based, lines 96-106), and the note does not cite it. My own read-only check showed the chip's PVDD01/PVSS01 origins equal the frame's power-pad origins exactly (e.g. PVDD01 at 304900,1050000 rot 90 in both), and the signal pads sit at frame slot positions with a constant offset.
- Literal wording: the frame has 12 SPAD00 + 12 ASPAD00 signal slots (frame_pads.log: "SPAD00 12 total, 6 used", "ASPAD00 12 total, 6 used"). The chip uses 12 of these 24. "Every pad of the frame" is not literally instantiated, and the note does not explain the 12 unused slots.
- Verdict: FAIL. Counts verified, but the "right slot" evidence is not in the note and the literal "every pad of the frame" is not met (12 of 24 frame signal slots unused, not explained here).

## 28 (section 4): "Pad placement taken from the SCL frame GDS positions, not typed by hand. The pad LEF pins are on the 0.005 um grid, using a snapped project copy if needed."
- Checked: scripts/frame_pads.py, out/3_floorplan/frame_pads.tcl, scripts/floorplan.tcl:33, scripts/common.tcl:6, scripts/prep.py, out/1_prep/pads_cp8d_snapped.lef, out/1_prep/prep.log.
- Evidence: frame_pads.py reads FRAME GDS and takes slot positions from `inst.dbbox()` (lines 43-48). frame_pads.tcl lines 13-15, e.g. `place_pad u_pad_clk R90 0.000 350.000`, are generated from it. floorplan.tcl:33 sources that file. common.tcl:6 sets `pad_lef out/1_prep/pads_cp8d_snapped.lef`.
- Grid: I parsed all RECT/POLYGON coordinates. Snapped LEF: 18192 coordinates, 0 off the 0.005 um grid. Original PDK pads_cp8d.lef: 3659 off-grid, so the snapped copy is needed (and used).
- Verdict: PASS.

## 31 (section 4): "CTS: wire RC is set (`set_wire_rc`) before CTS and repair. Clock slew is within limits and skew is recorded."
- Checked: scripts/cts.tcl, out/5_cts/cts.log, out/10_sta/sta_1.5.log, out/10_sta/summary.txt, grep for repair in scripts/*.tcl.
- RC: cts.tcl:15-16 `set_wire_rc -signal` / `-clock` come before clock_tree_synthesis (line ~27). Confirmed. Skew: cts.log:62 "1.184 setup skew". Recorded.
- Repair: grep for "repair" in scripts/*.tcl returns nothing. No repair_design / repair_timing step is in the scripts, so the "before CTS and repair" ordering is not evidenced.
- Clock slew: FAILS. sta_1.5.log "=== VIOLATORS slow x1.5 (Liberty limits) max slew": clkbuf_3_5_0_clk_c/OUT1 limit 1.500 slew 5.707 (VIOLATED), clkbuf_3_6_0_clk_c/OUT1 5.672, clkbuf_3_7_0_clk_c/OUT1 5.560, clkbuf_3_3_0_clk_c/OUT1 4.746, ..., clkbuf_3_0_0_clk_c/OUT1 4.121 (VIOLATED). summary.txt: "x1.5 clock-tree nets over their cap limit: 11, worst 4.59x". docs/electrical_review.md argues the library has no clock-pin slew limit, but the STA report uses a 1.5 ns limit on these pins and they are violated.
- Verdict: FAIL. Skew recorded, but clock slew is over the limit the STA itself reports, and no repair step is evidenced.

## 35 (section 4): "The DEF-to-GDS conversion uses the same DEF that STA and LVS used. Post-processing such as the duplicate-via clean-up is scripted and logged."
- Checked: scripts/gds.sh, scripts/sta.tcl, scripts/finish.tcl, scripts/route.tcl, scripts/verify.sh, out/8_gds/fix_m2_stub.log, md5 of out/6_route/route.def and out/8_gds/route.streamout.def.
- GDS: gds.sh passes `-rd input_def=$PWD/out/6_route/route.def`. The streamout copy is identical (md5 2b72eca7...).
- STA: sta.tcl:5 `read_db out/6_route/route.odb`. STA does not read the DEF.
- LVS: verify.sh uses out/9_verify/doorbell_chip.cdl, produced by verilog2spice from out/7_finish/chip_pwr.v, which finish.tcl writes from route.odb. LVS does not read the DEF.
- So STA and LVS use the route.odb database and the netlist derived from it, not the DEF file. route.def is written by route.tcl:46 from the same odb (write_db at line 45), so the content is probably the same, but the literal "same DEF that STA and LVS used" is not what the scripts do.
- Post-processing: fix_m2_stub.py is scripted and logged (fix_m2_stub.log: "fix_m2_stub: 1 marker corner pair(s), 1 extension(s)"). It is a stub extension, not a duplicate-via clean-up, but "such as" makes that acceptable.
- Verdict: FAIL. STA and LVS do not use the DEF; the chain is odb -> DEF -> GDS, with STA and LVS on odb and netlist.

## 37 (section 5): "Wire cap bracketed: an optimistic value and a pessimistic value (for example 0.10 and 0.25 fF/um), because the SCL RCX rules carry almost no capacitance."
- Checked: scripts/sta.tcl lines 7-16, out/10_sta/summary.txt, out/10_sta/sta_0.5.log and sta_2.0.log, docs/electrical_review.md:4, sta.tcl:3.
- Bracket: sta.tcl scales c1/c2 by RC_SCALE. Runs at x0.5, x1.0, x1.5, x2.0 exist (summary.txt lines 1-4). Metal2 cap = (0.011e-3*2.0+2e-4)*s pF/um, which is 0.111 fF/um at x0.5 and 0.444 fF/um at x2.0. Metal1 (signal) cap is 0.123-0.49 fF/um over the same scales. The note's "0.11-0.44 fF/um" is the metal2 range; the signal range is slightly wider, which does not change the verdict.
- "RCX near zero": sta.tcl:3 "SCL RCX rules are near zero; the scale brackets the uncertainty" and electrical_review.md:4 say the same.
- Results: sta_0.5.log "_655_/D (DFCL11) ... 151.99 (MET)"; sta_2.0.log "... 105.85 (MET)". Setup slack +106..+152 ns (slack, since -format end shows Slack).
- Verdict: PASS.

## 39 (section 5): "Hold met at the min corner with margin, and the worst value recorded."
- Checked: scripts/sta.tcl (define_scene fast uses $scl(lib,min) and $pads(min); "=== HOLD fast"), out/10_sta/summary.txt, sta_0.5/1.5/2.0 logs.
- Evidence: sta_0.5.log "_683_/D (DFCL11) 3.75 4.85 1.10 (MET)"; sta_1.5.log hold 1.23 (MET); sta_2.0.log hold 1.31 (MET). summary.txt: "RC x0.5 ... hold 1.1 ns", "x1.0 hold 1.17", "x1.5 hold 1.23", "x2.0 hold 1.31". Worst = +1.10 ns, recorded. Positive slack across all scales is the margin.
- Verdict: PASS.

## 42 (section 5): "Asynchronous inputs (reset, config pins) checked for recovery and removal, or covered by a documented operating rule."
- Checked: docs/electrical_review.md lines 6-11, rtl/doorbell_chip.v lines 12-32, scripts/sta.tcl, grep for recovery/removal in out/10_sta, out/9_verify, scripts.
- Reset: electrical_review.md:7-10 documents release arrival "52 / 46 / 32 ns after the clock edge at RC x1.0 / 1.5 / 2.0; spread <= 0.4 ns" and "Recovery margin ... about 150 ns". The note's "32-52 ns, spread 0.4" matches. These numbers are not in any STA log in out/10_sta (no recovery report there); I could not reproduce them.
- Removal: electrical_review.md:11 "Not measured: the fast corner (removal side)". Removal is explicitly not checked, and no operating rule for removal is documented.
- Config pins: the doc and the note do not address config pins at all. btn_in is a 2-flop sync (rtl/doorbell_chip.v), but that is a synchronizer, not a recovery/removal check or a documented rule for config pins.
- Verdict: FAIL. Recovery is documented (not reproduced); removal is explicitly not checked; config pins are not covered.

## 46 (section 6): "Remaining items limited to guideline notes inside SCL cells, each one listed with its location and cell."
- Checked: out/9_verify/drc_summary.txt, out/9_verify/drc.lyrdb, out/9_verify/drc.log, out/9_verify/status.txt, mtimes.
- Evidence: drc_summary.txt "KLayout DRC rule violations: 0", "KLayout DRC guideline findings (non-blocking): 0". drc.lyrdb has 0 `<item>` elements (71 `<category>` definitions only). status.txt "DRC PASS". DRC run timestamp (14:25:25) is after GDS (14:25:21).
- The restriction "remaining items limited to guideline notes inside SCL cells" holds vacuously, and there is no item to list. The DRC summary script itself lives outside the repo ($REF path), but the lyrdb has zero items, so the result does not depend on it.
- Verdict: PASS (vacuous: zero remaining items of any kind).

## 49 (section 6): "Full-chip LVS: layout against the chip netlist with pads, using the documented pad CDL patches. Not required by eChipHub, but strongly recommended. At minimum, check pad-to-net connectivity and that power and ground are not shorted."
- Checked: out/9_verify/lvs.log, out/9_verify/core_iolib_cp8d.cdl, the PDK copy ~/PDKs/scl_cp8d/libs.ref/digital_cp8d/cdl/core_iolib_cp8d.cdl, verify.sh, docs/, scripts/.
- Evidence: lvs.log: "Congratulations! Netlists match." Netlist is out/9_verify/doorbell_chip.cdl, generated from chip_pwr.v with power nets (verify.sh:11-12). Layout is framed doorbell_chip.gds, which is consistent with "with pads".
- Pad CDL patches: core_iolib_cp8d.cdl is byte-identical to the PDK copy (diff: identical). No patch is applied, and no document in docs/ or scripts/ lists pad CDL patches (grep for "patch" returns only patch_streamout.py and the floorplan comment). The wording requires "the documented pad CDL patches"; none are documented, and the note does not mention any.
- Shorts/pad-to-net: LVS match implies connectivity and no shorts, but the note does not explicitly state the pad-to-net or power/ground short check.
- Verdict: FAIL. LVS match is verified, but the "documented pad CDL patches" part is not evidenced (none exist; the CDL is the unmodified PDK file) and the explicit pad-to-net/short check is not stated.

## 50 (section 6): "Unconnected pads are on purpose and listed."
- Checked: rtl/doorbell_chip.v, out/7_finish/chip.v lines 1979-2006, out/8_gds/doorbell_chip.gds (read-only instance count).
- Evidence: the netlist has 16 pad instances: SPAD00 u_pad_clk/rst/btn (PADIN and OUT1 connected), OTPD01 u_pad_led/seg0-6/slp (IN1 and PAD connected), PVDD01 x2 and PVSS01 x2 (power pads, supply by abutment, no signal ports). No signal pad is unconnected. The note's "all 16 pads used (3 in, 9 out, 2 VDD, 2 VSS)" matches.
- Caveat: the frame has 24 signal pad slots (12 SPAD00 + 12 ASPAD00), of which the chip uses 12 (frame_pads.log). The 12 unused slots are not instantiated in the output GDS (the framed GDS has only chip pad instances), so they are not bonded-but-unconnected pads on the die. The note does not mention them.
- Verdict: PASS (no unconnected pads exist, so the list is empty; caveat on the unused frame slots).

## Summary
RESULT 22 FAIL latch part not covered: no latch map exists and the note never mentions latches (netlist has 0 latches; count/area/unmapped/black-box parts verified)
RESULT 25 PASS all 31 masters in chip.v are in the SCL core/corner/pads LEF
RESULT 26 FAIL merge_frame.py checks counts only (verified); slot choice not evidenced in note; frame has 12 of 24 signal slots unused, so "every pad of the frame" is not literally met
RESULT 28 PASS pad slots from frame GDS bbox via frame_pads.py; snapped LEF has 0 of 18192 coords off the 0.005 um grid
RESULT 31 FAIL clock slew violated per sta_1.5.log (clkbuf_3_*_clk_c OUT1 4.1-5.7 ns vs 1.5 ns limit); no repair step in scripts
RESULT 35 FAIL STA reads route.odb and LVS uses netlist from odb; only GDS reads route.def, so "same DEF" is not what the scripts do
RESULT 37 PASS bracket x0.5..x2.0 (metal2 0.11-0.44 fF/um); setup slack +105.85..+151.99 ns verified in logs
RESULT 39 PASS fast (min) scene hold slack +1.10..+1.31 ns, worst +1.10 ns in sta_0.5.log and summary.txt
RESULT 42 FAIL removal explicitly not measured (electrical_review.md:11); config pins not addressed; recovery numbers not reproduced
RESULT 46 PASS DRC lyrdb has 0 items, 0 violations and 0 guideline findings (vacuous: nothing to list)
RESULT 49 FAIL LVS matches, but no documented pad CDL patches exist (CDL identical to PDK); explicit pad-to-net/short check not stated
RESULT 50 PASS netlist has 16 pads, all connected or supply pads; no unconnected pads; list empty (caveat on 12 unused frame slots)
