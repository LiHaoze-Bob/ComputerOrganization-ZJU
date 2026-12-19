# Link SoC simulation models to otherwise empty EDIF stubs in the GUI.
proc attach_simulation {root n} {
    set sim [get_filesets sim_1]
    foreach f [get_files -of_objects [get_filesets sources_1] -filter {FILE_TYPE == EDIF}] {
        set block [file rootname [file tail $f]]
        set stub [file rootname $f].v
        set model $root/sim/ip/${block}_funcsim.v
        if {![file isfile $model]} {error "Run scripts/export.tcl first for $block"}
        set_property used_in_simulation false [get_files $stub]
        if {![llength [get_files -quiet $model]]} {add_files -fileset sim_1 $model}
    }
    if {![llength [get_files -quiet $root/sim/tb_soc.sv]]} {
        add_files -fileset sim_1 $root/sim/tb_soc.sv
    }
    set_property verilog_define [get_property verilog_define [get_filesets sources_1]] $sim
    set_property top tb_soc $sim
    set_property -dict [list xsim.simulate.xsim.more_options "-testplusarg STAGE=$n"] $sim
    set_property -dict [list xsim.elaborate.xelab.more_options "-timescale 1ns/1ps"] $sim
    set_property xsim.simulate.runtime all $sim
    update_compile_order -fileset sim_1
}
