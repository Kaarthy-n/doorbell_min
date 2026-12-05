import os, sys
from collections import Counter

def die(msg):
    """KLayout batch mode swallows the text of sys.exit: write the reason where gds.sh can show it, then stop with a failure."""
    print("MERGE FAILED: %s" % msg, flush=True)
    open(os.environ["OUT"] + ".err", "w").write(str(msg) + "\n")
    sys.exit(1)

try:
    import klayout.db as db
except ImportError:
    import pya as db
fr = db.Layout(); fr.read(os.environ["FRAME"])
ch = db.Layout(); ch.read(os.environ["CHIP"])
if abs(fr.dbu - ch.dbu) > 1e-12: die("DBU mismatch: frame %g chip %g" % (fr.dbu, ch.dbu))
frame_tops = list(fr.top_cells())
if len(frame_tops) != 1: die("Expected one SCL frame top cell, found %d" % len(frame_tops))
ftop = frame_tops[0]
ctop = ch.cell("doorbell_chip")
if ctop is None: die("chip top cell doorbell_chip is missing")
instances = Counter(ch.cell(i.cell_index).name for i in ctop.each_inst())
expected_instances = {"CORNER": 4, "SPAD00": 3, "OTPD01": 9, "PVDD01": 2, "PVSS01": 2}
for master, count in expected_instances.items():
    if instances[master] != count:
        die("Expected %d %s instances in the streamed chip, found %d" %
                 (count, master, instances[master]))
if ftop.dbbox() != ctop.dbbox():
    die("Frame/chip die mismatch: frame %s, chip %s" % (ftop.dbbox(), ctop.dbbox()))
print("chip top:", ctop.name, "bbox", ctop.dbbox(), "| frame bbox", ftop.dbbox())
print("SCL IO instances:", " ".join("%s=%d" % (name, instances[name]) for name in expected_instances))
expected = {(8, 0): (2, "polygon"), (28, 0): (1, "box"), (8, 7): (2, "text")}
frame_ring = db.Region()
for (l, d), (expected_count, expected_type) in expected.items():
    fl = fr.find_layer(l, d)
    if fl is None: die("SCL frame is missing required layer %d/%d" % (l, d))
    shapes = list(ftop.shapes(fl).each())
    if len(shapes) != expected_count:
        die("Expected %d shapes on frame layer %d/%d, found %d" %
                 (expected_count, l, d, len(shapes)))
    names = sorted(s.text.string for s in shapes if s.is_text())
    if expected_type == "text" and names != ["GROUND", "VDD"]:
        die("Expected GROUND/VDD labels on layer 8/7, found %s" % names)
    if expected_type == "polygon":
        for s in shapes:
            if not s.is_polygon(): die("Unexpected shape type on frame layer %d/%d" % (l, d))
            frame_ring.insert(s.polygon)
        chip_ring = db.Region(ctop.shapes(ch.layer(l, d)))
        if not (frame_ring - chip_ring).is_empty():
            die("Frame supply rails are missing from the streamed chip GDS")
        continue
    cl = ch.layer(l, d)
    for s in ftop.shapes(fl).each():
        if expected_type == "text" and s.is_text():
            ctop.shapes(cl).insert(s.text)
        elif expected_type == "box" and s.is_box():
            ctop.shapes(cl).insert(s.box)
        else:
            die("Unexpected shape type on required frame layer %d/%d" % (l, d))
    print("copied %d %s shape(s) on %d/%d" % (expected_count, expected_type, l, d))
# Everything the SCL frame delivers must be in the final GDS: every top-level instance (used pad slots are the
# design's own pad cells in the same slot; the 12 unused slots keep the frame's SPAD00/ASPAD00; the logo) and every text.
def same_geometry(la, ca, lb, cb):
    for li in la.layer_indexes():
        i = la.get_info(li); lj = lb.find_layer(i.layer, i.datatype)
        ra = db.Region(ca.begin_shapes_rec(li)); rb = db.Region(cb.begin_shapes_rec(lj)) if lj is not None else db.Region()
        if not (ra ^ rb).is_empty(): return False
    return True
