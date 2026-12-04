# net_caps.tcl — pin / wire / total capacitance of every net of the routed design, slow corner, wire RC x1.5, placement-based parasitics (the same
# model as scripts/sta.tcl at x1.5). Output: "NETBEGIN <net>" followed by the report_net block (pin / wire / total capacitance) per net, parsed by violator_classes.py.
source scripts/common.tcl
read_db out/6_route/route.odb
read_libs {max}
set s 1.5
set r1 [expr {0.07/1.7/1000.0*$s}];  set c1 [expr {(0.027e-3*1.7 + 2e-4)*$s}]
set r2 [expr {0.04/2.0/1000.0*$s}];  set c2 [expr {(0.011e-3*2.0 + 2e-4)*$s}]
set_layer_rc -layer metal1 -resistance $r1 -capacitance $c1
set_layer_rc -layer metal2 -resistance $r2 -capacitance $c2
set_layer_rc -via via -resistance [expr {0.3375/1000.0*$s}]
set_wire_rc -signal -resistance $r1 -capacitance $c1
set_wire_rc -clock  -resistance $r2 -capacitance $c2
estimate_parasitics -placement
define_scene slow -mode default -liberty [list $scl(lib,max) $pads(max)]
read_sdc sdc/doorbell.sdc
set_propagated_clock [all_clocks]
foreach n [get_nets *] {
    puts "NETBEGIN [get_full_name $n]"
    report_net -digits 5 [get_full_name $n]
}
puts "NETCAP_DONE"
