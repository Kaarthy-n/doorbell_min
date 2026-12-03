# Independent check of 23 "Built" items (doorbell_min, SCL CP8D)

Reviewer stance: adversarial. All numbers below were re-derived from out/, scripts/, the PDK and the SCL frame GDS
(read-only; KLayout -b used only to inspect GDS instance lists, output in scratchpad/review/kl/).

Cross-cutting findings that drive several verdicts:
- **No repair stage exists.** `grep repair scripts/*.tcl` finds nothing (no repair_design / repair_timing anywhere).
- **x1.5 STA (the CTS RC) is full of electrical violations**: 48 Liberty slew violators, 200 cap violators (58 over 2x),
  38 fanout violators, 932 pins over 1.5 ns, worst 65.63 ns on all reset CLR pins (`_631_.._655_/CLR`);
  clock-tree inverter outputs `clkbuf_3_*_0_clk_c/OUT1` at 4.1-5.7 ns against a 1.5 ns Liberty limit; all 78 flop C pins
  at 4.1-5.7 ns (out/10_sta/sta_1.5.log).
- **The final GDS is not "the stock frame"**: merge_frame.py copies only layers 8/0, 28/0, 8/7 from the frame. The frame
  top `frame3mmx3mm` holds 12 SPAD00 + 12 ASPAD00 + 2 PVDD01 + 2 PVSS01 instances, the logo `OS_SCL_logo$1` and 36 texts on
  10/7; none of the pad instances, the logo or the 10/7 texts are in out/8_gds/doorbell_chip.gds (cell list checked).
- **Signal pads are not at the frame positions**: frame SPAD00 origins are at x.95 (e.g. `r0 1400.95,2695.1`), the chip
  places SPAD00 at `r0 1400,2695.1` (0.95 um shift) because frame_pads.py uses the slot bbox left edge and the SPAD00/ASPAD00
  GDS cell bbox starts at -0.95 um. OTPD01 (GDS bbox -2..190) is put in SPAD00/ASPAD00 slots by bbox, so its geometry
  sits at 348..540 vs the frame slot 350..549.9. Power pads do match the frame exactly (origin and orientation).
- Package evidence `source_commit.txt` records fc0e20e with `M Makefile` and untracked files: the released GDS was built
  from a dirty tree (side note, not an item here).

---

