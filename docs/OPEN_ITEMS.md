# Open items — doorbell_chip

State on 2026-12-05 (final run with the E4 synthesis, density 0.55, the A5 clock tree and the logo). Checklist: 17 Built, 11 Chk'd of 102 items, 7 N/A.
Item numbers follow the SCL tape-out checklist v1.0 (§1: 1-11, §2: 12-21, §3: 22-26, §4: 27-35, §5: 36-43,
§6: 44-51, §7: 52-60, §8: 61-66, §9: 67-70, §10: 71-79, §10a: 80-87, §11: 88-102).

| Colour | Priority | Meaning |
|---|---|---|
| 🔴 | P0 | Silicon or submission risk: the chip may not work, or the upload may be wrong or refused |
| 🟠 | P1 | Must be closed before upload; the work is known |
| 🟡 | P2 | Documentation, review and evidence; no change to the layout |
| 🔵 | Blocked | Waiting on SCL / eChipHub |
| 🟢 | Done, re-tick | Fixed since the checklist fill; needs its Built tick and a check |
| ⚪ | N/A | Not applicable, reason given in the PDF |

## A. General chip open items (priority order)

| # | | Item | Why it matters | Next action |
|---|---|---|---|---|
| 1 | 🟢 | Frame content: all 12 unused pad slots (6 SPAD00, 6 ASPAD00), the logo `OS_SCL_logo$1` and all 36 `PADn` / `PADn_OUT` labels are now in the final GDS; `merge_frame.py` fails if anything from the frame is missing; the 12 pads are in the LVS schematic. DRC 0, LVS match | The upload must contain the frame as delivered (owner decision: nothing dropped) | Human check; confirm with eChipHub that the dummy pads and logo are as expected; pad pitch (item 102) still open |
| 2 | 🟢 | Reset recovery / removal: checked with SPICE t_rem +10.62 / t_rec +48.88 ns (SCL extracted DFCL11, level-49 models; SCL publishes no value, SPICE accepted as the timing source) and a derived gate with a SPICE driver cross-check for the extrapolated 5.8 pF net; worst removal margin +1.91 ns, recovery +72.62 ns, all corners and RC scales. Operating rule written (docs/electrical_review.md) | A slow release can let flops leave reset on different clock edges | Human check; optional follow-up after plan S3/S4: fewer reset flops and a short QB → INVR05 distribution, then rerun the check with the clock-slew grid extended to 8 ns |
| 3 | 🟢 | Self-checking verification of every feature (debounce, counter 9→0 wrap, blink, sleep, reset during operation): RTL tests with 66 result rows, lock-step reference model, 21 RTL mutants all killed, line / branch / expression / toggle coverage; gate-level: RTL-vs-gate cycle compare on the synthesised and the routed netlist (27.5 M cycles, 3 seeds, 79 flops + outputs, sleep entered once, 77 of 79 flops toggled), 10 feature tests including the three sleep tests, SDF slow / fast, 8 netlist mutants all caught. Until 2026-12-05 the gate-level run did not enter sleep (`LONG=0`); `LONG=1` is now the default and the run fails if sleep is not entered. The negative control found a real hole: a debouncer mutant survived because the compare never produced a 1-3 cycle button glitch; a directed bounce phase was added and the mutant is now caught at cycle 14 | Verification must prove the chip does what the spec says, and that the compare can see a fault | Nothing to build; needs a human check of the test list and the coverage hole (1 line, excluded with a reason) | 
| 4 | 🔴 | Antenna on long 2-metal nets: no rule in the SCL deck, not checked | Gate damage in fabrication cannot be fixed afterwards | Ask eChipHub; if a rule exists, run the check and add diodes / jumpers |
| 5 | 🟢 | Clock-buffer slew was 4.1-5.7 ns. Fixed: INVR05-only clock tree, CTS fanout limit 6 (TritonCTS stops splitting at 15 sinks per region unless an SDC fanout limit is set) and `-distance_between_buffers 200`; all are now the flow defaults. Final run: 31 clock buffers, skew 0.98 ns (was 1.18), hold +1.04 / +1.05 / +1.06 / +1.07 ns at wire-RC ×0.5 / 1.0 / 1.5 / 2.0; clock nets still have 1 slew violator (`clkbuf_4_11_0`, 1.613 ns against 1.5 ns) and 7 nets over their cap limit (worst 1.38×) at RC ×1.5, so the item needs a written waiver, not only a re-tick, router 0, DRC 0, LVS match | Clock leaves were outside the characterised range; hold depends on edge time | SPICE of the flop at twice the worst clock slew and hold at the fast and mixed corners (plan S5); needs a human check | 
| 6 | 🟠 | Violators at slow corner, RC ×1.5, **final run: 10 slew, 87 cap, 14 fanout** (was 48 / 200 / 38). Cap: 65 within 1.5×, 5 within 2×, 17 above 2× (4 above 5×). Defaults that got there: synthesis uses only 2-input gates, inverters, flops, XOR / XNR / MX2 (E4); placement density 0.55; `press_blink` split into three registers; CTS settings of A5. Router 0 violations, setup +107 ns, hold +1.06 ns. Worst remaining nets: the reset net `_902_/Q` (rst_sync_1, 6.5 pF, 45× its limit, 77 reset loads), `_718_` 13×, `_810_` 10×, the debouncer counter-enable gate `_508_` 8× (25 loads in STA); worst slew among the pins that have a Liberty limit 6.9 ns on `_470_` (INVR01); the slew audit against 1.5 ns on every pin lists 585 pins, worst 58.0 ns on the 77 flop clear pins of the reset net. Not yet removed by any tool: no public CP8D design reaches zero violators | Delays on these nets extrapolate beyond the Liberty tables; STA can return negative cell delays on overloaded nets | Reset-net restructure (QB → INVR05, or fewer async-reset flops: needs an RTL decision, plan S3); fix `_718_` / `_810_` / `_508_`; waive the rest with a class table (`docs/A5_A6_plan.md`, `docs/A5_A6_solutions_catalog.md`, `docs/electrical_rule_violations_brief.md`) | 
| 7 | 🟠 | Board-level I/O: power-up state of `clk`, `rst_n`, `btn_in`; OTPD01 2 mA drive vs LEDs and 7-segment | The bench board can fail even with a correct chip | Write the board requirements (pulls, series resistors or LED drivers) |
| 8 | 🟠 | Pinout vs the SCL bonding drawing and DIP package pins | Wrong bond = dead chip | Get the drawing, map pads to pins, annotate a pad picture |
| 9 | 🟡 | Wire RC is a hand bracket (×0.5-×2.0), no RCX / SPEF | Positive slack is an estimate | Write the basis; ask eChipHub for RC data |
| 10 | 🟡 | Static IR / EM not ported from RC0 | RC0 showed 2.8 / 11.5 mV, low risk | Port `analyze_power_grid` as a stage |
| 11 | 🟡 | Lint and CDC review not run | Single clock, 2-flop input sync; low risk | Verilator lint; short CDC note |
| 12 | 🟢 | Silicon number OS0417: block `OS0417_SN` (`OS0417.gds`) inserted unmodified as a child cell at (560, 400) µm; top cell renamed to `OS0417` in the release file; SCL DRC (0 violations) and structure check rerun on the exact release file | Required by eChipHub | Re-tick items 53, 57, 71, 45 after a human check; confirm the block position with eChipHub together with A1 |
| 13 | 🔵 | DRC deck from the portal on the day of the final run | Item 44 | Download, rerun `make`, compare deck SHA-256 |
| 14 | 🟢 | Ignytion logo and the text `IGNYTION IO` (uppercase, built-in font) in the final GDS as one metal2 child cell `IGNYTION_LOGO`, 368 × 159 µm at (860, 405) µm, beside the silicon number `OS0417_SN` at (560, 400) µm. The earlier placement had a 2 × 60 µm metal2 routing segment (x = 523.6 µm) crossing the silicon-number box: the clearance check in `merge_frame.py` skipped metal 1 and metal 2 and could not see it. It now includes both, the old position (400, 400) is refused ("overlaps chip geometry (10 um halo)") and the block is at (560, 400) with 14 µm to the wire. A refused merge now deletes the old GDS and prints the reason. SCL DRC 0 violations, LVS match | The silicon-number block must be machine-readable and untouched | Human check of the GDS picture; ask eChipHub whether metal near the block is acceptable at all | 
| 15 | 🟡 | No public CP8D design found that achieves zero slew / cap violators (Ignytion reference flow `apb-scl-0.8u`, `aadarsh2812/Morph`, `vsd-fpga-orfs-sclcp8d`). CDRI01 cannot be used by OpenROAD CTS / resizer on CP8D: the database refuses a buffer master with two outputs (ODB-1208 / ODB-1205). Buffering with the only usable buffer (BUFF00, about 0.08 pF) makes things worse | The residual risk has to be explained, not hidden | Decision: no buffer flood, no CDRI01, PDK LEF not edited. Waiver table by class with stress STA and SPICE evidence (plan section 2); operating envelope VDD 4.5-5.5 V, f_clk ≤ 5 MHz, board load ≤ 30 pF |

