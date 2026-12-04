# Catalogue: every approach to the slew / capacitance / fanout violators (A5, A6)

Numbers are violators at the slow corner, wire RC x1.5, as slew / cap / fanout unless stated. "RC0" = the earlier design versions (`doorbell`, `doorbell_fix`, `doorbell_replace`,
`doorbell_prototype`, `doorbell_reset_eco`, `doorbell_reorganized_v2`; results from their notes); "RC1" = this flow. Measured here = reproduced in this flow's experiments.
Starting point: 48 / 200 / 38 (clock leaves 5.7 ns, reset net 49x).

## 1. Placement and floorplan
| Approach | Result | Verdict |
|---|---|---|
| Lower placement density / smaller core (RC0) | total wire length flat at 90-100 mm for every core size and density; only the reset net shortens (27 %) | Does not help alone |
| **Placement density 0.55 (RC1, measured)** | routed wire 148 -> 128 mm (-14 %), cap violators 202 -> 144 (-29 %), router 0, hold improves (+1.14); 0.45 and 0.65 give less; `-routability_driven` has no effect | **Adopt** (branch `compact`); needs the clock retune below |
| Pad assignment: cluster the 12 used pads, last driver next to its pad | not tried; depends on the bonding drawing (A8) | Open |
| Rows kept 1 of 3 instead of 1 of 2 (RC0, K3) | metal1 channel 18 um -> 44 um (4 -> 11 tracks); buffered designs route with 0 violations in 7-12 iterations instead of stalling at 24+ | Routing enabler for any buffered design; RC1 currently 1 of 2 |
| Core origin on the 3.9 um metal2 pitch (reference plan) | hypothesis for the 0.7 um stub patches | Not tried |
| Router iteration limit 100 and per-net spacing rule (RC0) | 0 router violations after 40 iterations; SCL DRC 0 (re-route with spacing rule) | Needed for buffered designs |

## 2. Synthesis (cell selection)
| Approach | Result | Verdict |
|---|---|---|
| Hide `AND200`, `INVR00` from synthesis (already in the flow) | strong variants forced | In use |
| E1: also hide `NND200`, `NOR200`, `OR2100` | 45 / 184 / 38 | Small gain |
| E2: also 5-6 input gates | 23 / 191 / 31, hold fails at x1.5-x2.0 | Hold fails |
| E3: also all other 4+ input gates | 26 / 163 / 34, hold +0.01 at x2.0 | Passes, no margin |
| **E4: only 2-input gates, inverters, flops, XOR/XNR, MX2** | **16 / 108 / 14**, +1 % area, +26 % cells; hold fails at x2.0 only through one overloaded net (`press_blink`) | **Best measured**; adopt after the `press_blink` split |
| ABC constraint mode (`-constr`, default script with `buffer; upsize; dnsize`) | 50 / 208 / 42 (adds 11 `BUFF00`); the delay target changes nothing | Worse |
| ABC `upsize; dnsize` only | 72 / 257 / 66; on E4: 34 / 130 / 19 | Worse |
| Qflow `vlogFanout` buffering (`-F 8` / `-F 16`) | 116 / 252 / 60 and 62 / 211 / 51; on E4: 80 / 157 / 35 | Worse |
| Qflow `vlogFanout` load balancing only | identical to baseline (0 gates changed) | No effect |

## 3. RTL
| Approach | Result | Verdict |
|---|---|---|
| Registered copies of the press pulse (`press_sleep0/1/2`, `press_cnt`) | in the design | In use |
| Pad driver chains (`INVR02` + `INVR05` stages, 9 chains, 38 cells) | output edges 10-39 ns -> 2.8 ns | In use |
| Sleep timer restructured, per-slice registered activity | removed the 24-fanout clear net | In use |
| **`press_blink` split into three copies** | function-preserving; tests pass; mutation check being rerun after a fix | **Done, verifying** |
| Shared time-base prescaler (timers 6 / 10 / 14 bits instead of 16 / 20 / 24) | about 20 fewer flops and their broadcast nets | Needs a decision (plan S3) |
| Explicit ripple-carry counters, fewer async-reset flops, `QB` for loads | reset net 76 -> about 16 loads | Needs a decision |

