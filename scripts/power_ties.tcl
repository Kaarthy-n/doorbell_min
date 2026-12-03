# power_ties.tcl — sourced by floorplan.tcl after pdngen. Two connections pdngen does not make on this frame:
#  1. GROUND pads -> GROUND ring: -connect_to_pads connects VDD only. A 10 um metal2 strap from each PVSS01 pad
#     (u_pad_vss0 west, u_pad_vss1 east) to the outermost GROUND metal2 ring segment on its side.
#  2. Corner cells' VDD pin -> frame VDD band: via + metal2 + via at x = corner pin centre (259.55 / 2740.45 um),
#     at the positions that passed SCL DRC in RC0; checked here to land inside the pin and the band.
set blk [ord::get_db_block]; set dbu [$blk getDbUnitsPerMicron]
set m2  [[$blk getTech] findLayer metal2]
set gnd [$blk findNet GROUND]; set vdd [$blk findNet VDD]
proc um {v} { global dbu; return [expr {int(round($v * $dbu))}] }
proc m2_vertical {net} {   ;# long vertical metal2 special shapes: ring sides and stripes
    set res {}
    foreach sw [$net getSWires] { foreach b [$sw getWires] {
        if {![$b isVia] && [[$b getTechLayer] getName] eq "metal2" && [$b yMax] - [$b yMin] > 500000} { lappend res $b } } }
    return $res
}
# 1 ---- GROUND pad straps
set midx [expr {[[$blk getDieArea] xMax] / 2}]
foreach pad {u_pad_vss0 u_pad_vss1} {
    set bb [[$blk findInst $pad] getBBox]; set west [expr {[$bb xMax] < $midx}]
    set ring ""
    foreach r [m2_vertical $gnd] {      ;# outermost GROUND metal2 segment on the pad's side = the ring
        set rc [expr {([$r xMin] + [$r xMax]) / 2}]
        if {($west && $rc < $midx && ($ring eq "" || $rc < $ringc)) || (!$west && $rc > $midx && ($ring eq "" || $rc > $ringc))} { set ring $r; set ringc $rc }
    }
    if {$ring eq ""} { error "power_ties: no GROUND ring segment on the side of $pad" }
    set yc [expr {([$bb yMin] + [$bb yMax]) / 2}]; set y1 [expr {$yc - [um 5]}]; set y2 [expr {$yc + [um 5]}]
    if {$west} { set x1 [expr {[$bb xMax] - [um 15]}]; set x2 $ringc } else { set x1 $ringc; set x2 [expr {[$bb xMin] + [um 15]}] }
    foreach v [m2_vertical $vdd] { if {[$v xMin] < $x2 && [$v xMax] > $x1 && [$v yMin] < $y2 && [$v yMax] > $y1} { error "power_ties: $pad strap would cross VDD metal2" } }
    odb::dbSBox_create [lindex [$gnd getSWires] 0] $m2 $x1 $y1 $x2 $y2 STRIPE
    puts [format "TIE GROUND %s strap x %.1f..%.1f y %.1f..%.1f" $pad [expr {$x1/1000.0}] [expr {$x2/1000.0}] [expr {$y1/1000.0}] [expr {$y2/1000.0}]]
}
# 2 ---- corner VDD ties
set via [$blk findVia via1_2_10000_7000_2_3_3000_3000]
if {$via eq "NULL"} { error "power_ties: pdngen via via1_2_10000_7000_2_3_3000_3000 not found" }
set vsw [lindex [$vdd getSWires] 0]
foreach {corner x ypin yband} {
    IO_CORNER_SOUTH_WEST_INST  259.55   70.0   259.55
    IO_CORNER_SOUTH_EAST_INST 2740.45   70.0   259.55
    IO_CORNER_NORTH_WEST_INST  259.55 2920.0  2740.45
    IO_CORNER_NORTH_EAST_INST 2740.45 2920.0  2740.45 } {
    set it [[$blk findInst $corner] findITerm VDD]
    set g [$it getBBox]; set inpin [expr {[um $x] > [$g xMin] && [um $x] < [$g xMax] && [um $ypin] > [$g yMin] && [um $ypin] < [$g yMax]}]
    if {!$inpin} { error "power_ties: ($x, $ypin) is not inside the VDD pin of $corner" }
    set inband 0; foreach s [$vsw getWires] { if {![$s isVia] && [[$s getTechLayer] getName] eq "metal1" && [um $x] > [$s xMin] && [um $x] < [$s xMax] && [um $yband] > [$s yMin] && [um $yband] < [$s yMax]} { set inband 1 } }
    if {!$inband} { error "power_ties: ($x, $yband) is not on the frame VDD band" }
    odb::dbSBox_create $vsw $via [um $x] [um $ypin] STRIPE
    odb::dbSBox_create $vsw $m2 [expr {[um $x] - [um 2]}] [expr {min([um $ypin],[um $yband])}] [expr {[um $x] + [um 2]}] [expr {max([um $ypin],[um $yband])}] STRIPE
    odb::dbSBox_create $vsw $via [um $x] [um $yband] STRIPE
    puts "TIE VDD $corner ($x, $ypin) -> ($x, $yband)"
}
# 3 ---- followpins that pdngen left as two ring stubs (the bottom GROUND row at y 608.4 um): join the stubs into one
#        rail across the core. Then every row edge must carry a rail spanning the whole core, or the stage fails.
set core [$blk getCoreArea]; set m1 [[$blk getTech] findLayer metal1]
proc followpins {net} {      ;# y-centre -> list of {xMin xMax} of metal1 FOLLOWPIN shapes
    set res [dict create]
    foreach sw [$net getSWires] { foreach b [$sw getWires] {
        if {[$b isVia] || [[$b getTechLayer] getName] ne "metal1" || [$b getWireShapeType] ne "FOLLOWPIN"} continue
        dict lappend res [expr {([$b yMin] + [$b yMax]) / 2}] [list [$b xMin] [$b xMax] [$b yMin] [$b yMax]] } }
    return $res
}
set joined 0
foreach net [list $vdd $gnd] {
    dict for {yc segs} [followpins $net] {
        set covers 0; foreach s $segs { if {[lindex $s 0] <= [$core xMin] && [lindex $s 1] >= [$core xMax]} { set covers 1 } }
        if {$covers} continue
        set x1 [tcl::mathfunc::min {*}[lmap s $segs {lindex $s 0}]]; set x2 [tcl::mathfunc::max {*}[lmap s $segs {lindex $s 1}]]
        if {$x1 > [$core xMin] || $x2 < [$core xMax]} { error "power_ties: [$net getName] followpin at y [expr {$yc/1000.0}] cannot be joined" }
        set s0 [lindex $segs 0]
        odb::dbSBox_create [lindex [$net getSWires] 0] $m1 $x1 [lindex $s0 2] $x2 [lindex $s0 3] FOLLOWPIN
        puts [format "TIE %s followpin joined at y %.2f x %.1f..%.1f" [$net getName] [expr {$yc/1000.0}] [expr {$x1/1000.0}] [expr {$x2/1000.0}]]
        incr joined
    }
}
# every row edge must now have a full-width rail of one of the two nets
set edges {}; foreach r [$blk getRows] { if {[[$r getSite] getName] ne $scl(site)} continue; set bb [$r getBBox]; lappend edges [$bb yMin] [$bb yMax] }
set full {}; foreach net [list $vdd $gnd] { dict for {yc segs} [followpins $net] { foreach s $segs { if {[lindex $s 0] <= [$core xMin] && [lindex $s 1] >= [$core xMax]} { lappend full $yc } } } }
set missing [lmap e [lsort -unique -integer $edges] { if {[lsearch $full $e] < 0} { expr {$e/1000.0} } else continue }]
if {[llength $missing]} { error "power_ties: row edges without a full followpin: $missing" }
puts "TIE followpins: $joined joined, all [llength [lsort -unique -integer $edges]] row edges have a full rail"
