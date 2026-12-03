# place_pad_drivers.tcl — sourced by placement.tcl after global_placement, before detailed_placement.
# Spreads each output-pad inverter chain (u_drv_<pad>_1..N, rtl/doorbell_chip.v) along the Manhattan path from
# the core cell that drives it to the point of the core edge facing its pad:
#   stage 1 next to the core driver, stage 2 at <= FIRST_GAP um, the rest evenly up to the core edge.
# The last leg runs perpendicular to the pad side. detailed_placement then legalizes every cell.
set blk [ord::get_db_block]
set dbu [expr {double([$blk getDbUnitsPerMicron])}]
set core [$blk getCoreArea]
set INSET 25.0
set FIRST_GAP 250.0
set kx0 [expr {[$core xMin]/$dbu + $INSET}]; set kx1 [expr {[$core xMax]/$dbu - $INSET}]
set ky0 [expr {[$core yMin]/$dbu + $INSET}]; set ky1 [expr {[$core yMax]/$dbu - $INSET}]

proc pdrv_center {inst} {
    global dbu
    set b [$inst getBBox]
    return [list [expr {([$b xMin]+[$b xMax])/2.0/$dbu}] [expr {([$b yMin]+[$b yMax])/2.0/$dbu}]]
}
proc pdrv_clamp {v lo hi} { return [expr {$v < $lo ? $lo : ($v > $hi ? $hi : $v)}] }

set n_placed 0
foreach name {seg0 seg1 seg2 seg3 seg4 seg5 seg6 led slp} {
    set cells {}
    for {set k 1} {[set i [$blk findInst u_drv_${name}_$k]] ne "NULL"} {incr k} { lappend cells $i }
    if {[llength $cells] == 0} { error "place_pad_drivers: no u_drv_${name}_* cells in the netlist" }
    set pad [$blk findInst u_pad_$name]
    if {$pad eq "NULL"} { error "place_pad_drivers: pad u_pad_$name not found" }

    # core driver = the output pin on the net into stage 1
    set drv ""
    foreach t [[[[lindex $cells 0] findITerm IN1] getNet] getITerms] { if {[$t isOutputSignal]} { set drv [$t getInst] } }
    if {$drv eq ""} { error "place_pad_drivers: no driver for u_drv_${name}_1" }
    lassign [pdrv_center $drv] dx dy
    lassign [pdrv_center $pad] px py

    # pad side -> edge point E, and the order of the two legs (last leg perpendicular to the pad side)
    set ex [pdrv_clamp $px $kx0 $kx1]; set ey [pdrv_clamp $py $ky0 $ky1]
    set side_we [expr {$px < $kx0 || $px > $kx1}]
    if {$side_we} {
        set corner [list $dx $ey]          ;# move along y first, then x toward a west/east pad
    } else {
        set corner [list $ex $dy]          ;# move along x first, then y toward a north/south pad
    }
    lassign $corner cx cy
    set l1 [expr {abs($cx-$dx) + abs($cy-$dy)}]
    set total [expr {$l1 + abs($ex-$cx) + abs($ey-$cy)}]
    set n [llength $cells]
    set g1 [expr {min($FIRST_GAP, $total/double($n-1))}]
    for {set k 0} {$k < $n} {incr k} {
        if {$k == 0} { set s 0.0 } else { set s [expr {$g1 + ($total-$g1)*($k-1)/double(max(1,$n-2))}] }
        if {$s <= $l1} {
            set f [expr {$l1 > 0 ? $s/$l1 : 0.0}]
            set x [expr {$dx + ($cx-$dx)*$f}]; set y [expr {$dy + ($cy-$dy)*$f}]
        } else {
            set l2 [expr {$total-$l1}]; set f [expr {$l2 > 0 ? ($s-$l1)/$l2 : 0.0}]
            set x [expr {$cx + ($ex-$cx)*$f}]; set y [expr {$cy + ($ey-$cy)*$f}]
        }
        set inst [lindex $cells $k]; set m [$inst getMaster]
        set x [pdrv_clamp $x $kx0 $kx1]; set y [pdrv_clamp $y $ky0 $ky1]
        $inst setLocation [expr {int(($x*$dbu) - [$m getWidth]/2)}] [expr {int(($y*$dbu) - [$m getHeight]/2)}]
        $inst setPlacementStatus PLACED
        incr n_placed
        puts [format "PADDRV %-14s %-6s (%7.1f, %7.1f)  path %6.0f um" [$inst getName] [$m getName] $x $y $total]
    }
}
puts "PADDRV placed $n_placed cells"
