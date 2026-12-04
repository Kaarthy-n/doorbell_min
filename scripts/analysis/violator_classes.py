#!/usr/bin/env python3
"""violator_classes.py : what causes the slew / capacitance / fanout violators? Classifies every violating driver pin of the routed design
(out/10_sta/sta_1.5.log, slow corner, wire RC x1.5) by its net: type (clock tree, reset, pad-bound, logic), fanout, routed wire length from
out/6_route/route.def, and compares the wire part of the load with the pin part. Read-only analysis; no design change."""
import re, sys, collections
log = open('out/10_sta/sta_1.5.log').read()
net = open('out/7_finish/chip.v').read()
dtxt = open('out/6_route/route.def').read()
norm = lambda x: x.replace('\\', '')
# --- netlist: instance -> (type, {pin: net}); net -> pins
inst = {}
for m in re.finditer(r'^\s*(\w+)\s+(\S+)\s*\((.*?)\);', net, re.S | re.M):
    typ, name, body = m.groups()
    if typ in ('module', 'input', 'output', 'wire', 'assign'): continue
    inst[name] = (typ, {p: norm(n.strip()) for p, n in re.findall(r'\.(\w+)\(\s*([^)]*?)\s*\)', body)})
OUTP = {'OUT1', 'Q', 'QB', 'PAD', 'OUT', 'CLK'}
netpins = collections.defaultdict(list)
for n, (t, pins) in inst.items():
    for p, nn in pins.items(): netpins[nn].append((n, t, p))
# --- DEF: routed length per net (um), units 1000 dbu/um assumed from the header
um = float(re.search(r'UNITS DISTANCE MICRONS (\d+)', dtxt).group(1))
length = {}
sec = dtxt[dtxt.index('\nNETS '):dtxt.index('\nEND NETS')]
for blk in re.split(r'\n\s*-\s+', sec)[1:]:
    name = norm(blk.split()[0]); L = 0.0
    for path in re.split(r'\+ ROUTED|NEW ', blk)[1:]:
        last = None
        for x, y in re.findall(r'\(\s*(\*|-?\d+)\s+(\*|-?\d+)(?:\s+\d+)?\s*\)', path):
            cx = last[0] if (x == '*' and last) else (None if x == '*' else int(x))
            cy = last[1] if (y == '*' and last) else (None if y == '*' else int(y))
            if cx is None or cy is None: last = None; continue
            if last: L += abs(cx - last[0]) + abs(cy - last[1])
            last = (cx, cy)
    length[name] = L / um
def drv_net(pin):
    ins, p = pin.rsplit('/', 1)
    if ins not in inst: return None
    return inst[ins][1].get(p)
def classify(nname):
    pins = netpins[nname]
    types = {t for _, t, _ in pins}
    loads = [(n, t, p) for n, t, p in pins if p not in OUTP]
    if nname == 'rst_sync_1' or any(p == 'CLR' for _, _, p in loads) and len(loads) > 8: return 'reset'
    if 'clk' in nname or any(p == 'C' and t.startswith('DF') for _, t, p in loads): return 'clock'
    if any(t.startswith(('OTPD', 'SPAD')) for _, t, _ in pins) or nname.startswith(('drv_', 'seg_c', 'led_c', 'sleep_c')) : return 'pad-bound'
    return 'logic'
def section(tag, nxt):
    s = log.split(tag)[1].split(nxt)[0] if tag in log else ''
    return s
v = log.split('=== VIOLATORS')[1].split('=== WORST')[0]
res = {}
for kind in ('slew', 'capacitance', 'fanout'):
    p = re.search(r'max %s(.*?)(?=\nmax |\Z)' % kind, v, re.S)
    rows = [l.split() for l in (p.group(1) if p else '').splitlines() if 'VIOLATED' in l]
    res[kind] = rows
print('violators at x1.5 (slow): slew %d, capacitance %d, fanout %d' % tuple(len(res[k]) for k in ('slew', 'capacitance', 'fanout')))
for kind in ('capacitance', 'slew', 'fanout'):
    cnt = collections.Counter(); over = collections.defaultdict(list); lens = collections.defaultdict(list)
    for r in res[kind]:
        pin = r[0]; nn = drv_net(pin)
        if nn is None: cnt['(not in netlist)'] += 1; continue
        c = classify(nn); cnt[c] += 1
        lim, act = float(r[1]), float(r[2]); over[c].append(act / lim if lim else 0); lens[c].append(length.get(nn, 0))
    print('\n%s violators by net class:' % kind)
    for c, n in cnt.most_common():
        o = over[c]; l = lens[c]
        print('  %-11s %3d   worst %.1fx limit, median %.1fx   routed length median %5.0f um, max %5.0f um' %
              (c, n, max(o) if o else 0, sorted(o)[len(o) // 2] if o else 0, sorted(l)[len(l) // 2] if l else 0, max(l) if l else 0))
# the cap violators: share where length is long
long_ = sum(1 for r in res['capacitance'] if drv_net(r[0]) and length.get(drv_net(r[0]), 0) > 500)
print('\ncap violators whose net is longer than 500 um: %d of %d; total routed wire %.1f mm over %d nets' % (long_, len(res['capacitance']), sum(length.values()) / 1000, len(length)))
