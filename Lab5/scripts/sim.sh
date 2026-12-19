#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")/.."
root=$PWD
source ~/Xilinx/Vivado/2023.2/settings64.sh
for n in "$@"; do
    mode=${MODE:-cpu}
    mkdir -p "$root/results/$mode$n"
    cd "$root/results/$mode$n"
    cp "$root/board/data.mem" .
    args=()
    if [[ $n == 1 ]];then args+=(-d COURSE_ID); fi
    if [[ $n -le 2 ]];then args+=(-d COURSE_EX); fi
    if [[ $n == 4 ]];then args+=(-d INTERLOCK "$root/rtl/stall.v");fi
    for b in Pipeline_IF IF_reg_ID Pipeline_ID ID_reg_Ex Pipeline_Ex Ex_reg_Mem Pipeline_Mem Mem_reg_WB Pipeline_WB; do
        if [[ $n == 1 || ( $n == 2 && ! $b =~ ^(Pipeline_IF|IF_reg_ID|Pipeline_ID|ID_reg_Ex)$ ) ]]; then
            args+=("$root/sim/ip/${b}_funcsim.v")
        else
            args+=("$root/rtl/$b.v")
        fi
    done
    defs=()
    if [[ $n == 4 ]]; then defs+=(-d INTERLOCK); fi
    if [[ $mode == soc ]]; then
        for b in Counter_x MIO_BUS Multi_8CH32 SAnti_jitter SPIO clk_div; do
            args+=("$root/sim/ip/${b}_funcsim.v")
        done
        args+=("$root"/board/{CSSTE,BlockMemory,DisplaySync,MC_14495,Seg7_Dev,RAM_B}.v "$root"/board/VGA/*.v)
    else
        args+=("$root/sim/RAM_B.v")
    fi
    xvlog "${args[@]}" "$root/rtl/Pipeline_CPU.v" "$root/board/ROM_D.v" "$XILINX_VIVADO/data/verilog/src/glbl.v" >compile.log
    xvlog -sv "${defs[@]}" "$root/sim/tb_$mode.sv" >>compile.log
    xelab -debug typical -mt off -timescale 1ns/1ps -L unisims_ver "tb_$mode" glbl -s "$mode" >>compile.log
    if [[ $mode == soc ]]; then
        prog=P
        if [[ $n == 4 ]];then prog=h; fi
        cp "$root/programs/$prog.mem" program.mem
        xsim soc -testplusarg STAGE=$n -R -log soc.log >soc.console
        grep '^PASS SOC' soc.log
        continue
    fi
    idx=0
    for prog in P h signed hazards; do
        if [[ -f "$root/programs/$prog.mem" && ( $idx -lt 3 || $n == 4 ) ]];then
            cp "$root/programs/$prog.mem" program.mem
            xsim cpu -testplusarg CASE=$idx -wdb "$prog.wdb" -tclbatch "$root/scripts/waves.tcl" -log "$prog.log" >"$prog.console"
            grep '^DONE' "$prog.log"
        fi
        idx=$((idx+1))
    done
done
