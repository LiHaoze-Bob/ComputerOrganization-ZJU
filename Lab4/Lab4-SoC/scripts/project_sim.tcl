# Attach the same self-checking ROM/RAM testbench to the GUI project.
set simset [get_filesets sim_1]
set bench $root/sim/tb_cpu.sv
if {![llength [get_files -quiet $bench]]} {add_files -fileset sim_1 $bench}
set defines {}
if {$stage == 0} {lappend defines LAB4_EDF_COMPARE}
if {$stage == 4} {lappend defines LAB4_IRQ}
set_property verilog_define $defines $simset
set models {}
if {$stage == 0} {lappend models DataPath}
if {$stage < 2} {lappend models SCPU_ctrl}
foreach model $models {
    set stub [get_files $ip/$model.v]
    set_property used_in_simulation false $stub
    set net $root/sim/ip/${model}_funcsim.v
    if {![llength [get_files -quiet $net]]} {add_files -fileset sim_1 $net}
}
set_property top tb_cpu $simset
set id [lindex {0 0 0 3 4} $stage]
set_property -dict [list xsim.simulate.xsim.more_options "-testplusarg CASE=$id"] $simset
set_property -dict [list xsim.elaborate.xelab.more_options "-timescale 1ns/1ps"] $simset
set_property xsim.simulate.runtime all $simset
update_compile_order -fileset sim_1
