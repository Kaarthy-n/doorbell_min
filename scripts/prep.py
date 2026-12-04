#!/usr/bin/env python3
"""prep.py <outdir> — the three PDK-derived views the flow needs (written to out/, never to git).

1. cp8d_core_max.lib : max-corner core Liberty for Yosys. Padded strings inside next_state/clocked_on/clear/...
   are stripped (" CLR'  " -> "CLR'"), otherwise dfflibmap maps no flop. AND200 and INVR00 are removed so
   synthesis uses the faster same-function AND201 / INVR05 (all variants are in the CDL, so LVS is unaffected).
2. cp8d_pads_max.lib : max-corner pad Liberty for Yosys (same string fix; pads are black boxes in synthesis).
3. pads_cp8d_snapped.lef : pad LEF with every RECT/POLYGON coordinate snapped to 0.01 um (on the 0.005 um grid);
   some pad pin shapes are off-grid and the router stops with DRT-0320 / DRT-0416.
OpenROAD reads SCL's original Liberty files directly; only Yosys needs these copies."""
import os, re, sys

out = sys.argv[1]
ref = os.path.join(os.environ['PDK_ROOT'], os.environ.get('PDK', 'scl_cp8d'), 'libs.ref', 'digital_cp8d')
pad = re.compile(r'(next_state|clocked_on|clear|preset|clear_preset_var1|clear_preset_var2|data_in|enable)'
                 r'(\s*:\s*)"\s*([^"]*[^"\s])\s*"')


def drop_cell(text, name):
    m = re.search(r'\n\s*cell\(' + re.escape(name) + r'\)\s*\{', text)
    if not m:
        sys.exit('cell %s not found' % name)
    i, depth = m.end(), 1
    while depth:
        depth += {'{': 1, '}': -1}.get(text[i], 0)
        i += 1
    return text[:m.start()] + '\n' + text[i:]


core = open(os.path.join(ref, 'lib', 'cp8d_core_max.lib')).read()
core, n = pad.subn(r'\1\2"\3"', core)
# SYNTH_DROP (space separated cell names): extra cells hidden from synthesis only (the OpenROAD stages still see the full library).
# Default: synthesis may only use 2-input gates, inverters, flops, XOR200/XNR200 and MX2100 (all other gates have no stronger
# variant, and a weak multi-input gate driving a long net is what causes the slew/cap violations). SYNTH_DROP overrides the list.
E4 = ('NND200 NOR200 OR2100 NND500 NND600 NOR500 NOR600 AND500 NOR400 NND400 AND400 OR4100 AOI400 OAI400 '
      'NND700 NOR700 XOR300 NND300 NOR300 AND300 OR3100 ADNR00 ORND00')
drops = ['AND200', 'INVR00'] + os.environ.get('SYNTH_DROP', E4).split()
for c in drops:
    core = drop_cell(core, c)
open(os.path.join(out, 'cp8d_core_max.lib'), 'w').write(core)
print('cp8d_core_max.lib : %d padded strings fixed, removed for synthesis: %s' % (n, ' '.join(drops)))

pads, n = pad.subn(r'\1\2"\3"', open(os.path.join(ref, 'lib', 'cp8d_pads_max.lib')).read())
open(os.path.join(out, 'cp8d_pads_max.lib'), 'w').write(pads)
print('cp8d_pads_max.lib : %d padded strings fixed' % n)

shape = re.compile(r'^(\s*)(RECT|POLYGON)\s+(.*?)\s*;\s*$')
lines, n = [], 0
for line in open(os.path.join(ref, 'lef', 'pads_cp8d.lef')).read().split('\n'):
    m = shape.match(line)
    if m:
        toks = []
        for t in m.group(3).split():
            try:
                toks.append('%.2f' % (round(float(t) * 100) / 100))
            except ValueError:
                toks.append(t)
        line = '%s%s %s ;' % (m.group(1), m.group(2), ' '.join(toks))
        n += 1
    lines.append(line)
open(os.path.join(out, 'pads_cp8d_snapped.lef'), 'w').write('\n'.join(lines))
print('pads_cp8d_snapped.lef : %d shapes snapped to 0.01 um' % n)
