#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")/.."
source ~/Xilinx/Vivado/2023.2/settings64.sh
mkdir -p results/vga
cd results/vga
cp ../../board/VGA/*.mem .
xvlog ../../board/BlockMemory.v ../../board/VGA/*.v "$XILINX_VIVADO/data/verilog/src/glbl.v" >compile.log
xvlog -sv ../../sim/tb_vga.sv >>compile.log
xelab -mt off -timescale 1ns/1ps -L unisims_ver tb_vga glbl -s display >>compile.log
xsim display -R -log frame.log >frame.console
grep '^PASS VGA' frame.log
