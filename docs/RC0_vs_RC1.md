# RC0 vs RC1 — what changed

| | **RC0** | **RC1** (this repo) |
|---|---|---|
| Repo | `doorbell_reorganized_v2`, tag `rc0` (`27f0b9c`) | `doorbell_min`, commit `6444a32` |
| Runner | `flow/run.sh` + 17 step scripts (`flow/steps/00..16`) | one `Makefile`, 13 stages with `.ok` stamps |
| Flow code | ~2830 lines (`flow/` + `scripts/`) | ~1640 lines (`Makefile`, `env.mk`, `scl/`, `scripts/`) |
| Full run RTL → package | 599 s | 52 s |

## Flow steps

| RC0 step | RC1 stage | Change |
|---|---|---|
| 00_prep | 1_prep | `prep.py` + `pin_fixes.py` (LEF vs GDS metal2 pin replacement); no strong-cell library |
| 01_synth | 2_synth | one `synth.ys`; guards for stray yosys arguments and tie cells |
| 02_floorplan | 3_floorplan | metal2 power stripes + `power_ties.tcl` (GROUND pad straps, corner VDD ties, rail check) replace the DEF power patch scripts; `pg_check.tcl` gate |
| 03_place | 4_place | **density 0.60 → 0.35**; `place_pad_drivers.tcl` places the pad driver chains |
| 04_cts (BUFF00) | 5_cts | **TritonCTS with INVR cells** (`-root_buf INVR05`), clock-polarity gate (`clock_parity.tcl`) |
| 05_eco_reset_tree | — | deleted (RTL fix instead) |
| 06_eco_clock_tree | — | deleted (TritonCTS INVR tree instead) |
| 07_eco_logic_trees | — | deleted (RTL fix instead) |
| 08_route (NDR on 9 named nets) | 6_route | CUGR global route, no net-name NDR list; gate on 0 violations |
| 09_signoff_db (DEF power patches, re-import) | 7_finish | netlists + routed power-grid check; no DEF patching |
| 10_gds | 8_gds | adds DRC on the unframed GDS + `fix_m2_stub.py` (generic 10.2.1 fix, 100 nm stub extension) |
| 11_drc_lvs | 9_verify | same SCL decks; adds `drc_report.py` (deck version, per-rule counts, gate) |
| 12_sta_rc_sweep | 10_sta | same RC ×0.5–2.0 sweep; adds every-pin 1.5 ns slew audit and pad-edge report |
| 13_sdf_gls | 11_gls | `-ginterconnect` (RC0 dropped all wire delays); adds sleep-FSM equivalence test |
| 14_ir_em | — | not ported yet |
| 15_structure_checks | 12_structure | GDS structure only (polarity checks moved into 5_cts) |
| 16_package | 13_package | records source commit, refuses an uncommitted tree, per-rule DRC in `_drc.txt` |

## Scripts

**Deleted (RC0 only):** the whole ECO planner `scripts/eco/` (16 files, ~1150 lines: `eco_trees.py`, `tree_opt.py`,
`step4_plan.py`, `repair_tree.py`, `gen_*_eco.py`, probes, metric), `flow/params/ndr_nets.txt` and `eco.env`,
`apply_3mm_power_fix.py`, `apply_signoff_def_fix.py`, `import_signoff_def.tcl`, `make_strong_lib.py`, `synth_strong.ys`,
`frame_power.tcl`, `gnd_straps.tcl`, `ir_real_em.tcl`, `spef*.tcl/py`, `drc_bins.py`, `lvs_diag.py`, the parity/legal checks.

**New (RC1 only):** `pin_fixes.py`, `power_ties.tcl`, `pg_check.tcl`, `place_pad_drivers.tcl`, `clock_parity.tcl`,
`fix_m2_stub.py`, `drc_report.py`, `gls.sh`, `package.sh`, `fill_checklist.py`, `scl/*` (PDK paths and rules in one place).

**Kept, rewritten:** `frame_pads.py`, `floorplan.tcl`, `cts.tcl`, `route.tcl`, `finish.tcl`, `merge_frame.py`,
`patch_streamout.py`, `sta.tcl`, `sta_summary.py`, `gds_structure.py`, `verify.sh`, `pdk_guard.sh`.

## RTL (`rtl/`, 98 lines added, 46 removed)

| Change | Why |
|---|---|
| Press pulse registered three times (`press_cnt`, `press_blink`, `press_sleep0..2`), `(* keep *)` on the always blocks | one ~2 pF net caused most of the −124 ns setup failure |
| `sleep_fsm` restructured (3-bit activity input, saturating idle counter, per-slice clear) | removes the other overloaded logic nets; proven equal to the old FSM (`tb_sleep_equiv.v`, 200k cycles, mutants caught) |
| 9 output-pad driver chains in `doorbell_chip.v` (INVR02 → INVR05, 38 cells) | pad edges 10–39 ns → ≤ 2.8 ns |

## Results (wire RC ×1.5 unless stated)

| Check | RC0 | RC1 |
|---|---|---|
| Router violations | 0 (with 9-net NDR) | 0 (no NDR) |
| SCL DRC / LVS | 0 / match | 0 / match (71 rules listed, deck v1.1) |
| Setup slow, ×0.5 / 1.0 / 1.5 / 2.0 (ns) | +163.6 / +152.9 / +141.5 / +129.8 | +152.0 / +139.2 / +123.2 / +105.9 |
| Hold fast, ×0.5 … ×2.0 (ns) | +1.05 … +1.13 | +1.10 … +1.31 |
| Worst output-pad edge | 10–39 ns | 2.8 ns |
| GLS RTL / zero-delay / SDF slow / SDF fast | 4/4 each, **SDF without wire delays** | 4/4 each, with wire delays, 0 SDF errors |
| Cap violators (> 2× limit) | 127 | 200 (58) |
| Slew violators (library limits) | 8 | 48 |
| Fanout violators | 18 | 38 |
| Every-pin 1.5 ns slew audit | 436 pins | 932 pins, worst 65.6 ns (reset net) |
| Clock-buffer output slew | — | 4.1–5.7 ns (limit 1.5 ns) |

## Where RC1 is worse, and still open

RC0's ECO planner built inverter trees on every overloaded net, so it has **fewer cap / slew / fanout violators**.
RC1 removed the planner and fixed only the nets that broke timing and pad edges. Its setup margin is lower but still
over +100 ns on a 200 ns clock. Open items: the reset net (falling edge 65.6 ns, removal not measured), clock-buffer
slew, the 58 nets over 2× cap, SCL frame content dropped by `merge_frame.py` (same in RC0), and IR/EM not ported.