PAD_CLASS = ("SPAD00", "ASPAD00", "OTPD01", "PVDD01", "PVSS01", "CORNER")
added = Counter()
dummy_lines = []
for fi in list(ftop.each_inst()):
    fname = fi.cell.name
    fb = fi.bbox()
    slot_taken = False
    for ci in ctop.each_inst():
        cb = ci.bbox()
        if fname.endswith("PAD00"):   # a pad slot: the design's own pad cell may sit in it
            if ci.cell.name in PAD_CLASS and (fb & cb).area() > 0.5 * min(fb.area(), cb.area()):
                slot_taken = True; break
        elif ci.cell.name == fname and ci.cell_inst.trans == fi.cell_inst.trans:   # anything else: exact same instance
            slot_taken = True; break
    if slot_taken: continue
    cc = ch.cell(fname)
    if cc is None:
        cc = ch.create_cell(fname); cc.copy_tree(fi.cell)
    elif not same_geometry(fr, fi.cell, ch, cc):
        die("Cell %s in the chip differs from the SCL frame cell of the same name" % fname)
    ctop.insert(db.CellInstArray(cc.cell_index(), fi.cell_inst.trans))
    added[fname] += 1
    if fname.endswith("PAD00"):
        names = sorted({t.text.string for t in ftop.shapes(fr.find_layer(10, 7)).each() if t.is_text() and fb.contains(db.Point(t.text.x, t.text.y))})
        pad = [n for n in names if not n.endswith("_OUT")]; out = [n for n in names if n.endswith("_OUT")]
        if len(pad) != 1 or (fname == "SPAD00") != bool(out): die("Cannot name the nets of %s at %s: %s" % (fname, fi.dbbox(), names))
        dummy_lines.append("XFRAME_%s GROUND %s %sVDD %s" % (pad[0], pad[0], (out[0] + " ") if out else "", fname))
print("frame instances added to the chip:", dict(added))
if os.environ.get("DUMMY_CDL"):   # schematic side of the unused frame pads, appended to the LVS netlist by verify.sh
    open(os.environ["DUMMY_CDL"], "w").write("\n".join(sorted(dummy_lines)) + "\n")
for li in fr.layer_indexes():
    info = fr.get_info(li)
    if (info.layer, info.datatype) in expected: continue
    for sh in ftop.shapes(li).each():
        if sh.is_text(): ctop.shapes(ch.layer(info)).insert(sh.text)
        elif sh.is_box(): ctop.shapes(ch.layer(info)).insert(sh.box)
        elif sh.is_polygon(): ctop.shapes(ch.layer(info)).insert(sh.polygon)
        else: die("Unhandled shape type on frame layer %s" % info)
    print("copied %d top-level shape(s) on %s" % (ftop.shapes(li).size(), info))
# Frame-content check: every frame instance is covered by a chip instance of the same pad class, texts are all there.
for fi in ftop.each_inst():
    fb = fi.bbox()
    if fi.cell.name.endswith("PAD00"):
        ok = any(ci.cell.name in PAD_CLASS and (fb & ci.bbox()).area() > 0.5 * min(fb.area(), ci.bbox().area()) for ci in ctop.each_inst())
    else:
        ok = any(ci.cell.name == fi.cell.name and ci.cell_inst.trans == fi.cell_inst.trans for ci in ctop.each_inst())
    if not ok:
        die("Frame instance %s at %s is missing from the final GDS" % (fi.cell.name, fi.dbbox()))
for li in fr.layer_indexes():
    info = fr.get_info(li); cl = ch.find_layer(info.layer, info.datatype)
    ftexts = sorted((t.text.string, t.text.x, t.text.y) for t in ftop.shapes(li).each() if t.is_text())
    ctexts = sorted((t.text.string, t.text.x, t.text.y) for t in ctop.shapes(cl).each() if t.is_text()) if cl is not None else []
    miss = [t for t in ftexts if t not in ctexts]
    if miss: die("Frame texts missing from the final GDS on %s: %s" % (info, miss[:5]))
