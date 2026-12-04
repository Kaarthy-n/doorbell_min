# Plan: clock slew, capacitance / slew / fanout violators (A5, A6) without a buffer flood

Status: plan, nothing implemented. Decisions already taken: no hand-planned buffer trees, no `CDRI01` (the PDK LEF is not edited), no `repair_design` buffering.
Data: `scripts/analysis/violator_package.py` (violator CSV and per-net analysis), `docs/electrical_rule_violations_brief.md`.

## 1. Facts this plan rests on (measured on the routed design, slow corner, wire RC x1.5)

**What the 1.5 ns limit is.** In the Liberty, `max_transition` exists only on `BUFF00` and `INVR00`-`INVR05` (1.5 ns), and there is no `default_max_transition`. All 48 slew
violators are `INVR01` (23) / `INVR02` (25) pins. The 950 pins in the all-pin 1.5 ns audit have no library limit: for them the real bound is the top of the delay and
constraint tables. `DFCL11`: clock-to-Q and clear-to-Q tables stop at 1.5 ns input slew and 0.146 pF load; setup / hold tables stop at 4 ns. So the clock leaves
(4.1-5.7 ns) are beyond the delay table by about 3x and slightly beyond the setup / hold table; the reset clear pins (14-65 ns) are far beyond.
Pin capacitances: `DFCL11` D 0.046 pF, CLR 0.032 pF, C 0.015 pF.

**STA is not just inaccurate beyond the tables, it is non-monotonic.** Reset driver delay vs wire RC x1.0 / 1.5 / 2.0: STA 44.1 / 37.2 / 19.9 ns, SPICE 57.0 / 70.4 / 83.7 ns.
Any net far past its table range must be treated as "STA unverified".

**Structure of the 200 capacitance violators.** 182 logic, 11 clock, 6 pad-bound, 1 reset. 113 are within 1.5x of the limit, 142 within 2x, 58 above 2x (49 logic, 8 clock,
the reset net at 49x). Typical violator: 2 sinks, about 330 µm routed, wire two thirds of the load. 68 violators have a single load and 44 of those load a flop D pin
(0.046 pF): on a 0.080 pF gate the D pin alone uses 58 % of the limit, leaving about 100 µm of wire. The worst nets are broadcast nets (fanout 15-23, 2-3.5 mm of wire).
What-if (STA-reported capacitance minus the wire part removed): nets 70 % as long leave 139 of 200, 50 % as long 89; one drive step stronger leaves 125.

**`repair_design` does not help (placed design, 417 cells).** Baseline 29 slew / 162 cap / 38 fanout.

| Options | Cells added | Slew / cap / fanout after |
|---|---|---|
| 15 % margins, 600 µm wire limit | +764 (BUFF00) | 151 / 123 / 23 |
| 0 margins | +556 | 202 / 246 / 32 |
| 0 margins, restricted to the 50 worst nets (`set_dont_touch` elsewhere) | +430 | 142 / 277 / 20 |

The only buffer the resizer can use (`BUFF00`, about 0.08 pF drive) is itself overloaded; it cannot insert the inverter pairs that would work (`INVR05`, 0.348 pF).
`repair_design` has no sizing-only mode: `-skip_buffering` exists only on `repair_timing` (setup fixing; present in this build and in current upstream) and never on `repair_design`,
and with every buffer cell `dont_use` (`BUFF00`, `CDRI00`, `CDRI01`) it stops with `RSZ-0022 no buffers found`. So no other OpenROAD build changes this.
Conclusion: structure has to be fixed before the resizer, in placement, synthesis and RTL, with at most a few explicit strong inverters. Drive-strength changes come from
synthesis (step S2) or from a small explicit upsizing script of our own (swap the master of a violating driver for a stronger pin-compatible variant), not from the resizer.

## 2. What matters and what is bookkeeping (draft waiver classes)

| Class | Count / worst | Verdict |
|---|---|---|
| Clock leaves (8 x `INVR02`, 0.6-0.9 pF, 4.1-5.7 ns) | 11 cap, 18 slew; 4.6x | **Fix**: flop clock tables extrapolated, hold depends on edge time, crowbar current in all 78 flops every cycle |
| Reset net (76 clears, 6.8-7.2 pF) | 49x, 65 ns at the pins | **Restructure**, although the SPICE-based check passes (removal margin +2.87 ns is thin; STA unverified) |
| Logic nets more than 2x over | 49 (broadcast control nets, flop outputs) | **Fix structurally** (RTL / synthesis), few nets |
| Logic nets within 1.5x | 113 | Waive with evidence (placement will shrink most) |
| Pad-bound nets | 6 cap, 7 slew; at most 2x | Minor: put the last driver next to its pad |
| All max-fanout violators (38) | 9.8x worst | Waive: fanout is only a stand-in for capacitance |

