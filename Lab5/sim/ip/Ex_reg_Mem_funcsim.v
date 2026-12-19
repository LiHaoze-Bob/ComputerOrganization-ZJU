// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Wed Dec 16 14:16:55 2026
// Host        : sychostar-virtual-machine running 64-bit Ubuntu 20.04 LTS
// Command     : write_verilog -force -mode funcsim /home/sychostar/CO-ZJU/Lab5/sim/ip/Ex_reg_Mem_funcsim.v
// Design      : Ex_reg_Mem
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module Ex_reg_Mem
   (BranchN_in_EXMem,
    BranchN_out_EXMem,
    Branch_in_EXMem,
    Branch_out_EXMem,
    Jump_out_EXMem,
    Junp_in_EXMem,
    MemRW_in_EXMem,
    MemRW_out_EXMem,
    RegWrite_in_EXMem,
    RegWrite_out_EXMem,
    clk_EXMem,
    en_EXMem,
    rst_EXMem,
    zero_in_EXMem,
    zero_out_EXMem,
    ALU_in_EXMem,
    ALU_out_EXMem,
    MemtoReg_in_EXMem,
    MemtoReg_out_EXMem,
    PC4_in_EXMem,
    PC4_out_EXMem,
    PC_in_EXMem,
    PC_out_EXMem,
    Rd_addr_EXMem,
    Rd_addr_out_EXMem,
    Rs2_in_EXMem,
    Rs2_out_EXMem);
  input BranchN_in_EXMem;
  output BranchN_out_EXMem;
  input Branch_in_EXMem;
  output Branch_out_EXMem;
  output Jump_out_EXMem;
  input Junp_in_EXMem;
  input MemRW_in_EXMem;
  output MemRW_out_EXMem;
  input RegWrite_in_EXMem;
  output RegWrite_out_EXMem;
  input clk_EXMem;
  input en_EXMem;
  input rst_EXMem;
  input zero_in_EXMem;
  output zero_out_EXMem;
  input [31:0]ALU_in_EXMem;
  output [31:0]ALU_out_EXMem;
  input [1:0]MemtoReg_in_EXMem;
  output [1:0]MemtoReg_out_EXMem;
  input [31:0]PC4_in_EXMem;
  output [31:0]PC4_out_EXMem;
  input [31:0]PC_in_EXMem;
  output [31:0]PC_out_EXMem;
  input [4:0]Rd_addr_EXMem;
  output [4:0]Rd_addr_out_EXMem;
  input [31:0]Rs2_in_EXMem;
  output [31:0]Rs2_out_EXMem;

  wire [31:0]ALU_in_EXMem;
  wire [31:0]ALU_out_EXMem;
  wire BranchN_in_EXMem;
  wire BranchN_out_EXMem;
  wire Branch_in_EXMem;
  wire Branch_out_EXMem;
  wire Jump_out_EXMem;
  wire Junp_in_EXMem;
  wire MemRW_in_EXMem;
  wire MemRW_out_EXMem;
  wire [1:0]MemtoReg_in_EXMem;
  wire [1:0]MemtoReg_out_EXMem;
  wire [31:0]PC4_in_EXMem;
  wire [31:0]PC4_out_EXMem;
  wire [31:0]PC_in_EXMem;
  wire [31:0]PC_out_EXMem;
  wire [4:0]Rd_addr_EXMem;
  wire [4:0]Rd_addr_out_EXMem;
  wire RegWrite_in_EXMem;
  wire RegWrite_out_EXMem;
  wire [31:0]Rs2_in_EXMem;
  wire [31:0]Rs2_out_EXMem;
  wire clk_EXMem;
  wire en_EXMem;
  wire rst_EXMem;
  wire zero_in_EXMem;
  wire zero_out_EXMem;

  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[0] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[0]),
        .Q(ALU_out_EXMem[0]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[10] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[10]),
        .Q(ALU_out_EXMem[10]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[11] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[11]),
        .Q(ALU_out_EXMem[11]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[12] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[12]),
        .Q(ALU_out_EXMem[12]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[13] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[13]),
        .Q(ALU_out_EXMem[13]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[14] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[14]),
        .Q(ALU_out_EXMem[14]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[15] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[15]),
        .Q(ALU_out_EXMem[15]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[16] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[16]),
        .Q(ALU_out_EXMem[16]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[17] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[17]),
        .Q(ALU_out_EXMem[17]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[18] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[18]),
        .Q(ALU_out_EXMem[18]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[19] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[19]),
        .Q(ALU_out_EXMem[19]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[1] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[1]),
        .Q(ALU_out_EXMem[1]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[20] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[20]),
        .Q(ALU_out_EXMem[20]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[21] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[21]),
        .Q(ALU_out_EXMem[21]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[22] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[22]),
        .Q(ALU_out_EXMem[22]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[23] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[23]),
        .Q(ALU_out_EXMem[23]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[24] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[24]),
        .Q(ALU_out_EXMem[24]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[25] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[25]),
        .Q(ALU_out_EXMem[25]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[26] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[26]),
        .Q(ALU_out_EXMem[26]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[27] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[27]),
        .Q(ALU_out_EXMem[27]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[28] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[28]),
        .Q(ALU_out_EXMem[28]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[29] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[29]),
        .Q(ALU_out_EXMem[29]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[2] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[2]),
        .Q(ALU_out_EXMem[2]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[30] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[30]),
        .Q(ALU_out_EXMem[30]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[31] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[31]),
        .Q(ALU_out_EXMem[31]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[3] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[3]),
        .Q(ALU_out_EXMem[3]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[4] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[4]),
        .Q(ALU_out_EXMem[4]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[5] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[5]),
        .Q(ALU_out_EXMem[5]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[6] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[6]),
        .Q(ALU_out_EXMem[6]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[7] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[7]),
        .Q(ALU_out_EXMem[7]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[8] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[8]),
        .Q(ALU_out_EXMem[8]));
  FDCE #(
    .INIT(1'b0)) 
    \ALU_out_EXMem_reg[9] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(ALU_in_EXMem[9]),
        .Q(ALU_out_EXMem[9]));
  FDCE #(
    .INIT(1'b0)) 
    BranchN_out_EXMem_reg
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(BranchN_in_EXMem),
        .Q(BranchN_out_EXMem));
  FDCE #(
    .INIT(1'b0)) 
    Branch_out_EXMem_reg
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Branch_in_EXMem),
        .Q(Branch_out_EXMem));
  FDCE #(
    .INIT(1'b0)) 
    Jump_out_EXMem_reg
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Junp_in_EXMem),
        .Q(Jump_out_EXMem));
  FDCE #(
    .INIT(1'b0)) 
    MemRW_out_EXMem_reg
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(MemRW_in_EXMem),
        .Q(MemRW_out_EXMem));
  FDCE #(
    .INIT(1'b0)) 
    \MemtoReg_out_EXMem_reg[0] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(MemtoReg_in_EXMem[0]),
        .Q(MemtoReg_out_EXMem[0]));
  FDCE #(
    .INIT(1'b0)) 
    \MemtoReg_out_EXMem_reg[1] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(MemtoReg_in_EXMem[1]),
        .Q(MemtoReg_out_EXMem[1]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[0] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[0]),
        .Q(PC4_out_EXMem[0]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[10] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[10]),
        .Q(PC4_out_EXMem[10]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[11] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[11]),
        .Q(PC4_out_EXMem[11]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[12] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[12]),
        .Q(PC4_out_EXMem[12]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[13] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[13]),
        .Q(PC4_out_EXMem[13]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[14] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[14]),
        .Q(PC4_out_EXMem[14]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[15] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[15]),
        .Q(PC4_out_EXMem[15]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[16] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[16]),
        .Q(PC4_out_EXMem[16]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[17] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[17]),
        .Q(PC4_out_EXMem[17]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[18] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[18]),
        .Q(PC4_out_EXMem[18]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[19] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[19]),
        .Q(PC4_out_EXMem[19]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[1] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[1]),
        .Q(PC4_out_EXMem[1]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[20] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[20]),
        .Q(PC4_out_EXMem[20]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[21] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[21]),
        .Q(PC4_out_EXMem[21]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[22] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[22]),
        .Q(PC4_out_EXMem[22]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[23] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[23]),
        .Q(PC4_out_EXMem[23]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[24] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[24]),
        .Q(PC4_out_EXMem[24]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[25] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[25]),
        .Q(PC4_out_EXMem[25]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[26] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[26]),
        .Q(PC4_out_EXMem[26]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[27] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[27]),
        .Q(PC4_out_EXMem[27]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[28] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[28]),
        .Q(PC4_out_EXMem[28]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[29] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[29]),
        .Q(PC4_out_EXMem[29]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[2] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[2]),
        .Q(PC4_out_EXMem[2]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[30] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[30]),
        .Q(PC4_out_EXMem[30]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[31] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[31]),
        .Q(PC4_out_EXMem[31]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[3] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[3]),
        .Q(PC4_out_EXMem[3]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[4] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[4]),
        .Q(PC4_out_EXMem[4]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[5] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[5]),
        .Q(PC4_out_EXMem[5]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[6] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[6]),
        .Q(PC4_out_EXMem[6]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[7] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[7]),
        .Q(PC4_out_EXMem[7]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[8] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[8]),
        .Q(PC4_out_EXMem[8]));
  FDCE #(
    .INIT(1'b0)) 
    \PC4_out_EXMem_reg[9] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC4_in_EXMem[9]),
        .Q(PC4_out_EXMem[9]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[0] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[0]),
        .Q(PC_out_EXMem[0]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[10] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[10]),
        .Q(PC_out_EXMem[10]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[11] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[11]),
        .Q(PC_out_EXMem[11]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[12] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[12]),
        .Q(PC_out_EXMem[12]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[13] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[13]),
        .Q(PC_out_EXMem[13]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[14] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[14]),
        .Q(PC_out_EXMem[14]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[15] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[15]),
        .Q(PC_out_EXMem[15]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[16] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[16]),
        .Q(PC_out_EXMem[16]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[17] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[17]),
        .Q(PC_out_EXMem[17]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[18] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[18]),
        .Q(PC_out_EXMem[18]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[19] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[19]),
        .Q(PC_out_EXMem[19]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[1] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[1]),
        .Q(PC_out_EXMem[1]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[20] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[20]),
        .Q(PC_out_EXMem[20]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[21] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[21]),
        .Q(PC_out_EXMem[21]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[22] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[22]),
        .Q(PC_out_EXMem[22]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[23] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[23]),
        .Q(PC_out_EXMem[23]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[24] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[24]),
        .Q(PC_out_EXMem[24]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[25] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[25]),
        .Q(PC_out_EXMem[25]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[26] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[26]),
        .Q(PC_out_EXMem[26]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[27] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[27]),
        .Q(PC_out_EXMem[27]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[28] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[28]),
        .Q(PC_out_EXMem[28]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[29] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[29]),
        .Q(PC_out_EXMem[29]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[2] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[2]),
        .Q(PC_out_EXMem[2]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[30] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[30]),
        .Q(PC_out_EXMem[30]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[31] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[31]),
        .Q(PC_out_EXMem[31]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[3] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[3]),
        .Q(PC_out_EXMem[3]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[4] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[4]),
        .Q(PC_out_EXMem[4]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[5] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[5]),
        .Q(PC_out_EXMem[5]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[6] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[6]),
        .Q(PC_out_EXMem[6]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[7] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[7]),
        .Q(PC_out_EXMem[7]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[8] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[8]),
        .Q(PC_out_EXMem[8]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_EXMem_reg[9] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(PC_in_EXMem[9]),
        .Q(PC_out_EXMem[9]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_EXMem_reg[0] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rd_addr_EXMem[0]),
        .Q(Rd_addr_out_EXMem[0]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_EXMem_reg[1] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rd_addr_EXMem[1]),
        .Q(Rd_addr_out_EXMem[1]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_EXMem_reg[2] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rd_addr_EXMem[2]),
        .Q(Rd_addr_out_EXMem[2]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_EXMem_reg[3] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rd_addr_EXMem[3]),
        .Q(Rd_addr_out_EXMem[3]));
  FDCE #(
    .INIT(1'b0)) 
    \Rd_addr_out_EXMem_reg[4] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rd_addr_EXMem[4]),
        .Q(Rd_addr_out_EXMem[4]));
  FDCE #(
    .INIT(1'b0)) 
    RegWrite_out_EXMem_reg
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(RegWrite_in_EXMem),
        .Q(RegWrite_out_EXMem));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[0] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[0]),
        .Q(Rs2_out_EXMem[0]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[10] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[10]),
        .Q(Rs2_out_EXMem[10]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[11] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[11]),
        .Q(Rs2_out_EXMem[11]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[12] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[12]),
        .Q(Rs2_out_EXMem[12]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[13] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[13]),
        .Q(Rs2_out_EXMem[13]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[14] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[14]),
        .Q(Rs2_out_EXMem[14]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[15] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[15]),
        .Q(Rs2_out_EXMem[15]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[16] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[16]),
        .Q(Rs2_out_EXMem[16]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[17] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[17]),
        .Q(Rs2_out_EXMem[17]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[18] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[18]),
        .Q(Rs2_out_EXMem[18]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[19] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[19]),
        .Q(Rs2_out_EXMem[19]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[1] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[1]),
        .Q(Rs2_out_EXMem[1]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[20] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[20]),
        .Q(Rs2_out_EXMem[20]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[21] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[21]),
        .Q(Rs2_out_EXMem[21]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[22] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[22]),
        .Q(Rs2_out_EXMem[22]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[23] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[23]),
        .Q(Rs2_out_EXMem[23]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[24] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[24]),
        .Q(Rs2_out_EXMem[24]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[25] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[25]),
        .Q(Rs2_out_EXMem[25]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[26] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[26]),
        .Q(Rs2_out_EXMem[26]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[27] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[27]),
        .Q(Rs2_out_EXMem[27]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[28] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[28]),
        .Q(Rs2_out_EXMem[28]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[29] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[29]),
        .Q(Rs2_out_EXMem[29]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[2] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[2]),
        .Q(Rs2_out_EXMem[2]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[30] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[30]),
        .Q(Rs2_out_EXMem[30]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[31] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[31]),
        .Q(Rs2_out_EXMem[31]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[3] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[3]),
        .Q(Rs2_out_EXMem[3]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[4] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[4]),
        .Q(Rs2_out_EXMem[4]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[5] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[5]),
        .Q(Rs2_out_EXMem[5]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[6] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[6]),
        .Q(Rs2_out_EXMem[6]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[7] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[7]),
        .Q(Rs2_out_EXMem[7]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[8] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[8]),
        .Q(Rs2_out_EXMem[8]));
  FDCE #(
    .INIT(1'b0)) 
    \Rs2_out_EXMem_reg[9] 
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(Rs2_in_EXMem[9]),
        .Q(Rs2_out_EXMem[9]));
  FDCE #(
    .INIT(1'b0)) 
    zero_out_EXMem_reg
       (.C(clk_EXMem),
        .CE(en_EXMem),
        .CLR(rst_EXMem),
        .D(zero_in_EXMem),
        .Q(zero_out_EXMem));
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
