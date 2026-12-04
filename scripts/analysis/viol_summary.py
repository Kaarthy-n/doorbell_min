#!/usr/bin/env python3
"""viol_summary.py [label] : one line for a finished flow run: cells, area, setup / hold, slew / cap / fanout violators, cap violators by ratio bucket.
Reads out/2_synth/stat.txt, out/10_sta/summary.txt and out/10_sta/sta_1.5.log (slow corner, wire RC x1.5)."""
import re, sys, os
label = sys.argv[1] if len(sys.argv) > 1 else ''
st = open('out/2_synth/stat.txt').read()
cells = re.search(r'\n\s*(\d+)\s+([\d.]+)\s+cells', st); cells = (int(cells.group(1)), float(cells.group(2))) if cells else (0, 0)
sm = open('out/10_sta/summary.txt').read()
su = re.search(r'RC x1.5\s+setup (\S+) ns\s+hold (\S+) ns', sm)
log = open('out/10_sta/sta_1.5.log').read(); v = log.split('=== VIOLATORS')[1].split('=== WORST')[0]
def rows(kind):
    p = re.search(r'max %s(.*?)(?=\nmax |\Z)' % kind, v, re.S)
    return [l.split() for l in (p.group(1) if p else '').splitlines() if 'VIOLATED' in l]
cap, slew, fan = rows('capacitance'), rows('slew'), rows('fanout')
ratio = [float(r[2]) / float(r[1]) for r in cap if float(r[1])]
clk = [r for r in slew + cap if r[0].startswith('clkbuf')]
cs = [float(r[2]) for r in slew if r[0].startswith('clkbuf')]; cc = [float(r[2]) / float(r[1]) for r in cap if r[0].startswith('clkbuf')]
cl = open('out/5_cts/cts.log').read() if os.path.exists('out/5_cts/cts.log') else ''
nb = re.search(r'Created (\d+) clock buffers', cl); sk = re.search(r'([\d.]+)\s+setup skew', cl)
print('%-34s clock: %s bufs, skew %s ns, %d slew / %d cap violators, worst slew %.1f ns, worst cap %.1fx' % ('', nb.group(1) if nb else '?', sk.group(1) if sk else '?', len(cs), len(cc), max(cs or [0]), max(cc or [0])))
rl = open('out/6_route/route.log').read() if os.path.exists('out/6_route/route.log') else ''
wl = re.search(r'Total wire length = (\d+) um', rl); nv = re.findall(r'Number of violations = (\d+)', rl)
print('%-34s routed wire %s mm, router violations %s' % ('', '%.1f' % (int(wl.group(1)) / 1000.0) if wl else '?', nv[-1] if nv else '?'))
print('%-34s cells %3d area %7.1f | setup %7s hold %5s | slew %3d cap %3d fanout %3d | cap <=1.5x %3d, 1.5-2x %3d, >2x %3d (>5x %d)' %
      (label, cells[0], cells[1], su.group(1) if su else '?', su.group(2) if su else '?', len(slew), len(cap), len(fan),
       sum(r <= 1.5 for r in ratio), sum(1.5 < r <= 2 for r in ratio), sum(r > 2 for r in ratio), sum(r > 5 for r in ratio)))
