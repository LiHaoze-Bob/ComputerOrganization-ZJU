#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")/.."
source ~/Xilinx/Vivado/2023.2/settings64.sh
for n in "$@"; do
    vivado -mode batch -source scripts/build.tcl -log stage$n.log -journal stage$n.jou -tclargs "$n" >stage$n.console 2>&1
    grep "^BITSTREAM_OK Lab5-$n" stage$n.console
done
