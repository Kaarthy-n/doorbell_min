# 6 route — global + detailed route on metal1/metal2. In: out/5_cts/cts.odb   Out: out/6_route/route.odb, route.def
set_thread_count [exec nproc]
source scripts/common.tcl
read_db out/5_cts/cts.odb
read_libs typ
read_sdc sdc/doorbell.sdc
scl_set_parasitics
set_propagated_clock [all_clocks]
# The chip ports sit on the pads' bond pins: nothing to route on port nets.
source scripts/skip_port_nets.tcl
set_routing_layers -signal metal1-metal2 -clock metal1-metal2
# SCL library corrections (reference flow): ADNR00 OUT1 metal2 extent as in its GDS; no new vias over cell poly.
scl_correct_router_pin_abstracts
scl_add_cell_via_keepouts
# CUGR global router: FastRoute (the default) crashes with signal 11 in its congestion iterations on this design
# with this OpenROAD build (26Q3-771); RC0 also used CUGR.
global_route -use_cugr -guide_file out/6_route/route.guide -verbose
# 64 is the router's maximum (DRT-0518); RC0 asked for 100.
detailed_route -output_drc out/6_route/drc.rpt -droute_end_iter 64 -verbose 1
write_db out/6_route/route.odb
write_def out/6_route/route.def
puts "ROUTE_DONE"
