# clock_parity.tcl — walk from every flop clock pin back to clk_c through inverters; every depth must be even.
# Env: ODB. Prints "CLKPARITY flops=<n> depths=<list> odd=<n> other=<n>".
source scripts/common.tcl
read_db $::env(ODB)
set blk [ord::get_db_block]; set depths {}; set odd 0; set other 0; set n 0
foreach inst [$blk getInsts] {
    if {![string match DF* [[$inst getMaster] getName]]} continue
    set net [[$inst findITerm C] getNet]; set d 0; incr n
    while {[$net getName] ne "clk_c"} {
        set drv ""; foreach t [$net getITerms] { if {[$t isOutputSignal]} { set drv [$t getInst] } }
        if {$drv eq "" || ![string match INVR* [[$drv getMaster] getName]]} { incr other; break }
        incr d; set net [[$drv findITerm IN1] getNet]
    }
    lappend depths $d; if {$d % 2} { incr odd }
}
puts "CLKPARITY flops=$n depths=[lsort -unique -integer $depths] odd=$odd other=$other"
