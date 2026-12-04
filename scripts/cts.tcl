# 5 cts — clock tree from SCL inverters (even depth keeps the clock polarity; checked by clock_parity.tcl),
# re-legalize, fillers. In: out/4_place/place.odb   Out: out/5_cts/cts.odb
source scripts/common.tcl
read_db out/4_place/place.odb
read_libs typ
read_sdc sdc/doorbell.sdc
set_dont_use $dont_use_cells
# Size the tree with the same wire model the signoff STA uses at its middle point (RC x CTS_RC, default 1.5),
# not SCL's x1.0 values: at x1.0 TritonCTS saw the leaves within limits that STA at x1.5 found 4-5x over.
set s [expr {[info exists ::env(CTS_RC)] ? $::env(CTS_RC) : 1.5}]
set r1 [expr {0.07/1.7/1000.0*$s}];  set c1 [expr {(0.027e-3*1.7 + 2e-4)*$s}]
set r2 [expr {0.04/2.0/1000.0*$s}];  set c2 [expr {(0.011e-3*2.0 + 2e-4)*$s}]
set_layer_rc -layer metal1 -resistance $r1 -capacitance $c1
set_layer_rc -layer metal2 -resistance $r2 -capacitance $c2
set_wire_rc -signal -resistance $r1 -capacitance $c1
set_wire_rc -clock  -resistance $r2 -capacitance $c2
estimate_parasitics -placement
set csize [expr {[info exists ::env(CTS_CLUSTER)] ? $::env(CTS_CLUSTER) : 24}]
set cdiam [expr {[info exists ::env(CTS_DIAM)] ? $::env(CTS_DIAM) : 0}]
puts "CTS extra: [expr {[info exists ::env(CTS_EXTRA)] ? $::env(CTS_EXTRA) : {-distance_between_buffers 200 (default)}}]"
puts "CTS settings: wire RC x$s, sink cluster size $csize, max diameter [expr {$cdiam ? "$cdiam um" : "default"}]"
# BUFF00 (0.080 pF, the only buffer) gave a 6-level, 63-cell tree with an 11 ns root slew in RC0.
# No dummy loads: they break LVS pin matching.
set opts [list -sink_clustering_size $csize]; if {$cdiam} { lappend opts -sink_clustering_max_diameter $cdiam }
# CTS_BUFS: buffer (inverter) list, CTS_ROOT: root cell, CTS_CHAR: configure_cts_characterization limits, e.g. "-max_slew 2.0e-9 -max_cap 0.35e-12".
# Default: INVR05 only (the strongest inverter, 0.35 pF); with INVR02 allowed TritonCTS puts it on the leaves again (leaf slew 5.7 ns, cap 4.6x).
set bufs [expr {[info exists ::env(CTS_BUFS)] ? $::env(CTS_BUFS) : {INVR05}}]
set root [expr {[info exists ::env(CTS_ROOT)] ? $::env(CTS_ROOT) : {INVR05}}]
if {[info exists ::env(CTS_CHAR)]} { eval configure_cts_characterization $::env(CTS_CHAR) }
# CTS_FANOUT: TritonCTS stops splitting the H-tree when a region has fewer sinks than min(15, the fanout limit it reads from the buffer's Liberty pin and from an SDC
# set_max_fanout on the top cell). Setting the SDC limit here (not saved, signoff STA does not see it) is what makes the leaf clusters smaller.
set cfan [expr {[info exists ::env(CTS_FANOUT)] ? $::env(CTS_FANOUT) : 6}]   ;# default 6 (with -distance_between_buffers 200): 31 clock buffers, no clock-net slew violators
if {$cfan} { set_max_fanout $cfan [current_design]; puts "CTS max fanout (top cell): $cfan" }
puts "CTS buffers: $bufs, root $root, characterization [expr {[info exists ::env(CTS_CHAR)] ? $::env(CTS_CHAR) : {default}}]"
clock_tree_synthesis -root_buf $root -buf_list $bufs \
    -sink_clustering_enable -dont_use_dummy_load {*}$opts {*}[expr {[info exists ::env(CTS_EXTRA)] ? $::env(CTS_EXTRA) : {-distance_between_buffers 200}}]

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
