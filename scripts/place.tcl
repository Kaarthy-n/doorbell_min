# 4 place — global placement at the SCL reference density, implant padding, legalization.
# In: out/3_floorplan/floorplan.odb   Out: out/4_place/place.odb
source scripts/common.tcl
read_db out/3_floorplan/floorplan.odb
read_libs typ
read_sdc sdc/doorbell.sdc
scl_set_parasitics
set_dont_use $dont_use_cells
# Ports onto the pad bond pins (the pads are already fixed by the floorplan).
place_io_terminals -allow_non_top_layer {u_pad_*/PADIN u_pad_*/PAD}
# 0.35 = SCL reference flow. Utilisation is ~14 % of the core (~28 % of the kept rows); 0.60 packed the busy
# rows to 80-98 % and made routing slow on 2 metals (RC0 history).
global_placement -skip_io -density 0.35
# Output-pad inverter chains (rtl/doorbell_chip.v): spread along the driver -> pad path; detailed_placement legalizes.
source scripts/place_pad_drivers.tcl
# One free site on each side of NND200: NND200/INVR00 abutment leaves an implant neck below SCL's minimum.
scl_apply_implant_padding
detailed_placement
check_placement -verbose
write_db out/4_place/place.odb
puts "PLACE_DONE"
