#!/usr/bin/env bash
# pdk_guard.sh [--all] — refuse PDK-derived files, layout databases and secrets in the repository (checklist 10a).
#   default : check the files git tracks or has staged
#   --all   : check every file in the working tree except build/ and .git/
# Prints "pdk_guard: ok" and exits 0 when clean; lists every offending file and exits 1 otherwise.
set -uo pipefail
cd "$(dirname "$0")/.."
if [ "${1:-}" = "--all" ] || ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    files=$(find . -path ./build -prune -o -path ./out -prune -o -path ./.git -prune -o -type f -print | sed 's|^\./||')
else
    files=$(git ls-files --cached --others --exclude-standard)
fi
bad=0
flag() { echo "PDK_GUARD: $1: $2"; bad=1; }
while IFS= read -r f; do
    [ -n "$f" ] || continue
    case "$f" in
        # Allowed layout files, neither is PDK-derived: the silicon-number block issued by eChipHub for this chip and the logo drawn by scripts/make_logo.py
        OS0417.gds|assets/IGNYTION_LOGO.gds) ;;
        *.gds|*.gds.gz|*.oas|*.def|*.odb|*.lef|*.lib|*.spef|*.sdf|*.cdl|*.lyrdb|*.vcd)
            flag "$f" "layout database / PDK-format file" ;;
        libs/*|config_ref/*|build/*|out/*|*/results/*|results/*|out/*)
            flag "$f" "generated or PDK-derived location" ;;
        */frame_pads.tcl|*/frame_geometry.tcl|*/frame_power_geometry.tcl|frame_pads.tcl)
            flag "$f" "frame-derived generated Tcl" ;;
        */mapped.v|*/route_output*.v|mapped.v|route_output*.v)
            flag "$f" "synthesised or routed netlist" ;;
    esac
    case "$f" in *.pdf|*.png|*.jpg|scripts/pdk_guard.sh) continue ;; esac
    # content: Liberty / LEF headers copied from the PDK, private keys, tokens, passwords
    if grep -qE '^\s*library\s*\(|^\s*MACRO\s+[A-Z0-9_]+\s*$|^\s*BUSBITCHARS' "$f" 2>/dev/null; then
        flag "$f" "contains Liberty/LEF content"
    fi
    if grep -qE -- '-----BEGIN [A-Z ]*PRIVATE KEY|ghp_[A-Za-z0-9]{20,}|github_pat_|xox[bap]-[0-9A-Za-z-]+|(password|passwd|api_key|secret)\s*[:=]\s*\S{6,}' "$f" 2>/dev/null; then
        flag "$f" "looks like a secret"
    fi
done <<< "$files"
[ "$bad" -eq 0 ] && echo "pdk_guard: ok ($(echo "$files" | grep -c .) files checked)"
exit $bad
