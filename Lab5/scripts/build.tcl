set root [file normalize [file join [file dirname [info script]] ..]]
cd $root
set n [lindex $argv 0]
if {$n ni {1 2 3 4}} {error "Expected 1..4"}
set name Lab5-$n
set out $root/projects/$name
set_param general.maxThreads 2
create_project -force $name $out -part xc7a100tcsg324-1
add_files [glob board/*.v board/*.edf board/*.mem board/VGA/*.v board/VGA/*.mem]
add_files -fileset constrs_1 [glob board/*.xdc]
file mkdir $out/rom
set prog [expr {$n==4 ? "h" : "P"}]
file copy -force programs/$prog.mem $out/rom/program.mem
add_files $out/rom/program.mem
add_files rtl/Pipeline_CPU.v
set flags {}
if {$n==1} {lappend flags COURSE_ID}
if {$n<=2} {lappend flags COURSE_EX}
if {$n==4} {lappend flags INTERLOCK; add_files rtl/stall.v}
foreach block {Pipeline_IF IF_reg_ID Pipeline_ID ID_reg_Ex Pipeline_Ex Ex_reg_Mem Pipeline_Mem Mem_reg_WB Pipeline_WB} {
    if {$n==1 || ($n==2 && $block ni {Pipeline_IF IF_reg_ID Pipeline_ID ID_reg_Ex})} {
        add_files [list ip/$block.v ip/$block.edf]
    } else {
        add_files rtl/$block.v
    }
}
set_property verilog_define $flags [current_fileset]
set_property top CSSTE [current_fileset]
update_compile_order -fileset sources_1
set_property STEPS.SYNTH_DESIGN.ARGS.FLATTEN_HIERARCHY none [get_runs synth_1]
set_property STEPS.SYNTH_DESIGN.TCL.PRE $root/scripts/single.tcl [get_runs synth_1]
launch_runs impl_1 -to_step write_bitstream -jobs 1
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} {error [get_property STATUS [get_runs impl_1]]}
file mkdir evidence/$name bitstreams
set impl $out/$name.runs/impl_1
file copy -force $impl/CSSTE.bit bitstreams/$name.bit
foreach pattern {*timing_summary_routed.rpt *utilization_placed.rpt *drc_routed.rpt *route_status.rpt} {
    foreach f [glob -nocomplain $impl/$pattern] {file copy -force $f evidence/$name}
}
puts "BITSTREAM_OK $name"