## #22 Synthesis log review
Verified: synth.log has only 2 warnings, both benign ABC notes (multi-output cells; "network is combinational").
PROC_DLATCH: "No latch inferred"; no latch cells in mapped.v; `check -assert` 0 problems; dfflibmap mapped all 78
`$_DFF_PN0_` to DFCL11 (the "unmapped dff cell" lines are dfflibmap's list of library-less types, not leftovers).
stat.txt: 413 cells, 3543.36 area, every cell has a Liberty area (no blackbox). Note: area includes 2378.6 of pad area.
Verdict: PASS.

## #25 Only SCL cells
Verified: 31 masters in chip.v and all 37 masters in route.def COMPONENTS (incl. FILLER1-6) each found as MACRO in
core/pads/corner_cp8d.lef. Final GDS cell list also only SCL cells + generated VIA cells.
Verdict: PASS.

## #26 Every pad of the frame in the right slot, power pads match
Power pads: match frame origins/orientations exactly. But the frame has 28 pad slots (12 SPAD00, 12 ASPAD00, 2 PVDD01,
2 PVSS01); the netlist instantiates 16 and 12 frame slots are left empty (frame pad instances are not copied).
9 OTPD01 output pads are put in SPAD00/ASPAD00 slots; signal pads are shifted 0.95 um (SPAD00) / 2 um bbox (OTPD01)
from the frame instance positions. merge_frame.py only checks the chip's own counts (4/3/9/2/2), never against the frame.
Verdict: FAIL.

## #28 Pad placement from frame GDS; pad LEF on 0.005 grid
Grid part: verified. Original pads_cp8d.lef has 3659 RECT/POLYGON coordinates off the 0.005 grid; the snapped copy has 0
off 0.01 (hence 0 off 0.005). 0.01 snapping is a valid subset of the 0.005 grid, so the wording is met (it moves shapes
up to 0.005 um rather than 0.0025).
Placement part: positions are computed from the frame GDS by script (not typed), but from the slot **bbox** and not the
instance origin, so every SPAD00 sits 0.95 um off its frame position and OTPD01 geometry 2 um off the slot. "Taken from
the frame GDS positions" is not actually achieved.
Verdict: FAIL.

## #31 CTS: set_wire_rc before CTS and repair; clock slew within limits; skew recorded
RC: set_layer_rc/set_wire_rc x1.5 before clock_tree_synthesis in cts.tcl - true. Repair: no repair step exists in the
flow. Skew: recorded (cts.log setup skew 1.184 ns; doc 1.0-1.3). Clock slew: at x1.5 (the CTS RC) clkbuf_3_*_0 OUT1 slew
4.12-5.71 ns vs Liberty max_transition 1.5 ns; all 78 flop C pins 4.1-5.7 ns; 11 clock nets over cap limit (worst 4.59x);
u_pad_clk/OUT1 over its cap limit. The note's "3.2-4.9 ns" is not the x1.5 value, and docs/electrical_review.md's
"library defines no clock-pin slew limit" ignores the 1.5 ns limit on the INVR clock-buffer outputs.
Verdict: FAIL.

## #35 Same DEF for GDS/STA/LVS; post-processing scripted and logged
route.odb and route.def written back-to-back by route.tcl (14:25:13); STA reads route.odb; GDS from route.def
(gds.sh); LVS netlist chip_pwr.v from route.odb (finish.tcl) and LVS runs on the final GDS. Post-processing (M2 stub
extension) is scripted (fix_m2_stub.py) and logged (8_gds/fix_m2_stub.log, also in the DRC report); no duplicate-via
clean-up was needed (see #88).
Verdict: PASS.

## #37 Wire cap bracketed
sta.tcl scales c by 0.5/1.0/1.5/2.0. Recomputed: metal1 (used by set_wire_rc -signal) 0.123/0.246/0.369/0.492 fF/um,
metal2 (clock) 0.111/0.222/0.333/0.444 fF/um. An optimistic and a pessimistic value are both run; setup 151.99/139.20/
123.19/105.85 ns, hold 1.10/1.17/1.23/1.31 ns (recomputed from sta_*.log, match summary.txt). Minor: the note's
"0.11-0.44" is the metal2/clock range; signal nets use 0.12-0.49. Parasitics are placement-estimated, not routed.
Verdict: PASS (note's range slightly misquoted).

## #39 Hold at min corner with margin, worst recorded
fast scene = cp8d_core_min (5.5 V, -20 C). Worst +1.10 ns at x0.5 (_683_/D), includes 0.5 ns uncertainty. Recorded
in summary.txt.
Verdict: PASS.

## #42 Async inputs: recovery/removal or documented operating rule
DFCL11 in the Liberty has no recovery/removal arcs, so STA checks nothing. docs/electrical_review.md substitutes CLR
arrival times and itself states "Not measured: the fast corner (removal side)". The numbers (52/46/32 ns release, "worst
edge 14/17/21 ns") appear in no log under out/10_sta and conflict with sta_1.5.log, which reports 65.63 ns slew on all
CLR pins at x1.5 (also: release getting earlier as RC rises is implausible). No operating rule (e.g. hold rst_n N cycles,
apply only with clock running) is documented. btn_in 2-flop sync is fine; rst_n assertion is async (false-pathed).
Verdict: FAIL.

## #46 Remaining items only guideline notes in SCL cells, listed
9_verify/drc.lyrdb has 0 items across all 71 categories (incl. @GUIDELINE ones); drc_summary 0/0; DRC ran after the
final GDS was written (14:25:21 -> 14:25:25); no layer 999 (ignore_drc) in the GDS. Nothing remains to list.
Caveat: deck is the local PDK copy (v1.1, 16/09/2026), not the portal deck.
Verdict: PASS.

## #49 Full-chip LVS with pads
lvs.log "Congratulations! Netlists match." on the framed GDS vs doorbell_chip.cdl (from chip_pwr.v, with pads).
Extraction is device level (240 M devices incl. pad subckts); separate VDD and GROUND nets in the extracted top; deck has
no connect_implicit, so supplies are not joined by label. Stock SCL CDL matched without patches.
Verdict: PASS.

## #50 Unconnected pads on purpose and listed
All 16 pads in the GDS are connected (LVS). There are no unconnected pads in the layout. Caveat: the 12 empty frame
slots (see #26) are not listed anywhere; if #26 is fixed by keeping the frame's pads, they must be listed here.
Verdict: PASS (dependent on #26).

## #54 DB unit, origin, top-right = die
gds_structure.txt and my own KLayout read: dbu 0.001, top bbox (0,0;3000,3000), DEF DIEAREA 0 0 3000000 3000000;
3000 um is an even whole micron.
Verdict: PASS.

## #73 DRC report contents
13_package/release/SNXXXX_..._drc.txt states: deck path, sha256, deck **file mtime** (2026-12-02, the local copy date),
KLayout 0.30.14, run date, GDS md5 (matches 8_gds/doorbell_chip.gds, 08fe6a3c...), totals, stub-fix note.
Missing: the deck **version and date** (deck header says Version 1.1, 16/09/2026 - not in the report); items **per
rule** (only totals are given). Explanations: nothing remains, so vacuous.
Verdict: FAIL.

## #81 Never in git; pdk_guard ok on the final commit
Ran scripts/pdk_guard.sh (read-only find/grep): "ok (48 files checked)" with and without --all. Scanned every path in
the whole git history (all branches): no gds/def/odb/lef/lib/spef/sdf/cdl/lyrdb/vcd, no out/, no generated frame Tcl
or netlists. sim/power_pad_models.v holds only empty module stubs. But: the note's 46 files is stale (48 now), and there
is no final commit - the design is not frozen, so "ok on the final commit" cannot be verified yet.
Verdict: UNVERIFIABLE (ok on HEAD bff92bd; must be re-run at freeze).

## #88 pdngen duplicate vias
pre_drc.lyrdb (before any post-processing) has 2 items, both 10.2.1 metal2 width (the stub); no 9.1.1 via width or 9.2.1
via spacing items; final DRC 0; LVS match (no cross-net shorts). The pitfall did not occur, nothing to clean.
Verdict: PASS.

## #89 Via over poly
route.tcl calls scl_add_cell_via_keepouts (scl/physical_rules.tcl): a via-layer obstruction over every poly-bearing
instance bbox (409 cells, route.log). This is a DB obstruction rather than one in the project LEF - same effect. DRC is
rerun by the make chain after routing; final DRC 0 incl. 9.4.1 via-to-poly.
Verdict: PASS (mechanism differs from the wording, effect equal).

## #91 Off-grid pad LEF pins
floorplan.log reads out/1_prep/pads_cp8d_snapped.lef; no DRT-0416/DRT-0320 in floorplan/place/route logs; 0 off-grid
coordinates in the snapped LEF.
Verdict: PASS.

## #92 Pad power pins via straps, independent check
power_ties.tcl adds GROUND pad straps and corner VDD ties; pg_check (PSM) OK at floorplan and finish; device-level
full-chip LVS (independent tool) matches with separate VDD/GROUND.
Verdict: PASS.

## #98 No set_wire_rc before CTS and repair -> slews blow up
RC is set before CTS, but there is no repair stage at all, and the failure the item warns of is present: at x1.5,
48 Liberty slew violators, clock buffers 5.7 ns, reset CLR pins 65.6 ns, 932 pins over 1.5 ns, fanout 76 on one flop.
Verdict: FAIL.

## #99 STA defaults
sta.tcl sets layer and wire RC explicitly every run (no SPEF read, so nothing stale), sdc sets create_clock -period 200,
uncertainty, IO delays and load. Corners explicit (max/min scenes).
Verdict: PASS.

## #100 SCL odd names reported, not edited
Pad cells come from SCL GDS unchanged; frame 8/7 labels copied unchanged; 7 off-grid frame shapes and the ASPAD00 FOREIGN
warning are reported (12_structure, streamout.log). But the note's "logo untouched" is false: `OS_SCL_logo$1` is not in
the final GDS at all, nor are the frame's 36 texts on 10/7 - the delivered frame content is dropped, not kept "as
delivered", and the omission is not reported.
Verdict: FAIL.

## #102 Frame pitch next to power pads, raised with eChipHub
Pitch below 350 um next to the power pads is real in the frame (e.g. ASPAD00 centre ~800 to PVDD01 centre 1125.6) and the
power pads keep their frame positions. But no evidence anywhere in the repo that it was raised with eChipHub, and the
note's "stock frame used unmodified" is false (frame pads, logo and 10/7 texts are dropped; signal pads moved 0.95 um).
Verdict: FAIL.

---

RESULT 22 PASS Log has only 2 benign ABC warnings, no latches, check 0 problems, all cells mapped; 413 cells / 3543.36 recorded
RESULT 25 PASS All 37 DEF masters (31 in chip.v, plus fillers) are MACROs in SCL core/pad/corner LEF
RESULT 26 FAIL Frame has 28 pad slots, chip instantiates 16 (12 empty); OTPD01 in SPAD/ASPAD slots; signal pads 0.95 um off frame; check is self-count only
RESULT 28 FAIL LEF grid OK (0.01 snap is on 0.005 grid) but pads placed by slot bbox not origin: SPAD00 0.95 um, OTPD01 2 um off frame positions
RESULT 31 FAIL No repair step exists; clock slew 4.1-5.7 ns at x1.5 vs 1.5 ns Liberty limit on clock inverters, 11 clock nets over cap
RESULT 35 PASS route.odb/route.def written together; STA odb, GDS def, LVS from odb on final GDS; stub fix scripted and logged
RESULT 37 PASS RC x0.5..x2.0 = 0.12..0.49 fF/um signal (0.11..0.44 clock) both run; note's range is the metal2 one
RESULT 39 PASS Fast (min) corner hold worst +1.10 ns at x0.5, recorded in summary.txt
RESULT 42 FAIL No recovery/removal arcs; removal side explicitly not measured; doc numbers untraceable and contradict 65.6 ns CLR slew; no operating rule
RESULT 46 PASS drc.lyrdb has 0 items in all 71 categories on the final GDS (local deck v1.1)
RESULT 49 PASS Device-level full-chip LVS with pads matches; VDD/GROUND separate, no implicit label joins
RESULT 50 PASS All 16 GDS pads connected; caveat 12 empty frame slots unlisted (depends on #26)
RESULT 54 PASS dbu 0.001, bbox (0,0;3000,3000) = DEF die area
RESULT 73 FAIL Report gives deck file mtime, not deck version 1.1 / 16-09-2026; only totals, no items per rule
RESULT 81 UNVERIFIABLE pdk_guard ok on HEAD (48 files, history clean) but no final/frozen commit exists; note's 46 is stale
RESULT 88 PASS Pre-fix DRC has no 9.1.1/9.2.1 via items; final DRC 0 and LVS match, no cross-net clash
RESULT 89 PASS Via-layer obstructions over 409 poly cells (DB not LEF, same effect); final DRC 0 incl. 9.4.1
RESULT 91 PASS Snapped pad LEF read in floorplan; no DRT-0416/0320 in any log
RESULT 92 PASS GROUND straps and corner VDD ties scripted; PSM grid check OK and device-level LVS match
RESULT 98 FAIL No repair stage; slews blow up anyway at x1.5 (65.6 ns CLR, 5.7 ns clock, 932 pins over 1.5 ns)
RESULT 99 PASS RC set explicitly each run, no SPEF, 200 ns period and IO constraints in SDC
RESULT 100 FAIL SCL logo OS_SCL_logo$1 and frame 10/7 texts absent from final GDS, not kept as delivered nor reported
RESULT 102 FAIL No evidence it was raised with eChipHub; frame not used unmodified (pads/logo dropped, pads shifted)
