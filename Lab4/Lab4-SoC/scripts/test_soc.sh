#!/usr/bin/env bash
set -eo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
source ~/Xilinx/Vivado/2023.2/settings64.sh
stage=$1
mode=${2:-auto}
if [[ $mode == auto ]]; then
    if [[ $stage == 4 ]]; then mode=timing; else mode=functional; fi
fi
case "$mode" in functional|timing) ;; *) echo "expected functional or timing" >&2; exit 2;; esac
out="$root/results/soc$stage"
if [[ $stage == 4 && $mode == functional ]]; then out="${out}func"; fi
if [[ $stage != 4 && $mode == timing ]]; then out="${out}-timing"; fi
mkdir -p "$out"
cd "$out"
vivado -mode batch -source "$root/scripts/export_soc.tcl" -tclargs "$stage" "$mode" "$out" > export.log
xvlog CSSTE.v "$XILINX_VIVADO/data/verilog/src/glbl.v"
defs=()
if [[ $stage == 4 ]]; then defs=(-d LAB4_TIMED_IRQ); fi
if [[ $mode == timing ]]; then defs+=(-d LAB4_TIMING); fi
xvlog --sv "${defs[@]}" "$root/sim/tb_soc.sv"
if [[ $mode == timing ]]; then
    options=(-L simprims_ver -maxdelay -transport_int_delays -pulse_r 0 -pulse_int_r 0 -sdfmax /tb_soc/dut=CSSTE.sdf)
else
    options=()
fi
xelab -debug typical -timescale 1ns/1ps -mt off "${options[@]}" -L unisims_ver -L unimacro_ver -L secureip tb_soc glbl -s board
xsim board -testplusarg "STAGE=$stage" -R -log board.log
grep -q "^PASS SOC STAGE=$stage" board.log
