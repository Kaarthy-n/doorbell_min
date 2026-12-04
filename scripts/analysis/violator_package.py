#!/usr/bin/env python3
"""violator_package.py <outdir> : data package for a review of the slew / capacitance / fanout violators of the routed design.
Inputs (read-only): out/10_sta/sta_1.5.log (violators, slow corner, wire RC x1.5), out/7_finish/chip.v (netlist), out/6_route/route.def (routed length),
out/analysis/net_caps.log (scripts/analysis/net_caps.tcl: pin / wire / total capacitance per net), out/10_sta/summary.txt, out/10b_reset/summary.txt.
Output: violators.csv, per_net_analysis.md, sta_summary.txt, reset_check_summary.txt, sta_1.5_violators_raw.txt, README.md."""
import re, sys, os, csv, collections, statistics, shutil
out = sys.argv[1]; os.makedirs(out, exist_ok=True)
log = open('out/10_sta/sta_1.5.log').read(); net = open('out/7_finish/chip.v').read(); dtxt = open('out/6_route/route.def').read()
ncl = open('out/analysis/net_caps.log').read()
norm = lambda x: x.replace('\\', '')          # DEF / OpenROAD escape brackets and dots; the netlist does not
# ---- netlist
inst = {}
for m in re.finditer(r'^\s*(\w+)\s+(\S+)\s*\((.*?)\);', net, re.S | re.M):
    typ, name, body = m.groups()
    if typ in ('module', 'input', 'output', 'wire', 'assign'): continue
    inst[name] = (typ, {p: norm(n.strip()) for p, n in re.findall(r'\.(\w+)\(\s*([^)]*?)\s*\)', body)})
OUTP = {'OUT1', 'Q', 'QB', 'PAD', 'OUT', 'CLK'}
netpins = collections.defaultdict(list)
for n, (t, pins) in inst.items():
    for p, nn in pins.items(): netpins[nn].append((n, t, p))
# ---- routed length
um = float(re.search(r'UNITS DISTANCE MICRONS (\d+)', dtxt).group(1)); length = {}
sec = dtxt[dtxt.index('\nNETS '):dtxt.index('\nEND NETS')]
for blk in re.split(r'\n\s*-\s+', sec)[1:]:
    name = norm(blk.split()[0]); L = 0.0
    for path in re.split(r'\+ ROUTED|NEW ', blk)[1:]:
        last = None
        for x, y in re.findall(r'\(\s*(\*|-?\d+)\s+(\*|-?\d+)(?:\s+\d+)?\s*\)', path):
            cx = last[0] if (x == '*' and last) else (None if x == '*' else int(x)); cy = last[1] if (y == '*' and last) else (None if y == '*' else int(y))
            if cx is None or cy is None: last = None; continue
            if last: L += abs(cx - last[0]) + abs(cy - last[1])
            last = (cx, cy)
    length[name] = L / um
# ---- net capacitances
caps = {}
for blk in ncl.split('NETBEGIN ')[1:]:
    nm = norm(blk.split()[0])
    pc = re.search(r'Pin capacitance:\s*([-\d.eE]+)', blk); wc = re.search(r'Wire capacitance:\s*([-\d.eE]+)', blk); tc = re.search(r'Total capacitance:\s*([-\d.eE]+)', blk)
    nl = re.search(r'Number of loads:\s*(\d+)', blk)
    if pc and wc and tc: caps[nm] = (float(pc.group(1)), float(wc.group(1)), float(tc.group(1)), int(nl.group(1)) if nl else 0)
def classify(nname):
    pins = netpins[nname]; loads = [(n, t, p) for n, t, p in pins if p not in OUTP]
    if nname == 'rst_sync_1' or (any(p == 'CLR' for _, _, p in loads) and len(loads) > 8): return 'reset'
    if 'clk' in nname or any(p == 'C' and t.startswith('DF') for _, t, p in loads): return 'clock'
    if any(t.startswith(('OTPD', 'SPAD')) for _, t, _ in pins) or nname.startswith(('drv_', 'seg_c', 'led_c', 'sleep_c')): return 'pad-bound'
    return 'logic'
v = log.split('=== VIOLATORS')[1].split('=== WORST')[0]
rows = []
for kind in ('capacitance', 'slew', 'fanout'):
    p = re.search(r'max %s(.*?)(?=\nmax |\Z)' % kind, v, re.S)
    for l in (p.group(1) if p else '').splitlines():
        if 'VIOLATED' not in l: continue
        f = l.split(); pin = f[0]; ins, pn = pin.rsplit('/', 1)
        if ins not in inst: continue
        typ = inst[ins][0]; nn = inst[ins][1].get(pn, '')
        lim, act = float(f[1]), float(f[2]); pc, wc, tc, nl = caps.get(nn, (0, 0, 0, 0))
        rows.append(dict(kind=kind, pin=pin, pin_dir='output' if pn in OUTP else 'input', cell=typ, net=nn, cls=classify(nn), limit=lim, actual=act,
                         ratio=round(act / lim, 3) if lim else 0, loads=nl, length_um=round(length.get(nn, 0), 1), pin_cap_pf=pc, wire_cap_pf=wc, total_cap_pf=tc,
                         wire_share_pct=round(100 * wc / tc, 1) if tc else 0))
