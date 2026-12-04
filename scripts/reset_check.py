#!/usr/bin/env python3
"""reset_check.py <dir> [spice_trem.json] [spice_driver.json] : async-reset recovery / removal margins (checklist 42).

The SCL Liberty has no recovery/removal arcs and the Verilog model's $recovery/$removal are placeholder 0.000, and SCL does not publish the numbers, so the
timing requirement of DFCL11/CLR comes from SPICE (scripts/spice_trem.py): SCL's extracted DFCL11 netlist with SCL's level-49 device models in ngspice.
This is the accepted timing source for this design (no vendor value exists).
  t_rem = largest SPICE removal time and t_rec = largest SPICE recovery time over all five process corners (slow, typ, fast, slowfast, fastslow),
          clock slew 2 and 5 ns, CLR release slew 5, 15, 25, 50 and 65 ns. The real clock-pin slews are 3-5 ns; the real CLR release edge is up to
          about 60 ns at the slow corner (SPICE driver into the 5.8 pF net), so 50 and 65 ns are included to bound it.
Gate (derived; same STA corner, same flop):
  removal  margin = min CLR release arrival - max clock arrival at that flop - t_rem - clock uncertainty        >= 0
  recovery margin = T - (max CLR release arrival - min clock arrival at that flop) - t_rec - clock uncertainty  >= 0
Extrapolation guard: STA computes the delay of the driver flop of rst_sync_1 about 40x beyond its Liberty load range (5-7 pF against 0.146 pF). With
spice_driver.json (scripts/spice_reset_driver.py) the driver delay is also taken from SPICE at the net capacitance STA reports, and
  release arrival used for removal  = the earlier of (STA, SPICE-based) arrival,
  release arrival used for recovery = the later of (STA, SPICE-based) arrival,
so an extrapolation error can only make the margins smaller, never larger.
Only flops on net rst_sync_1 are gated; the two synchronizer flops (net rst_n_c) are the async-assert path and are listed."""
import json, re, sys, os
d = sys.argv[1]
sp = sys.argv[2] if len(sys.argv) > 2 else 'out/14_spice/spice_trem.json'
drvf = sys.argv[3] if len(sys.argv) > 3 else None
sdc = open('sdc/doorbell.sdc').read()
T = float(re.search(r'create_clock .*-period\s+([\d.]+)', sdc).group(1))
unc = float(re.search(r'set_clock_uncertainty\s+([\d.]+)', sdc).group(1))
if not os.path.exists(sp): sys.exit('FAIL: SPICE results %s missing (make spice)' % sp)
spice = json.load(open(sp))
CORNERS = ('slow', 'typ', 'fast', 'slowfast', 'fastslow'); TCLK = (2.0, 5.0); TCLR = (5.0, 15.0, 25.0, 50.0, 65.0)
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
print('gate values (max over corners x clk slew {2,5} x CLR slew {5,15,25,50,65}): t_rem %+.2f ns (%s, clk %.1f, CLR %.1f), t_rec %+.2f ns (%s, clk %.1f, CLR %.1f)'
      % (t_rem, w['corner'], w['tclk'], w['tclr'], t_rec, v['corner'], v['tclk'], v['tclr']))
print('clock period %.0f ns, clock uncertainty %.2f ns' % (T, unc))

drv = json.load(open(drvf)) if drvf else []
ok = True; worst = {}
print('scene RC    driver clk->Q: STA / SPICE (ns) | removal margin: STA only / with SPICE driver | recovery margin: STA only / with SPICE driver')
for scene in ('slow', 'fast'):
    for rc in ('0.5', '1.0', '1.5', '2.0'):
        f = '%s/reset_%s_%s.log' % (d, scene, rc)
        txt = open(f).read()
        rows = [l.split() for l in txt.splitlines() if l.startswith('RSTCHK ')]
        g = [r for r in rows if r[2] == 'rst_sync_1']; other = [r[1] for r in rows if r[2] != 'rst_sync_1']
        if not g or len(g) + len(other) != len(rows): print('FAIL no rst_sync_1 flops in', f); ok = False; continue
        k = lambda r, n: float(r[r.index(n) + 1])
        # SPICE driver
        dm = re.search(r'^RSTDRV (\S+) q_rise_min (\S+) q_rise_max (\S+) clk_rise_min (\S+) clk_rise_max (\S+)', txt, re.M)
        ds = [x for x in drv if x['scene'] == scene and x['rc'] == rc]
        if drvf and (not dm or len(ds) < 2): print('FAIL no driver data for', scene, rc); ok = False; continue
        if dm:
            q_min, q_max, c_min, c_max = (float(dm.group(i)) for i in (2, 3, 4, 5))
            sta_drv = q_max - c_max
        def arrivals(pin, use_spice):
            lo, hi = k(pin, 'clr_rise_min'), k(pin, 'clr_rise_max')
            if use_spice and ds:
                wd_lo, wd_hi = lo - q_min, hi - q_max                       # STA wire part from the driver pin to this CLR pin
                lo = min(lo, c_min + min(x['tq_ns'] for x in ds) + wd_lo)
                hi = max(hi, c_max + max(x['tq_ns'] for x in ds) + wd_hi)
            return lo, hi
        def margins(use_spice):
            rem = rec = 1e9
            for r in g:
                lo, hi = arrivals(r, use_spice)
                rem = min(rem, lo - k(r, 'clk_rise_max') - t_rem - unc)
                rec = min(rec, T - (hi - k(r, 'clk_rise_min')) - t_rec - unc)
            return rem, rec
        rem0, rec0 = margins(False); rem1, rec1 = margins(bool(drvf))
        spread = max(k(r, 'clr_rise_max') for r in g) - min(k(r, 'clr_rise_min') for r in g)
        sp_s = ('%6.2f' % (max(x['tq_ns'] for x in ds))) if ds else '   n/a'
        print('  %-5s x%-3s  %5.1f / %s | %+7.2f / %+7.2f | %+8.2f / %+8.2f   (%d flops, CLR spread %.2f ns)'
              % (scene, rc, sta_drv if dm else 0.0, sp_s, rem0, rem1, rec0, rec1, len(g), spread))
        ok &= rem1 >= 0 and rec1 >= 0
        worst.setdefault('removal', []).append(rem1); worst.setdefault('recovery', []).append(rec1)
        if rc == '1.0' and scene == 'slow': print('  (%d other CLR pins on other nets, excluded: %s)' % (len(other), ', '.join(other)))
print('worst removal margin %+.2f ns, worst recovery margin %+.2f ns (with the SPICE driver cross-check)' % (min(worst.get('removal', [0])), min(worst.get('recovery', [0]))))
print('NOTE: STA delays on the 5-7 pF rst_sync_1 net are extrapolated beyond the Liberty tables; the SPICE driver cross-check only tightens the margins.')
print('RESET CHECK', 'PASS' if ok else 'FAIL')
sys.exit(0 if ok else 1)
