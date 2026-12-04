# doorbell_chip: RTL to GDS, SCL CP8D 0.8 um, 3 mm frame

One command, about a minute, every stage checks itself:

    make            # all 13 stages up to the submission package
    make status     # which stages are done
    make route      # up to and including one stage (make <stage>)
    make clean

Edit `env.mk` for tool/PDK/frame paths and `release.env` for the silicon number (not assigned yet: the package uses
the placeholder `SNXXXX` and the GDS top cell is still `doorbell_chip`).

| # | Stage | Checks (the stage fails otherwise) |
|---|---|---|
| 1 | prep | PDK-derived libs for Yosys; pin-pad corrections generated from LEF vs GDS |
| 2 | synth | no tie cells, no stray yosys arguments |
| 3 | floorplan | pads from the SCL frame GDS, power grid fully connected (no DEF patches) |
| 4 | place | density 0.35, output-pad inverter chains spread to the core edge |
| 5 | cts | INVR clock tree, flop clock depth even |
| 6 | route | 0 detailed-route violations |
| 7 | finish | netlists; routed power grid connected |
| 8 | gds | DEF to GDS, router metal2 stub fix for SCL 10.2.1, merge into the SCL frame |
| 9 | verify | SCL DRC deck: 0 violations; SCL LVS: netlists match |
| 10 | sta | setup and hold > 0 at wire RC x0.5, 1.0, 1.5, 2.0 |
| 11 | gls | RTL, zero-delay gate, SDF slow, SDF fast (wire delays, 0 SDF errors); sleep-FSM equivalence |
| 12 | structure | GDS rules: one top cell, 0.001 um unit, origin and size, grid, no empty/zero-area shapes |
| 13 | package | `<silicon>_<design>_<ddmmyyyy>_v<n>.gds`, `_drc.txt`, `.txt` MD5, evidence + SHA256SUMS |

## Results (clean run of all 13 stages, commit `6444a32`, 2026-12-03, 52 s)

| Check | Result | Evidence (in `out/`) |
|---|---|---|
| Router | 0 detailed-route violations, no net-name NDR | `6_route/route.log` |
| Power grid | VDD and GROUND connected, floorplan and routed | `3_floorplan/pg_check.log`, `7_finish/pg_check.log` |
| **SCL DRC** | **0 violations**, all 71 rules of deck v1.1 (16/09/2026) listed; one 10.2.1 router stub fixed by `fix_m2_stub.py` before the final run | `9_verify/drc_rules.txt`, `8_gds/fix_m2_stub.log` |
| **SCL LVS** | **netlists match** | `9_verify/lvs.log` |
| Setup, slow corner | +152.0 / +139.2 / +123.2 / +105.9 ns at wire RC x0.5 / 1.0 / 1.5 / 2.0 (200 ns clock) | `10_sta/summary.txt` |
| Hold, fast corner | +1.10 / +1.17 / +1.23 / +1.31 ns | `10_sta/summary.txt` |
| Output-pad edges | worst 2.8 ns, 0 of 9 pads over 3 ns | `10_sta/summary.txt` |
| Simulation | RTL, zero-delay gate, SDF slow, SDF fast: 4/4 each, 0 SDF errors; sleep-FSM equivalence 0 errors in 200k cycles | `11_gls/summary.txt` |
| GDS structure | 7 PASS, 2 WARN (top cell not yet the silicon number; 7 SCL frame points off the 0.005 um grid), 0 FAIL | `12_structure/gds_structure.txt` |
| Cells | 429 instances in the final netlist (78 flops) | `7_finish/chip.v` |
| Checklist | 17 Built, 11 Chk'd (10 by AI review, 1 by the owner) | `docs/submission/` |

**Not clean yet (x1.5, report only):** 200 cap violators (58 over 2x their limit), 48 slew, 38 fanout; clock-buffer
outputs 4.1-5.7 ns against 1.5 ns; reset net falling edge 65.6 ns with removal not measured; the final GDS drops the
SCL frame's unused pads, logo and texts (`merge_frame.py`). Positive slack is on hand-bracketed wire RC, not
foundry-calibrated signoff. Comparison with RC0: [`docs/RC0_vs_RC1.md`](docs/RC0_vs_RC1.md). Prioritised open items: [`docs/OPEN_ITEMS.md`](docs/OPEN_ITEMS.md).

Nothing generated or PDK-derived is in git (`scripts/pdk_guard.sh` checks). Known and explained electrical items:
`docs/electrical_review.md`. Open before upload: silicon number and top-cell rename, silicon-number block, DRC deck
downloaded from the portal on the day, the checklist sign-offs.