with open(out + '/violators.csv', 'w', newline='') as fh:
    w = csv.DictWriter(fh, fieldnames=list(rows[0].keys())); w.writeheader(); w.writerows(rows)
med = lambda a: statistics.median(a) if a else 0
cap = [r for r in rows if r['kind'] == 'capacitance']; slew = [r for r in rows if r['kind'] == 'slew']; fan = [r for r in rows if r['kind'] == 'fanout']
L = []; A = L.append
A('# Slew / capacitance / fanout violators: per-net analysis\n')
A('Routed design, slow corner, wire RC x1.5 (placement-based parasitics), propagated clock. Source: `out/10_sta/sta_1.5.log`; netlist `out/7_finish/chip.v`;')
A('routed length from `out/6_route/route.def`; pin / wire / total capacitance from OpenROAD `report_net` (`scripts/analysis/net_caps.tcl`). Limits are the Liberty')
A('`max_capacitance` / `max_transition` / `max_fanout` of the driving (or receiving) pin. Library values are left in on purpose.\n')
A('Design: %d cells (%d nets), 78 flops, 5 MHz clock (200 ns period); total routed wire %.1f mm.\n' % (len(inst), len(length), sum(length.values()) / 1000))
A('## 1. Counts by violation kind and net class\n'); A('| Class | max-cap | max-slew | max-fanout |'); A('|---|---|---|---|')
for c in ('logic', 'clock', 'reset', 'pad-bound'):
    A('| %s | %d | %d | %d |' % (c, *(sum(1 for r in x if r['cls'] == c) for x in (cap, slew, fan))))
A('| **total** | **%d** | **%d** | **%d** |\n' % (len(cap), len(slew), len(fan)))
A('## 2. Capacitance violators: how far over, and why\n')
b = collections.Counter()
for r in cap: b['<=1.1x' if r['ratio'] <= 1.1 else '1.1-1.5x' if r['ratio'] <= 1.5 else '1.5-2x' if r['ratio'] <= 2 else '2-5x' if r['ratio'] <= 5 else '>5x'] += 1
A('Ratio buckets (net capacitance / limit of the driver): ' + ', '.join('%s: %d' % (k, b[k]) for k in ('<=1.1x', '1.1-1.5x', '1.5-2x', '2-5x', '>5x')) + '.\n')
pin_only = sum(1 for r in cap if r['pin_cap_pf'] > r['limit']); wire_only = sum(1 for r in cap if r['wire_cap_pf'] > r['limit'])
A('- Pin capacitance alone already exceeds the limit on %d of %d violators (loads that would violate even with zero wire).' % (pin_only, len(cap)))
A('- Wire capacitance alone exceeds the limit on %d of %d.' % (wire_only, len(cap)))
A('- Median wire share of the load: %.0f %%; median fanout %d; median routed length %.0f um; nets longer than 500 um: %d.\n' % (med([r['wire_share_pct'] for r in cap]), med([r['loads'] for r in cap]), med([r['length_um'] for r in cap]), sum(1 for r in cap if r['length_um'] > 500)))
A('### What-if estimates (indicative: the STA-reported capacitance minus the wire part removed; same pin loads)\n')
A('| Scenario | capacitance violators left (of %d) |' % len(cap)); A('|---|---|')
for f in (1.0, 0.8, 0.7, 0.5):
    A('| every net %.0f %% as long (wire capacitance x%.1f) | %d |' % (100 * f, f, sum(1 for r in cap if r['actual'] - (1 - f) * r['wire_cap_pf'] > r['limit'])))
step = {0.08: 0.134, 0.134: 0.188, 0.188: 0.241, 0.241: 0.295, 0.295: 0.348}
def nxt(l):
    for k, v in step.items():
        if abs(l - k) < 0.002: return v
    return None
