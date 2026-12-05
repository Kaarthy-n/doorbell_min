# Electrical review: violations that are explained, not fixed

Measured on the routed design, slow corner, wire RC x1.0 / 1.5 / 2.0 (`scripts/sta.tcl`; placement-based parasitics,
SCL RCX rules are near zero so the scale brackets the uncertainty). Clock 200 ns (5 MHz).

## Reset net `rst_sync_1` (76 asynchronous clear pins, 6.9 pF, ~48x its DFCL11 cap limit)
Checklist 5: "Asynchronous inputs checked for recovery and removal, or covered by a documented operating rule."
- The Liberty has no recovery/removal arcs, so the check is done on arrival times and edges at the CLR pins.
- **Assert (falling) edge arrives 78.7 ns (slow) / 40.3 ns (fast) after the clock edge at RC x1.5** (STA with explicit
  slow and fast scenes, path from the synchronizer flop to a CLR pin). Release (rising) edge: 52 / 46 / 32 ns slow at
  RC x1.0 / 1.5 / 2.0; spread between the 76 pins <= 0.4 ns. Recovery margin to the next clock edge (200 ns): about 150 ns.
- **Edges: rising 14-21 ns, falling 58.0 ns at x1.5** (slow; the signoff-style slew audit in `10_sta/sta_1.5.log` lists
  all 77 CLR pins of the reset net at 58.0 ns against the 1.5 ns audit limit). An earlier version of this note quoted the rising edge only.
- **Recovery / removal, measured (`make resetcheck`, `out/10b_reset/summary.txt`).** SCL does not publish the recovery / removal timing of `DFCL11` (the Liberty has no
  arcs, the Verilog model's `$recovery` / `$removal` are placeholder 0.000, and SCL has not supplied numbers), so the timing source for this design is SPICE: SCL's
  extracted `DFCL11` netlist with SCL's level-49 models in ngspice (`make spice`, `scripts/spice_trem.py`; 80 conditions: slow / typ / fast / slow-fast / fast-slow
  corners x clock slew 0.5-5 ns x CLR release slew 1-65 ns). The gate uses the largest value over all five corners, clock slews 2 and 5 ns and CLR slews 5-65 ns:
  **t_rem = +10.62 ns (fast-slow corner, 65 ns edge), t_rec = +48.88 ns (slow-fast corner, 65 ns edge)**. The CLR edge range goes to 65 ns because the real release
  edge is slow: the driver flop into the 6.5 pF net (4.1-7.7 pF over the corners and RC scales) gives 55.8 ns (30-70 %) at the slow corner x1.5 and 66.1 ns at x2.0. Taking the maximum over all corners and slews is a deliberate
  upper bound (corner and slew combinations that do not occur together are included).
  Gate, same corner and same flop: removal = min CLR release arrival - max clock arrival - t_rem - 0.5 ns clock uncertainty >= 0;
  recovery = 200 ns - (max CLR release arrival - min clock arrival) - t_rec - 0.5 ns >= 0.
  **Result at all 8 corner x RC points: worst removal margin +1.91 ns (fast corner, RC x0.5), worst recovery margin +72.62 ns (slow corner, RC x2.0); the 77 CLR pins
  release within 0.45 ns of each other (0.29 ns at x1.5).** A negative control (one flop's release arrival forced before its clock arrival) turns the gate to FAIL (-8.44 ns).
- **Extrapolation, quantified.** `rst_sync_1` carries 5.77 pF at wire RC x1.0 (2.44 pF of pins plus wire; 6.9 pF at x1.5) while the `DFCL11` delay tables end at
  0.146 pF load and 1.5 ns input slew: about 40x beyond the load range, and the clock edge at the launch flop (3-5 ns) is 2-3x beyond the slew range, so STA extrapolates
  the driver delay. Checked against SPICE (same cell, lumped net capacitance from `report_net`, 3.2 / 4.9 ns clock edges): fast corner agrees within 2 % (STA 14.0 / 18.3 / 22.0 / 26.0 ns,
  SPICE 14.5 / 18.4 / 22.3 / 26.1 ns for RC x0.5 / 1.0 / 1.5 / 2.0); slow corner STA is too low and not monotonic (STA 40.8 / 44.1 / 37.2 / 19.9 ns, SPICE 43.7 / 57.0 / 70.4 / 83.7 ns).
  `reset_check.py` therefore takes the release arrival for removal as the earlier of (STA, SPICE-based) and for recovery as the later, so an extrapolation error can only tighten the margins.
  The SPICE t_rem / t_rec themselves are not extrapolated: the sweep covers the real clock-pin (3-5 ns) and CLR edges up to 65 ns (the slow x2.0 driver edge is 66.1 ns, 1.1 ns past the last grid point; the margins there are +62.86 ns removal, +72.62 ns recovery, nowhere near zero).
- **Operating rule (datasheet).** `rst_n` may be asserted at any time (asynchronous clear; a pulse shorter than a clock period still clears the chip).
  Release is synchronised to `clk` by the two-flop synchronizer (`rst_sync_0`, `rst_sync_1`), so the core leaves reset on a clock edge. Hold `rst_n` low for at
  least one clock period (200 ns at 5 MHz) for a defined reset. Do not rely on the first two clock edges after release (the synchronizer still holds the core in reset).
- Status: checked, gate passes. The timing basis is SPICE on SCL's own cell and models (no vendor value exists); the checklist item needs only a human check.
  Replicating the synchronizer flop was considered and rejected: a DFCL11 drives about 4 CLR pins within its limit, so it would need ~20 flops and still load a weak `rst_sync_0`.

## Clock-tree leaf inverters (11 nets, up to 4.5x their cap limit)
TritonCTS builds a fixed 8-leaf H-tree; ten option variants (cluster size / diameter, cap derate, buffer spacing,
clustering levels) did not change it (worst 4.78x -> 4.44x). Each leaf carries 0.56-0.90 pF of wire because the ~9 flops
of a leaf are spread over a large part of the core at density 0.35. Clock edge at the flop pins: 3.2-4.9 ns (about 2 %
of the period); the library defines no clock-pin slew limit. Skew 1.0-1.3 ns. Setup and hold pass at every RC scale.

## Output ports and the board load (checklist 38)
STA used no load on the output ports at all until now: `sdc/doorbell.sdc` was read before the `slow` / `fast` scenes were defined, and a `set_load` read that way is not seen
by the scenes (`report_net seg_out[3]` showed 0.000 pF with the load set to 0.033 or 30 pF; the output arrival was 46.08 ns for every load). `sta.tcl`, `write_sdf.tcl` and
`sta_reset_check.tcl` now read the SDC after `define_scene`. The SDC states the assumed board load, 15 pF per output pad (pad + trace + LED / 7-segment input; the real board
capacitance is not known, the `OTPD01` delay table is characterised to 50 pF). Result, routed design, RC x1.5: output setup slack +154.22 ns (slow), hold +10.47 ns (fast);
RC x2.0 +149.28 / +11.29 ns; 30 pF sensitivity +150.94 / +11.52 ns. The pad delay grows by about 3.5 ns from 0 to 15 pF (6.8 ns at 30 pF), small against the 200 ns period, and
hold improves with load. The reset-net numbers do not depend on this. The netlist (`chip.v`, `chip_pwr.v`) and routed DEF regenerated by the full flow are byte-identical to the
packaged release.
