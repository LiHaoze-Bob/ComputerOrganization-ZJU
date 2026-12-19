#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")/.."
source ~/Xilinx/Vivado/2023.2/settings64.sh
root=$PWD
for n in "$@"; do
    cd "$root/results/cpu$n"
    idx=0
    for prog in P h signed hazards;do
        if [[ $idx -lt 3 || $n == 4 ]]; then
            cp "$root/programs/$prog.mem" program.mem
            xsim cpu -testplusarg CASE=$idx -wdb "$prog.wdb" -tclbatch "$root/scripts/waves.tcl" -log "$prog.log" >"$prog.console"
            grep '^DONE' "$prog.log"
        fi
        idx=$((idx+1))
    done
done
