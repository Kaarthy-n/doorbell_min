#!/usr/bin/env python3
"""spice_reset_driver.py <dir> <models_dir> : clock-to-Q delay of the flop that drives the reset net, in SPICE, at the net's real load.
STA extrapolates the DFCL11 delay table about 40x beyond its last load point on rst_sync_1 (5-7 pF against 0.146 pF), so the delay it reports for
that driver is not a table value. Here the same cell (SCL's extracted DFCL11, SCL level-49 models, ngspice) drives the lumped total capacitance that
STA reports for the net (report_net, per scene and wire-RC scale) with the clock slews seen at the launch flop (3.2 and 4.9 ns, 30-70 %), and the
rising-Q (reset release) delay is measured at the 50 % points. slow scene = SLOW models 4.5 V 85 C, fast scene = FAST models 5.5 V -20 C.
Writes <dir>/spice_driver.json: {scene, rc, cap_pf, clk_slew, tq_ns, qslew_ns}."""
import os, re, sys, json, subprocess, tempfile
from concurrent.futures import ThreadPoolExecutor
d, models = sys.argv[1:3]
cdl = os.path.join(os.path.dirname(models.rstrip('/')), 'dfcl11.cdl')
MODEL = {'slow': ('wnwp49_5v', 85, 4.5), 'fast': ('bnbp49_5v', -20, 5.5)}
CLK_SLEWS = (3.2, 4.9)

def total_cap(scene, rc):
    t = open('%s/reset_%s_%s.log' % (d, scene, rc)).read()
    m = re.search(r'Total capacitance:\s*([\d.]+)', t)
    if not m: sys.exit('no report_net capacitance in reset_%s_%s.log (rerun the STA step)' % (scene, rc))
    return float(m.group(1))

def sim(scene, rc, cap, slew):
    model, temp, vdd = MODEL[scene]; ramp = slew / 0.4
    net = f"""* reset driver: DFCL11 clk->Q rise into {cap} pF
.include {os.path.abspath(models)}/mos/{model}
.include {os.path.abspath(cdl)}
.temp {temp}
.option reltol=1e-4 abstol=1e-13 vntol=1e-7
VDD vdd 0 {vdd}
VD d 0 {vdd}
VCLR clr 0 PWL(0 0 20n 0 20.1n {vdd})
VC c 0 PWL(0 0 {100 - ramp / 2:.4f}n 0 {100 + ramp / 2:.4f}n {vdd})
X1 c d clr qb q 0 vdd DFCL11
CL q 0 {cap}p
.tran 0.05n 800n
.control
run
meas tran tq TRIG v(c) VAL={vdd / 2} RISE=1 TARG v(q) VAL={vdd / 2} RISE=1
meas tran q30 WHEN v(q)={0.3 * vdd} RISE=1
meas tran q70 WHEN v(q)={0.7 * vdd} RISE=1
.endc
.end
"""
    with tempfile.TemporaryDirectory(dir=d) as t:
        p = os.path.join(t, 'tb.sp'); open(p, 'w').write(net)
        o = subprocess.run(['ngspice', '-b', p], capture_output=True, text=True, timeout=600).stdout
    g = lambda k: (lambda m: float(m.group(1)) * 1e9 if m else None)(re.search(r'^%s\s*=\s*([-+0-9.eE]+)' % k, o, re.M))
    tq, a, b = g('tq'), g('q30'), g('q70')
    if tq is None or a is None or b is None: sys.exit('SPICE driver run failed: %s rc %s slew %s' % (scene, rc, slew))
    return {'scene': scene, 'rc': rc, 'cap_pf': cap, 'clk_slew': slew, 'tq_ns': tq, 'qslew_ns': b - a}

jobs = [(sc, rc, total_cap(sc, rc), s) for sc in ('slow', 'fast') for rc in ('0.5', '1.0', '1.5', '2.0') for s in CLK_SLEWS]
with ThreadPoolExecutor(max_workers=os.cpu_count()) as ex: res = list(ex.map(lambda j: sim(*j), jobs))
json.dump(res, open(d + '/spice_driver.json', 'w'), indent=1)
print('reset driver in SPICE (DFCL11 clk->Q rise into the net capacitance STA reports; 50 % points):')
print('  scene  RC    net cap     clk slew 3.2 / 4.9 ns -> clk->Q       Q slew (30-70 %)')
for sc in ('slow', 'fast'):
    for rc in ('0.5', '1.0', '1.5', '2.0'):
        r = [x for x in res if x['scene'] == sc and x['rc'] == rc]
        print('  %-5s x%-4s %6.2f pF   %6.2f / %6.2f ns   %6.1f / %6.1f ns' % (sc, rc, r[0]['cap_pf'], r[0]['tq_ns'], r[1]['tq_ns'], r[0]['qslew_ns'], r[1]['qslew_ns']))
