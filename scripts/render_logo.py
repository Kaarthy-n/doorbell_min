#!/usr/bin/env python3
"""render_logo.py <gds> <out.png> [lyrdb] : draw the logo cell (layer 10/0) as a PNG, DRC markers from an optional KLayout report in red."""
import sys, re
from PIL import Image, ImageDraw
import klayout.db as db
gds, out = sys.argv[1:3]; rdb = sys.argv[3] if len(sys.argv) > 3 else None
ly = db.Layout(); ly.read(gds); top = ly.top_cell()
reg = db.Region(top.begin_shapes_rec(ly.layer(10, 0))); bb = reg.bbox()
S = 6.0 / 1000                                   # px per nm (6 px per um)
W, H = int(bb.width() * S) + 40, int(bb.height() * S) + 40
im = Image.new('RGB', (W, H), 'white'); d = ImageDraw.Draw(im)
pt = lambda p: (20 + (p.x - bb.left) * S, H - 20 - (p.y - bb.bottom) * S)
for poly in reg.each():
    d.polygon([pt(p) for p in poly.each_point_hull()], fill=(234, 150, 20))
    for h in range(poly.holes()): d.polygon([pt(p) for p in poly.each_point_hole(h)], fill='white')
if rdb:
    for m in re.findall(r'edge-pair: \(([-\d.]+),([-\d.]+);', open(rdb).read()):
        x, y = float(m[0]) * 1000, float(m[1]) * 1000; px, py = pt(db.Point(int(x), int(y)))
        d.ellipse([px - 8, py - 8, px + 8, py + 8], outline='red', width=3)
im.save(out); print('wrote', out, im.size)