## B. SCL checklist open items (priority order)

### 🔴 P0 — silicon or submission risk

| Item | § | What is missing | Action (see A) |
|---|---|---|---|
| 15, 16, 17, 18, 19, 20 | 2 | 16, 17, 18 can be ticked Built (66 result rows, coverage, COVER 30/30); 19 needs the human check (the SDF testbench `sim/tb_vcd_200_disp.v` was never mutation-tested); 15: no verification plan document (write it, the test IDs are only in the testbench header); 20: gate-level run now includes sleep (see A3) | A3 |
| 23 | 3 | Cycle compare built and now includes the sleep phase; no formal equivalence check | A3 |
| 47 | 6 | Antenna not checked | A4 |
| 102 | 11 | Pad pitch < 350 µm not measured / raised | Ask eChipHub together with A1 |

### 🟠 P1 — must close before upload

| Item | § | What is missing | Action |
|---|---|---|---|
| 31 | 4 | Clock slew: fixed (A5), needs the human re-tick | A5 |
| 40 | 5 | 87 cap / 10 slew / 14 fanout remain (was 200 / 48 / 38); explain or waive the rest | A6 |
| 61, 62, 63, 64 | 8 | Bonding drawing, power pins, pad types vs load, power-up input state | A7, A8 |
| 48 | 6 | Density not checked | Ask eChipHub |
| 30, 93 | 4, 11 | No blockage over the pad band | Add a routing blockage; rerun DRC / LVS |
| 94 | 11 | Pad-ring order not explicitly checked | Script check against the frame |
| 33, 90 | 4, 11 | Undeclared metal / floating inputs not checked | Script check on the routed DB |
| 32 | 4 | Antenna in the router not run | A4 |
| 55, 58 | 7 | Off-grid frame points not in the DRC report; layers not compared with the SCL layer map | Extend `gds_structure.py` |
| 24 | 3 | Floating cell inputs not separately checked | Netlist check in stage 7 |
| 12 | 2 | No RTL freeze tag | Tag after A2-A6 |

