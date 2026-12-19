set root [file normalize [file join [file dirname [info script]] ..]]
file mkdir $root/sim/ip
foreach edif [concat [glob $root/ip/*.edf] [glob $root/board/*.edf]] {
    set name [file rootname [file tail $edif]]
    create_project -in_memory -part xc7a100tcsg324-1
    read_edif $edif
    link_design -top $name -part xc7a100tcsg324-1 -mode out_of_context
    write_verilog -force -mode funcsim $root/sim/ip/${name}_funcsim.v
    close_project
}
