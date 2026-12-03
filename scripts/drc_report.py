#!/usr/bin/env python3
"""drc_report.py <deck.lydrc> <drc.lyrdb> — DRC evidence for checklist item 73.

Prints the deck's own version line and date, its SHA-256, and one line per rule category in the KLayout report
with its violation count (0 included, so the reader sees every rule that ran). Also lists active rules in the
deck (uncommented .output("...")) that have no category in the report. Exit 1 if any rule has violations,
if the deck version cannot be read, or if an active rule is missing from the report."""
import hashlib, html, re, sys
import xml.etree.ElementTree as ET

deck, rdb = sys.argv[1:3]
text = html.unescape(open(deck, encoding="utf-8", errors="replace").read())
rc = 0

ver = re.search(r'^#/+\s*(\d+(?:\.\d+)+)\s+(\d{2}/\d{2}/\d{4})', text, re.M)
print('deck=%s' % deck)
print('deck_sha256=%s' % hashlib.sha256(open(deck, 'rb').read()).hexdigest())
if ver:
    print('deck_version=%s' % ver.group(1))
    print('deck_date=%s   (from the deck header)' % ver.group(2))
else:
    print('deck_version=UNKNOWN (no version line in the deck header)'); rc = 1

root = ET.parse(rdb).getroot()
cats = [c.findtext('name') for c in root.find('categories').findall('category')]
counts = dict.fromkeys(cats, 0)
for it in root.iter('item'):
    c = (it.findtext('category') or '').strip().strip("'")
    counts[c] = counts.get(c, 0) + 1

active = [m.group(1) for l in text.splitlines() if not l.lstrip().startswith('#')
          for m in [re.search(r'\.output\(\s*"([^"]+)"', l)] if m]
missing = [a for a in active if a not in counts]
total = sum(counts.values())
print('report_top_cell=%s' % root.findtext('top-cell'))
print('rules_in_report=%d   active_rules_in_deck=%d   missing_from_report=%d' % (len(counts), len(active), len(missing)))
print('total_violations=%d' % total)
print()
print('%6s  %s' % ('count', 'rule'))
for c in cats + [k for k in counts if k not in cats]:
    print('%6d  %s' % (counts[c], c))
for m in missing:
    print('MISSING  %s' % m)
if total or missing:
    rc = 1
sys.exit(rc)
