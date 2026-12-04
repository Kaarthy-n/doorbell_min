# Electrical review: violations that are explained, not fixed

Measured on the routed design, slow corner, wire RC x1.0 / 1.5 / 2.0 (`scripts/sta.tcl`; placement-based parasitics,
SCL RCX rules are near zero so the scale brackets the uncertainty). Clock 200 ns (5 MHz).

## Reset net `rst_sync_1` (76 asynchronous clear pins, 6.9 pF, ~48x its DFCL11 cap limit)
Checklist 5: "Asynchronous inputs checked for recovery and removal, or covered by a documented operating rule."
- The Liberty has no recovery/removal arcs, so the check is done on arrival times and edges at the CLR pins.
- **Assert (falling) edge arrives 78.7 ns (slow) / 40.3 ns (fast) after the clock edge at RC x1.5** (STA with explicit
  slow and fast scenes, path from the synchronizer flop to a CLR pin). Release (rising) edge: 52 / 46 / 32 ns slow at
  RC x1.0 / 1.5 / 2.0; spread between the 76 pins <= 0.4 ns. Recovery margin to the next clock edge (200 ns): about 150 ns.
- **Edges: rising 14-21 ns, falling 65.6 ns at x1.5** (slow; the signoff-style slew audit in `10_sta/sta_1.5.log` lists
  all 76 CLR pins at 65.6 ns against the 1.5 ns audit limit). An earlier version of this note quoted the rising edge only.
- **Recovery / removal, measured (`make resetcheck`, `out/10b_reset/summary.txt`).** The requirement of the flop comes from SPICE, not
  a vendor value: SCL's extracted `DFCL11` netlist with SCL's level-49 models in ngspice (`make spice`, `scripts/spice_trem.py`, 60 conditions:
  slow / typ / fast / slow-fast / fast-slow corners x clock slew 0.5, 2, 5 ns x CLR release slew 1, 5, 15, 25 ns). The gate uses the largest
  value over all five corners and the realistic slews (clock 2-5 ns, CLR 5-25 ns): **t_rem = +3.81 ns, t_rec = +17.88 ns** (the SCL Verilog model's
  `$recovery` / `$removal` are placeholder 0.000 and the Liberty has no arcs; the earlier 2x-hold-table assumption was 2.9 / 6.9 ns).
  Gate, same corner and same flop: removal = min CLR release arrival - max clock arrival - t_rem - 0.5 ns clock uncertainty >= 0;
  recovery = 200 ns - (max CLR release arrival - min clock arrival) - t_rec - 0.5 ns >= 0.
  **Result at all 8 corner x RC points: removal margin +9.69 ns worst (fast corner, RC x0.5), recovery margin +136.27 ns worst; the 76 CLR pins release within 0.3 ns of each other.**
  A negative control (one flop's release arrival forced before its clock arrival) turns the gate to FAIL.
- Caveat: `rst_sync_1` carries 6.9 pF, far beyond the Liberty tables, so STA delays on it are extrapolated; the margins are not monotonic in the wire-RC
  scale. They are positive everywhere but are not exact values. The SPICE t_rem / t_rec are estimates from SCL's own models; a vendor value is still requested.
- **Operating rule (datasheet).** `rst_n` may be asserted at any time (asynchronous clear; a pulse shorter than a clock period still clears the chip).
  Release is synchronised to `clk` by the two-flop synchronizer (`rst_sync_0`, `rst_sync_1`), so the core leaves reset on a clock edge. Hold `rst_n` low for at
  least one clock period (200 ns at 5 MHz) for a defined reset. Do not rely on the first two clock edges after release (the synchronizer still holds the core in reset).
- Status: checked, gate passes. The checklist item stays "Built, awaiting human check" until SCL confirms `DFCL11` t_rem / t_rec. Replicating the synchronizer flop was
  considered and rejected: a DFCL11 drives about 4 CLR pins within its limit, so it would need ~20 flops and still load a weak `rst_sync_0`.

## Clock-tree leaf inverters (11 nets, up to 4.5x their cap limit)
TritonCTS builds a fixed 8-leaf H-tree; ten option variants (cluster size / diameter, cap derate, buffer spacing,
clustering levels) did not change it (worst 4.78x -> 4.44x). Each leaf carries 0.56-0.90 pF of wire because the ~9 flops
of a leaf are spread over a large part of the core at density 0.35. Clock edge at the flop pins: 3.2-4.9 ns (about 2 %
of the period); the library defines no clock-pin slew limit. Skew 1.0-1.3 ns. Setup and hold pass at every RC scale.
