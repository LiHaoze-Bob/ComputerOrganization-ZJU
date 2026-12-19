# Run from the Lab4-SoC folder on the course VM.
set root [file normalize [file join [file dirname [info script]] ..]]
set stage [lindex $argv 0]
if {$stage ni {0 1 2 3 4}} {error "Expected stage number 0..4"}
set soc [file normalize ~/CO-ZJU/Lab2/OExp02-IP2SOC]
set ip [file normalize ~/CO-ZJU/Lab4/OExp04-IP2CPU/IP]
set name Lab4-$stage
set out $root/projects/$name
# Rebuild a generated project after a ROM/RTL update.
if {[file exists $out/$name.xpr]} {
    open_project $out/$name.xpr
    set program [lindex {base base base more interrupts} $stage]
    file copy -force $root/programs/$program.mem $out/rom/program.mem
    reset_run synth_1
} else {
    create_project $name $out -part xc7a100tcsg324-1
    set_param general.maxThreads 2
    foreach block {Counter_x MIO_BUS Multi_8CH32 RAM_B SAnti_jitter SPIO VGA clk_div} {
        add_files [list $soc/IP/$block.v $soc/IP/$block.edf]
    }
    add_files [glob $soc/IP/Seg7_Dev/Seg7_Dev.srcs/sources_1/new/*.v]
    add_files [glob $root/board/*.v]
    add_files -fileset constrs_1 $soc/A7.xdc
    add_files -fileset constrs_1 $root/board/clock.xdc
    set program [lindex {base base base more interrupts} $stage]
    file mkdir $out/rom
    file copy $root/programs/$program.mem $out/rom/program.mem
    add_files $out/rom/program.mem
    if {$stage < 3} {
        add_files $root/rtl/SCPU_base.v
        if {$stage < 2} {
            add_files [list $ip/SCPU_ctrl.v $ip/SCPU_ctrl.edf]
        } else {
            add_files $root/rtl/SCPU_ctrl.v
        }
        if {$stage == 0} {
            add_files [list $ip/DataPath.v $ip/DataPath.edf]
        } else {
            add_files $root/rtl/DataPath.v
        }
    } else {
        add_files [list $root/rtl/SCPU_extended.v $root/rtl/Decoder.v]
        if {$stage == 4} {set_property verilog_define LAB4_IRQ [current_fileset]}
    }
    if {$stage > 0} {
        add_files [list $root/rtl/Regs.v $root/rtl/Execute.v]
    }
    set_property top CSSTE [current_fileset]
    update_compile_order -fileset sources_1
}
if {$stage == 0} {set_property verilog_define LAB4_EDF_COMPARE [current_fileset]}
if {$stage > 0 && ![llength [get_files -quiet $root/rtl/Lab1ALU.v]]} {add_files $root/rtl/Lab1ALU.v}
# The distributed RAM_B wrapper disables ENARDEN. Use the enabled copy;
# its pinout, BRAM configuration and initialization are identical.
set disabled_ram [get_files -quiet $soc/IP/RAM_B.edf]
if {[llength $disabled_ram]} {remove_files $disabled_ram}
if {![llength [get_files -quiet $root/board/RAM_B.edf]]} {add_files $root/board/RAM_B.edf}
source $root/scripts/project_sim.tcl
set_property STEPS.SYNTH_DESIGN.ARGS.FLATTEN_HIERARCHY none [get_runs synth_1]
# Preserve compatible peripheral placement across the five SoC variants.
set ref_stage [lindex {3 3 1 2 3} $stage]
set ref_name Lab4-$ref_stage
set ref $root/projects/$ref_name/$ref_name.runs/impl_1/CSSTE_routed.dcp
if {[file exists $ref]} {
    set_property incremental_checkpoint $ref [get_runs impl_1]
}
launch_runs impl_1 -to_step write_bitstream -jobs 1
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} {
    error "$name failed: [get_property STATUS [get_runs impl_1]]"
}
puts "BITSTREAM_OK $name"
