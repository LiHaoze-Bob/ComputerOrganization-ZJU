set root [file normalize [file join [file dirname [info script]] ..]]
source $root/scripts/attach.tcl
foreach n $argv {
    open_project $root/projects/Lab5-$n/Lab5-$n.xpr
    attach_simulation $root $n
    set count [llength [get_files -quiet *funcsim.v]]
    if {$count != [lindex {0 15 11 6 6} $n]} {error "Model count mismatch: $count"}
    puts "GUI_SIM Lab5-$n models=$count top=[get_property top [get_filesets sim_1]] impl=[get_property STATUS [get_runs impl_1]]"
    close_project
}
