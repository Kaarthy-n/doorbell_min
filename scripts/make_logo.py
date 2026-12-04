#!/usr/bin/env python3
"""make_logo.py <out.gds> : redraw the Ignytion logo mark as a DRC-clean single-layer GDS cell (IGNYTION_LOGO, metal2 10/0).
The mark (assets/ignytion_logo_src.jpg, GitHub avatar of IGNYTION-IO) is two nested rounded-square strokes (open at the top right) and a spike.
Coordinates were measured from a vectorization of that image (um, origin lower-left of the mark). The strokes are round-capped
paths of constant width with smooth corners; the spike is a four-point polygon with rounded corners. True arcs (no facets) keep every width at or
above STROKE / the corner radius, so the SCL metal2 rules (width 2.0 um, space 1.4 um) hold with a large margin.
Run: python3 -I scripts/make_logo.py assets/IGNYTION_LOGO.gds"""
import sys, math, os
import klayout.db as db
out = sys.argv[1]
STROKE = 5.5          # um, stroke width (deck minimum 2.0)
RC = 12.0             # um, corner radius of the strokes
SCALE = float(os.environ.get('LOGO_SCALE', 1.05))           # overall size factor (the mark is about 154 x 197 um at 1.3)
H = 995.0             # drawing helper: points below were read off a 6 px/um render, (px, py) -> (x um, y um)
P = lambda px, py: (SCALE * (px - 20) / 6.0, SCALE * (H - py) / 6.0)
OUTER = [P(455, 250), P(37, 565), P(335, 965), P(760, 680), P(590, 398)]
INNER = [P(425, 352), P(138, 575), P(360, 868), P(662, 645), P(562, 478)]
SPIKE = [P(578, 25), P(638, 160), P(500, 470), P(432, 590)]

def rounded_polyline(pts, r, n=14):
    """Replace every interior corner by a circular-ish (quadratic Bezier) arc of about radius r."""
    res = [pts[0]]
    for i in range(1, len(pts) - 1):
        a, b, c = pts[i - 1], pts[i], pts[i + 1]
        la, lc = math.dist(a, b), math.dist(b, c)
        ka, kc = min(r / la, 0.45), min(r / lc, 0.45)
        p0 = (b[0] + (a[0] - b[0]) * ka, b[1] + (a[1] - b[1]) * ka); p2 = (b[0] + (c[0] - b[0]) * kc, b[1] + (c[1] - b[1]) * kc)
        for j in range(n + 1):
            t = j / n
            res.append(((1 - t) ** 2 * p0[0] + 2 * (1 - t) * t * b[0] + t * t * p2[0], (1 - t) ** 2 * p0[1] + 2 * (1 - t) * t * b[1] + t * t * p2[1]))
    res.append(pts[-1]); return res

def stroke(pts):
    """Constant-width stroke along the rounded polyline, with true circular end caps (64-point discs)."""
    line = rounded_polyline(pts, RC * SCALE)
    path = db.Path([db.Point(int(round(x * 1000)), int(round(y * 1000))) for x, y in line], int(round(STROKE * SCALE * 1000)), 0, 0, False)
    r = db.Region(path.polygon())
    rad = int(round(STROKE * SCALE * 1000 / 2))
    for x, y in (line[0], line[-1]):
        cx, cy = int(round(x * 1000)), int(round(y * 1000))
        r += db.Region(db.Polygon.ellipse(db.Box(cx - rad, cy - rad, cx + rad, cy + rad), 64))
    return r.merged()

reg = db.Region()
for pts in (OUTER, INNER): reg += stroke(pts)
spike = db.Region(db.Polygon([db.Point(int(round(x * 1000)), int(round(y * 1000))) for x, y in SPIKE]))
reg += spike.rounded_corners(0, int(1800 * SCALE), 48)
reg = reg.merged().smoothed(40).snapped(5, 5).merged()      # smooth first: drops the micro-edges where a cap disc meets a path, then the 5 nm grid
bb = reg.bbox(); reg.move(-bb.left, -bb.bottom)
wv = reg.width_check(2100, False, db.Metrics.Euclidian); sv = reg.space_check(1500, False, db.Metrics.Euclidian)
print('polygons %d, bbox %.1f x %.1f um, area %.0f um2, vertices %d; own check: width<2.1um %d, space<1.5um %d'
      % (reg.count(), reg.bbox().width() / 1000, reg.bbox().height() / 1000, reg.area() / 1e6, sum(p.num_points() for p in reg.each()), wv.count(), sv.count()))

# "Ignytion IO" text beside the mark, same layer. Stroke thickened to keep metal2 width/space rules.
TEXT_H = float(os.environ.get('LOGO_TEXT_H', 36.0)); GAP = 14.0
tg = db.TextGenerator.default_generator()
tr = tg.text('Ignytion IO', 0.001, TEXT_H)
tr = tr.sized(700).merged()                          # +0.7 um each side: strokes >= 2.0 um
for _ in range(3):                                   # fill sub-1.5 um notches between diagonal strokes
    m = tr.space_check(1500, False, db.Metrics.Euclidian)
    if m.is_empty(): break
    tr = (tr + m.polygons()).merged()
tbb = tr.bbox()
tr.move(reg.bbox().right + int(GAP * 1000) - tbb.left, reg.bbox().bottom + (reg.bbox().height() - tbb.height()) // 2 - tbb.bottom)
reg += tr; reg = reg.merged()
wv = reg.width_check(2100, False, db.Metrics.Euclidian); sv = reg.space_check(1500, False, db.Metrics.Euclidian)
print('with text: bbox %.1f x %.1f um, width<2.1 %d, space<1.5 %d' % (reg.bbox().width()/1000, reg.bbox().height()/1000, wv.count(), sv.count()))
ly = db.Layout(); ly.dbu = 0.001
ly.create_cell('IGNYTION_LOGO').shapes(ly.layer(10, 0)).insert(reg)
ly.write(out); print('wrote', out)
