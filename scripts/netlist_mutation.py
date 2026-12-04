#!/usr/bin/env python3
"""netlist_mutation.py <netlist.v> <outdir> [n] : negative control for the RTL-vs-gate compare (tb/tb_cmp.v).
Picks n two-input gates (NND200 <-> NOR200, NND201 <-> NOR201, AND201 <-> OR2100/OR2101) whose logic cone feeds the counter, debouncer, edge detector, blink
or sleep-FSM low bits (found by walking back from flop D pins), swaps the cell type in a copy of the netlist, and requires the
compare to report mismatches. A mutant the compare does not catch fails the run (it would mean the compare is blind there)."""
import os, re, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
net, out = sys.argv[1:3]; N = int(sys.argv[3]) if len(sys.argv) > 3 else 8
os.makedirs(out, exist_ok=True)
t = open(net).read()
inst = {}   # name -> (type, {pin: net})
for m in re.finditer(r'^\s*(\w+)\s+(\S+)\s*\((.*?)\);', t, re.S | re.M):
    typ, name, body = m.groups()
    if typ in ('module', 'input', 'output', 'wire', 'assign'): continue
    inst[name] = (typ, dict((p, n.strip()) for p, n in re.findall(r'\.(\w+)\(\s*([^)]*?)\s*\)', body)))
OUTP = {'OUT1', 'Q', 'QB'}
drv = {}
for name, (typ, pins) in inst.items():
    for p, n in pins.items():
        if p in OUTP: drv[n] = name
focus = ('u_core.u_counter', 'u_core.u_blink', 'u_core.u_edge', 'u_core.u_debounce.btn_out', 'u_core.u_debounce.stable_cnt[0]',
         'u_core.u_debounce.stable_cnt[1]', 'u_core.u_debounce.stable_cnt[2]', 'u_core.u_debounce.stable_cnt[3]', 'u_core.u_sleep.sleep_out')
cone = {}
def walk(netname, tag, seen):
    g = drv.get(netname)
    if g is None or g in seen or inst[g][0].startswith(('DFCL', 'DFFL', 'DFPC', 'DFPR')): return
    seen.add(g); cone.setdefault(g, set()).add(tag)
    for p, n in inst[g][1].items():
        if p not in OUTP: walk(n, tag, seen)
for name, (typ, pins) in inst.items():
    if typ.startswith('DFCL') and 'D' in pins:
        q = pins.get('Q', '').lstrip('\\').strip()
        if any(q.startswith(f) for f in focus): walk(pins['D'], q, set())
SWAP = {'NND200': 'NOR200', 'NOR200': 'NND200', 'AND201': 'OR2100', 'OR2100': 'AND201', 'NND201': 'NOR201', 'NOR201': 'NND201', 'OR2101': 'AND201'}
cand = sorted(g for g in cone if inst[g][0] in SWAP)
step = max(1, len(cand) // N); picks = cand[::step][:N]
CELLS = os.path.expanduser('~/PDKs/scl_cp8d/libs.ref/digital_cp8d/verilog/cp8d.v')
def run(g):
    d = os.path.join(out, g); os.makedirs(d, exist_ok=True)
    typ = inst[g][0]
    mt, k = re.subn(r'(\n\s*)%s(\s+%s\s*\()' % (typ, re.escape(g)), r'\1%s\2' % SWAP[typ], t, count=1)
    if k != 1: return g, 'NOT APPLIED', False
    mt = re.sub(r'^module doorbell_chip\b', 'module doorbell_chip_gate', mt, flags=re.M)
    open(d + '/gate_chip.v', 'w').write(mt)
    b = subprocess.run(['iverilog', '-g2012', '-gspecify', '-Ttyp', '-I', d + '/..', '-o', d + '/m.vvp', CELLS, 'sim/power_pad_models.v', 'rtl/doorbell.v',
                        out + '/rtl_chip.v', d + '/gate_chip.v', 'tb/tb_cmp.v'], capture_output=True, text=True)
    if b.returncode: return g, 'COMPILE ERROR ' + b.stderr[-120:], False
    r = subprocess.run(['vvp', d + '/m.vvp', '+rcyc=0'], capture_output=True, text=True).stdout
    m = re.search(r'total_mismatches=(\d+)', r); k = int(m.group(1)) if m else -1
    first = re.search(r'(OUTPUT|STATE) MISMATCH cycle (\d+)(?: flop (\S+))?', r)
    return g, '%s -> %s: %d mismatches%s' % (typ, SWAP[typ], k, (', first at cycle %s %s' % (first.group(2), first.group(3) or 'output')) if first else ''), k > 0
if __name__ == '__main__':
    os.system('sed "s/^module doorbell_chip\\b/module doorbell_chip_rtl/" rtl/doorbell_chip.v > %s/rtl_chip.v' % out)
    os.system('cp %s/../cmp_flops.vh %s/cmp_flops.vh' % (out, out)) if os.path.exists(out + '/../cmp_flops.vh') else None
    print('cone gates in focus blocks: %d candidates, %d picked' % (len(cand), len(picks)))
    with ThreadPoolExecutor(max_workers=os.cpu_count()) as ex: res = list(ex.map(run, picks))
    caught = 0
    for g, info, ok in res: print('%-8s %s  -> %s' % (g, info, 'CAUGHT' if ok else 'MISSED')); caught += ok
    print('netlist mutants caught %d/%d' % (caught, len(picks)))
    print('NETLIST MUTATION', 'PASS' if caught == len(picks) and picks else 'FAIL')
    sys.exit(0 if caught == len(picks) and picks else 1)
