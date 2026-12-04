#!/usr/bin/env python3
"""spice_trem.py <outdir> : DFCL11 async-clear recovery / removal times from transistor-level SPICE (checklist 42).

Netlist: SCL's extracted DFCL11 (core_iolib_cp8d.cdl, Calibre xRC) + SCL's BSIM3 level-49 models (analog PDK zip, ngspice).
One rising clock edge at 100 ns (50 % crossing), D = 1, CLR active low and released (50 % crossing) at 100 ns + delta.
  delta >> 0 : CLR still low at the edge, the edge is ignored, Q stays 0         (removal side)
  delta << 0 : CLR released well before the edge, Q captures D = 1, normal clk->Q (recovery side)
Definitions, thresholds as in the Liberty (50 % delay points, 30-70 % slews, ramp full swing = slew / 0.4):
  t_rem = smallest delta for which every larger delta gives a clean 0 (Q never above 10 % of VDD)
  t_rec = - largest delta for which every smaller delta gives a clean 1 (captured, clk->Q within 10 % of its settled value)
  window = t_rem + t_rec is the metastable region around the capture boundary.
Corners follow the Liberty libraries: max = SLOW models 4.5 V 85 C, typ = NOM 5 V 27 C, min = FAST 5.5 V -20 C;
the two skew corners (SLOWFAST, FASTSLOW) run at 5 V 27 C for information."""
import os, re, sys, subprocess, tempfile, zipfile, json, itertools
from concurrent.futures import ThreadPoolExecutor
out = sys.argv[1]; os.makedirs(out, exist_ok=True)
pdk = os.path.join(os.environ.get('PDK_ROOT', os.path.expanduser('~/PDKs')), os.environ.get('PDK', 'scl_cp8d'))
cdl = os.path.join(pdk, 'libs.ref/digital_cp8d/cdl/core_iolib_cp8d.cdl')
zipf = os.environ.get('SCL_ANALOG_ZIP', os.path.expanduser('~/pdk-downloads/bundle/SCL_CP8D_PDK_v1/analog_cp8d/Open_Source_SCL_0.8micron_PDK.zip'))
mdir = os.path.join(out, 'models')
if not os.path.isdir(os.path.join(mdir, 'mos')):                      # extract only the model files, into our own directory
    with zipfile.ZipFile(zipf) as z:
        for n in z.namelist():
            if '/models49/mos/' in n and not n.endswith('/'):
                dst = os.path.join(mdir, 'mos', os.path.basename(n)); os.makedirs(os.path.dirname(dst), exist_ok=True)
                open(dst, 'wb').write(z.read(n))
t = open(cdl).read(); i = t.index('.subckt DFCL11'); cell = t[i:t.index('.ends', i) + 5] + '\n'
open(os.path.join(out, 'dfcl11.cdl'), 'w').write(cell)

CORNERS = {'slow': ('wnwp49_5v', 85, 4.5), 'typ': ('tntp49_5v', 27, 5.0), 'fast': ('bnbp49_5v', -20, 5.5),
           'slowfast': ('wnbp49_5v', 27, 5.0), 'fastslow': ('bnwp49_5v', 27, 5.0)}
TCLK = (0.5, 2.0, 5.0); TCLR = (1.0, 5.0, 15.0, 25.0, 50.0, 65.0)   # 30-70 % slews in ns; 50 and 65 ns bound the release edge of the 5-7 pF reset net
WIDE = 40.0                                                  # CLR slews >= this need a later clock edge and a wider sweep (the ramp is slew/0.4 long)

def timing(tclr):
    """(clock edge ns, tran stop ns, sweep lo, sweep hi, step) """
    return (300.0, 520.0, -130.0, 70.0, 4.0) if tclr >= WIDE else (100.0, 320.0, -30.0, 70.0, 2.0)

def run(corner, tclk, tclr, delta):
    model, temp, vdd = CORNERS[corner]
    rc, rr = tclk / 0.4, tclr / 0.4                          # full-swing ramp times, ns
    EDGE, TSTOP, _, _, _ = timing(tclr)
    cr = EDGE + delta
    net = f"""* DFCL11 recovery/removal  {corner} tclk={tclk} tclr={tclr} delta={delta}
.include {os.path.abspath(mdir)}/mos/{model}
.include {os.path.abspath(out)}/dfcl11.cdl
.temp {temp}
.option reltol=1e-4 abstol=1e-13 vntol=1e-7
VDD vdd 0 {vdd}
VD d 0 {vdd}
VCLR clr 0 PWL(0 0 {cr - rr/2:.4f}n 0 {cr + rr/2:.4f}n {vdd})
VC c 0 PWL(0 0 {EDGE - rc/2:.4f}n 0 {EDGE + rc/2:.4f}n {vdd} {EDGE + 100:.0f}n {vdd} {EDGE + 100 + rc:.4f}n 0)
X1 c d clr qb q 0 vdd DFCL11
CL q 0 50f
.tran {0.05 if tclr >= WIDE else 0.02}n {TSTOP:.0f}n
.control
run
meas tran qmax MAX v(q) from={EDGE - 10:.0f}n to={TSTOP:.0f}n
meas tran qfin FIND v(q) AT={EDGE + 200:.0f}n
meas tran tq TRIG v(c) VAL={vdd/2} RISE=1 TARG v(q) VAL={vdd/2} RISE=1
.endc
.end
"""
    with tempfile.TemporaryDirectory(dir=out) as d:
        p = os.path.join(d, 'tb.sp'); open(p, 'w').write(net)
        o = subprocess.run(['ngspice', '-b', p], capture_output=True, text=True, timeout=300).stdout
    g = lambda k: (lambda m: float(m.group(1)) if m else None)(re.search(r'^%s\s*=\s*([-+0-9.eE]+)' % k, o, re.M))
    return {'delta': delta, 'qmax': g('qmax'), 'qfin': g('qfin'), 'tq': g('tq'), 'vdd': vdd}

