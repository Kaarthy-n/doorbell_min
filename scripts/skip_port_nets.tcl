# RECONSTRUCTED: the original skip_port_nets.tcl was missing from the handoff repo (see findings F23).
# Rebuilt by Claude to mark every top-level pin special; validated only by matching violation counts, not a DEF diff.
# RECONSTRUCTED (original file lost). Evidence: the delivered route.def lists all 12 top-level pins
# with "+ SPECIAL" while their nets carry no routing. Marking every BTerm special makes the router
# ignore the port nets (the pins sit on the pad cells' own pins, nothing to route).
set _blk [ord::get_db_block]
foreach _bt [$_blk getBTerms] { $_bt setSpecial }
puts "skip_port_nets (reconstructed): [llength [$_blk getBTerms]] BTerms set special"
