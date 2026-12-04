# gds_structure.py — GDS structure checks from the SCL tape-out checklist, section 7 (eChipHub rules).
# klayout -b -r gds_structure.py -rd gds=<file> -rd top=<expected top cell> -rd die_um=<die size in um>
# Prints one PASS / WARN / FAIL line per check. WARN = must be reviewed by a person, not a blocker by itself.
import pya

path = gds  # noqa: F821  (set by -rd)
want_top = top  # noqa: F821
die = float(die_um)  # noqa: F821
ly = pya.Layout()
ly.read(path)


def out(level, msg):
    print('%s %s' % (level, msg))


tops = list(ly.top_cells())
out('PASS' if len(tops) == 1 else 'FAIL', 'top cells: %d (%s)' % (len(tops), ', '.join(c.name for c in tops)))
t = tops[0]
out('PASS' if t.name == want_top else 'FAIL', 'top cell name %s (expected %s)' % (t.name, want_top))
if t.name == 'doorbell_chip':
    out('WARN', 'eChipHub requires the top cell to be named exactly as the silicon number; '
                'rename at submission (top is currently %s)' % t.name)
out('PASS' if abs(ly.dbu - 0.001) < 1e-12 else 'FAIL', 'database unit %g um' % ly.dbu)
bb = t.dbbox()
ok = abs(bb.left) < 1e-9 and abs(bb.bottom) < 1e-9 and abs(bb.right - die) < 1e-6 and abs(bb.top - die) < 1e-6
out('PASS' if ok else 'FAIL', 'bounding box %s (expected (0,0;%g,%g))' % (bb, die, die))

grid = int(round(0.005 / ly.dbu))
off_inst = [i for i in t.each_inst() if i.trans.disp.x % grid or i.trans.disp.y % grid]
out('PASS' if not off_inst else 'WARN', 'top-level instances off the 0.005 um grid: %d %s'
    % (len(off_inst), ' '.join(sorted({ly.cell(i.cell_index).name for i in off_inst}))[:200]))
off_pts = 0; zero = 0; nshape = 0
for li in ly.layer_indexes():
    for s in t.shapes(li).each():
        nshape += 1
        if s.is_text():
            p = s.text.trans.disp
            off_pts += bool(p.x % grid or p.y % grid)
            continue
        if s.is_box() or s.is_polygon() or s.is_path():
            poly = s.polygon
            if poly is None or poly.area() == 0:
                zero += 1
                continue
            off_pts += sum(1 for p in poly.each_point_hull() if p.x % grid or p.y % grid)
out('PASS' if not off_pts else 'WARN', 'top-cell shape/label points off the 0.005 um grid: %d of %d shapes '
    '(frame geometry as delivered by SCL is reported, not edited)' % (off_pts, nshape))
out('PASS' if not zero else 'WARN', 'zero-area shapes in top cell: %d' % zero)
empty = [c.name for c in ly.each_cell() if c.is_empty()]
out('PASS' if not empty else 'WARN', 'empty cells: %d %s' % (len(empty), ' '.join(empty[:20])))
layers = sorted('%d/%d' % (ly.get_info(li).layer, ly.get_info(li).datatype) for li in ly.layer_indexes())
out('INFO', 'layers used: %s' % ' '.join(layers))
out('INFO', 'cells: %d, top-level shapes: %d, file %s' % (ly.cells(), nshape, path))