Large setup slack (+105 to +152 ns) covers delay accuracy on data paths only. It does nothing for hold, removal, clock-pin behaviour, crowbar current or reliability.
Waiver evidence to keep: a table by class (count, worst ratio, mechanism, evidence, margin, decision); a "stress STA" run (SPICE-derived or 4-5x derated delays annotated on the
>2x nets, setup still passing); SPICE of the flop at the observed clock and clear slews; the stated operating envelope (VDD 4.5-5.5 V, temperature range, f_clk <= 5 MHz,
board load <= 30 pF); a silicon plan (frequency / VDD sweep on first parts, since the slack says the design should run near 10 MHz).

## 3. Steps, in order of effect per added cell. Each step: measure the violators and rerun the checks before the next one.

**S1. Placement (0 cells).** Compact the standard cells into one region at 35-45 % local utilisation next to the pads in use, keep whitespace only if metal1 congests;
`global_placement -routability_driven`, no timing-driven mode (every path has > 100 ns slack); padding on multi-pin cells instead of a spread core.
Pad assignment: clock pad nearest the core centroid, the seven segment outputs on the side nearest the decoder, last inverter of each output chain next to its pad (depends on
the bonding drawing, A8). Expected: 200 -> about 90-140 capacitance violators (what-if).

**S2. Synthesis hygiene (0-few cells).** `dont_use` the 5- and 6-input gates (`NND500`, `NND600`, `NOR500`, `NOR600`, `AND500`, `NOR400`; limits 0.08-0.087 pF, ratios 1.8-5x) and prefer the
stronger variant wherever one exists (one drive step stronger: 200 -> 125); cap / fanout aware mapping; ABC in area mode so it does not rebuild parallel carry logic.

**S3. RTL (needs a decision, see section 4).**
- Shared time-base: a free-running 2^10 prescaler (tick every 205 µs at 5 MHz) so the debounce, blink and sleep timers need 6, 10 and 14 bits instead of 16, 20 and 24:
  about 20 fewer flops and their logic, and the broadcast clear / enable nets behind the worst violators. The prescaler needs no clear and probably no reset.
- Explicit ripple-carry counters (`c[i] = c[i-1] & q[i-1]`, `c[0] = tick`) so the tick fans out to three places; `(* keep *)` on the carry wires if needed.
- Async reset only on control / FSM flops (about 15); counters get a synchronous clear through the term they already have (reset held for at least 2 clock cycles).
- Duplicate the remaining broadcast registers (about 6-8 loads each, `(* keep *)`); use `QB` of flops that drive 8 or more loads.

**S4. Reset distribution (3-6 cells).** After S3 the async-clear net has about 16 loads: one or two `INVR05` from `rst_sync_1/QB` (polarity preserved, `(* keep *)`).
If all 76 clears are kept: 4-6 `INVR05` from `QB`, 12-19 loads each, or about 12 leaves plus 3-4 mid-level cells. Rerun the SPICE-based check: removal can get worse when the
tree is fast (the requirement falls to about +1 ns at a 5 ns edge, but the release is earlier), and extend the clock-slew grid to 8 ns (the real leaves reach 5.7 ns, the grid stops at 5).
Optional: release on the falling edge of the clock.

**S5. Clock tree (a few cells).** Restrict TritonCTS to `INVR05` leaves, about 16 leaves of 5-8 flops (`-sink_clustering_size 6-8`, `-sink_clustering_max_diameter` about 300-350 µm),
under mid-level drivers; the cluster diameter, not its size, drives the leaf wire (leaves today are 78 % wire over 1.2-1.8 mm). The resizer takes its limits from the buffers in
`-buf_list` unless `configure_cts_characterization` is set. Expected leaf slew about 2 ns. Hold is what binds: run hold at the fast and mixed corners and tag the worst paths
with launch / capture leaf; SPICE a back-to-back `DFCL11` shift register at twice the worst clock slew (about 12 ns) at all five corners to show no race-through.

**S6. Residual.** Fix the few nets still above 2x with an explicit `INVR05` pair or a duplicated driver (2-4 cells each); waive the rest with the table in section 2.

