# The supplied Verilog files are empty synthesis stubs. Export simulation
# netlists from the actual course EDIF, retaining the Xilinx primitives.
set ip [file normalize ~/CO-ZJU/Lab4/OExp04-IP2CPU/IP]
set root [file normalize [file join [file dirname [info script]] ..]]
file mkdir $root/sim/ip
foreach name {SCPU_ctrl DataPath} {
    create_project -in_memory -part xc7a100tcsg324-1
    read_edif $ip/$name.edf
    link_design -top $name -part xc7a100tcsg324-1 -mode out_of_context
    write_verilog -force -mode funcsim $root/sim/ip/${name}_funcsim.v
    close_project
}