print("frame-content check passed")
# Silicon-number block (eChipHub OSxxxx GDS): inserted as received, as a separate child cell, never edited or scaled.
sn_path = os.environ.get("SN_GDS", "")
if sn_path:
    sn = db.Layout(); sn.read(sn_path)
    if abs(sn.dbu - ch.dbu) > 1e-12: die("DBU mismatch: silicon-number block %g chip %g" % (sn.dbu, ch.dbu))
    sn_tops = list(sn.top_cells())
    if len(sn_tops) != 1: die("Expected one silicon-number top cell, found %d" % len(sn_tops))
    sn_name = sn_tops[0].name
    clash = [c.name for c in sn.each_cell() if ch.cell(c.name) is not None]
    if clash: die("Silicon-number cell names clash with the chip: %s" % clash)
    ch.read(sn_path)   # merges the block's cells into the chip layout unchanged
    sn_cell = ch.cell(sn_name)
    pos = db.DVector(float(os.environ["SN_X_UM"]), float(os.environ["SN_Y_UM"]))
    halo = int(round(10.0 / ch.dbu))
    keepout = db.Region(sn_cell.bbox().moved(db.Vector(int(round(pos.x / ch.dbu)), int(round(pos.y / ch.dbu)))).enlarged(halo, halo))
    used = db.Region()
    for li in ch.layer_indexes():
        info = ch.get_info(li)
        if (info.layer, info.datatype) in [(28, 0), (40, 0), (8, 7), (10, 7), (41, 0), (22, 0), (999, 0)]: continue   # marker / text layers only: metal 1 and metal 2 count
        used += db.Region(ctop.begin_shapes_rec(li))
    if not (used & keepout).is_empty():
        die("Silicon-number block at %s overlaps chip geometry (10 um halo)" % pos)
    ctop.insert(db.DCellInstArray(sn_cell.cell_index(), db.DTrans(pos)))
    print("inserted silicon-number block", sn_name, "at", pos, "bbox", sn_cell.dbbox())
# Ignytion logo + text: one metal2 child cell, inserted as drawn at LOGO_X_UM/LOGO_Y_UM; refuses to overlap any chip geometry (5 um halo).
logo_path = os.environ.get("LOGO_GDS", "")
if logo_path:
    lg = db.Layout(); lg.read(logo_path)
    if abs(lg.dbu - ch.dbu) > 1e-12: die("DBU mismatch: logo %g chip %g" % (lg.dbu, ch.dbu))
    lg_tops = list(lg.top_cells())
    if len(lg_tops) != 1: die("Expected one logo top cell, found %d" % len(lg_tops))
    lg_name = lg_tops[0].name
    clash = [c.name for c in lg.each_cell() if ch.cell(c.name) is not None]
    if clash: die("Logo cell names clash with the chip: %s" % clash)
    ch.read(logo_path)
    lg_cell = ch.cell(lg_name)
    lpos = db.Vector(int(round(float(os.environ["LOGO_X_UM"]) / ch.dbu)), int(round(float(os.environ["LOGO_Y_UM"]) / ch.dbu)))
    lbox = lg_cell.bbox().moved(lpos)
    halo = int(round(5.0 / ch.dbu))
    lkeep = db.Region(lbox.enlarged(halo, halo))
    lused = db.Region()
    for li in ch.layer_indexes():
        info = ch.get_info(li)
        if (info.layer, info.datatype) in [(28, 0), (40, 0), (8, 7), (10, 7), (41, 0), (22, 0), (999, 0)]: continue   # marker / text layers only: metal 1 and metal 2 count
        lused += db.Region(ctop.begin_shapes_rec(li))
    if not (lused & lkeep).is_empty():
        die("Logo at %s overlaps chip geometry (5 um halo): %s" % (lpos, (lused & lkeep).bbox()))
    ctop.insert(db.CellInstArray(lg_cell.cell_index(), db.Trans(lpos)))
    print("inserted logo cell", lg_name, "at", lpos, "bbox", lbox)
ch.write(os.environ["OUT"]); print("wrote", os.environ["OUT"])