## 4. Buffering and inverter trees
| Approach | Result | Verdict |
|---|---|---|
| `repair_design` (RC0: 951 `BUFF00`; RC1: +764 / +556 / +430 depending on options) | violators get worse (cap 162 -> 123 / 246 / 277) | Rejected |
| Hand-built 2-stage `INVR05` trees (RC0 F16) | 5-11 new nets still over limit | Does not converge |
| Reset tree, 8-stage inverters (60-70 cells) | 5.6 pF -> 0.07 pF, 0 violations on its pins, polarity verified with a negative control | Works; RC1 prefers fewer reset flops + 3-6 `INVR05` |
| Clock tree of inverters replacing TritonCTS (57-63 cells) | skew 3.8 -> 1.2 ns, leaf slew < 0.9 ns | Superseded by the CTS fanout-limit fix below (27 cells, no ECO) |
| Logic trees + in-place upsizing, no cell budget (`consolidated.py`) | 14 / 80 / 0; +361 cells, +73 % wire estimate, not routed | Too heavy |
| Routed candidate, 689 cells, +24 % wire (RC0 RMIN 3) | 8 / 127 / 18; router 0, SCL DRC 0 (with spacing rule), LVS match | Proven but heavy; remains the fallback |
| In-memory prototype, every net (RC0, 697 cells) | 0 cap / 7 slew in the model; routing failed on metal1 channels | Superseded |
| `CDRI01` trees via implementation Liberty (RC0 variants c1-c6) | slew 1, cap 17-26; routes with 8-10 violations, 0 with 100 iterations and 1-in-3 rows; needs dummy nets on `CLKB` | Not pursued: OpenROAD refuses the two-output master (ODB-1208), LEF not edited by decision |

## 5. Clock tree (A5)
| Approach | Result | Verdict |
|---|---|---|
| Cluster size, diameter, characterization limits, clustering levels, cluster buffer, `-balance_levels` | no effect: the H-tree stops at 15 sinks per region | No effect |
| `INVR05` only in the buffer list | worst leaf slew 5.7 -> 2.7 ns, cap 4.6x -> 2.5x, skew 0.90 ns | Partial |
| `-distance_between_buffers` 150-200 um | 15 buffers, 2.9 ns | Partial |
| `-num_static_layers` 1-2 | worse (skew 1.55 ns) | Rejected |
| **`INVR05` + CTS-time `set_max_fanout 8` (not saved)** | **27 buffers, leaf slew 1.5 ns, cap 1.3x, skew 0.84 ns, hold >= +1.06 ns** | **Adopted** (branch `synth-s2`) |
| At density 0.55: fanout limit 8 / 6 / 5 / 4 | worst slew stays 3.3 ns (upper-tree segment, not the leaves); 25 / 25 / 57 / 57 buffers | Not enough |
| **At density 0.55: fanout 6 + `-distance_between_buffers` 200 (or 150)** | **31 buffers, no clock-net slew violators, cap 1.0x, skew 0.78 ns** | **Adopted** (with E4 + density 0.55) |

## 6. Reset net (A2 follow-up)
SPICE-based check with a driver cross-check (adopted, item 42); replicate the synchronizer (rejected, about 25 copies); `QB` -> 3-6 `INVR05` distribution (planned);
synchronous clear on the counters (planned, plan S3); release on the falling edge (optional).

## 7. Waiver and evidence side
Class table (clock / reset / logic / pad / fanout), stress STA with SPICE-derived or derated delays on the >2x nets, SPICE of the flop at the observed clock and clear slews, stated operating envelope
(VDD 4.5-5.5 V, f_clk <= 5 MHz, board load <= 30 pF), silicon frequency / VDD sweep. Output port load applied in STA (15 pF; item 38).