left = sum(1 for r in cap if not (nxt(r['limit']) and r['actual'] <= nxt(r['limit'])))
A('| every driver one library drive step stronger (limit 0.080 -> 0.134 -> 0.188 ... where such a variant exists; flops and other limits unchanged) | %d |' % left)
both = sum(1 for r in cap if not (nxt(r['limit']) and r['actual'] - 0.3 * r['wire_cap_pf'] <= nxt(r['limit'])))
A('| both: nets 70 %% as long and one drive step stronger | %d |\n' % both)
A('### Capacitance violators by driver cell type\n'); A('| Driver cell | violators | median ratio | worst ratio | median fanout | median wire share | median length (um) |'); A('|---|---|---|---|---|---|---|')
bycell = collections.defaultdict(list)
for r in cap: bycell[r['cell']].append(r)
for c, rs in sorted(bycell.items(), key=lambda kv: -len(kv[1])):
    A('| %s | %d | %.1fx | %.1fx | %d | %.0f %% | %.0f |' % (c, len(rs), med([r['ratio'] for r in rs]), max(r['ratio'] for r in rs), med([r['loads'] for r in rs]), med([r['wire_share_pct'] for r in rs]), med([r['length_um'] for r in rs])))
A('\n### 25 worst capacitance violators\n'); A('| Driver pin | cell | net class | limit (pF) | actual (pF) | ratio | loads | pin cap (pF) | wire cap (pF) | length (um) |'); A('|---|---|---|---|---|---|---|---|---|---|')
for r in sorted(cap, key=lambda r: -r['ratio'])[:25]:
    A('| %s | %s | %s | %.3f | %.3f | %.1fx | %d | %.3f | %.3f | %.0f |' % (r['pin'], r['cell'], r['cls'], r['limit'], r['actual'], r['ratio'], r['loads'], r['pin_cap_pf'], r['wire_cap_pf'], r['length_um']))
A('\n## 3. Clock tree (TritonCTS, INVR cells): all violating clock nets\n'); A('| pin | kind | limit | actual | ratio | loads | length (um) |'); A('|---|---|---|---|---|---|---|')
for r in sorted([r for r in rows if r['cls'] == 'clock'], key=lambda r: (r['kind'], -r['ratio'])):
    A('| %s | %s | %.3f | %.3f | %.1fx | %d | %.0f |' % (r['pin'], r['kind'], r['limit'], r['actual'], r['ratio'], r['loads'], r['length_um']))
A('\n## 4. Reset net `rst_sync_1` (76 asynchronous-clear pins, one DFCL11 driver)\n')
rc = caps.get('rst_sync_1'); A('Pin capacitance %.2f pF, wire capacitance %.2f pF, total %.2f pF against a driver limit of 0.146 pF; routed length %.0f um. STA extrapolates the driver delay'
                              % (rc[0], rc[1], rc[2], length.get('rst_sync_1', 0)) + ' far beyond the Liberty table (see `reset_check_summary.txt` for the SPICE cross-check).\n')
A('## 5. Slew violators (worst 15) and fanout violators (worst 15)\n'); A('| pin | dir | cell | class | limit (ns) | actual (ns) | ratio |'); A('|---|---|---|---|---|---|---|')
for r in sorted(slew, key=lambda r: -r['ratio'])[:15]: A('| %s | %s | %s | %s | %.2f | %.2f | %.1fx |' % (r['pin'], r['pin_dir'], r['cell'], r['cls'], r['limit'], r['actual'], r['ratio']))
A('\n| pin | cell | class | fanout limit | actual fanout | ratio |'); A('|---|---|---|---|---|---|')
for r in sorted(fan, key=lambda r: -r['ratio'])[:15]: A('| %s | %s | %s | %.0f | %.0f | %.1fx |' % (r['pin'], r['cell'], r['cls'], r['limit'], r['actual'], r['ratio']))
open(out + '/per_net_analysis.md', 'w').write('\n'.join(L) + '\n')
shutil.copy('out/10_sta/summary.txt', out + '/sta_summary.txt')
if os.path.exists('out/10b_reset/summary.txt'): shutil.copy('out/10b_reset/summary.txt', out + '/reset_check_summary.txt')
open(out + '/sta_1.5_violators_raw.txt', 'w').write(v)
open(out + '/README.md', 'w').write('''# Violation data package (routed design, slow corner, wire RC x1.5)

- `violators.csv`: one row per violation (kind, pin, cell, net, class, limit, actual, ratio, loads, routed length, pin / wire / total capacitance, wire share).
- `per_net_analysis.md`: counts by class, ratio buckets, pin-cap versus wire-cap, by driver cell, the worst nets, the clock tree and the reset net.
- `sta_summary.txt`: setup / hold at wire RC x0.5-2.0, output ports at the board load, violator counts, slew audit.
- `reset_check_summary.txt`: async-reset recovery / removal check (SPICE-based timing, SPICE driver cross-check).
- `sta_1.5_violators_raw.txt`: the raw OpenSTA violator report.
Generated by `scripts/analysis/violator_package.py` from the routed design; library values are included.
''')
print('rows', len(rows), 'cap', len(cap), 'slew', len(slew), 'fanout', len(fan), '->', out)
