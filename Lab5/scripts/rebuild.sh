#!/bin/bash
# Rebuild in a fresh working copy, not over a student's changed Vivado project.
set -eo pipefail
cd "$(dirname "$0")/.."
source ~/Xilinx/Vivado/2023.2/settings64.sh
mkdir -p evidence
python3 scripts/assemble.py
python3 scripts/bram.py
vivado -mode batch -source scripts/export.tcl >export.log 2>&1
./scripts/sim.sh 1 2 3 4
python3 scripts/check.py | tee evidence/cpu.txt
MODE=soc ./scripts/sim.sh 1 2 3 4
./scripts/vga.sh
./scripts/step.sh
./scripts/build.sh 1 2 3 4
./scripts/verify.sh 1 2 3 4
python3 scripts/summary.py
(cd bitstreams && sha256sum -c SHA256SUMS)
