// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Wed Dec 16 14:16:58 2026
// Host        : sychostar-virtual-machine running 64-bit Ubuntu 20.04 LTS
// Command     : write_verilog -force -mode funcsim /home/sychostar/CO-ZJU/Lab5/sim/ip/ID_reg_Ex_funcsim.v
// Design      : ID_reg_Ex
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module ID_reg_Ex
   (ALUSrc_B_in_IDEX,
    ALUSrc_B_out_IDEX,
    BranchN_in_IDEX,
    BranchN_out_IDEX,
    Branch_in_IDEX,
    Branch_out_IDEX,
    Jump_in_IDEX,
    Jump_out_IDEX,
    MemRW_in_IDEX,
    MemRW_out_IDEX,
    RegWrite_in_IDEX,
    RegWrite_out_IDEX,
    clk_IDEX,
    en_IDEX,
    rst_IDEX,
    ALU_control_in_IDEX,
    ALU_control_out_IDEX,
    Imm_in_IDEX,
    Imm_out_IDEX,
    MemtoReg_in_IDEX,
    MemtoReg_out_IDEX,
    PC_in_IDEX,
    PC_out_IDEX,
    Rd_addr_IDEX,
    Rd_addr_out_IDEX,
    Rs1_in_IDEx,
    Rs1_out_IDEX,
    Rs2_in_IDEX,
    Rs2_out_IDEX);
  input ALUSrc_B_in_IDEX;
  output ALUSrc_B_out_IDEX;
  input BranchN_in_IDEX;
  output BranchN_out_IDEX;
  input Branch_in_IDEX;
  output Branch_out_IDEX;
  input Jump_in_IDEX;
  output Jump_out_IDEX;
  input MemRW_in_IDEX;
  output MemRW_out_IDEX;
  input RegWrite_in_IDEX;
  output RegWrite_out_IDEX;
  input clk_IDEX;
  input en_IDEX;
  input rst_IDEX;
  input [2:0]ALU_control_in_IDEX;
  output [2:0]ALU_control_out_IDEX;
  input [31:0]Imm_in_IDEX;
  output [31:0]Imm_out_IDEX;
  input [1:0]MemtoReg_in_IDEX;
  output [1:0]MemtoReg_out_IDEX;
  input [31:0]PC_in_IDEX;
  output [31:0]PC_out_IDEX;
  input [4:0]Rd_addr_IDEX;
  output [4:0]Rd_addr_out_IDEX;
  input [31:0]Rs1_in_IDEx;
  output [31:0]Rs1_out_IDEX;
  input [31:0]Rs2_in_IDEX;
  output [31:0]Rs2_out_IDEX;

  wire ALUSrc_B_in_IDEX;
  wire ALUSrc_B_out_IDEX;
  wire [2:0]ALU_control_in_IDEX;
  wire [2:0]ALU_control_out_IDEX;
  wire BranchN_in_IDEX;
  wire BranchN_out_IDEX;
  wire Branch_in_IDEX;
  wire Branch_out_IDEX;
  wire [31:0]Imm_in_IDEX;
  wire [31:0]Imm_out_IDEX;
  wire Jump_in_IDEX;
  wire Jump_out_IDEX;
  wire MemRW_in_IDEX;
  wire MemRW_out_IDEX;
  wire [1:0]MemtoReg_in_IDEX;
  wire [1:0]MemtoReg_out_IDEX;
  wire [31:0]PC_in_IDEX;
  wire [31:0]PC_out_IDEX;
  wire [4:0]Rd_addr_IDEX;
  wire [4:0]Rd_addr_out_IDEX;
  wire RegWrite_in_IDEX;
  wire RegWrite_out_IDEX;
  wire [31:0]Rs1_in_IDEx;
  wire [31:0]Rs1_out_IDEX;
  wire [31:0]Rs2_in_IDEX;
  wire [31:0]Rs2_out_IDEX;
  wire clk_IDEX;
  wire en_IDEX;
  wire rst_IDEX;

  FDCE #(
    .INIT(1'b0)) 
    ALUSrc_B_out_IDEX_reg
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(ALUSrc_B_in_IDEX),
        .Q(ALUSrc_B_out_IDEX));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_control_out_IDEX_reg[0] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(ALU_control_in_IDEX[0]),
        .Q(ALU_control_out_IDEX[0]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_control_out_IDEX_reg[1] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(ALU_control_in_IDEX[1]),
        .Q(ALU_control_out_IDEX[1]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_control_out_IDEX_reg[2] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(ALU_control_in_IDEX[2]),
        .Q(ALU_control_out_IDEX[2]));
  FDCE #(
    .INIT(1'b0)) 
    BranchN_out_IDEX_reg
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(BranchN_in_IDEX),
        .Q(BranchN_out_IDEX));
  FDCE #(
    .INIT(1'b0)) 
    Branch_out_IDEX_reg
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Branch_in_IDEX),
        .Q(Branch_out_IDEX));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[0] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[0]),
        .Q(Imm_out_IDEX[0]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[10] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[10]),
        .Q(Imm_out_IDEX[10]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[11] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[11]),
        .Q(Imm_out_IDEX[11]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[12] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[12]),
        .Q(Imm_out_IDEX[12]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[13] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[13]),
        .Q(Imm_out_IDEX[13]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[14] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[14]),
        .Q(Imm_out_IDEX[14]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[15] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[15]),
        .Q(Imm_out_IDEX[15]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[16] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[16]),
        .Q(Imm_out_IDEX[16]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[17] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[17]),
        .Q(Imm_out_IDEX[17]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[18] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[18]),
        .Q(Imm_out_IDEX[18]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[19] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[19]),
        .Q(Imm_out_IDEX[19]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[1] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[1]),
        .Q(Imm_out_IDEX[1]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[20] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[20]),
        .Q(Imm_out_IDEX[20]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[21] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[21]),
        .Q(Imm_out_IDEX[21]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[22] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[22]),
        .Q(Imm_out_IDEX[22]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[23] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[23]),
        .Q(Imm_out_IDEX[23]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[24] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[24]),
        .Q(Imm_out_IDEX[24]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[25] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[25]),
        .Q(Imm_out_IDEX[25]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[26] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[26]),
        .Q(Imm_out_IDEX[26]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[27] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[27]),
        .Q(Imm_out_IDEX[27]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[28] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[28]),
        .Q(Imm_out_IDEX[28]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[29] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[29]),
        .Q(Imm_out_IDEX[29]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[2] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[2]),
        .Q(Imm_out_IDEX[2]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[30] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[30]),
        .Q(Imm_out_IDEX[30]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[31] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[31]),
        .Q(Imm_out_IDEX[31]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[3] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[3]),
        .Q(Imm_out_IDEX[3]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[4] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[4]),
        .Q(Imm_out_IDEX[4]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[5] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[5]),
        .Q(Imm_out_IDEX[5]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[6] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[6]),
        .Q(Imm_out_IDEX[6]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[7] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[7]),
        .Q(Imm_out_IDEX[7]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[8] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[8]),
        .Q(Imm_out_IDEX[8]));
  FDCE #(
    .INIT(1'b0)) 
    \Imm_out_IDEX_reg[9] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Imm_in_IDEX[9]),
        .Q(Imm_out_IDEX[9]));
  FDCE #(
    .INIT(1'b0)) 
    Jump_out_IDEX_reg
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Jump_in_IDEX),
        .Q(Jump_out_IDEX));
  FDCE #(
    .INIT(1'b0)) 
    MemRW_out_IDEX_reg
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(MemRW_in_IDEX),
        .Q(MemRW_out_IDEX));
  FDCE #(
    .INIT(1'b0)) 
    \MemtoReg_out_IDEX_reg[0] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(MemtoReg_in_IDEX[0]),
        .Q(MemtoReg_out_IDEX[0]));
  FDCE #(
    .INIT(1'b0)) 
    \MemtoReg_out_IDEX_reg[1] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(MemtoReg_in_IDEX[1]),
        .Q(MemtoReg_out_IDEX[1]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[0] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[0]),
        .Q(PC_out_IDEX[0]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[10] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[10]),
        .Q(PC_out_IDEX[10]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[11] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[11]),
        .Q(PC_out_IDEX[11]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[12] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[12]),
        .Q(PC_out_IDEX[12]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[13] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[13]),
        .Q(PC_out_IDEX[13]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[14] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[14]),
        .Q(PC_out_IDEX[14]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[15] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[15]),
        .Q(PC_out_IDEX[15]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[16] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[16]),
        .Q(PC_out_IDEX[16]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[17] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[17]),
        .Q(PC_out_IDEX[17]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[18] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[18]),
        .Q(PC_out_IDEX[18]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[19] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[19]),
        .Q(PC_out_IDEX[19]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[1] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[1]),
        .Q(PC_out_IDEX[1]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[20] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[20]),
        .Q(PC_out_IDEX[20]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[21] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[21]),
        .Q(PC_out_IDEX[21]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[22] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[22]),
        .Q(PC_out_IDEX[22]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[23] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[23]),
        .Q(PC_out_IDEX[23]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[24] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[24]),
        .Q(PC_out_IDEX[24]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[25] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[25]),
        .Q(PC_out_IDEX[25]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[26] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[26]),
        .Q(PC_out_IDEX[26]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[27] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[27]),
        .Q(PC_out_IDEX[27]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[28] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[28]),
        .Q(PC_out_IDEX[28]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[29] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[29]),
        .Q(PC_out_IDEX[29]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[2] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[2]),
        .Q(PC_out_IDEX[2]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[30] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[30]),
        .Q(PC_out_IDEX[30]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[31] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[31]),
        .Q(PC_out_IDEX[31]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[3] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[3]),
        .Q(PC_out_IDEX[3]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[4] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[4]),
        .Q(PC_out_IDEX[4]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[5] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[5]),
        .Q(PC_out_IDEX[5]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[6] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[6]),
        .Q(PC_out_IDEX[6]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[7] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[7]),
        .Q(PC_out_IDEX[7]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[8] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[8]),
        .Q(PC_out_IDEX[8]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IDEX_reg[9] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(PC_in_IDEX[9]),
        .Q(PC_out_IDEX[9]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_IDEX_reg[0] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rd_addr_IDEX[0]),
        .Q(Rd_addr_out_IDEX[0]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_IDEX_reg[1] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rd_addr_IDEX[1]),
        .Q(Rd_addr_out_IDEX[1]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_IDEX_reg[2] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rd_addr_IDEX[2]),
        .Q(Rd_addr_out_IDEX[2]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_IDEX_reg[3] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rd_addr_IDEX[3]),
        .Q(Rd_addr_out_IDEX[3]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_IDEX_reg[4] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rd_addr_IDEX[4]),
        .Q(Rd_addr_out_IDEX[4]));
  FDCE #(
    .INIT(1'b0)) 
    RegWrite_out_IDEX_reg
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(RegWrite_in_IDEX),
        .Q(RegWrite_out_IDEX));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[0] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[0]),
        .Q(Rs1_out_IDEX[0]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[10] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[10]),
        .Q(Rs1_out_IDEX[10]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[11] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[11]),
        .Q(Rs1_out_IDEX[11]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[12] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[12]),
        .Q(Rs1_out_IDEX[12]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[13] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[13]),
        .Q(Rs1_out_IDEX[13]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[14] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[14]),
        .Q(Rs1_out_IDEX[14]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[15] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[15]),
        .Q(Rs1_out_IDEX[15]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[16] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[16]),
        .Q(Rs1_out_IDEX[16]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[17] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[17]),
        .Q(Rs1_out_IDEX[17]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[18] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[18]),
        .Q(Rs1_out_IDEX[18]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[19] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[19]),
        .Q(Rs1_out_IDEX[19]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[1] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[1]),
        .Q(Rs1_out_IDEX[1]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[20] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[20]),
        .Q(Rs1_out_IDEX[20]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[21] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[21]),
        .Q(Rs1_out_IDEX[21]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[22] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[22]),
        .Q(Rs1_out_IDEX[22]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[23] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[23]),
        .Q(Rs1_out_IDEX[23]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[24] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[24]),
        .Q(Rs1_out_IDEX[24]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[25] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[25]),
        .Q(Rs1_out_IDEX[25]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[26] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[26]),
        .Q(Rs1_out_IDEX[26]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[27] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[27]),
        .Q(Rs1_out_IDEX[27]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[28] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[28]),
        .Q(Rs1_out_IDEX[28]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[29] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[29]),
        .Q(Rs1_out_IDEX[29]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[2] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[2]),
        .Q(Rs1_out_IDEX[2]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[30] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[30]),
        .Q(Rs1_out_IDEX[30]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[31] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[31]),
        .Q(Rs1_out_IDEX[31]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[3] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[3]),
        .Q(Rs1_out_IDEX[3]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[4] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[4]),
        .Q(Rs1_out_IDEX[4]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[5] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[5]),
        .Q(Rs1_out_IDEX[5]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[6] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[6]),
        .Q(Rs1_out_IDEX[6]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[7] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[7]),
        .Q(Rs1_out_IDEX[7]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[8] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[8]),
        .Q(Rs1_out_IDEX[8]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs1_out_IDEX_reg[9] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs1_in_IDEx[9]),
        .Q(Rs1_out_IDEX[9]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[0] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[0]),
        .Q(Rs2_out_IDEX[0]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[10] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[10]),
        .Q(Rs2_out_IDEX[10]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[11] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[11]),
        .Q(Rs2_out_IDEX[11]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[12] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[12]),
        .Q(Rs2_out_IDEX[12]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[13] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[13]),
        .Q(Rs2_out_IDEX[13]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[14] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[14]),
        .Q(Rs2_out_IDEX[14]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[15] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[15]),
        .Q(Rs2_out_IDEX[15]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[16] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[16]),
        .Q(Rs2_out_IDEX[16]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[17] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[17]),
        .Q(Rs2_out_IDEX[17]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[18] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[18]),
        .Q(Rs2_out_IDEX[18]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[19] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[19]),
        .Q(Rs2_out_IDEX[19]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[1] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[1]),
        .Q(Rs2_out_IDEX[1]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[20] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[20]),
        .Q(Rs2_out_IDEX[20]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[21] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[21]),
        .Q(Rs2_out_IDEX[21]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[22] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[22]),
        .Q(Rs2_out_IDEX[22]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[23] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[23]),
        .Q(Rs2_out_IDEX[23]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[24] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[24]),
        .Q(Rs2_out_IDEX[24]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[25] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[25]),
        .Q(Rs2_out_IDEX[25]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[26] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[26]),
        .Q(Rs2_out_IDEX[26]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[27] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[27]),
        .Q(Rs2_out_IDEX[27]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[28] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[28]),
        .Q(Rs2_out_IDEX[28]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[29] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[29]),
        .Q(Rs2_out_IDEX[29]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[2] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[2]),
        .Q(Rs2_out_IDEX[2]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[30] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[30]),
        .Q(Rs2_out_IDEX[30]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[31] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[31]),
        .Q(Rs2_out_IDEX[31]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[3] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[3]),
        .Q(Rs2_out_IDEX[3]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[4] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[4]),
        .Q(Rs2_out_IDEX[4]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[5] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[5]),
        .Q(Rs2_out_IDEX[5]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[6] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[6]),
        .Q(Rs2_out_IDEX[6]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[7] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[7]),
        .Q(Rs2_out_IDEX[7]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[8] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[8]),
        .Q(Rs2_out_IDEX[8]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_IDEX_reg[9] 
       (.C(clk_IDEX),
        .CE(en_IDEX),
        .CLR(rst_IDEX),
        .D(Rs2_in_IDEX[9]),
        .Q(Rs2_out_IDEX[9]));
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
