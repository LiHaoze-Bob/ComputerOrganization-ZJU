set root [file normalize [file join [file dirname [info script]] ..]]
foreach n $argv {
    open_project $root/projects/Lab5-$n/Lab5-$n.xpr
    set launch [get_property STATUS [get_runs impl_1]]
    puts "STATUS Lab5-$n $launch refresh=[get_property NEEDS_REFRESH [get_runs impl_1]]"
    launch_simulation -mode behavioral
    close_sim
    close_project
}
