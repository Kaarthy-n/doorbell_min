# sta_reset_check.tcl — arrival times at every DFCL11 CLR pin and at the same flop's clock pin, one corner, one wire-RC scale.
# The Liberty has no recovery/removal arcs, so the check is done on arrivals (scripts/reset_check.py applies the margins).
# (Pin slew properties are not reported: they read 0.000 in a single-scene run, so they are not trustworthy here.)
# Env: RC_SCALE (wire RC multiplier), SCENE (slow = max libs | fast = min libs). One scene only, so every arrival is same-corner.
source scripts/common.tcl
read_db out/6_route/route.odb
read_libs {max min}
set s $::env(RC_SCALE); set sc $::env(SCENE)
set r1 [expr {0.07/1.7/1000.0*$s}];  set c1 [expr {(0.027e-3*1.7 + 2e-4)*$s}]
set r2 [expr {0.04/2.0/1000.0*$s}];  set c2 [expr {(0.011e-3*2.0 + 2e-4)*$s}]
set_layer_rc -layer metal1 -resistance $r1 -capacitance $c1
set_layer_rc -layer metal2 -resistance $r2 -capacitance $c2
set_layer_rc -via via -resistance [expr {0.3375/1000.0*$s}]
set_wire_rc -signal -resistance $r1 -capacitance $c1
set_wire_rc -clock  -resistance $r2 -capacitance $c2
estimate_parasitics -placement
set corner [expr {$sc eq "slow" ? "max" : "min"}]
define_scene $sc -mode default -liberty [list $scl(lib,$corner) $pads($corner)]
# The SDC is read after the scenes exist: a set_load / set_input_delay read before define_scene is not seen by the scenes (STA used 0 pF on the outputs).
read_sdc sdc/doorbell.sdc
set_propagated_clock [all_clocks]
puts "RSTCHK_HEADER scene=$sc rc=$s"
foreach clr [get_pins -hierarchical */CLR] {
    set inst [get_cells -of_objects $clr]
    set cpin [get_pins [get_full_name $inst]/C]
    set net  [get_full_name [get_nets -of_objects $clr]]
    puts [format "RSTCHK %s %s clk_rise_max %.3f clk_rise_min %.3f clr_rise_min %.3f clr_rise_max %.3f clr_fall_min %.3f clr_fall_max %.3f" \
        [get_full_name $clr] $net \
        [get_property $cpin arrival_max_rise] [get_property $cpin arrival_min_rise] \
        [get_property $clr arrival_min_rise] [get_property $clr arrival_max_rise] \
        [get_property $clr arrival_min_fall] [get_property $clr arrival_max_fall]]
}

# The reset net itself: total / pin / wire capacitance and the driver pin's arrival (used by reset_check.py to replace the extrapolated STA
# driver delay with a SPICE one: the net is ~48x beyond the Liberty load range).
set rnet [get_nets rst_sync_1]
set drv ""
foreach p [get_pins -of_objects $rnet] { if {[get_property $p direction] eq "output"} { set drv $p } }
puts "RSTNET_BEGIN"
report_net -digits 4 rst_sync_1
puts "RSTNET_END"
if {$drv ne ""} {
    puts [format "RSTDRV %s q_rise_min %.3f q_rise_max %.3f clk_rise_min %.3f clk_rise_max %.3f" [get_full_name $drv] \
        [get_property $drv arrival_min_rise] [get_property $drv arrival_max_rise] \
        [get_property [get_pins [get_full_name [get_cells -of_objects $drv]]/C] arrival_min_rise] \
        [get_property [get_pins [get_full_name [get_cells -of_objects $drv]]/C] arrival_max_rise]]
}
puts "RSTCHK_DONE"
