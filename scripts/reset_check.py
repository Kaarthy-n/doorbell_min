#!/usr/bin/env python3
"""reset_check.py <dir> : async-reset recovery / removal margins from scripts/sta_reset_check.tcl logs (checklist 42).
The SCL Liberty has no recovery/removal arcs and the Verilog model's $recovery/$removal are placeholder 0.000, so:
  t_rem = 2 x the largest DFCL11 D-pin hold_rising table value of the corner's library   [assumption, ask SCL]
  t_rec = 2 x the largest DFCL11 D-pin setup_rising table value of the corner's library  [assumption, ask SCL]
Gate (derived, all terms measured or taken from our own files, same corner and same flop):
  removal  margin = min CLR release arrival - max clock arrival at that flop - t_rem - clock uncertainty        >= 0
  recovery margin = T - (max CLR release arrival - min clock arrival at that flop) - t_rec - clock uncertainty  >= 0
Only flops on net rst_sync_1 are gated; the two synchronizer flops (net rst_n_c) are the async-assert path and are listed."""
import re, sys, os, glob
d = sys.argv[1]
lib = os.path.join(os.environ.get('PDK_ROOT', os.path.expanduser('~/PDKs')), os.environ.get('PDK', 'scl_cp8d'),
                   'libs.ref/digital_cp8d/lib/cp8d_core_%s.lib')
sdc = open('sdc/doorbell.sdc').read()
T = float(re.search(r'create_clock .*-period\s+([\d.]+)', sdc).group(1))
unc = float(re.search(r'set_clock_uncertainty\s+([\d.]+)', sdc).group(1))

def table_max(corner, ttype):
    t = open(lib % corner).read()
    cell = t[t.index('cell(DFCL11)'):]; cell = cell[:cell.find('\n  cell(', 10)]
    pin = cell[cell.index('pin(D)'):]; pin = pin[:pin.find('\n    pin(', 10)] if '\n    pin(' in pin[10:] else pin
    vals = []
    for blk in re.split(r'timing\s*\(\)', pin):
        if re.search(r'timing_type\s*:\s*%s' % ttype, blk):
            for v in re.findall(r'values\(([^;]*?)\)\s*;', blk, re.S):
                vals += [float(x) for x in re.findall(r'-?\d+\.?\d*(?:e-?\d+)?', v.replace('\\\n', ''))]
    if not vals: sys.exit('no %s table found for DFCL11/D in %s' % (ttype, lib % corner))
    return max(vals)

ok = True; worst = {}
print('clock period %.0f ns, clock uncertainty %.2f ns' % (T, unc))
for scene, corner in (('slow', 'max'), ('fast', 'min')):
    hold, setup = table_max(corner, 'hold_rising'), table_max(corner, 'setup_rising')
    t_rem, t_rec = 2 * hold, 2 * setup
    print('%s corner (%s lib): DFCL11/D hold max %.3f -> t_rem %.3f ns; setup max %.3f -> t_rec %.3f ns' % (scene, corner, hold, t_rem, setup, t_rec))
    for rc in ('0.5', '1.0', '1.5', '2.0'):
        f = '%s/reset_%s_%s.log' % (d, scene, rc)
        rows = [l.split() for l in open(f) if l.startswith('RSTCHK ') ]
        g = [r for r in rows if r[2] == 'rst_sync_1']; other = [r[1] for r in rows if r[2] != 'rst_sync_1']
        if not g or len(g) + len(other) != len(rows): print('FAIL no rst_sync_1 flops in', f); ok = False; continue
        k = lambda r, n: float(r[r.index(n) + 1])
        rem = min(k(r, 'clr_rise_min') - k(r, 'clk_rise_max') - t_rem - unc for r in g)
        rec = min(T - (k(r, 'clr_rise_max') - k(r, 'clk_rise_min')) - t_rec - unc for r in g)
        spread = max(k(r, 'clr_rise_max') for r in g) - min(k(r, 'clr_rise_min') for r in g)
        raw = min(k(r, 'clr_rise_min') - k(r, 'clk_rise_max') for r in g)
        print('  %s RC x%-3s %2d flops on rst_sync_1: raw min(CLR - clk) %+7.2f ns | removal margin %+7.2f | recovery margin %+8.2f | CLR release spread %.2f ns | CLR rise slew max %.1f ns'
              % (scene, rc, len(g), raw, rem, rec, spread, max(k(r, 'slew_rise') for r in g)))
        ok &= rem >= 0 and rec >= 0
        worst.setdefault('removal', []).append(rem); worst.setdefault('recovery', []).append(rec)
        if rc == '1.0' and scene == 'slow': print('  (%d other CLR pins on other nets, excluded: %s)' % (len(other), ', '.join(other)))
print('worst removal margin %+.2f ns, worst recovery margin %+.2f ns' % (min(worst.get('removal', [0])), min(worst.get('recovery', [0]))))
print('RESET CHECK', 'PASS' if ok else 'FAIL')
sys.exit(0 if ok else 1)