### S2 measured (full flow from a clean build per variant, slow corner, wire RC x1.5; the cells below were hidden from synthesis only)

| Variant (cells dropped for synthesis) | Cells / area | Setup / hold at x1.5 | Slew / cap / fanout violators | Cap violators <=1.5x / 1.5-2x / >2x (>5x) | Flow gate |
|---|---|---|---|---|---|
| Baseline (as is) | 413 / 3543 | +123.2 / +1.23 ns | 48 / 200 / 38 | 113 / 29 / 58 (8) | pass |
| E1: weak 2-input gates (`NND200`, `NOR200`, `OR2100`; stronger `*201` variants used instead) | 413 / 3543 | +123.3 / +1.18 | 45 / 184 / 38 | 105 / 27 / 52 (11) | pass |
| E2: E1 + 5- and 6-input gates (`NND500/600`, `NOR500/600`, `AND500`, `NOR400`) | 398 / 3515 | +105.8 / **-1.05** | 34 / 186 / 32 | 116 / 22 / 48 (8) | **hold fails at x1.5 and x2.0** (-1.05, -9.87 ns) |
| E3: E2 + all remaining 4- and 7-input gates and `XOR300` | 416 / 3525 | +114.6 / +1.22 | 37 / 161 / 34 | 88 / 25 / 48 (8) | pass |
| E4: only 2-input gates, inverters, flops, `XOR200`, `XNR200`, `MX2100` | 521 / 3586 | +99.2 / +1.27 | 24 / **104** / 14 | 68 / 9 / **27** (8) | **hold fails at x2.0** (-1.82 ns) |

Reading: dropping only the weak 2-input gates is worth about -8 % cap violators; removing wide gates helps further (-20 % at E3); going to 2-input gates only halves the cap violators
(200 -> 104, >2x 58 -> 27, fanout 38 -> 14, slew 48 -> 24) for +26 % cells and +1 % area (the cells are small). The routed design is clean in every run (router 0 violations).
The cost is hold: its margin is only about +1.1 ns and is limited by clock skew, so any netlist change reshuffles placement and clock tree and can push hold negative at the larger
wire-RC scales. That makes the clock tree (S5, and S1 placement) a prerequisite for adopting the aggressive S2 variants. The remaining >2x nets in E4 are the broadcast control nets,
the clock leaves and the reset net, which S3 / S4 / S5 address. Variation between runs is of the order of +/-10 cap violators, so single-digit differences are not meaningful.
Tooling: branch `synth-s2` (`SYNTH_DROP` in `scripts/prep.py`, `scripts/analysis/viol_summary.py`).

### S5 measured (clock tree; baseline synthesis and placement, slow corner, wire RC x1.5; hold in the last column is the minimum over wire RC x0.5-x2.0)

| Variant | Clock buffers | Worst leaf slew / cap | Skew | Clock-net violators (slew / cap) | Setup / min hold |
|---|---|---|---|---|---|
| Current flow (INVR02-INVR05 allowed) | 11 | 5.7 ns / 4.6x | 1.18 ns | 18 / 10 | +123.2 / +1.10 ns |
| `INVR05` only (cluster size, diameter, characterization, clustering levels, cluster buffer, `-balance_levels`: no effect, identical tree) | 11 | 2.7 ns / 2.5x | 0.90 ns | 18 / 10 | +125.2 / +1.07 |
| `INVR05` + `-distance_between_buffers` 150-200 µm | 15 | 2.9 ns / 2.5x | 0.85 ns | 11 / 9 | +125.2 / +1.07 |
| `INVR05` + `-num_static_layers` 1-2 | 11 | 3.4 ns / 3.3x | 1.55 ns | 18 / 10 | +124.4 / +1.08 |
| **`INVR05` + CTS-time fanout limit 8 or 6** | **27** | **1.5 ns / 1.3x** | **0.84 ns** | **6 / 11** | **+125.6 / +1.06** |
| `INVR05` + CTS-time fanout limit 5 or 4 | 59 | 1.6 ns / 1.4x | 0.99 ns | 5 / 2 | +125.8 / +1.06 |

