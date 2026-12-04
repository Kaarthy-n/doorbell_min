# Brief: slew / capacitance / fanout violations in a small digital ASIC on a 0.8 µm, 2-metal process

Before sending: the standard-cell library behind these numbers comes from a vendor PDK that is marked restricted, so the brief below uses rounded,
generic figures and no cell data sheets. Check with the PDK owner what may be shared. Nothing here names the design owner.

---

**Brief (can be pasted as a question to a reviewer)**

I am finishing a small digital ASIC (about 450 standard cells, 78 flip-flops, 5 MHz clock) in a 0.8 µm, 2-metal CMOS open-PDK shuttle (4.5-5.5 V),
in a fixed 3 mm × 3 mm die with a vendor pad frame. The logic is a button debouncer, a 0-9 counter with a 7-segment decoder, an LED pulse timer and a
sleep timer: three wide counters (16, 20 and 24 bits), 3 inputs and 9 outputs. Cells are physically large, so the core utilisation is only about
11-14 %, and nets are long compared with the drive of the cells. I would like your advice on how to treat and reduce the electrical-rule violations
without flooding the design with buffers.

**Flow and library**
- Open-source flow: Yosys, OpenROAD (placement, TritonCTS, TritonRoute), OpenSTA; signoff-style STA at the slow corner with the wire RC swept from 0.5× to
  2× because the vendor provides no extraction rules.
- The library is small (about 60 cells) and weak. There is one usable single-output buffer, the weakest gates can drive only about 0.1 pF
  (roughly 300-400 µm of wire), and the strongest inverters about 0.35 pF. A second, clock-driver buffer cell has two outputs and cannot be used by the tools.
- The Liberty has no recovery/removal arcs and defines no clock-pin slew limit. The process has no antenna or density rules in the deck.
- Timing is not the problem: setup slack is +105 to +152 ns on a 200 ns period, hold is +1.1 ns at the fast corner, and output ports meet timing with a 15-30 pF board load.

**What the checks report (slow corner, wire RC ×1.5, routed design)**

| Class | Max-cap violators | Max-slew violators | Max-fanout violators | Notes |
|---|---|---|---|---|
| Logic nets | 182 | 23 | 37 | cap: median 1.4× the limit, worst 23×; typical violating net has 2 sinks and about 330 µm of routed wire |
| Clock tree (INVR-based TritonCTS) | 11 | 18 | 0 | leaf nets 0.9-1.5 mm, slews 3-5.7 ns against a 1.5 ns characterisation limit |
| Reset net (one driver, 76 async clears) | 1 | 0 | 1 | 5.8 pF against a 0.146 pF limit, about 40×; STA delay is extrapolated far beyond the table |
| Pad-bound nets | 6 | 7 | 0 | worst about 1-2× |
| Total | 200 | 48 | 38 | 58 nets are more than 2× over their cap limit |

Most violations are marginal: 113 of the 200 capacitance violators are within 1.5× of their limit. They are short nets in absolute terms (median 330 µm, 50 nets longer than 500 µm, median fanout 2) but long against the weakest drivers, whose limit corresponds to only about 220-360 µm of wire; wire is two-thirds of the load at the median (pin capacitance alone exceeds the limit on only 21 of the 200, wire alone on 83). A rough what-if: nets half as long would leave 89 of the 200, one drive strength step stronger 125.

**What I tried and what I know**
- 10 TritonCTS variants (cluster size, diameter, cap derating, spacing): no change in the leaf loads.
- OpenROAD `repair_design` on the placed design (slow corner, wire RC x1.5): 15 % margins and a 600 µm wire limit add 764 single-buffer cells; zero margins add 556; restricted to the 50 worst nets it still adds 430.
  In every case the violators get worse (capacitance violators 162 -> 123 / 246 / 277, slew violators 29 -> 151 / 202 / 142), because the only usable buffer drives about 0.08 pF and is itself overloaded.
  The reference flow of the PDK integrator reports the same: "repair_design inserts thousands of buffers... detailed placement cannot legalize".
- An earlier version of this chip inserted hand-planned inverter trees (about 700 cells, +30 % routed wire); the 2-metal routing then failed on horizontal metal1 channel capacity
  until rows were removed to widen the channels. That is not an approach I want to repeat.
- I found no public design on this process that reports zero slew/cap violators; the open designs on it either skip these checks or report setup/hold only.
- For the reset net I replaced the extrapolated STA delay by a SPICE simulation of the driver at the real load and derived a recovery/removal gate from SPICE (the vendor publishes
  no numbers): worst removal margin +2.9 ns, recovery +65 ns across corners and wire-RC scales.

**Questions (the first version of this brief; the answers are folded into `docs/A5_A6_plan.md`)**
1. In your experience, when are max-cap / max-slew violations at signoff acceptable to waive, and when must they be fixed? What evidence do reviewers or foundries
   expect for a waiver (SPICE on the worst nets, derating, a stated operating limit such as a clock rate)? Does a very large timing slack (here > 100 ns) change that?
2. Which violation classes matter physically here (clock-pin slew, async-reset release, crowbar current, noise margin), and which are mostly "outside the characterised table" bookkeeping?
3. How would you reduce violations on these nets without adding hundreds of buffers? Levers I am considering: shorter nets (tighter placement, pad assignment), avoiding the weakest cell variants in synthesis,
   cap/fanout-aware technology mapping, logic duplication or RTL fanout restructuring, fewer async-reset flops (synchronous clears where reset is not functionally needed),
   a shared time-base for the three counters, and placing the logic in a tighter region. Which have worked for you, and in what order?
4. For a large asynchronous reset (76 clear pins on one net) in a library with no recovery/removal data, do you prefer a buffer tree, replicated synchronizer flops, fewer reset flops,
   or the SPICE-based check described above? What margin would you require?
5. Clock leaves at 3-5 ns slew on a 5 MHz clock: any rule of thumb for acceptable clock-pin slew, skew and hold risk when the library defines no limit? Would you prefer fewer, larger clock clusters or more small ones?
6. Which OpenROAD settings (repair_design options, maximum wire length, dont_use lists, timing-driven or routability-driven placement, pad assignment so output nets are shorter)
   limit inserted cells while still closing slew/cap? When do you prefer upsizing to buffering?
7. Do you know of references, application notes or sign-off checklists for documenting residual electrical-rule violations on old-node academic or MPW shuttle tape-outs?

I can share the violator list, the per-net analysis script output and the STA summary (with library values redacted if needed).

---

**Data behind the brief (in this repository)**
- `scripts/analysis/violator_package.py` (with `net_caps.tcl`): `violators.csv` (one row per violation with limit, actual, loads, routed length, pin / wire capacitance), `per_net_analysis.md` and the STA summaries, from `out/10_sta/sta_1.5.log`, `out/7_finish/chip.v`, `out/6_route/route.def`.
- `docs/electrical_review.md`: reset net, clock leaves, output ports and the SPICE-based reset check.
- `docs/OPEN_ITEMS.md`: items A5, A6 and A14; `docs/A5_A6_plan.md`: the resulting plan.
