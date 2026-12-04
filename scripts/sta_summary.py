#!/usr/bin/env python3
"""sta_summary.py <dir> : one line per RC scale + violator counts at x1.5; exit 1 unless setup and hold > 0 everywhere."""
import re, sys, glob
d = sys.argv[1]; ok = True
def sect(t, a, b): return t.split(a)[1].split(b)[0] if a in t else ''
def slack(t): m = re.findall(r'(-?\d+\.\d+) \((?:MET|VIOLATED)\)', t); return float(m[0]) if m else None
for s in ('0.5', '1.0', '1.5', '2.0'):
    t = open('%s/sta_%s.log' % (d, s)).read()
    su, ho = slack(sect(t, '=== SETUP', '=== HOLD')), slack(sect(t, '=== HOLD', '=== VIOLATORS' if s == '1.5' else 'STA_DONE'))
    ok &= su is not None and ho is not None and su > 0 and ho > 0
    print('RC x%s  setup %s ns  hold %s ns' % (s, su, ho))
    osu = slack(sect(t, '=== OUTPUT SETUP slow x', '=== OUTPUT HOLD fast x'))
    oho = slack(sect(t, '=== OUTPUT HOLD fast x', '=== OUTPUT SETUP slow 30' if s == '1.5' else 'STA_DONE'))
    ok &= osu is not None and oho is not None and osu > 0 and oho > 0
    print('        output ports at the board load (sdc/doorbell.sdc): setup %s ns, hold %s ns' % (osu, oho))
t = open('%s/sta_1.5.log' % d).read()
o30s = slack(sect(open('%s/sta_1.5.log' % d).read(), '=== OUTPUT SETUP slow 30 pF sensitivity', '=== OUTPUT HOLD fast 30'))
o30h = slack(sect(open('%s/sta_1.5.log' % d).read(), '=== OUTPUT HOLD fast 30 pF sensitivity', '=== PAD EDGES'))
ok &= o30s is not None and o30h is not None and o30s > 0 and o30h > 0
print('x1.5 output ports at 30 pF (sensitivity): setup %s ns, hold %s ns' % (o30s, o30h))
pe = [float(l.split()[2]) for l in t.splitlines() if l.startswith('PADEDGE')]
print('x1.5 pad input edges: worst %.1f ns, %d of %d pads over 3 ns' % (max(pe or [0]), sum(1 for x in pe if x > 3), len(pe)))
v = sect(t, '=== VIOLATORS', '=== WORST')
for k in ('slew', 'capacitance', 'fanout'):
    p = re.search(r'max %s(.*?)(?=\nmax |\Z)' % k, v, re.S)
    rows = [l for l in (p.group(1) if p else '').splitlines() if 'VIOLATED' in l]
    if k == 'capacitance':
        over2 = sum(1 for l in rows if float(l.split()[2]) > 2 * float(l.split()[1]))
        print('x1.5 cap violators %d (over 2x limit: %d)' % (len(rows), over2))
        clk = [l for l in rows if l.split()[0].startswith(('clkbuf', 'clk_par', 'u_pad_clk'))]
        print('x1.5 clock-tree nets over their cap limit: %d, worst %.2fx' % (len(clk), max([float(l.split()[2]) / float(l.split()[1]) for l in clk] or [0])))
    else:
        print('x1.5 %s violators %d' % (k, len(rows)))
a = [l for l in sect(t, '=== SLEW AUDIT', 'STA_DONE').splitlines() if 'VIOLATED' in l]
print('x1.5 slew audit (every pin 1.5 ns): %d pins over, worst %s ns' % (len(a), max([float(l.split()[2]) for l in a] or [0])))
print('STA', 'PASS' if ok else 'FAIL (setup or hold not positive at every scale)')
sys.exit(0 if ok else 1)
