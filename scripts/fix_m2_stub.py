# fix_m2_stub.py -rd SRC=<in.gds> -rd DST=<out.gds> -rd RDB=<drc.lyrdb>  (KLayout batch, run by scripts/gds.sh)
# SCL DRC 10.2.1 (metal2 width 2.0 um) is also a diagonal check between concave corners. Router wires that land
# on a 2.5 um pad 0.3 um inside its edge stick 0.7 um out sideways; if the wire ends less than 1.52 um from the
# pad top, the two concave corners are < 2.0 um apart (seen: 1.50 um, a 20 nm miss).
# For each 10.2.1 corner pair this extends the sideways stub past its end by EXT um, on the metal2 shapes of the
# top cell (the router's own wires; SCL cells are never touched). The final DRC + LVS on the framed GDS is the proof.
import pya, re, sys
src, dst, rdb = SRC, DST, RDB   # set by -rd
EXT = 0.100
TOL = 50   # nm: marker coordinates are within 20 nm of the polygon vertex
ly = pya.Layout(); ly.read(src); top = ly.top_cell(); li = ly.find_layer(10, 0)
txt = open(rdb).read(); pts = []
for it in re.findall(r'<item>(.*?)</item>', txt, re.S):
    if "10.2.1" not in re.search(r'<category>(.*?)</category>', it).group(1): continue
    v = re.search(r'<value>(.*?)</value>', it).group(1)
    nums = [tuple(map(float, m)) for m in re.findall(r'\(([\d.]+),([\d.]+);([\d.]+),([\d.]+)\)', v)]
    if len(nums) == 2: pts.append(((nums[0][0], nums[0][1]), (nums[1][0], nums[1][1])))
corners = []
for a, b in pts:                                       # a, b = one point of each edge pair, the two corners
    c = tuple(sorted([(round(a[0], 2), round(a[1], 2)), (round(b[0], 2), round(b[1], 2))]))
    if not any(abs(c[0][0] - d[0][0]) < 0.1 and abs(c[0][1] - d[0][1]) < 0.1 for d in corners): corners.append(c)
full = pya.Region(top.begin_shapes_rec(li)).merged()
added = pya.Region(); log = []
for c1, c2 in corners:
    done = False
    for cx, cy in (c1, c2):                            # the stub corner is where a horizontal edge ends in a free end
        P = next((p for p in full.each() if p.bbox().contains(pya.Point(int(cx * 1000), int(cy * 1000)))), None)
        if P is None: continue
        pts_h = list(P.each_point_hull()); n = len(pts_h)
        for i in range(n):
            p, q = pts_h[i], pts_h[(i + 1) % n]
            if p.y == q.y and abs(p.y - cy * 1000) < TOL and (abs(p.x - cx * 1000) < TOL or abs(q.x - cx * 1000) < TOL):
                xo = q.x if abs(p.x - cx * 1000) < TOL else p.x   # far end of the stub edge
                vx = p.x if abs(p.x - cx * 1000) < TOL else q.x
                x1, x2 = sorted((vx, xo)); cy_v = p.y
                for dy in (-int(EXT * 1000), int(EXT * 1000)):  # extend on the side that is outside the metal
                    probe = pya.Point((x1 + x2) // 2, cy_v + dy // 2)
                    if not full.interacting(pya.Region(pya.Box(probe.x - 1, probe.y - 1, probe.x + 1, probe.y + 1))).is_empty(): continue
                    r = pya.Box(x1, min(cy_v, cy_v + dy), x2, max(cy_v, cy_v + dy))
                    added.insert(r); log.append('corner (%.2f,%.2f): stub %.2f..%.2f um extended %+d nm' % (cx, cy, x1 / 1000, x2 / 1000, dy)); done = True; break
            if done: break
        if done: break
    if not done: log.append('corner pair %s %s: no stub found, not fixed' % (c1, c2))
if not added.is_empty():
    top.shapes(li).insert(added)
ly.write(dst)
print('fix_m2_stub: %d marker corner pair(s), %d extension(s)' % (len(corners), added.count())); [print('  ' + l) for l in log]
