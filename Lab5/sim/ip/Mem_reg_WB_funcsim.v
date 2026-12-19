// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Wed Dec 16 14:16:49 2026
// Host        : sychostar-virtual-machine running 64-bit Ubuntu 20.04 LTS
// Command     : write_verilog -force -mode funcsim /home/sychostar/CO-ZJU/Lab5/sim/ip/Mem_reg_WB_funcsim.v
// Design      : Mem_reg_WB
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module Mem_reg_WB
   (RegWrite_in_MemWB,
    RegWrite_out_MemWB,
    clk_MemWB,
    en_MemWB,
    rst_MemWB,
    ALU_in_MemWB,
    ALU_out_MemWB,
    DMem_data_MemWB,
    DMem_data_out_MemWB,
    MemtoReg_in_MemWB,
    MemtoReg_out_MemWB,
    PC4_in_MemWB,
    PC4_out_MemWB,
    Rd_addr_MemWB,
    Rd_addr_out_MemWB);
  input RegWrite_in_MemWB;
  output RegWrite_out_MemWB;
  input clk_MemWB;
  input en_MemWB;
  input rst_MemWB;
  input [31:0]ALU_in_MemWB;
  output [31:0]ALU_out_MemWB;
  input [31:0]DMem_data_MemWB;
  output [31:0]DMem_data_out_MemWB;
  input [1:0]MemtoReg_in_MemWB;
  output [1:0]MemtoReg_out_MemWB;
  input [31:0]PC4_in_MemWB;
  output [31:0]PC4_out_MemWB;
  input [4:0]Rd_addr_MemWB;
  output [4:0]Rd_addr_out_MemWB;

  wire [31:0]ALU_in_MemWB;
  wire [31:0]ALU_out_MemWB;
  wire [31:0]DMem_data_MemWB;
  wire [31:0]DMem_data_out_MemWB;
  wire [1:0]MemtoReg_in_MemWB;
  wire [1:0]MemtoReg_out_MemWB;
  wire [31:0]PC4_in_MemWB;
  wire [31:0]PC4_out_MemWB;
  wire [4:0]Rd_addr_MemWB;
  wire [4:0]Rd_addr_out_MemWB;
  wire RegWrite_in_MemWB;
  wire RegWrite_out_MemWB;
  wire clk_MemWB;
  wire en_MemWB;
  wire rst_MemWB;

  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[0] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[0]),
        .Q(ALU_out_MemWB[0]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[10] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[10]),
        .Q(ALU_out_MemWB[10]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[11] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[11]),
        .Q(ALU_out_MemWB[11]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[12] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[12]),
        .Q(ALU_out_MemWB[12]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[13] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[13]),
        .Q(ALU_out_MemWB[13]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[14] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[14]),
        .Q(ALU_out_MemWB[14]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[15] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[15]),
        .Q(ALU_out_MemWB[15]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[16] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[16]),
        .Q(ALU_out_MemWB[16]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[17] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[17]),
        .Q(ALU_out_MemWB[17]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[18] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[18]),
        .Q(ALU_out_MemWB[18]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[19] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[19]),
        .Q(ALU_out_MemWB[19]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[1] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[1]),
        .Q(ALU_out_MemWB[1]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[20] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[20]),
        .Q(ALU_out_MemWB[20]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[21] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[21]),
        .Q(ALU_out_MemWB[21]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[22] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[22]),
        .Q(ALU_out_MemWB[22]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[23] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[23]),
        .Q(ALU_out_MemWB[23]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[24] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[24]),
        .Q(ALU_out_MemWB[24]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[25] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[25]),
        .Q(ALU_out_MemWB[25]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[26] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[26]),
        .Q(ALU_out_MemWB[26]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[27] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[27]),
        .Q(ALU_out_MemWB[27]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[28] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[28]),
        .Q(ALU_out_MemWB[28]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[29] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[29]),
        .Q(ALU_out_MemWB[29]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[2] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[2]),
        .Q(ALU_out_MemWB[2]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[30] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[30]),
        .Q(ALU_out_MemWB[30]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[31] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[31]),
        .Q(ALU_out_MemWB[31]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[3] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[3]),
        .Q(ALU_out_MemWB[3]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[4] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[4]),
        .Q(ALU_out_MemWB[4]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[5] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[5]),
        .Q(ALU_out_MemWB[5]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[6] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[6]),
        .Q(ALU_out_MemWB[6]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[7] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[7]),
        .Q(ALU_out_MemWB[7]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[8] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[8]),
        .Q(ALU_out_MemWB[8]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_MemWB_reg[9] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(ALU_in_MemWB[9]),
        .Q(ALU_out_MemWB[9]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[0] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[0]),
        .Q(DMem_data_out_MemWB[0]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[10] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[10]),
        .Q(DMem_data_out_MemWB[10]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[11] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[11]),
        .Q(DMem_data_out_MemWB[11]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[12] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[12]),
        .Q(DMem_data_out_MemWB[12]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[13] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[13]),
        .Q(DMem_data_out_MemWB[13]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[14] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[14]),
        .Q(DMem_data_out_MemWB[14]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[15] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[15]),
        .Q(DMem_data_out_MemWB[15]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[16] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[16]),
        .Q(DMem_data_out_MemWB[16]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[17] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[17]),
        .Q(DMem_data_out_MemWB[17]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[18] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[18]),
        .Q(DMem_data_out_MemWB[18]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[19] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[19]),
        .Q(DMem_data_out_MemWB[19]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[1] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[1]),
        .Q(DMem_data_out_MemWB[1]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[20] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[20]),
        .Q(DMem_data_out_MemWB[20]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[21] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[21]),
        .Q(DMem_data_out_MemWB[21]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[22] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[22]),
        .Q(DMem_data_out_MemWB[22]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[23] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[23]),
        .Q(DMem_data_out_MemWB[23]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[24] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[24]),
        .Q(DMem_data_out_MemWB[24]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[25] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[25]),
        .Q(DMem_data_out_MemWB[25]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[26] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[26]),
        .Q(DMem_data_out_MemWB[26]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[27] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[27]),
        .Q(DMem_data_out_MemWB[27]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[28] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[28]),
        .Q(DMem_data_out_MemWB[28]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[29] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[29]),
        .Q(DMem_data_out_MemWB[29]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[2] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[2]),
        .Q(DMem_data_out_MemWB[2]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[30] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[30]),
        .Q(DMem_data_out_MemWB[30]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[31] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[31]),
        .Q(DMem_data_out_MemWB[31]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[3] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[3]),
        .Q(DMem_data_out_MemWB[3]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[4] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[4]),
        .Q(DMem_data_out_MemWB[4]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[5] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[5]),
        .Q(DMem_data_out_MemWB[5]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[6] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[6]),
        .Q(DMem_data_out_MemWB[6]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[7] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[7]),
        .Q(DMem_data_out_MemWB[7]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[8] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[8]),
        .Q(DMem_data_out_MemWB[8]));
  FDCE #(
    .INIT(1'b0)) 
    \DMem_data_out_MemWB_reg[9] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(DMem_data_MemWB[9]),
        .Q(DMem_data_out_MemWB[9]));
  FDCE #(
    .INIT(1'b0)) 
    \MemtoReg_out_MemWB_reg[0] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(MemtoReg_in_MemWB[0]),
        .Q(MemtoReg_out_MemWB[0]));
  FDCE #(
    .INIT(1'b0)) 
    \MemtoReg_out_MemWB_reg[1] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(MemtoReg_in_MemWB[1]),
        .Q(MemtoReg_out_MemWB[1]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[0] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[0]),
        .Q(PC4_out_MemWB[0]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[10] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[10]),
        .Q(PC4_out_MemWB[10]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[11] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[11]),
        .Q(PC4_out_MemWB[11]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[12] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[12]),
        .Q(PC4_out_MemWB[12]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[13] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[13]),
        .Q(PC4_out_MemWB[13]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[14] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[14]),
        .Q(PC4_out_MemWB[14]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[15] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[15]),
        .Q(PC4_out_MemWB[15]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[16] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[16]),
        .Q(PC4_out_MemWB[16]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[17] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[17]),
        .Q(PC4_out_MemWB[17]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[18] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[18]),
        .Q(PC4_out_MemWB[18]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[19] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[19]),
        .Q(PC4_out_MemWB[19]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[1] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[1]),
        .Q(PC4_out_MemWB[1]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[20] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[20]),
        .Q(PC4_out_MemWB[20]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[21] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[21]),
        .Q(PC4_out_MemWB[21]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[22] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[22]),
        .Q(PC4_out_MemWB[22]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[23] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[23]),
        .Q(PC4_out_MemWB[23]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[24] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[24]),
        .Q(PC4_out_MemWB[24]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[25] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[25]),
        .Q(PC4_out_MemWB[25]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[26] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[26]),
        .Q(PC4_out_MemWB[26]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[27] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[27]),
        .Q(PC4_out_MemWB[27]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[28] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[28]),
        .Q(PC4_out_MemWB[28]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[29] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[29]),
        .Q(PC4_out_MemWB[29]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[2] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[2]),
        .Q(PC4_out_MemWB[2]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[30] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[30]),
        .Q(PC4_out_MemWB[30]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[31] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[31]),
        .Q(PC4_out_MemWB[31]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[3] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[3]),
        .Q(PC4_out_MemWB[3]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[4] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[4]),
        .Q(PC4_out_MemWB[4]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[5] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[5]),
        .Q(PC4_out_MemWB[5]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[6] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[6]),
        .Q(PC4_out_MemWB[6]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[7] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[7]),
        .Q(PC4_out_MemWB[7]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[8] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[8]),
        .Q(PC4_out_MemWB[8]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_MemWB_reg[9] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(PC4_in_MemWB[9]),
        .Q(PC4_out_MemWB[9]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_MemWB_reg[0] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(Rd_addr_MemWB[0]),
        .Q(Rd_addr_out_MemWB[0]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_MemWB_reg[1] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(Rd_addr_MemWB[1]),
        .Q(Rd_addr_out_MemWB[1]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_MemWB_reg[2] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(Rd_addr_MemWB[2]),
        .Q(Rd_addr_out_MemWB[2]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_MemWB_reg[3] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(Rd_addr_MemWB[3]),
        .Q(Rd_addr_out_MemWB[3]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_MemWB_reg[4] 
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(Rd_addr_MemWB[4]),
        .Q(Rd_addr_out_MemWB[4]));
  FDCE #(
    .INIT(1'b0)) 
    RegWrite_out_MemWB_reg
       (.C(clk_MemWB),
        .CE(en_MemWB),
        .CLR(rst_MemWB),
        .D(RegWrite_in_MemWB),
        .Q(RegWrite_out_MemWB));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
