#!/usr/bin/env python3
"""render_chip.py : PNG snapshots of the final GDS in the style of SiliconCompiler's KLayout screenshot task
(tools/klayout/scripts/klayout_show.py): dark background #212121, text hidden, full hierarchy, the PDK's layer-properties file,
4096 x 4096 px, 10 um margin, line width 0, oversampling 2.
Run: klayout -b -r scripts/render_chip.py -rd gds=<file> -rd outdir=<dir> [-rd lyp=<scl_cp8d.lyp>]
Writes chip_full.png (whole die) and chip_logo.png (silicon-number block and Ignytion logo, same style, wide crop)."""
import os
import klayout.lay as lay
import klayout.db as db

g = globals()
gds, outdir = g['gds'], g['outdir']
lyp = g.get('lyp') or os.path.join(os.environ.get('PDK_ROOT', os.path.expanduser('~/PDKs')), os.environ.get('PDK', 'scl_cp8d'),
                                   'libs.tech', 'klayout', 'tech', 'scl_cp8d.lyp')
os.makedirs(outdir, exist_ok=True)
RES, MARGIN, LINEWIDTH, OVERSAMPLING = 4096, 10.0, 0, 2     # SiliconCompiler defaults (show_resolution, show_margin, show_linewidth, show_oversampling)

lv = lay.LayoutView()
lv.set_config('background-color', '#212121')    # dark background
lv.set_config('text-visible', 'false')          # hide text
lv.set_config('grid-visible', 'false')
lv.set_config('grid-show-ruler', 'false')
lv.set_config('full-hierarchy-new-cell', 'true')  # show all cells
lv.load_layout(gds, True)
lv.max_hier()
if os.path.exists(lyp):
    lv.load_layer_props(lyp)
    lv.add_missing_layers()
else:
    print('layer properties not found, using KLayout defaults:', lyp)


def shot(name, box, w, h):
    lv.zoom_box(box)
    path = os.path.join(outdir, name)
    lv.save_image_with_options(path, w, h, LINEWIDTH, OVERSAMPLING, 0, box, False)
    print('wrote', path)


top = lv.active_cellview().cell
bb = top.dbbox()
full = db.DBox(bb.left - MARGIN, bb.bottom - MARGIN, bb.right + MARGIN, bb.top + MARGIN)
shot('chip_full.png', full, RES, RES)
# crop around the silicon-number block and the logo: 540..1260 x 380..600 um (3.27:1)
shot('chip_logo.png', db.DBox(540, 380, 1260, 600), RES, int(RES * 220 / 720))
