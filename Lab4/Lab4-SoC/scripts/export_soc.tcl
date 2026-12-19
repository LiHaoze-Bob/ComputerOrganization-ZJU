set root [file normalize [file join [file dirname [info script]] ..]]
set stage [lindex $argv 0]
set name Lab4-$stage
lassign $argv stage mode out
if {$out eq ""} {set out $root/results/soc$stage}
if {$mode eq ""} {set mode [expr {$stage == 4 ? "timing" : "functional"}]}
file mkdir $out
open_checkpoint $root/projects/$name/$name.runs/impl_1/CSSTE_routed.dcp
if {$mode eq "timing"} {
    write_verilog -force -mode timesim -sdf_anno false $out/CSSTE.v
    write_sdf -force $out/CSSTE.sdf
} else {
    write_verilog -force -mode funcsim $out/CSSTE.v
}