### 🔵 Blocked on SCL / eChipHub

| Item | § | What is missing |
|---|---|---|
| 44, 45 | 6 | Portal deck of the day; DRC on the exact upload file |
| 72, 74, 77, 78, 79 | 10 | MD5 on the uploaded copy, submission form, dry run, upload, feedback-window owner |
| 52 | 7 | Upload bundle contents |

### 🟡 P2 — documentation, review, evidence

| Item | § | What is missing |
|---|---|---|
| 1, 2, 3, 4 | 1 | Requirements, architecture, datasheet, user guide |
| 5, 6, 7 | 1 | Pin list, clock diagram, reset document |
| 10, 11 | 1 | Bench test plan; per-issue closure / waiver review |
| 13, 14, 21 | 2 | Lint, CDC review, independent RTL review |
| 27, 29, 34 | 4 | Silicon-number area reserved, frame-GDS power check, RC basis document |
| 36, 41, 43 | 5 | Typical corner, false-path review, clock rating for the datasheet |
| 51 | 6 | Comparison with a previous submitted GDS (first submission) |
| 60 | 7 | Full GDS-structure coverage |
| 65, 66 | 8 | Package drawing, annotated pad picture |
| 67, 68, 69 | 9 | Signed documents, datasheet vs results, guaranteed / estimated marking |
| 75, 76 | 10 | Design freeze, second-person check |
| 80, 82, 83, 84, 85, 86 | 10a | Verification summary, PR review + CHANGELOG, form, signed PDF, submission record, release tag |
| 25, 37, 39, 46, 50, 54, 88, 91, 92, 99 | 3-11 | The Chk'd ticks were set by an AI review (commit c470239), not by a second person, and the checklist says a later change voids a check (RTL, STA, synthesis and merge scripts changed since): a human re-check is needed. The evidence text in the PDF is stale: item 25 says 31 masters (now 16), 37 says setup +106..+152 ns (now +95.4..+129.7), 39 says hold +1.10 ns (now +1.04), 50 says no unused pads (the GDS now holds the 12 unused frame pads, listed in `8_gds/frame_dummy_pads.cdl`; list them in a document), 6 says clock depth 4 (now 6), 22 says 413 cells / 3543 µm² (now 511 / 3574) |
| 97 | 11 | Wire-RC bracket basis written down |

