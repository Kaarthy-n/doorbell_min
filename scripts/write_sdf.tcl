# 11a write_sdf — SDF for the slow and fast corners from the routed DB (global-route parasitics, RC x1.0).
source scripts/common.tcl
read_db out/6_route/route.odb
read_libs {typ max min}
read_sdc sdc/doorbell.sdc
set_propagated_clock [all_clocks]
scl_set_parasitics
set_routing_layers -signal metal1-metal2 -clock metal1-metal2
global_route -use_cugr -verbose
estimate_parasitics -global_routing
define_scene slow -mode default -liberty [list $scl(lib,max) $pads(max)]
define_scene fast -mode default -liberty [list $scl(lib,min) $pads(min)]
write_sdf -divider . -scene slow -digits 3 out/11_gls/doorbell_chip_slow.sdf
write_sdf -divider . -scene fast -digits 3 out/11_gls/doorbell_chip_fast.sdf
puts "SDF_DONE"
