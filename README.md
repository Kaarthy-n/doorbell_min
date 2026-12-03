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

Nothing generated or PDK-derived is in git (`scripts/pdk_guard.sh` checks). Known and explained electrical items:
`docs/electrical_review.md`. Open before upload: silicon number and top-cell rename, silicon-number block, DRC deck
downloaded from the portal on the day, the checklist sign-offs.