### 🟢 Done since the fill, needs re-tick and check

| Item | § | Now |
|---|---|---|
| 81 | 10a | `scripts/pdk_guard.sh` failed on `OS0417.gds` and `assets/IGNYTION_LOGO.gds` (not PDK-derived, added after the owner's check); both are now on an allowlist in the guard, which passes again. The checklist tick was set before this change: needs a human re-check |
| 73 | 10 | `_drc.txt` has deck v1.1 (16/09/2026) and all 71 per-rule counts (`scripts/drc_report.py`) |
| 22, 28, 35, 49, 89, 98 | 3, 4, 6, 11 | Built, split AI verdict: need a human Chk'd |
| 38 | 5 | Output load: the SDC load was never seen by the slow / fast scenes (SDC read before `define_scene`, STA used 0 pF); fixed in `sta.tcl`, `write_sdf.tcl`, `sta_reset_check.tcl`. STA now applies a stated 15 pF board load: output setup +154.22 ns, hold +10.47 ns at RC x1.5 (+149.28 / +11.29 at x2.0); 30 pF sensitivity +150.94 / +11.52. Layout, netlist and DEF byte-identical. Needs a Built tick, a human Chk'd and the real board capacitance (A7) |
| 42 | 5 | Reset recovery / removal checked (SPICE t_rem/t_rec + derived gate + SPICE driver cross-check, margins positive) and operating rule written: needs a Built tick and a human Chk'd (A2) |
| 26, 56, 59, 100 | 3, 7, 11 | Frame pads, frame comparison (merge-time content check), logo position (logo sits inside the bottom-left CORNER cell, as delivered), logo: now in the GDS; need Built tick and a human Chk'd (A1) |
| 53, 57, 71 | 4, 7, 10 | Silicon number OS0417: block, top cell, file names (A12) |

### ⚪ N/A

8, 9, 70, 87, 95, 96, 101 — reasons in the PDF.
