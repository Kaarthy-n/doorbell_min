# Electrical review: violations that are explained, not fixed

Measured on the routed design, slow corner, wire RC x1.0 / 1.5 / 2.0 (`scripts/sta.tcl`; placement-based parasitics,
SCL RCX rules are near zero so the scale brackets the uncertainty). Clock 200 ns (5 MHz).

## Reset net `rst_sync_1` (76 asynchronous clear pins, 6.9 pF, ~48x its DFCL11 cap limit)
Checklist 5: "Asynchronous inputs checked for recovery and removal, or covered by a documented operating rule."
- The Liberty has no recovery/removal arcs, so the check is done on arrival times at the CLR pins.
- Release arrival at all 76 pins: 52 / 46 / 32 ns after the clock edge at RC x1.0 / 1.5 / 2.0; spread between pins <= 0.4 ns;
  worst edge 14 / 17 / 21 ns. Recovery margin to the next edge (200 ns): about 150 ns. Assert arrival 64 / 79 / 94 ns.
- Not measured: the fast corner (removal side). Replicating the synchronizer flop was considered and rejected:
  a DFCL11 drives about 4 CLR pins within its limit, so it would need ~20 flops and still load a weak `rst_sync_0`.

## Clock-tree leaf inverters (11 nets, up to 4.5x their cap limit)
TritonCTS builds a fixed 8-leaf H-tree; ten option variants (cluster size / diameter, cap derate, buffer spacing,
clustering levels) did not change it (worst 4.78x -> 4.44x). Each leaf carries 0.56-0.90 pF of wire because the ~9 flops
of a leaf are spread over a large part of the core at density 0.35. Clock edge at the flop pins: 3.2-4.9 ns (about 2 %
of the period); the library defines no clock-pin slew limit. Skew 1.0-1.3 ns. Setup and hold pass at every RC scale.
