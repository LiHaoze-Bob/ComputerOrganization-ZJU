set root [file normalize [file join [file dirname [info script]] ..]]
set out $root/results/report-waves
file mkdir $out
start_gui
foreach {stage image begin end cursor} {2 base 462 485 478 3 more 425 447 453 4 interrupts 305 330 329} {
    open_wave_database $root/results/sim$stage/$image.wdb
    create_wave_config
    foreach sig {clk rst pc inst wr addr dout din irq} {
        set obj [get_objects /tb_cpu/$sig]
        if {[llength $obj]} {add_wave -radix hex $obj}
    }
    if {$stage == 4} {
        foreach sig {mepc pending_irq in_handler} {
            set obj [get_objects -quiet /tb_cpu/dut/path/traps/$sig]
            if {[llength $obj]} {add_wave -radix hex $obj}
        }
    }
    save_wave_config $out/$image.wcfg
    close_wave_config
    exec python3 $root/scripts/zoom.py $out/$image.wcfg $begin $end $cursor
    open_wave_config $out/$image.wcfg
    after 3000
    exec python3 $root/scripts/window_dump.py [pid] $out/$image.xwd
    close_wave_config
    catch {close_sim}
}
exit
