# 3 floorplan — die and core from the SCL frame, IO rows, corners, pads in the frame's slots, 1-in-2 core rows,
# tracks, power grid (core ring, followpins), and the frame's own supply polygons as special-net shapes.
# In: out/2_synth/mapped.v, out/3_floorplan/frame_*.tcl (written by frame_pads.py). Out: out/3_floorplan/floorplan.odb
source scripts/common.tcl
set F out/3_floorplan
source $F/frame_geometry.tcl
set CORE_SIZE 1800.0
set CORE_LO [expr {($DIE_W - $CORE_SIZE) / 2.0}]
set CORE_HI [expr {$CORE_LO + $CORE_SIZE}]

read_lef $scl(tech_lef)
read_lef $scl(cell_lef)
read_lef $corner_lef
read_lef $pad_lef
read_libs typ
read_verilog out/2_synth/mapped.v
link_design doorbell_chip
read_sdc sdc/doorbell.sdc

initialize_floorplan -die_area "0 0 $DIE_W $DIE_H" -core_area "$CORE_LO $CORE_LO $CORE_HI $CORE_HI" -site $scl(site)
make_io_sites -horizontal_site IO -vertical_site IO -corner_site corner -offset 0
place_corners CORNER

# 2-metal process: every other row is removed so the empty rows become metal1 routing channels (SCL reference).
set i 0
foreach row [[ord::get_db_block] getRows] { if {$i % 2} { odb::dbRow_destroy $row }; incr i }
foreach {layer grid} $scl(tracks) {
    lassign $grid xo xp yo yp
    make_tracks $layer -x_offset $xo -x_pitch $xp -y_offset $yo -y_pitch $yp
}

# Pads at the positions of the SCL frame's own pad cells (frame_pads.py), then abutting supply pins.
source $F/frame_pads.tcl
connect_by_abutment

add_global_connection -net VDD    -pin_pattern {^VDD$}    -power
add_global_connection -net GROUND -pin_pattern {^GROUND$} -ground
global_connect
set_voltage_domain -name CORE -power VDD -ground GROUND
define_pdn_grid -name stdcell_grid -starts_with POWER -voltage_domains CORE
add_pdn_ring -grid stdcell_grid -layers {metal1 metal2} -widths {7.4 10.0} -spacings {7.4 7.8} \
    -core_offsets {5.0 5.2} -connect_to_pads
add_pdn_stripe -grid stdcell_grid -layer metal1 -followpins -width 7.0 -extend_to_core_ring
# Vertical metal2 stripes (VDD/GROUND pairs) across the core: every followpin gets a via at every stripe.
# Without them the rails crossing the power-pad bands (y 1050-1201 and 1750-1901 on the W/E sides) are cut short
# by pdngen to avoid the pads' metal1 straps and float (6 GROUND + 4 VDD rails), which the old flow patched in the DEF.
add_pdn_stripe -grid stdcell_grid -layer metal2 -width 10.0 -spacing 10.0 -pitch 600.0 -offset 290.0 -extend_to_core_ring
add_pdn_connect -grid stdcell_grid -layers {metal1 metal2}
pdngen

# No cell under a metal2 stripe: SCL cells have metal2 pin shapes (e.g. ADNR00 OUT1) that would short to it.
set blk [ord::get_db_block]; set nblk 0
foreach n {VDD GROUND} {
    foreach sw [[$blk findNet $n] getSWires] {
        foreach b [$sw getWires] {
            if {[$b isVia] || [[$b getTechLayer] getName] ne "metal2" || [$b getWireShapeType] ne "STRIPE"} continue
            set c [$blk getCoreArea]
            if {[$b xMin] < [$c xMin] || [$b xMax] > [$c xMax]} continue   ;# ring segments are outside the core
            odb::dbBlockage_create $blk [expr {[$b xMin] - 2000}] [$c yMin] [expr {[$b xMax] + 2000}] [$c yMax]
            incr nblk
        }
    }
}
puts "placement blockages under metal2 stripes: $nblk"

# The SCL frame's VDD / GROUND supply polygons (layer 8/0) as special-net metal1 shapes.
source $F/frame_power_geometry.tcl
set blk [ord::get_db_block]; set dbu [$blk getDbUnitsPerMicron]; set m1 [[$blk getTech] findLayer metal1]
foreach r $FRAME_POWER_RECTS {
    lassign $r net x1 y1 x2 y2
    odb::dbSBox_create [lindex [[$blk findNet $net] getSWires] 0] $m1 \
        [expr {int(round($x1*$dbu))}] [expr {int(round($y1*$dbu))}] [expr {int(round($x2*$dbu))}] [expr {int(round($y2*$dbu))}] STRIPE
}
puts "frame supply shapes added: [llength $FRAME_POWER_RECTS]"
source scripts/power_ties.tcl

write_db $F/floorplan.odb
report_design_area
puts "FLOORPLAN_DONE"
