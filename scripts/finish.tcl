# 7 finish — netlists from the routed database (fillers removed: the LVS deck ignores empty filler cells).
# In: out/6_route/route.odb   Out: out/7_finish/chip.v (simulation/STA), chip_pwr.v (LVS, with power pins)
source scripts/common.tcl
read_db out/6_route/route.odb
write_verilog -remove_cells $scl(fillers) out/7_finish/chip.v
write_verilog -include_pwr_gnd -remove_cells $scl(fillers) out/7_finish/chip_pwr.v
puts "FINISH_DONE"
