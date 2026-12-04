#!/usr/bin/env python3
"""reset_check.py <dir> [spice_json] : async-reset recovery / removal margins (checklist 42).

The SCL Liberty has no recovery/removal arcs and the Verilog model's $recovery/$removal are placeholder 0.000, so the
timing requirement of DFCL11/CLR is taken from SPICE (scripts/spice_trem.py): SCL's extracted DFCL11 netlist with SCL's
level-49 device models in ngspice. This is NOT a vendor value (a vendor t_rem is still requested from SCL).
  t_rem = largest SPICE removal time and t_rec = largest SPICE recovery time over all five process corners
          (slow, typ, fast, slowfast, fastslow), clock slew 2 and 5 ns, CLR release slew 5, 15 and 25 ns.
          The real CLR release slews are about 10-21 ns and the clock-pin slews 3-5 ns, so this brackets them; taking the
          maximum over every corner makes it an upper bound for either STA scene, whatever the pairing.
Gate (derived; same STA corner, same flop):
  removal  margin = min CLR release arrival - max clock arrival at that flop - t_rem - clock uncertainty        >= 0
  recovery margin = T - (max CLR release arrival - min clock arrival at that flop) - t_rec - clock uncertainty  >= 0
Only flops on net rst_sync_1 are gated; the two synchronizer flops (net rst_n_c) are the async-assert path and are listed.
CAVEAT: rst_sync_1 carries 6.9 pF, far beyond the Liberty tables (about 48x the DFCL11 cap limit), so STA delays on it are
extrapolated; margins are not monotonic in the wire-RC scale. They are positive everywhere, but not exact values."""
import json, re, sys, os
d = sys.argv[1]
sp = sys.argv[2] if len(sys.argv) > 2 else 'out/14_spice/spice_trem.json'
sdc = open('sdc/doorbell.sdc').read()
T = float(re.search(r'create_clock .*-period\s+([\d.]+)', sdc).group(1))
unc = float(re.search(r'set_clock_uncertainty\s+([\d.]+)', sdc).group(1))
if not os.path.exists(sp): sys.exit('FAIL: SPICE results %s missing (make spice)' % sp)
spice = json.load(open(sp))
CORNERS = ('slow', 'typ', 'fast', 'slowfast', 'fastslow'); TCLK = (2.0, 5.0); TCLR = (5.0, 15.0, 25.0)
sel = [r for r in spice if r['tclk'] in TCLK and r['tclr'] in TCLR]
missing = [(c, a, b) for c in CORNERS for a in TCLK for b in TCLR if not any(r['corner'] == c and r['tclk'] == a and r['tclr'] == b for r in sel)]
if missing or any(r['t_rem'] is None or r['t_rec'] is None for r in sel): sys.exit('FAIL: SPICE table incomplete: %s' % missing[:4])
t_rem = max(r['t_rem'] for r in sel); t_rec = max(r['t_rec'] for r in sel)

print('DFCL11 async clear from SPICE (ngspice, SCL level-49 models, SCL extracted cell; NOT a vendor value). Times in ns, 50 % points.')
print('  corner    clk slew  CLR slew   t_rem   t_rec  capture-boundary  clk->Q')
for r in sorted(spice, key=lambda r: (CORNERS.index(r['corner']), r['tclk'], r['tclr'])):
    f = lambda x: '   n/a' if x is None else '%+6.2f' % x
    print('  %-9s %7.1f %9.1f %s %s %16s %8.2f' % (r['corner'], r['tclk'], r['tclr'], f(r['t_rem']), f(r['t_rec']), f(r['capture_boundary']), r['clk_to_q_settled'] * 1e9))
w = max(sel, key=lambda r: r['t_rem']); v = max(sel, key=lambda r: r['t_rec'])
print('gate values (max over corners x clk slew {2,5} x CLR slew {5,15,25}): t_rem %+.2f ns (%s, clk %.1f, CLR %.1f), t_rec %+.2f ns (%s, clk %.1f, CLR %.1f)'
      % (t_rem, w['corner'], w['tclk'], w['tclr'], t_rec, v['corner'], v['tclk'], v['tclr']))
print('clock period %.0f ns, clock uncertainty %.2f ns' % (T, unc))

ok = True; worst = {}
for scene in ('slow', 'fast'):
    for rc in ('0.5', '1.0', '1.5', '2.0'):
        f = '%s/reset_%s_%s.log' % (d, scene, rc)
        rows = [l.split() for l in open(f) if l.startswith('RSTCHK ')]
        g = [r for r in rows if r[2] == 'rst_sync_1']; other = [r[1] for r in rows if r[2] != 'rst_sync_1']
        if not g or len(g) + len(other) != len(rows): print('FAIL no rst_sync_1 flops in', f); ok = False; continue
        k = lambda r, n: float(r[r.index(n) + 1])
        rem = min(k(r, 'clr_rise_min') - k(r, 'clk_rise_max') - t_rem - unc for r in g)
        rec = min(T - (k(r, 'clr_rise_max') - k(r, 'clk_rise_min')) - t_rec - unc for r in g)
        spread = max(k(r, 'clr_rise_max') for r in g) - min(k(r, 'clr_rise_min') for r in g)
        raw = min(k(r, 'clr_rise_min') - k(r, 'clk_rise_max') for r in g)
        print('  %s RC x%-3s %2d flops on rst_sync_1: raw min(CLR - clk) %+7.2f ns | removal margin %+7.2f | recovery margin %+8.2f | CLR release spread %.2f ns'
              % (scene, rc, len(g), raw, rem, rec, spread))
        ok &= rem >= 0 and rec >= 0
        worst.setdefault('removal', []).append(rem); worst.setdefault('recovery', []).append(rec)
        if rc == '1.0' and scene == 'slow': print('  (%d other CLR pins on other nets, excluded: %s)' % (len(other), ', '.join(other)))
print('worst removal margin %+.2f ns, worst recovery margin %+.2f ns' % (min(worst.get('removal', [0])), min(worst.get('recovery', [0]))))
print('NOTE: STA delays on the 6.9 pF rst_sync_1 net are extrapolated beyond the Liberty tables; margins are not monotonic in RC scale.')
print('RESET CHECK', 'PASS' if ok else 'FAIL')
sys.exit(0 if ok else 1)
