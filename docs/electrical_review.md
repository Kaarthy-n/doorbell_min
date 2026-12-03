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
- Not measured: the fast-corner release edge and the removal side. No operating rule is written down yet, so the
  checklist item on asynchronous inputs is NOT closed. Replicating the synchronizer flop was considered and rejected:
  a DFCL11 drives about 4 CLR pins within its limit, so it would need ~20 flops and still load a weak `rst_sync_0`.

## Clock-tree leaf inverters (11 nets, up to 4.5x their cap limit)
TritonCTS builds a fixed 8-leaf H-tree; ten option variants (cluster size / diameter, cap derate, buffer spacing,
clustering levels) did not change it (worst 4.78x -> 4.44x). Each leaf carries 0.56-0.90 pF of wire because the ~9 flops
of a leaf are spread over a large part of the core at density 0.35. Clock edge at the flop pins: 3.2-4.9 ns (about 2 %
of the period); the library defines no clock-pin slew limit. Skew 1.0-1.3 ns. Setup and hold pass at every RC scale.
