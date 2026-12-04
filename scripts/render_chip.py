#!/usr/bin/env python3
"""render_chip.py <gds> <outdir> : PNG snapshots of the final GDS with KLayout (batch, no display needed).
chip_full.png = whole 3 mm die; chip_logo.png = silicon-number block and the Ignytion logo; chip_core.png = the core.
Run: klayout -b -r scripts/render_chip.py -rd gds=<file> -rd outdir=<dir>"""
import klayout.lay as lay
import klayout.db as db
import os
gds, outdir = globals()['gds'], globals()['outdir']
os.makedirs(outdir, exist_ok=True)
lv = lay.LayoutView()
lv.load_layout(gds, True)
lv.max_hier()
lv.set_config('background-color', '#ffffff'); lv.set_config('grid-visible', 'false'); lv.set_config('text-visible', 'false')
colors = {1: '#8c8c8c', 2: '#b05fd1', 3: '#d19a2e', 4: '#e0453a', 5: '#2f9e44', 6: '#1f77b4', 7: '#17becf', 8: '#999999', 9: '#7f7f00', 10: '#1565c0', 11: '#00897b', 28: '#bbbbbb'}
for lp in lv.each_layer():
    c = colors.get(lp.source_layer, '#888888')
    lp.fill_color = int(c[1:], 16); lp.frame_color = int(c[1:], 16)
    lp.dither_pattern = 0
    lp.visible = lp.source_layer in (1, 2, 3, 4, 5, 6, 7, 9, 10, 11) or lp.source_layer == 28 and False
def shot(name, box, w=1600, h=1600):
    lv.zoom_box(db.DBox(*[v for v in box]))
    lv.save_image(os.path.join(outdir, name), w, h); print('wrote', os.path.join(outdir, name))
ly = lv.active_cellview().layout()
shot('chip_full.png', (0, 0, 3000, 3000))
shot('chip_logo.png', (380, 380, 1100, 600), 1800, 600)
