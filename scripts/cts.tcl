# 5 cts — clock tree from SCL inverters (even depth keeps the clock polarity; checked by clock_parity.tcl),
# re-legalize, fillers. In: out/4_place/place.odb   Out: out/5_cts/cts.odb
source scripts/common.tcl
read_db out/4_place/place.odb
read_libs typ
read_sdc sdc/doorbell.sdc
scl_set_parasitics
set_dont_use $dont_use_cells
estimate_parasitics -placement
# BUFF00 (0.080 pF, the only buffer) gave a 6-level, 63-cell tree with an 11 ns root slew in RC0.
# No dummy loads: they break LVS pin matching.
clock_tree_synthesis -root_buf INVR05 -buf_list {INVR02 INVR03 INVR04 INVR05} \
    -sink_clustering_enable -dont_use_dummy_load

# TritonCTS has no parity control: its depth comes from clustering (3 levels here = every flop on the falling edge).
# If all flops share one odd depth, add one INVR05 next to the root inverter, between clk_c and the tree.
set blk [ord::get_db_block]; set depths {}
foreach inst [$blk getInsts] {
    if {![string match DF* [[$inst getMaster] getName]]} continue
    set net [[$inst findITerm C] getNet]; set d 0
    while {[$net getName] ne "clk_c"} {
        set drv ""; foreach t [$net getITerms] { if {[$t isOutputSignal]} { set drv [$t getInst] } }
        if {$drv eq ""} { error "cts: clock net [$net getName] has no driver" }
        incr d; set net [[$drv findITerm IN1] getNet]
    }
    lappend depths $d
}
set depths [lsort -unique -integer $depths]
if {[llength $depths] != 1} { error "cts: flops at different clock depths $depths; parity fix not defined" }
if {$depths % 2} {
    set clk [$blk findNet clk_c]; set loads {}
    foreach t [$clk getITerms] { if {[$t isInputSignal]} { lappend loads $t } }
    set nn [odb::dbNet_create $blk clk_c_par]; $nn setSigType CLOCK
    set inv [odb::dbInst_create $blk [[ord::get_db] findMaster INVR05] clk_par_inv]
    set ref [[lindex $loads 0] getInst]; set o [$ref getOrigin]
    $inv setOrigin [lindex $o 0] [lindex $o 1]; $inv setPlacementStatus PLACED
    foreach t $loads { $t disconnect; $t connect $nn }
    [$inv findITerm IN1] connect $clk; [$inv findITerm OUT1] connect $nn
    puts "CTS parity: depth $depths is odd -> added INVR05 clk_par_inv ahead of [llength $loads] root load(s)"
} else { puts "CTS parity: depth $depths is even, no change" }

set_propagated_clock [all_clocks]
estimate_parasitics -placement
report_clock_skew -digits 3
scl_apply_implant_padding
detailed_placement
check_placement -verbose
scl_release_implant_padding
filler_placement $scl(fillers)
check_placement -verbose
global_connect
write_db out/5_cts/cts.odb
puts "CTS_DONE"
