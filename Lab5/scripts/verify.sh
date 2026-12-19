#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")/.."
source ~/Xilinx/Vivado/2023.2/settings64.sh
mkdir -p evidence
for n in "$@"; do
    vivado -mode batch -source scripts/configure.tcl -log "testgui$n.log" \
        -journal "testgui$n.jou" -tclargs "$n" >"testgui$n.console" 2>&1
    grep "^PASS SOC stage=$n " "testgui$n.console"
    mkdir -p "evidence/Lab5-$n"
    grep -E '^(GUI_SIM|STATUS Lab|PASS SOC)' "testgui$n.console" >"evidence/Lab5-$n/gui.txt"
done