Why the cluster options never changed anything (TritonCTS source, `HTreeBuilder.cpp` / `TritonCTS.cpp`): the H-tree stops splitting as soon as a region has fewer sinks than
`min(15, fanout limit)`; 15 is a hard-coded default with no Tcl option, and our 10-sink leaf regions were already below it. The fanout limit is the smaller of the buffer's Liberty
`max_fanout` (`INVR05` 24, `INVR02` 12) and an SDC `set_max_fanout` on the top cell. Setting `set_max_fanout 8 [current_design]` inside `scripts/cts.tcl` only (never saved, signoff STA
does not see it) makes leaf regions of at most 7 sinks: 27 buffers, leaf slew within the 1.5 ns library limit, leaf cap 1.3x, skew 0.84 ns. Limits 5 and 4 add 32 more cells for no further gain.
Adopted as the default in `scripts/cts.tcl` (branch `synth-s2`): `INVR05` only and a fanout limit of 8. Full flow with it: router 0 violations, SCL DRC 0 (71 rules), LVS match, STA pass
(setup +125.6 ns, hold +1.13 ns at x1.5, positive at every scale). The remaining clock-net violators are marginal (leaf slew at the 1.5 ns limit, cap at most 1.3x).

### S2 rerun on the new clock tree (S5 defaults: INVR05 only, CTS fanout limit 8; slow corner, wire RC x1.5)

| Variant | Cells / area | Hold at x0.5 / 1.0 / 1.5 / 2.0 | Slew / cap / fanout | Cap <=1.5x / 1.5-2x / >2x (>5x) | STA gate |
|---|---|---|---|---|---|
| Baseline synthesis | 413 / 3543 | +1.06 / +1.10 / +1.13 / +1.16 | 37 / 202 / 38 | 124 / 27 / 51 (8) | pass |
| E2 (no 5-6 input gates) | 398 / 3515 | +0.94 / +0.88 / **-2.20** / **-11.01** | 23 / 191 / 31 | 131 / 20 / 40 (7) | fail |
| E3 (no gates above 3 inputs) | 416 / 3525 | +1.06 / +1.09 / +1.12 / **+0.01** | 26 / 163 / 34 | 99 / 24 / 40 (8) | pass (no margin at x2.0) |
| E4 (2-input gates only) | 521 / 3586 | +1.08 / +1.13 / +1.18 / **-2.14** | **16 / 108 / 14** | 81 / 10 / **17** (8) | fail at x2.0 only |

The remaining hold failures are not real hold violations. The E4 x2.0 path (`_922_` -> `_478_` -> `_846_` -> `_897_`) has negative cell delays (`INVR01` -5.30 ns, `NND201` -1.13 ns):
the launch flop `u_core.press_blink` drives 15 loads (0.89 pF, about 6x its 0.146 pF limit), the next inverter sees a 9.2 ns input slew against a 1.5 ns table, and the
extrapolated delay goes negative. It is the table-extrapolation artifact of section 1, on one overloaded broadcast net. In E4 the gates that `press_blink` used to feed are decomposed into many
2-input gates, so its load grows from 8 to 15. The RTL already splits two sibling registers for this reason (`press_sleep0/1/2`); splitting `press_blink` the same way (function-preserving,
a few cells) is the targeted fix, after which E4 should pass at every scale.

### Other open-source tools measured (branch `abc-fanout`; baseline synthesis and the new clock tree unless noted; slow corner, wire RC x1.5)

| Variant | Cells (synthesis) | Slew / cap / fanout | Cap >2x (>5x) |
|---|---|---|---|
| Baseline | 413 | 37 / 202 / 38 | 51 (8) |
| ABC constraint mode, default script (`buffer; upsize; dnsize`; adds 11 `BUFF00`; the delay target changes nothing) | 424 | 50 / 208 / 42 | 47 (16) |
| ABC `upsize; dnsize` only, no `buffer` | 508 | 72 / 257 / 66 | 67 (19) |
| 2-input-only synthesis (E4) + ABC constraint mode | 531 | 31 / 119 / 18 | 21 (12) |
| 2-input-only synthesis (E4) + ABC `upsize; dnsize` only | 604 | 34 / 130 / 19 | 24 (8) |
| Qflow `vlogFanout -F 8` (44 buffers added; `-c 80` and `-c 30` give the same netlist) | 413 + 44 | 116 / 252 / 60 | 81 (31) |
| Qflow `vlogFanout -F 16` (16 buffers) | 413 + 16 | 62 / 211 / 51 | 63 (21) |
| Qflow `vlogFanout -L -c 30` (load balancing only, no buffers) | 413 | 37 / 202 / 38 (identical to baseline, 0 gates changed) | 51 (8) |
| 2-input-only synthesis (E4) + `vlogFanout -F 8` | 521 + 4 | 80 / 157 / 35 | 42 (31) |
| *Reference: E4 alone* | *521* | *16 / 108 / 14* | *17 (8)* |

