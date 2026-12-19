#!/usr/bin/env bash
set -eo pipefail
cd "$(dirname "$0")/.."
source ~/Xilinx/Vivado/2023.2/settings64.sh
for stage in "$@"; do
    vivado -mode batch -source scripts/build.tcl -log "stage$stage.log" \
        -journal "stage$stage.jou" -tclargs "$stage" > "stage$stage.console" 2>&1
    grep -q "^BITSTREAM_OK Lab4-$stage" "stage$stage.console"
done
