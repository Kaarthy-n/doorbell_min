# pg_check.tcl — power-grid connectivity on a database: every VDD / GROUND shape must be connected.
# Env: ODB (database), OUTDIR (where the per-net error files go). Prints "PG <net> OK" or "PG <net> FAIL <n>".
source scripts/common.tcl
read_db $::env(ODB)
foreach net {VDD GROUND} {
    set ef [file join $::env(OUTDIR) pg_$net.rpt]
    catch {file delete $ef}
    if {[catch {check_power_grid -net $net -dont_require_terminals -error_file $ef} msg]} {
        set n 0; if {[file exists $ef]} { set fh [open $ef]; set n [llength [regexp -all -inline {violation} [read $fh]]]; close $fh }
        puts "PG $net FAIL ($msg) see $ef"
    } else { puts "PG $net OK" }
}