def sweep(corner, tclk, tclr):
    _, _, lo, hi, step = timing(tclr)
    ds = [lo + k * step for k in range(int(round((hi - lo) / step)) + 1)]
    return [run(corner, tclk, tclr, d) for d in ds]

def classify(r):
    v = r['vdd']
    clean0 = r['qmax'] is not None and r['qmax'] < 0.1 * v
    cap = r['qfin'] is not None and r['qfin'] > 0.5 * v
    return clean0, cap

def boundaries(corner, tclk, tclr):
    pts = sweep(corner, tclk, tclr)
    if any(p['qmax'] is None or p['qfin'] is None for p in pts): raise SystemExit('ngspice measurement failed for %s %s %s' % (corner, tclk, tclr))
    ref = pts[0]['tq']                                         # settled clk->Q (CLR released 30 ns early)
    cl1 = lambda p: classify(p)[1] and p['tq'] is not None and p['tq'] <= 1.1 * ref
    # removal side: first delta from which everything above is clean 0
    k = len(pts)
    while k > 0 and classify(pts[k - 1])[0]: k -= 1
    rem_idx = k                                                # pts[rem_idx:] all clean 0
    kk = 0
    while kk < len(pts) and cl1(pts[kk]): kk += 1               # pts[:kk] all clean 1
    refine = lambda a, b, ok_b: _bisect(corner, tclk, tclr, a, b, ok_b)
    t_rem = pts[rem_idx]['delta'] if rem_idx < len(pts) else None
    t_rec = -pts[kk - 1]['delta'] if kk > 0 else None
    if 0 < rem_idx < len(pts):
        t_rem = _bisect(corner, tclk, tclr, pts[rem_idx - 1]['delta'], pts[rem_idx]['delta'], lambda p: classify(p)[0])
    if 0 < kk < len(pts):
        t_rec = -_bisect(corner, tclk, tclr, pts[kk]['delta'], pts[kk - 1]['delta'], cl1, rising=False)
    # capture boundary (where Q flips from 0 to 1)
    j = next((j for j in range(len(pts)) if not classify(pts[j])[1]), None)
    cap_d = pts[j]['delta'] if j is not None else None
    if j is not None and j > 0:
        cap_d = _bisect(corner, tclk, tclr, pts[j - 1]['delta'], pts[j]['delta'], lambda p: not classify(p)[1], rising=True)
    return {'corner': corner, 'tclk': tclk, 'tclr': tclr, 't_rem': t_rem, 't_rec': t_rec, 'capture_boundary': cap_d, 'clk_to_q_settled': ref}

def _bisect(corner, tclk, tclr, bad, good, ok, rising=True, n=6):
    """bad/good are deltas where ok() is False/True. returns the delta nearest the transition on the good side."""
    for _ in range(n):
        mid = (bad + good) / 2
        if ok(run(corner, tclk, tclr, mid)): good = mid
        else: bad = mid
    return good

if __name__ == '__main__':
    # Liberty corners x all slews, and the two skew corners x all slews (the skew corners can be worse than slow and fast)
    conds = [(c, a, b) for c in ('slow', 'typ', 'fast', 'slowfast', 'fastslow') for a in TCLK for b in TCLR]
    if os.environ.get('ONLY') == 'skew': conds = [c for c in conds if c[0] in ('slowfast', 'fastslow')]   # add-on run, keeps an existing json
    if os.environ.get('QUICK'): conds = [('slow', 2.0, 15.0), ('fast', 2.0, 15.0)]
    with ThreadPoolExecutor(max_workers=os.cpu_count()) as ex: res = list(ex.map(lambda c: boundaries(*c), conds))
    json.dump(res, open(os.path.join(out, os.environ.get('OUTNAME', 'spice_trem.json')), 'w'), indent=1)
    f = lambda x: '   n/a' if x is None else '%+6.2f' % x
    print('DFCL11 async clear, SPICE (ngspice, SCL level-49 models, extracted cell). Times in ns, 50 % points.')
    print('corner     clk slew  CLR slew   t_rem   t_rec  capture-boundary  clk->Q')
    for r in res: print('%-9s %8.1f %9.1f %s %s %16s %8.2f' % (r['corner'], r['tclk'], r['tclr'], f(r['t_rem']), f(r['t_rec']), f(r['capture_boundary']), r['clk_to_q_settled'] * 1e9))
