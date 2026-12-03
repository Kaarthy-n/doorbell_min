# common.tcl — sourced by every OpenROAD script (run from the project root).
# SCL views come from the pinned reference config in scl/ (paths into PDK_ROOT; nothing is copied from the PDK).
source scl/scl_cp8d.tcl
source scl/physical_rules.tcl
foreach c {typ max min} { set pads($c) [file join $scl_ref lib cp8d_pads_$c.lib] }
set pad_lef     out/1_prep/pads_cp8d_snapped.lef
set corner_lef  [file join $scl_ref lef corner_cp8d.lef]
set dont_use_cells {DELY00 TBUF00 TBUF01 TINV00 TINV01 TRAN00}
proc read_libs {corners} {
    global scl pads
    foreach c $corners { read_liberty $scl(lib,$c); read_liberty $pads($c) }
}
