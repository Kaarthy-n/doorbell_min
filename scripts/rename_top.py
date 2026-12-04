# rename_top.py — rename the GDS top cell to the silicon number (checklist 7). klayout -b -r rename_top.py -rd src=.. -rd dst=.. -rd new=OSxxxx
import pya
ly = pya.Layout(); ly.read(src)  # noqa: F821
tops = list(ly.top_cells())
if len(tops) != 1: raise SystemExit("expected one top cell, found %d" % len(tops))
if ly.cell(new) is not None: raise SystemExit("cell %s already exists" % new)  # noqa: F821
tops[0].name = new  # noqa: F821
ly.write(dst)  # noqa: F821
print("top cell renamed to", new)
