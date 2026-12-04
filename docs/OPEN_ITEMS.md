# Open items — doorbell_chip

State on 2026-12-04, commit `f4bf3e7`. Checklist: 17 Built, 11 Chk'd of 102 items, 7 N/A.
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
| 2 | 🟢 | Reset recovery / removal: checked with SPICE t_rem +10.62 / t_rec +48.88 ns (SCL extracted DFCL11, level-49 models; SCL publishes no value, SPICE accepted as the timing source) and a derived gate with a SPICE driver cross-check for the extrapolated 5.8 pF net; worst removal margin +2.87 ns, recovery +65.07 ns, all corners and RC scales. Operating rule written (docs/electrical_review.md) | A slow release can let flops leave reset on different clock edges | Human check; optional follow-up after plan S3/S4: fewer reset flops and a short QB → INVR05 distribution, then rerun the check with the clock-slew grid extended to 8 ns |
| 3 | 🔴 | Self-checking verification of every feature (debounce, counter 9→0 wrap, blink, sleep, reset during operation), RTL-vs-gate cycle compare with a negative control | Today only reset + 3 presses and the sleep-FSM equivalence are checked | Write the tests; run them on RTL, zero-delay and SDF netlists in stage 11 |
| 4 | 🔴 | Antenna on long 2-metal nets: no rule in the SCL deck, not checked | Gate damage in fabrication cannot be fixed afterwards | Ask eChipHub; if a rule exists, run the check and add diodes / jumpers |
| 5 | 🟢 | Clock-buffer slew was 4.1-5.7 ns (8 leaves of INVR02, 3.3-4.6× the cap limit). Fixed on branch `synth-s2`: INVR05 only plus a CTS-time fanout limit of 8 (TritonCTS stops splitting the tree at 15 sinks per region unless a fanout limit is set, so the cluster options never worked): 27 clock buffers, worst leaf slew 1.5 ns, leaf cap 1.3×, skew 1.18 → 0.84 ns, hold ≥ +1.06 ns at every wire-RC scale; router 0, DRC 0, LVS match, STA pass | Clock leaves were outside the characterised range; hold depends on edge time | Merge `synth-s2`, then rerun the gate-level verification and the reset check on the new netlist (the clock tree changed); SPICE of the flop at twice the worst clock slew and hold at the fast and mixed corners (plan S5); needs a human check |
| 6 | 🟠 | Violators at slow corner, RC ×1.5: **with the clock fix: 37 slew, 202 cap, 38 fanout** (was 48 / 200 / 38); 6 slew and 11 cap are clock-net marginal (leaf slew at 1.5 ns, cap ≤ 1.3×), the rest are logic nets. Cap: 124 within 1.5×, 27 within 2×, 51 above 2× (8 above 5×). All slew violators are INVR01 / INVR02 pins (the only cells with a `max_transition`). Typical cap violator: 2 sinks, 328 µm, wire 66 % of the load. `repair_design` was measured: +430 to +764 buffers and the violators get worse. **Synthesis hygiene on the new clock tree: 2-input gates only gives 16 slew / 108 cap / 14 fanout (>2×: 17), +1 % area; hold fails only at RC ×2.0 on one overloaded net (u_core.press_blink, 15 loads) through STA table-extrapolation artifacts (negative cell delays); no gates above 3 inputs gives 26 / 163 / 34 with hold +0.01 ns at ×2.0** | Delays extrapolated beyond Liberty tables; STA can return negative cell delays on overloaded nets | Plan S1-S3, S6 (`docs/A5_A6_plan.md`): split `press_blink` like the sibling registers (function-preserving), then adopt the 2-input-only synthesis (E4); RTL shared time-base and fewer async-reset flops (needs a decision); compact placement; fix the few >2× nets; waive the rest with a class table |
| 7 | 🟠 | Board-level I/O: power-up state of `clk`, `rst_n`, `btn_in`; OTPD01 2 mA drive vs LEDs and 7-segment | The bench board can fail even with a correct chip | Write the board requirements (pulls, series resistors or LED drivers) |
| 8 | 🟠 | Pinout vs the SCL bonding drawing and DIP package pins | Wrong bond = dead chip | Get the drawing, map pads to pins, annotate a pad picture |
| 9 | 🟡 | Wire RC is a hand bracket (×0.5-×2.0), no RCX / SPEF | Positive slack is an estimate | Write the basis; ask eChipHub for RC data |
| 10 | 🟡 | Static IR / EM not ported from RC0 | RC0 showed 2.8 / 11.5 mV, low risk | Port `analyze_power_grid` as a stage |
| 11 | 🟡 | Lint and CDC review not run | Single clock, 2-flop input sync; low risk | Verilator lint; short CDC note |
| 12 | 🟢 | Silicon number OS0417: block `OS0417_SN` (`OS0417.gds`) inserted unmodified as a child cell at (400, 400) µm; top cell renamed to `OS0417` in the release file; SCL DRC (0 violations) and structure check rerun on the exact release file | Required by eChipHub | Re-tick items 27, 53, 57, 71, 45 after a human check; confirm the block position with eChipHub together with A1 |
| 13 | 🔵 | DRC deck from the portal on the day of the final run | Item 44 | Download, rerun `make`, compare deck SHA-256 |
| 14 | 🟡 | No public CP8D design found that achieves zero slew / cap violators (Ignytion reference flow `apb-scl-0.8u`, `aadarsh2812/Morph`, `vsd-fpga-orfs-sclcp8d`). CDRI01 cannot be used by OpenROAD CTS / resizer on CP8D: the database refuses a buffer master with two outputs (ODB-1208 / ODB-1205). Buffering with the only usable buffer (BUFF00, about 0.08 pF) makes things worse | The residual risk has to be explained, not hidden | Decision: no buffer flood, no CDRI01, PDK LEF not edited. Waiver table by class with stress STA and SPICE evidence (plan section 2); operating envelope VDD 4.5-5.5 V, f_clk ≤ 5 MHz, board load ≤ 30 pF |

