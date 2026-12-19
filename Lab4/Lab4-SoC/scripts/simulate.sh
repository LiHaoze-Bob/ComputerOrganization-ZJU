#!/usr/bin/env bash
set -eo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
source ~/Xilinx/Vivado/2023.2/settings64.sh
for stage in "${@:-0}"; do
    out="$root/results/sim$stage"
    mkdir -p "$out"
    cd "$out"
    defs=()
    case "$stage" in
        0) src=("$root/rtl/SCPU_base.v" "$root"/sim/ip/*_funcsim.v);;
        1) src=("$root/rtl/SCPU_base.v" "$root/sim/ip/SCPU_ctrl_funcsim.v" "$root/rtl/DataPath.v");;
        2) src=("$root/rtl/SCPU_base.v" "$root/rtl/SCPU_ctrl.v" "$root/rtl/DataPath.v");;
        3|4) src=("$root/rtl/SCPU_extended.v" "$root/rtl/Decoder.v");;
        *) exit 2;;
    esac
    if ((stage>0)); then src+=("$root/rtl/Lab1ALU.v" "$root/rtl/Execute.v" "$root/rtl/Regs.v"); fi
    if ((stage==0)); then defs=(-d LAB4_EDF_COMPARE); fi
    if ((stage==4)); then defs=(-d LAB4_IRQ); fi
    xvlog --sv "${defs[@]}" "${src[@]}" "$root/sim/tb_cpu.sv" "$XILINX_VIVADO/data/verilog/src/glbl.v"
    xelab -timescale 1ns/1ps -debug typical -mt off -L unisims_ver -L unimacro_ver -L secureip tb_cpu glbl -s cpu
    cases=(base)
    if ((stage>=3)); then cases+=(more); fi
    if ((stage==4)); then cases+=(interrupts); fi
    for image in "${cases[@]}"; do
        case "$image" in base) id=0;; more) id=3;; interrupts) id=4;; esac
        xsim cpu -testplusarg "CASE=$id" -testplusarg "ROM=$root/programs/$image.mem" \
            -tclbatch "$root/scripts/run_sim.tcl" -wdb "$image.wdb" -log "$image.log"
        grep -q "^PASS CASE=$id " "$image.log"
    done
done
