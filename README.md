# doorbell_chip: RTL to GDS, SCL CP8D 0.8 um, 3 mm frame

One command, about a minute, every stage checks itself:

    make            # all 13 stages up to the submission package
    make status     # which stages are done
    make route      # up to and including one stage (make <stage>)
    make clean

Edit `env.mk` for tool/PDK/frame paths and `release.env` for the silicon number (OS0417), the silicon-number block
and the logo placement. The GDS top cell is `doorbell_chip` in the working file and `OS0417` in the release file.

| # | Stage | Checks (the stage fails otherwise) |
|---|---|---|
| 1 | prep | PDK-derived libs for Yosys; pin-pad corrections generated from LEF vs GDS |
| 2 | synth | only 2-input gates, inverters, flops, XOR / XNR / MX2 (E4 list in `prep.py`); no tie cells |
| 3 | floorplan | pads from the SCL frame GDS, power grid fully connected (no DEF patches) |
| 4 | place | density 0.55, output-pad inverter chains spread to the core edge |
| 5 | cts | INVR05 clock tree, fanout limit 6, `-distance_between_buffers 200`, flop clock depth even |
| 6 | route | 0 detailed-route violations |
| 7 | finish | netlists; routed power grid connected |
| 8 | gds | DEF to GDS, router metal2 stub fix for SCL 10.2.1, merge into the SCL frame, silicon-number block and Ignytion logo inserted with a clearance check |
| 9 | verify | SCL DRC deck: 0 violations; SCL LVS: netlists match |
| 10 | sta | setup and hold > 0 at wire RC x0.5, 1.0, 1.5, 2.0 |
| 11 | gls | RTL, zero-delay gate, SDF slow, SDF fast (wire delays, 0 SDF errors); sleep-FSM equivalence |
| 12 | structure | GDS rules: one top cell, 0.001 um unit, origin and size, grid, no empty/zero-area shapes |
| 13 | package | `<silicon>_<design>_<ddmmyyyy>_v<n>.gds`, `_drc.txt`, `.txt` MD5, evidence + SHA256SUMS |

## Chip snapshot

![Final GDS, whole 3 mm die (metal 1-2, pads, routing; net labels hidden)](docs/img/chip_full.png)

Silicon number `OS0417` (eChipHub block, unmodified) with the Ignytion logo and the text beside it, all in the final GDS:

![OS0417 block, Ignytion logo and text](docs/img/chip_logo.png)

Both pictures are made from the packaged GDS by `scripts/render_chip.py` (KLayout batch).

## Results (clean run from an empty `out/`, 2026-12-05; the flow is reproducible: two clean runs gave identical numbers)

| Check | Result | Evidence (in `out/`) |
|---|---|---|
| Router | 0 detailed-route violations (119.6 mm of wire) | `6_route/route.log` |
| Power grid | VDD and GROUND connected, floorplan and routed | `3_floorplan/pg_check.log`, `7_finish/pg_check.log` |
| **SCL DRC** | **0 violations**, all 71 rules of deck v1.1 | `9_verify/drc_rules.txt` |
| **SCL LVS** | **netlists match** | `9_verify/lvs.log` |
| Setup, slow corner | +129.7 / +118.2 / +107.1 / +95.4 ns at wire RC x0.5 / 1.0 / 1.5 / 2.0 (200 ns clock) | `10_sta/summary.txt` |
| Hold, fast corner | +1.04 / +1.05 / +1.06 / +1.07 ns | `10_sta/summary.txt` |
| Reset removal / recovery | worst margin +1.91 ns / +72.6 ns (STA plus SPICE of the flop and the reset driver) | `10b_reset/summary.txt` |
| RTL verification | 66 test rows, 5 seeds of lock-step checks, 21 of 21 RTL mutants killed, line 97 % / branch 100 % / expression 100 % / toggle 100 % coverage | `rtlverif_summary.txt` |
| Gate-level verification | RTL vs synthesised and routed netlist, 10.6 M cycles over 3 seeds, 78 flops + outputs; 7 feature tests; 8 of 8 netlist mutants caught; SDF slow / fast 0 errors; sleep-FSM equivalence | `glsverif_summary.txt`, `11_gls/summary.txt` |
| GDS structure | 7 PASS, 2 WARN (top cell renamed at release; 43 SCL frame points off the 0.005 um grid, as delivered), 0 FAIL | `12_structure/gds_structure.txt` |
| Cells | 511 instances (79 flops), 3574 um2 | `7_finish/chip.v` |
| Package | `OS0417_doorbell_05122026_v0.gds`, md5 `e5e9d4a4d795055ab83a53c2a081abaa` | `13_package/` |

**Electrical rule violations (slow corner, wire RC x1.5):** 10 slew, 87 cap (17 over 2x their limit), 14 fanout; they were
48 / 200 / 38 before the synthesis, placement and clock-tree changes. 1 slew and 6 cap violators are on clock nets (worst
slew 1.6 ns, cap 1.4x). Worst remaining: the reset net (6.5 pF, 77 loads). Positive slack is on hand-bracketed wire RC, not
foundry-calibrated signoff. Prioritised open items: [`docs/OPEN_ITEMS.md`](docs/OPEN_ITEMS.md); what was tried:
[`docs/A5_A6_solutions_catalog.md`](docs/A5_A6_solutions_catalog.md).

Nothing generated or PDK-derived is in git (`scripts/pdk_guard.sh` checks). Known and explained electrical items:
`docs/electrical_review.md`. Open before upload: silicon number and top-cell rename, silicon-number block, DRC deck
downloaded from the portal on the day, the checklist sign-offs.
