set root [file normalize [file join [file dirname [info script]] ..]]
set stage [lindex $argv 0]
set image [lindex $argv 1]
open_wave_database $root/results/sim$stage/$image.wdb
open_wave_config $root/results/waves/$image.wcfg
set ready [open [lindex $argv 2] w]
puts $ready [pid]
close $ready