## 8. Tools in the earlier versions (Python and Tcl), what each does
| Tool | Where | What it does |
|---|---|---|
| `consolidated.py` | `doorbell_fix/tools` | one pass: reset tree -> clock tree -> logic trees with upsizing in rounds -> repair -> verify; a net gets a tree when its post-upsizing load >= RMIN x its limit |
| `tree_opt.py`, `reset_tree_opt.py` | `doorbell_fix/tools` | area-minimising inverter-tree planner (exhaustive grid of leaf load / stage count / hop length), same inversion count to every sink |
| `step4_plan.py`, `s4_inputs.py` | `doorbell_fix/tools` | costs an inverter tree for every cap-violating net (fast planner grid) |
| `repair_tree.py` | `doorbell_fix/tools` | upsizes the drivers of violating pins on new tree cells, repeating |
| `gen_reset_eco.py`, `gen_clock_eco.py`, `gen_net_eco.py`, `eco_trees.py` | `doorbell_fix/tools`, `doorbell_reorganized_v2/scripts/eco` | emit OpenROAD Tcl that inserts a tree into the routed database, legalizes each new inverter onto a free row site and rewires the sinks |
| `swap_pins.tcl`, `snap.tcl`, `legal_check.tcl` | `doorbell_fix/tools` | pin swapping, snapping new cells to legal sites, legality check |
| `parity.tcl`, `parity_clk.tcl`, `parity_net.tcl`, `check_parity.py` | `doorbell_fix/tools`, `doorbell_reset_eco` | audit the number of inversions from a root to every sink (even count), with a negative control |
| `metric.tcl`, `run_metric.sh`, `summarize*.py`, `common_sta.tcl` | `doorbell_fix/tools`, `doorbell_reset_eco` | STA metric used for the violator tracker (slow lib, RC x1.5, propagated clock) |
| `hpwl.tcl`, `mst_len.py`, `gr_probe.tcl`, `drc_probe.tcl` | `doorbell_fix/tools` | wire-length proxies, global-route congestion probe, DRC probe |
| `route_ndr.tcl`, `route_final.tcl`, `route_reset.tcl` | `doorbell_fix/tools` | routing recipes (per-net spacing rule, final route) |
| `plot_clock.py`, `plot_nets.py`, `plot_reset.py` | `doorbell_fix/tools` | before / after pictures of the trees |
| `plan_all.py`, `plan_all_inv.py`, `run_*.tcl` | `doorbell_prototype` | generalised tree planner for every violating net and sensitivity runs (leaf target / threshold) |
| `tree_build.py`, `plan_tree.py`, `patch_verilog.py`, `make_cmp_tb.py`, `density.tcl` | `doorbell_reset_eco` | reset-tree builder, netlist patching and a cycle-by-cycle comparison testbench, density trials |
| `variant_route.sh`, `rr_loop.sh`, `search.py`, `seeds.sh`, `metrics.tcl`, `postroute.sh` | `doorbell_replace/tools` | batch route of variants and seeds, rip-up and re-route loop, random parameter search |
| `fanout_post.py`, `synth_gen.py`, `viol_summary.py`, `violator_package.py`, `net_caps.tcl`, `violator_classes.py` | RC1 branches | this session: vlogFanout round trip, ABC line override, one-line run summary, violator CSV / per-net analysis |

## 9. Tools evaluated but not run
OpenPhySyn (buffering / cloning transforms, last push 2023), OpenROAD AutoTuner (parameter sweeps, needs an ORFS-based flow), Qrouter / Graywolf (alternative 2-metal back end),
`repair_timing -sequence` (timing-driven sizing; `-skip_buffering` exists only on `repair_timing`).

## 10. Where this stands
Best measured combination (branches `synth-s2` + `compact`): E4 synthesis + density 0.55 + CTS fanout 6 + `-distance_between_buffers` 200: **7 / 80 / 14** (from 48 / 200 / 38), 15 nets above 2x, router 0, STA pass at every scale, routed wire -18 %.
Pending: final verification of that netlist (`press_blink` split, gate-level compare, DRC / LVS, reset check), then the RTL decisions (S3) and the reset-net restructure for the last high-ratio nets.
Fallback with a proven result: the RC0 routed tree design (8 / 127 / 18, DRC 0, LVS match) at +235 cells and +24 % wire.
