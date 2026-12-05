> **Status 2026-12-05:** findings 1 (frame and logo missing) and 3 (clock slew 4.1-5.7 ns) are fixed; the Chk'd ticks this review produced were set by AI agents and do not count as the second-person check. Current state: `docs/OPEN_ITEMS.md`.

# Checklist review record (2026-12-03)

**This is an AI review, not a human second-person sign-off.** The checklist requires a person to approve the PR; that
is still needed. Three independent reviewers (one Opus, two Haiku agents, read-only) re-verified the 23 items the builder
had ticked "Built", against the actual files. Raw reports: `review/opus.md`, `review/haiku_A.md`, `review/haiku_B.md`.

Rule applied: **Chk'd is ticked only where both the Haiku and the Opus reviewer found the item fully met.** Where both
failed an item, its Built tick was removed. Where they disagreed, Built stays and Chk'd stays empty.

| Item | Haiku | Opus | Outcome |
|---|---|---|---|
| 25 only SCL cells | PASS | PASS | Chk'd |
| 37 wire cap bracketed | PASS | PASS | Chk'd |
| 39 hold at min corner | PASS | PASS | Chk'd |
| 46 remaining DRC items | PASS | PASS | Chk'd (vacuous: 0 items) |
| 50 unconnected pads | PASS | PASS | Chk'd (caveat: 12 frame slots unused, see below) |
| 54 DBU, origin, size | PASS | PASS | Chk'd |
| 88 duplicate vias | PASS | PASS | Chk'd |
| 91 off-grid pad LEF | PASS | PASS | Chk'd |
| 92 pad power straps | PASS | PASS | Chk'd |
| 99 STA defaults | PASS | PASS | Chk'd |
| 22 synthesis log | FAIL (latch part) | PASS | Built only |
| 28 pad placement | PASS | FAIL (placed by slot bbox) | Built only |
| 35 same DEF for STA/LVS/GDS | FAIL | PASS | Built only |
| 49 full-chip LVS | FAIL (no pad CDL patches) | PASS | Built only |
| 81 never in git | PASS | UNVERIFIABLE (no final commit) | Built; Chk'd by the owner 2026-12-04 |
| 89 LEF without poly | FAIL (in-memory keepout) | PASS | Built only |
| 98 set_wire_rc before CTS | PASS | FAIL | Built only |
| 26 every frame pad instantiated | FAIL | FAIL | Built removed |
| 31 clock slew within limits | FAIL | FAIL | Built removed |
| 42 async inputs checked | FAIL | FAIL | Built removed |
| 73 DRC report content | FAIL | FAIL | Built removed |
| 100 SCL names/logo as delivered | FAIL | FAIL | Built removed |
| 102 frame pitch raised | FAIL | FAIL | Built removed |

## Findings that need action (verified by the builder after the review)
1. **The final GDS does not contain the SCL frame as delivered.** `scripts/merge_frame.py` copies only layers 8/0, 28/0 and 8/7.
   The frame has 12 SPAD00 + 12 ASPAD00 + 2 PVDD01 + 2 PVSS01 instances, the logo `OS_SCL_logo$1` and 36 texts on 10/7;
   our GDS has 3 SPAD00, 9 OTPD01, 2 PVDD01, 2 PVSS01, 4 CORNER and no logo. Checklist 7 requires the frame cells and the logo
   unchanged. Ask eChipHub what a submission must contain, then fix the merge. (Same behaviour in the RC0 flow.)
2. **Reset note was incomplete.** Edge at the CLR pins is 14-21 ns rising but 65.6 ns falling (RC x1.5, slow); the arrival
   numbers (assert 78.7 ns slow / 40.3 ns fast) were right. `docs/electrical_review.md` corrected; item 42 stays open.
3. **Clock-buffer outputs slew 4.1-5.7 ns against the 1.5 ns Liberty limit** (item 31).
4. **DRC report** needs the deck's stated version (1.1, 16/09/2026) and per-rule counts (item 73).
5. **Traceability:** the package records a GDS built from an uncommitted tree; commit, then rebuild the package.

## Human checks

- 2026-12-04: item 81 (nothing PDK-derived in git) Chk'd by the owner in the PDF.