None helps; the buffer-inserting modes make the violators worse for the same reason as `repair_design`: the only buffer is the weak 0.08 pF `BUFF00`, which is itself overloaded. The sizing
modes find nothing to size (only the 2-input gates have stronger variants) or add logic. Not adopted. Hooks are kept on the branch (`ABC_LINE`, `VFO_OPTS` in the synthesis step).

### S1 measured (compact placement; branch `compact`; full flow per run, slow corner, wire RC x1.5)

| Placement (baseline synthesis, CTS fanout limit 8) | Routed wire | Slew / cap / fanout | Cap >2x (>5x) | Clock leaf worst | Min hold | Router / gate |
|---|---|---|---|---|---|---|
| Density 0.35 (current) | 148.3 mm | 37 / 202 / 38 | 51 (8) | 1.5 ns, 1.3x | +1.06 | 0 / pass |
| 0.45 | 130.5 mm | 33 / 170 / 39 | 41 (7) | 3.3 ns | +1.05 | 0 / pass |
| **0.55** | **127.8 mm** | **33 / 144 / 39** | **36 (6)** | 3.3 ns | +1.14 | 0 / pass |
| 0.65 | 128.4 mm | 35 / 154 / 39 | 37 (6) | 3.2 ns | +1.11 | 0 / pass |
| `-routability_driven` (at 0.35 and 0.55) | identical to the same density without it | | | | | |

Density 0.55 cuts routed wire 14 % and cap violators 29 %; no further gain at 0.65. At the denser placements the clock tree needs its own retuning: the 3.3 ns slew is not on the leaves but at the
inputs of the eight third-level clock buffers (long upper-tree segments), and a fanout limit of 8, 6, 5 or 4 does not change it (limits 6 and 8 give the same 25-buffer tree; 5 and 4 give 57 buffers and +6 mm of wire).
`-distance_between_buffers` (extra buffers on long segments) fixes it:

| Candidate (2-input-only synthesis E4, density 0.55, CTS fanout limit 6) | Cells | Routed wire | Slew / cap / fanout | Cap >2x (>5x) | Clock | Hold at x0.5 / 1.0 / 1.5 / 2.0 | Gate |
|---|---|---|---|---|---|---|---|
| no distance option | 521 | 121.3 mm | 15 / 83 / 15 | 16 (5) | 25 buffers, upper-segment slew 3.3 ns | +1.04 / 1.05 / 1.06 / 1.07 | pass |
| **`-distance_between_buffers` 200 (or 150)** | 521 | **121.9 mm** | **7 / 80 / 14** | **15 (5)** | **31 buffers, no clock-net slew violators, cap 1.0x, skew 0.78 ns** | +1.04 / 1.05 / 1.06 / 1.07 | **pass** |
| `-distance_between_buffers` 300 | 521 | 121.4 mm | 7 / 84 / 14 | 15 (5) | 23 buffers, no clock-net slew violators, cap 1.2x | +1.04 / 1.05 / 1.06 / 1.08 | pass |

Against the starting point (48 / 200 / 38) this is slew -85 %, cap -60 %, fanout -63 %, routed wire -18 %, router 0, STA pass at every scale. The nets still above 2x (15, five above 5x) are the reset net
(`rst_sync_1`, 6.6 pF, 45x) and the `press_blink` broadcast cluster that the RTL split targets. Not yet re-verified with the final netlist: gate-level compare, SCL DRC / LVS, reset check.

## 4. Decisions needed before S3 and S1 (pad assignment)

1. S3 changes the verified RTL: the timers run on a 205 µs tick (debounce, blink and sleep times change by up to one tick; the 5 MHz design has no stated tolerance), and the
   counters lose their asynchronous reset. It needs your approval, and the RTL verification (`make rtlverif`, `make glsverif`) is rerun on the new design.
2. S1 pad assignment must be consistent with the bonding drawing and the DIP pin-out (A8); the frame has 28 slots, the design uses 12 signal pads.
3. Any change that alters the netlist (S2-S5) invalidates the packaged GDS, the gate-level results and the reset-check numbers: rerun them after the last change.

## 5. Out of scope on purpose

`repair_design` buffering (measured: worse), `CDRI01` (database refuses the two-output master; LEF not edited), a hand-planned buffer forest.
