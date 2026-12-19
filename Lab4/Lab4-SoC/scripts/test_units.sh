#!/usr/bin/env bash
set -eo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
source ~/Xilinx/Vivado/2023.2/settings64.sh
mkdir -p "$root/results/units"
cd "$root/results/units"
xvlog --sv "$root"/rtl/{DataPath,Regs,Lab1ALU,Execute,Decoder,SCPU_ctrl}.v "$root/sim/tb_units.sv"
xelab -timescale 1ns/1ps -debug typical -mt off tb_units -s units
xsim units -R -log units.log
grep -q "^PASS UNITS " units.log