## B. SCL checklist open items (priority order)

### 🔴 P0 — silicon or submission risk

| Item | § | What is missing | Action (see A) |
|---|---|---|---|
| 15, 16, 17, 18, 19, 20 | 2 | Verification plan, test IDs, code and functional coverage, self-checking tests, gate-level run of the synth netlist | A3 |
| 23 | 3 | No RTL-vs-gate cycle compare / formal | A3 |
| 47 | 6 | Antenna not checked | A4 |
| 102 | 11 | Pad pitch < 350 µm not measured / raised | Ask eChipHub together with A1 |

### 🟠 P1 — must close before upload

| Item | § | What is missing | Action |
|---|---|---|---|
| 31 | 4 | Clock slew over limit | A5 |
| 40 | 5 | 200 cap / 48 slew / 38 fanout not explained or waived | A6 |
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
| 97 | 11 | Wire-RC bracket basis written down |

### 🟢 Done since the fill, needs re-tick and check

| Item | § | Now |
|---|---|---|
| 73 | 10 | `_drc.txt` has deck v1.1 (16/09/2026) and all 71 per-rule counts (`scripts/drc_report.py`) |
| 22, 28, 35, 49, 89, 98 | 3, 4, 6, 11 | Built, split AI verdict: need a human Chk'd |
| 38 | 5 | Output load: the SDC load was never seen by the slow / fast scenes (SDC read before `define_scene`, STA used 0 pF); fixed in `sta.tcl`, `write_sdf.tcl`, `sta_reset_check.tcl`. STA now applies a stated 15 pF board load: output setup +147.89 ns, hold +11.91 ns at RC x1.5 (+140.4 / +13.36 at x2.0); 30 pF sensitivity +144.62 / +12.96. Layout, netlist and DEF byte-identical. Needs a Built tick, a human Chk'd and the real board capacitance (A7) |
| 42 | 5 | Reset recovery / removal checked (SPICE t_rem/t_rec + derived gate + SPICE driver cross-check, margins positive) and operating rule written: needs a Built tick and a human Chk'd (A2) |
| 26, 56, 59, 100 | 3, 7, 11 | Frame pads, frame comparison (merge-time content check), logo position (logo sits inside the bottom-left CORNER cell, as delivered), logo: now in the GDS; need Built tick and a human Chk'd (A1) |
| 27, 53, 57, 71 | 4, 7, 10 | Silicon number OS0417: block, top cell, file names (A12) |

### ⚪ N/A

8, 9, 70, 87, 95, 96, 101 — reasons in the PDF.
