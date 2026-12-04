# 10 sta — the routed database at one wire-RC scale (env RC_SCALE): slow-corner setup, fast-corner hold,
# and at x1.5 the electrical violators. Wire R/C per um from SCL's tech values (scl/scl_cp8d.tcl numbers),
# placement-based parasitics as in RC0 (SCL RCX rules are near zero; the scale brackets the uncertainty).
source scripts/common.tcl
read_db out/6_route/route.odb
read_libs {max min}
set s $::env(RC_SCALE)
set r1 [expr {0.07/1.7/1000.0*$s}];  set c1 [expr {(0.027e-3*1.7 + 2e-4)*$s}]
set r2 [expr {0.04/2.0/1000.0*$s}];  set c2 [expr {(0.011e-3*2.0 + 2e-4)*$s}]
set_layer_rc -layer metal1 -resistance $r1 -capacitance $c1
set_layer_rc -layer metal2 -resistance $r2 -capacitance $c2
set_layer_rc -via via -resistance [expr {0.3375/1000.0*$s}]
set_wire_rc -signal -resistance $r1 -capacitance $c1
set_wire_rc -clock  -resistance $r2 -capacitance $c2
estimate_parasitics -placement
define_scene slow -mode default -liberty [list $scl(lib,max) $pads(max)]
define_scene fast -mode default -liberty [list $scl(lib,min) $pads(min)]
# The SDC is read after the scenes exist: a set_load / set_input_delay read before define_scene is not seen by the scenes (STA used 0 pF on the outputs).
read_sdc sdc/doorbell.sdc
set_propagated_clock [all_clocks]
puts "=== SETUP slow x$s"
report_checks -path_delay max -scenes slow -format end -group_path_count 1 -digits 2
puts "=== HOLD fast x$s"
report_checks -path_delay min -scenes fast -format end -group_path_count 1 -digits 2
set outs [get_ports {seg_out[*] led_blink sleep_led}]
puts "=== OUTPUT SETUP slow x$s (board load, sdc/doorbell.sdc)"
report_checks -to $outs -path_delay max -scenes slow -format end -group_path_count 1 -digits 2
puts "=== OUTPUT HOLD fast x$s (board load, sdc/doorbell.sdc)"
report_checks -to $outs -path_delay min -scenes fast -format end -group_path_count 1 -digits 2
if {$s == 1.5} {
    set_load 30 $outs
    puts "=== OUTPUT SETUP slow 30 pF sensitivity"
    report_checks -to $outs -path_delay max -scenes slow -format end -group_path_count 1 -digits 2
    puts "=== OUTPUT HOLD fast 30 pF sensitivity"
    report_checks -to $outs -path_delay min -scenes fast -format end -group_path_count 1 -digits 2
    set_load 15 $outs
}
if {$s == 1.5} {
    puts "=== PAD EDGES (slew at the OTPD01 inputs, slow)"
    foreach n {seg0 seg1 seg2 seg3 seg4 seg5 seg6 led slp} {
        set p [get_pins u_pad_$n/IN1]
        puts [format "PADEDGE %s %.2f" $n [expr {max([get_property $p slew_max_rise], [get_property $p slew_max_fall])}]]
    }
    puts "=== VIOLATORS slow x1.5 (Liberty limits)"
    report_check_types -max_slew -max_capacitance -max_fanout -violators -scenes slow -digits 3
    puts "=== WORST SETUP PATH"
    report_checks -path_delay max -scenes slow -fields {capacitance slew fanout} -format full -digits 3
    # Report only: SCL defines max_transition on INVR/BUFF00/NOR700 pins only; this shows every slow edge.
    set_max_transition 1.5 [current_design]
    puts "=== SLEW AUDIT every pin 1.5 ns (report only)"
    report_check_types -max_slew -violators -scenes slow -digits 3
}
puts "STA_DONE"
