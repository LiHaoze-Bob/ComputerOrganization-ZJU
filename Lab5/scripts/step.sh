#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")/.."
source ~/Xilinx/Vivado/2023.2/settings64.sh
mkdir -p results/step
cd results/step
cp ../../programs/h.mem program.mem
awk '$1=="C" && $2>=2 && $2<=17 {print $3}' ../cpu4/h.log >step.mem
test "$(wc -l <step.mem)" = 16
xvlog -d INTERLOCK ../../rtl/*.v ../../board/{CSSTE,BlockMemory,DisplaySync,MC_14495,Seg7_Dev,RAM_B,ROM_D}.v ../../board/VGA/*.v ../../sim/ip/{Counter_x,MIO_BUS,Multi_8CH32,SAnti_jitter,SPIO,clk_div}_funcsim.v "$XILINX_VIVADO/data/verilog/src/glbl.v" >compile.log
xvlog -sv ../../sim/tb_step.sv >>compile.log
xelab -debug typical -mt off -timescale 1ns/1ps -L unisims_ver tb_step glbl -s step >>compile.log
xsim step -R -log step.log >step.console
grep '^PASS STEP' step.log
