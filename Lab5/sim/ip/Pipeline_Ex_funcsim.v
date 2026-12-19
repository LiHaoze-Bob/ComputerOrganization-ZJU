// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Wed Dec 16 14:16:48 2026
// Host        : sychostar-virtual-machine running 64-bit Ubuntu 20.04 LTS
// Command     : write_verilog -force -mode funcsim /home/sychostar/CO-ZJU/Lab5/sim/ip/Pipeline_Ex_funcsim.v
// Design      : Pipeline_Ex
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module ALU
   (ALUSrc_B_in_EX,
    ALUSrc_B_in_EX_0,
    ALUSrc_B_in_EX_1,
    ALUSrc_B_in_EX_10,
    ALUSrc_B_in_EX_11,
    ALUSrc_B_in_EX_12,
    ALUSrc_B_in_EX_13,
    ALUSrc_B_in_EX_14,
    ALUSrc_B_in_EX_15,
    ALUSrc_B_in_EX_16,
    ALUSrc_B_in_EX_17,
    ALUSrc_B_in_EX_18,
    ALUSrc_B_in_EX_19,
    ALUSrc_B_in_EX_2,
    ALUSrc_B_in_EX_20,
    ALUSrc_B_in_EX_21,
    ALUSrc_B_in_EX_22,
    ALUSrc_B_in_EX_23,
    ALUSrc_B_in_EX_24,
    ALUSrc_B_in_EX_25,
    ALUSrc_B_in_EX_26,
    ALUSrc_B_in_EX_27,
    ALUSrc_B_in_EX_29,
    ALUSrc_B_in_EX_3,
    ALUSrc_B_in_EX_4,
    ALUSrc_B_in_EX_5,
    ALUSrc_B_in_EX_6,
    ALUSrc_B_in_EX_7,
    ALUSrc_B_in_EX_8,
    ALUSrc_B_in_EX_9,
    \Imm_in_EX[0]_0 ,
    \Imm_in_EX[0]_1 ,
    \Imm_in_EX[0]_10 ,
    \Imm_in_EX[0]_11 ,
    \Imm_in_EX[0]_12 ,
    \Imm_in_EX[0]_13 ,
    \Imm_in_EX[0]_14 ,
    \Imm_in_EX[0]_15 ,
    \Imm_in_EX[0]_16 ,
    \Imm_in_EX[0]_17 ,
    \Imm_in_EX[0]_18 ,
    \Imm_in_EX[0]_19 ,
    \Imm_in_EX[0]_2 ,
    \Imm_in_EX[0]_20 ,
    \Imm_in_EX[0]_21 ,
    \Imm_in_EX[0]_22 ,
    \Imm_in_EX[0]_23 ,
    \Imm_in_EX[0]_24 ,
    \Imm_in_EX[0]_25 ,
    \Imm_in_EX[0]_26 ,
    \Imm_in_EX[0]_27 ,
    \Imm_in_EX[0]_28 ,
    \Imm_in_EX[0]_29 ,
    \Imm_in_EX[0]_3 ,
    \Imm_in_EX[0]_30 ,
    \Imm_in_EX[0]_4 ,
    \Imm_in_EX[0]_5 ,
    \Imm_in_EX[0]_6 ,
    \Imm_in_EX[0]_7 ,
    \Imm_in_EX[0]_8 ,
    \Imm_in_EX[0]_9 ,
    Imm_in_EX_0_sp_1,
    Imm_in_EX_31_sp_1,
    Rs1_in_EX_25_sp_1,
    Rs1_in_EX_26_sp_1,
    Rs1_in_EX_27_sp_1,
    zero_out_EX,
    ALUSrc_B_in_EX_28,
    ALU_control_in_EX,
    ALU_out_EX,
    Imm_in_EX,
    Rs1_in_EX,
    Rs2_in_EX,
    data6,
    mux_o,
    zero_out_EX_0);
  input ALUSrc_B_in_EX;
  input ALUSrc_B_in_EX_0;
  input ALUSrc_B_in_EX_1;
  input ALUSrc_B_in_EX_10;
  input ALUSrc_B_in_EX_11;
  input ALUSrc_B_in_EX_12;
  input ALUSrc_B_in_EX_13;
  input ALUSrc_B_in_EX_14;
  input ALUSrc_B_in_EX_15;
  input ALUSrc_B_in_EX_16;
  input ALUSrc_B_in_EX_17;
  input ALUSrc_B_in_EX_18;
  input ALUSrc_B_in_EX_19;
  input ALUSrc_B_in_EX_2;
  input ALUSrc_B_in_EX_20;
  input ALUSrc_B_in_EX_21;
  input ALUSrc_B_in_EX_22;
  input ALUSrc_B_in_EX_23;
  input ALUSrc_B_in_EX_24;
  input ALUSrc_B_in_EX_25;
  input ALUSrc_B_in_EX_26;
  input ALUSrc_B_in_EX_27;
  input ALUSrc_B_in_EX_29;
  input ALUSrc_B_in_EX_3;
  input ALUSrc_B_in_EX_4;
  input ALUSrc_B_in_EX_5;
  input ALUSrc_B_in_EX_6;
  input ALUSrc_B_in_EX_7;
  input ALUSrc_B_in_EX_8;
  input ALUSrc_B_in_EX_9;
  input \Imm_in_EX[0]_0 ;
  input \Imm_in_EX[0]_1 ;
  input \Imm_in_EX[0]_10 ;
  input \Imm_in_EX[0]_11 ;
  input \Imm_in_EX[0]_12 ;
  input \Imm_in_EX[0]_13 ;
  input \Imm_in_EX[0]_14 ;
  input \Imm_in_EX[0]_15 ;
  input \Imm_in_EX[0]_16 ;
  input \Imm_in_EX[0]_17 ;
  input \Imm_in_EX[0]_18 ;
  input \Imm_in_EX[0]_19 ;
  input \Imm_in_EX[0]_2 ;
  input \Imm_in_EX[0]_20 ;
  input \Imm_in_EX[0]_21 ;
  input \Imm_in_EX[0]_22 ;
  input \Imm_in_EX[0]_23 ;
  input \Imm_in_EX[0]_24 ;
  input \Imm_in_EX[0]_25 ;
  input \Imm_in_EX[0]_26 ;
  input \Imm_in_EX[0]_27 ;
  input \Imm_in_EX[0]_28 ;
  input \Imm_in_EX[0]_29 ;
  input \Imm_in_EX[0]_3 ;
  input \Imm_in_EX[0]_30 ;
  input \Imm_in_EX[0]_4 ;
  input \Imm_in_EX[0]_5 ;
  input \Imm_in_EX[0]_6 ;
  input \Imm_in_EX[0]_7 ;
  input \Imm_in_EX[0]_8 ;
  input \Imm_in_EX[0]_9 ;
  input Imm_in_EX_0_sp_1;
  input Imm_in_EX_31_sp_1;
  input Rs1_in_EX_25_sp_1;
  input Rs1_in_EX_26_sp_1;
  input Rs1_in_EX_27_sp_1;
  output zero_out_EX;
  input [1:0]ALUSrc_B_in_EX_28;
  input [2:0]ALU_control_in_EX;
  output [31:0]ALU_out_EX;
  input [31:0]Imm_in_EX;
  input [31:0]Rs1_in_EX;
  input [31:0]Rs2_in_EX;
  input [3:0]data6;
  output [15:0]mux_o;
  output [0:0]zero_out_EX_0;

  wire ALUSrc_B_in_EX;
  wire ALUSrc_B_in_EX_0;
  wire ALUSrc_B_in_EX_1;
  wire ALUSrc_B_in_EX_10;
  wire ALUSrc_B_in_EX_11;
  wire ALUSrc_B_in_EX_12;
  wire ALUSrc_B_in_EX_13;
  wire ALUSrc_B_in_EX_14;
  wire ALUSrc_B_in_EX_15;
  wire ALUSrc_B_in_EX_16;
  wire ALUSrc_B_in_EX_17;
  wire ALUSrc_B_in_EX_18;
  wire ALUSrc_B_in_EX_19;
  wire ALUSrc_B_in_EX_2;
  wire ALUSrc_B_in_EX_20;
  wire ALUSrc_B_in_EX_21;
  wire ALUSrc_B_in_EX_22;
  wire ALUSrc_B_in_EX_23;
  wire ALUSrc_B_in_EX_24;
  wire ALUSrc_B_in_EX_25;
  wire ALUSrc_B_in_EX_26;
  wire ALUSrc_B_in_EX_27;
  wire [1:0]ALUSrc_B_in_EX_28;
  wire ALUSrc_B_in_EX_29;
  wire ALUSrc_B_in_EX_3;
  wire ALUSrc_B_in_EX_4;
  wire ALUSrc_B_in_EX_5;
  wire ALUSrc_B_in_EX_6;
  wire ALUSrc_B_in_EX_7;
  wire ALUSrc_B_in_EX_8;
  wire ALUSrc_B_in_EX_9;
  wire [2:0]ALU_control_in_EX;
  wire [31:0]ALU_out_EX;
  wire \ALU_out_EX[0]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[31]_INST_0_i_2_n_0 ;
  wire [31:0]Imm_in_EX;
  wire \Imm_in_EX[0]_0 ;
  wire \Imm_in_EX[0]_1 ;
  wire \Imm_in_EX[0]_10 ;
  wire \Imm_in_EX[0]_11 ;
  wire \Imm_in_EX[0]_12 ;
  wire \Imm_in_EX[0]_13 ;
  wire \Imm_in_EX[0]_14 ;
  wire \Imm_in_EX[0]_15 ;
  wire \Imm_in_EX[0]_16 ;
  wire \Imm_in_EX[0]_17 ;
  wire \Imm_in_EX[0]_18 ;
  wire \Imm_in_EX[0]_19 ;
  wire \Imm_in_EX[0]_2 ;
  wire \Imm_in_EX[0]_20 ;
  wire \Imm_in_EX[0]_21 ;
  wire \Imm_in_EX[0]_22 ;
  wire \Imm_in_EX[0]_23 ;
  wire \Imm_in_EX[0]_24 ;
  wire \Imm_in_EX[0]_25 ;
  wire \Imm_in_EX[0]_26 ;
  wire \Imm_in_EX[0]_27 ;
  wire \Imm_in_EX[0]_28 ;
  wire \Imm_in_EX[0]_29 ;
  wire \Imm_in_EX[0]_3 ;
  wire \Imm_in_EX[0]_30 ;
  wire \Imm_in_EX[0]_4 ;
  wire \Imm_in_EX[0]_5 ;
  wire \Imm_in_EX[0]_6 ;
  wire \Imm_in_EX[0]_7 ;
  wire \Imm_in_EX[0]_8 ;
  wire \Imm_in_EX[0]_9 ;
  wire Imm_in_EX_0_sn_1;
  wire Imm_in_EX_31_sn_1;
  wire [31:0]Rs1_in_EX;
  wire Rs1_in_EX_25_sn_1;
  wire Rs1_in_EX_26_sn_1;
  wire Rs1_in_EX_27_sn_1;
  wire [31:0]Rs2_in_EX;
  wire [31:0]data4;
  wire [3:0]data6;
  wire data7;
  wire [15:0]mux_o;
  wire res0_carry__0_i_1_n_0;
  wire res0_carry__0_i_2_n_0;
  wire res0_carry__0_i_3_n_0;
  wire res0_carry__0_i_4_n_0;
  wire res0_carry__0_n_0;
  wire res0_carry__0_n_1;
  wire res0_carry__0_n_2;
  wire res0_carry__0_n_3;
  wire res0_carry__1_i_1_n_0;
  wire res0_carry__1_i_2_n_0;
  wire res0_carry__1_i_3_n_0;
  wire res0_carry__1_i_4_n_0;
  wire res0_carry__1_n_0;
  wire res0_carry__1_n_1;
  wire res0_carry__1_n_2;
  wire res0_carry__1_n_3;
  wire res0_carry__2_i_1_n_0;
  wire res0_carry__2_i_2_n_0;
  wire res0_carry__2_i_3_n_0;
  wire res0_carry__2_i_4_n_0;
  wire res0_carry__2_n_0;
  wire res0_carry__2_n_1;
  wire res0_carry__2_n_2;
  wire res0_carry__2_n_3;
  wire res0_carry__3_i_1_n_0;
  wire res0_carry__3_i_2_n_0;
  wire res0_carry__3_i_3_n_0;
  wire res0_carry__3_i_4_n_0;
  wire res0_carry__3_n_0;
  wire res0_carry__3_n_1;
  wire res0_carry__3_n_2;
  wire res0_carry__3_n_3;
  wire res0_carry__4_i_1_n_0;
  wire res0_carry__4_i_2_n_0;
  wire res0_carry__4_i_3_n_0;
  wire res0_carry__4_i_4_n_0;
  wire res0_carry__4_n_0;
  wire res0_carry__4_n_1;
  wire res0_carry__4_n_2;
  wire res0_carry__4_n_3;
  wire res0_carry__5_i_1_n_0;
  wire res0_carry__5_i_2_n_0;
  wire res0_carry__5_i_3_n_0;
  wire res0_carry__5_i_4_n_0;
  wire res0_carry__5_n_0;
  wire res0_carry__5_n_1;
  wire res0_carry__5_n_2;
  wire res0_carry__5_n_3;
  wire res0_carry__6_i_1_n_0;
  wire res0_carry__6_i_2_n_0;
  wire res0_carry__6_i_3_n_0;
  wire res0_carry__6_i_4_n_0;
  wire res0_carry__6_n_1;
  wire res0_carry__6_n_2;
  wire res0_carry__6_n_3;
  wire res0_carry_i_1_n_0;
  wire res0_carry_i_2_n_0;
  wire res0_carry_i_3_n_0;
  wire res0_carry_i_4_n_0;
  wire res0_carry_n_0;
  wire res0_carry_n_1;
  wire res0_carry_n_2;
  wire res0_carry_n_3;
  wire res2_carry__0_n_0;
  wire res2_carry__0_n_1;
  wire res2_carry__0_n_2;
  wire res2_carry__0_n_3;
  wire res2_carry__1_n_0;
  wire res2_carry__1_n_1;
  wire res2_carry__1_n_2;
  wire res2_carry__1_n_3;
  wire res2_carry__2_n_1;
  wire res2_carry__2_n_2;
  wire res2_carry__2_n_3;
  wire res2_carry_i_10__0_n_0;
  wire res2_carry_i_10__1_n_0;
  wire res2_carry_i_10_n_0;
  wire res2_carry_i_11__0_n_0;
  wire res2_carry_i_11__1_n_0;
  wire res2_carry_i_11_n_0;
  wire res2_carry_i_12__0_n_0;
  wire res2_carry_i_12__1_n_0;
  wire res2_carry_i_12_n_0;
  wire res2_carry_i_1__0_n_0;
  wire res2_carry_i_1__1_n_0;
  wire res2_carry_i_1__2_n_0;
  wire res2_carry_i_1_n_0;
  wire res2_carry_i_2__0_n_0;
  wire res2_carry_i_2__1_n_0;
  wire res2_carry_i_2__2_n_0;
  wire res2_carry_i_2_n_0;
  wire res2_carry_i_3__0_n_0;
  wire res2_carry_i_3__1_n_0;
  wire res2_carry_i_3__2_n_0;
  wire res2_carry_i_3_n_0;
  wire res2_carry_i_4__0_n_0;
  wire res2_carry_i_4__1_n_0;
  wire res2_carry_i_4__2_n_0;
  wire res2_carry_i_4_n_0;
  wire res2_carry_i_5__0_n_0;
  wire res2_carry_i_5__1_n_0;
  wire res2_carry_i_5__2_n_0;
  wire res2_carry_i_5_n_0;
  wire res2_carry_i_6__0_n_0;
  wire res2_carry_i_6__1_n_0;
  wire res2_carry_i_6__2_n_0;
  wire res2_carry_i_6_n_0;
  wire res2_carry_i_7__0_n_0;
  wire res2_carry_i_7__1_n_0;
  wire res2_carry_i_7__2_n_0;
  wire res2_carry_i_7_n_0;
  wire res2_carry_i_8__0_n_0;
  wire res2_carry_i_8__1_n_0;
  wire res2_carry_i_8__2_n_0;
  wire res2_carry_i_8_n_0;
  wire res2_carry_i_9__0_n_0;
  wire res2_carry_i_9__1_n_0;
  wire res2_carry_i_9__2_n_0;
  wire res2_carry_i_9_n_0;
  wire res2_carry_n_0;
  wire res2_carry_n_1;
  wire res2_carry_n_2;
  wire res2_carry_n_3;
  wire zero_out_EX;
  wire [0:0]zero_out_EX_0;
  wire zero_out_EX_INST_0_i_10_n_0;
  wire zero_out_EX_INST_0_i_11_n_0;
  wire zero_out_EX_INST_0_i_12_n_0;
  wire zero_out_EX_INST_0_i_13_n_0;
  wire zero_out_EX_INST_0_i_1_n_0;
  wire zero_out_EX_INST_0_i_2_n_0;
  wire zero_out_EX_INST_0_i_3_n_0;
  wire zero_out_EX_INST_0_i_4_n_0;
  wire zero_out_EX_INST_0_i_5_n_0;
  wire zero_out_EX_INST_0_i_6_n_0;
  wire zero_out_EX_INST_0_i_7_n_0;
  wire zero_out_EX_INST_0_i_8_n_0;
  wire zero_out_EX_INST_0_i_9_n_0;
  wire [3:3]NLW_res0_carry__6_CO_UNCONNECTED;
  wire [3:0]NLW_res2_carry_O_UNCONNECTED;
  wire [3:0]NLW_res2_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_res2_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_res2_carry__2_O_UNCONNECTED;

  assign Imm_in_EX_0_sn_1 = Imm_in_EX_0_sp_1;
  assign Imm_in_EX_31_sn_1 = Imm_in_EX_31_sp_1;
  assign Rs1_in_EX_25_sn_1 = Rs1_in_EX_25_sp_1;
  assign Rs1_in_EX_26_sn_1 = Rs1_in_EX_26_sp_1;
  assign Rs1_in_EX_27_sn_1 = Rs1_in_EX_27_sp_1;
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \ALU_out_EX[0]_INST_0 
       (.I0(\ALU_out_EX[0]_INST_0_i_1_n_0 ),
        .I1(ALU_control_in_EX[1]),
        .I2(ALUSrc_B_in_EX_0),
        .I3(ALU_control_in_EX[2]),
        .I4(Imm_in_EX_0_sn_1),
        .O(ALU_out_EX[0]));
  LUT3 #(
    .INIT(8'hB8)) 
    \ALU_out_EX[0]_INST_0_i_1 
       (.I0(data7),
        .I1(ALU_control_in_EX[0]),
        .I2(data4[0]),
        .O(\ALU_out_EX[0]_INST_0_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[10]_INST_0 
       (.I0(data4[10]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_18),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_21 ),
        .O(ALU_out_EX[10]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[11]_INST_0 
       (.I0(data4[11]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_17),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_20 ),
        .O(ALU_out_EX[11]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[11]_INST_0_i_4 
       (.I0(Imm_in_EX[11]),
        .I1(Rs2_in_EX[11]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[5]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[12]_INST_0 
       (.I0(data4[12]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_16),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_19 ),
        .O(ALU_out_EX[12]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[13]_INST_0 
       (.I0(data4[13]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_15),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_18 ),
        .O(ALU_out_EX[13]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[13]_INST_0_i_4 
       (.I0(Imm_in_EX[13]),
        .I1(Rs2_in_EX[13]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[6]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[14]_INST_0 
       (.I0(data4[14]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_14),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_17 ),
        .O(ALU_out_EX[14]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[15]_INST_0 
       (.I0(data4[15]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_13),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_16 ),
        .O(ALU_out_EX[15]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[15]_INST_0_i_4 
       (.I0(Imm_in_EX[15]),
        .I1(Rs2_in_EX[15]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[7]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[16]_INST_0 
       (.I0(data4[16]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_12),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_15 ),
        .O(ALU_out_EX[16]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[17]_INST_0 
       (.I0(data4[17]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_11),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_14 ),
        .O(ALU_out_EX[17]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[17]_INST_0_i_4 
       (.I0(Imm_in_EX[17]),
        .I1(Rs2_in_EX[17]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[8]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[18]_INST_0 
       (.I0(data4[18]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_10),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_13 ),
        .O(ALU_out_EX[18]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[19]_INST_0 
       (.I0(data4[19]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_9),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_12 ),
        .O(ALU_out_EX[19]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[19]_INST_0_i_4 
       (.I0(Imm_in_EX[19]),
        .I1(Rs2_in_EX[19]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[9]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[1]_INST_0 
       (.I0(data4[1]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_27),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_30 ),
        .O(ALU_out_EX[1]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[1]_INST_0_i_4 
       (.I0(Imm_in_EX[1]),
        .I1(Rs2_in_EX[1]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[0]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[20]_INST_0 
       (.I0(data4[20]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_8),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_11 ),
        .O(ALU_out_EX[20]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[21]_INST_0 
       (.I0(data4[21]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_7),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_10 ),
        .O(ALU_out_EX[21]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[21]_INST_0_i_4 
       (.I0(Imm_in_EX[21]),
        .I1(Rs2_in_EX[21]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[10]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[22]_INST_0 
       (.I0(data4[22]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_6),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_9 ),
        .O(ALU_out_EX[22]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[23]_INST_0 
       (.I0(data4[23]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_5),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_8 ),
        .O(ALU_out_EX[23]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[23]_INST_0_i_4 
       (.I0(Imm_in_EX[23]),
        .I1(Rs2_in_EX[23]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[11]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[24]_INST_0 
       (.I0(data4[24]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_4),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_7 ),
        .O(ALU_out_EX[24]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[25]_INST_0 
       (.I0(data4[25]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(Rs1_in_EX_25_sn_1),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_6 ),
        .O(ALU_out_EX[25]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[25]_INST_0_i_4 
       (.I0(Imm_in_EX[25]),
        .I1(Rs2_in_EX[25]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[12]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[26]_INST_0 
       (.I0(data4[26]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(Rs1_in_EX_26_sn_1),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_5 ),
        .O(ALU_out_EX[26]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[27]_INST_0 
       (.I0(data4[27]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(Rs1_in_EX_27_sn_1),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_4 ),
        .O(ALU_out_EX[27]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[27]_INST_0_i_4 
       (.I0(Imm_in_EX[27]),
        .I1(Rs2_in_EX[27]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[13]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[28]_INST_0 
       (.I0(data4[28]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_3),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_3 ),
        .O(ALU_out_EX[28]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[29]_INST_0 
       (.I0(data4[29]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_2),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_2 ),
        .O(ALU_out_EX[29]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[29]_INST_0_i_4 
       (.I0(Imm_in_EX[29]),
        .I1(Rs2_in_EX[29]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[14]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[2]_INST_0 
       (.I0(data4[2]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_26),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_29 ),
        .O(ALU_out_EX[2]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[30]_INST_0 
       (.I0(data4[30]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_1),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_1 ),
        .O(ALU_out_EX[30]));
  MUXF7 \ALU_out_EX[31]_INST_0 
       (.I0(\Imm_in_EX[0]_0 ),
        .I1(\ALU_out_EX[31]_INST_0_i_2_n_0 ),
        .O(ALU_out_EX[31]),
        .S(ALU_control_in_EX[2]));
  LUT6 #(
    .INIT(64'h003088880030BBBB)) 
    \ALU_out_EX[31]_INST_0_i_2 
       (.I0(data4[31]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALUSrc_B_in_EX_29),
        .I3(zero_out_EX_0),
        .I4(ALU_control_in_EX[0]),
        .I5(Imm_in_EX_31_sn_1),
        .O(\ALU_out_EX[31]_INST_0_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[31]_INST_0_i_4 
       (.I0(Imm_in_EX[31]),
        .I1(Rs2_in_EX[31]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[15]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[31]_INST_0_i_6 
       (.I0(Imm_in_EX[0]),
        .I1(Rs2_in_EX[0]),
        .I2(ALUSrc_B_in_EX),
        .O(zero_out_EX_0));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[3]_INST_0 
       (.I0(data4[3]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_25),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_28 ),
        .O(ALU_out_EX[3]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[3]_INST_0_i_4 
       (.I0(Imm_in_EX[3]),
        .I1(Rs2_in_EX[3]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[1]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[4]_INST_0 
       (.I0(data4[4]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_24),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_27 ),
        .O(ALU_out_EX[4]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[4]_INST_0_i_4 
       (.I0(Imm_in_EX[4]),
        .I1(Rs2_in_EX[4]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[2]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[5]_INST_0 
       (.I0(data4[5]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_23),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_26 ),
        .O(ALU_out_EX[5]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[6]_INST_0 
       (.I0(data4[6]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_22),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_25 ),
        .O(ALU_out_EX[6]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[7]_INST_0 
       (.I0(data4[7]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_21),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_24 ),
        .O(ALU_out_EX[7]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[7]_INST_0_i_4 
       (.I0(Imm_in_EX[7]),
        .I1(Rs2_in_EX[7]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[3]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[8]_INST_0 
       (.I0(data4[8]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_20),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_23 ),
        .O(ALU_out_EX[8]));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \ALU_out_EX[9]_INST_0 
       (.I0(data4[9]),
        .I1(ALU_control_in_EX[0]),
        .I2(ALU_control_in_EX[1]),
        .I3(ALUSrc_B_in_EX_19),
        .I4(ALU_control_in_EX[2]),
        .I5(\Imm_in_EX[0]_22 ),
        .O(ALU_out_EX[9]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[9]_INST_0_i_4 
       (.I0(Imm_in_EX[9]),
        .I1(Rs2_in_EX[9]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o[4]));
  CARRY4 res0_carry
       (.CI(1'b0),
        .CO({res0_carry_n_0,res0_carry_n_1,res0_carry_n_2,res0_carry_n_3}),
        .CYINIT(1'b1),
        .DI(Rs1_in_EX[3:0]),
        .O(data4[3:0]),
        .S({res0_carry_i_1_n_0,res0_carry_i_2_n_0,res0_carry_i_3_n_0,res0_carry_i_4_n_0}));
  CARRY4 res0_carry__0
       (.CI(res0_carry_n_0),
        .CO({res0_carry__0_n_0,res0_carry__0_n_1,res0_carry__0_n_2,res0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(Rs1_in_EX[7:4]),
        .O(data4[7:4]),
        .S({res0_carry__0_i_1_n_0,res0_carry__0_i_2_n_0,res0_carry__0_i_3_n_0,res0_carry__0_i_4_n_0}));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__0_i_1
       (.I0(Rs1_in_EX[7]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[7]),
        .I3(Imm_in_EX[7]),
        .O(res0_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__0_i_2
       (.I0(Rs1_in_EX[6]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[6]),
        .I3(Imm_in_EX[6]),
        .O(res0_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__0_i_3
       (.I0(Rs1_in_EX[5]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[5]),
        .I3(Imm_in_EX[5]),
        .O(res0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__0_i_4
       (.I0(Rs1_in_EX[4]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[4]),
        .I3(Imm_in_EX[4]),
        .O(res0_carry__0_i_4_n_0));
  CARRY4 res0_carry__1
       (.CI(res0_carry__0_n_0),
        .CO({res0_carry__1_n_0,res0_carry__1_n_1,res0_carry__1_n_2,res0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(Rs1_in_EX[11:8]),
        .O(data4[11:8]),
        .S({res0_carry__1_i_1_n_0,res0_carry__1_i_2_n_0,res0_carry__1_i_3_n_0,res0_carry__1_i_4_n_0}));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__1_i_1
       (.I0(Rs1_in_EX[11]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[11]),
        .I3(Imm_in_EX[11]),
        .O(res0_carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__1_i_2
       (.I0(Rs1_in_EX[10]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[10]),
        .I3(Imm_in_EX[10]),
        .O(res0_carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__1_i_3
       (.I0(Rs1_in_EX[9]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[9]),
        .I3(Imm_in_EX[9]),
        .O(res0_carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__1_i_4
       (.I0(Rs1_in_EX[8]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[8]),
        .I3(Imm_in_EX[8]),
        .O(res0_carry__1_i_4_n_0));
  CARRY4 res0_carry__2
       (.CI(res0_carry__1_n_0),
        .CO({res0_carry__2_n_0,res0_carry__2_n_1,res0_carry__2_n_2,res0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(Rs1_in_EX[15:12]),
        .O(data4[15:12]),
        .S({res0_carry__2_i_1_n_0,res0_carry__2_i_2_n_0,res0_carry__2_i_3_n_0,res0_carry__2_i_4_n_0}));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__2_i_1
       (.I0(Rs1_in_EX[15]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[15]),
        .I3(Imm_in_EX[15]),
        .O(res0_carry__2_i_1_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__2_i_2
       (.I0(Rs1_in_EX[14]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[14]),
        .I3(Imm_in_EX[14]),
        .O(res0_carry__2_i_2_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__2_i_3
       (.I0(Rs1_in_EX[13]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[13]),
        .I3(Imm_in_EX[13]),
        .O(res0_carry__2_i_3_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__2_i_4
       (.I0(Rs1_in_EX[12]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[12]),
        .I3(Imm_in_EX[12]),
        .O(res0_carry__2_i_4_n_0));
  CARRY4 res0_carry__3
       (.CI(res0_carry__2_n_0),
        .CO({res0_carry__3_n_0,res0_carry__3_n_1,res0_carry__3_n_2,res0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(Rs1_in_EX[19:16]),
        .O(data4[19:16]),
        .S({res0_carry__3_i_1_n_0,res0_carry__3_i_2_n_0,res0_carry__3_i_3_n_0,res0_carry__3_i_4_n_0}));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__3_i_1
       (.I0(Rs1_in_EX[19]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[19]),
        .I3(Imm_in_EX[19]),
        .O(res0_carry__3_i_1_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__3_i_2
       (.I0(Rs1_in_EX[18]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[18]),
        .I3(Imm_in_EX[18]),
        .O(res0_carry__3_i_2_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__3_i_3
       (.I0(Rs1_in_EX[17]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[17]),
        .I3(Imm_in_EX[17]),
        .O(res0_carry__3_i_3_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__3_i_4
       (.I0(Rs1_in_EX[16]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[16]),
        .I3(Imm_in_EX[16]),
        .O(res0_carry__3_i_4_n_0));
  CARRY4 res0_carry__4
       (.CI(res0_carry__3_n_0),
        .CO({res0_carry__4_n_0,res0_carry__4_n_1,res0_carry__4_n_2,res0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(Rs1_in_EX[23:20]),
        .O(data4[23:20]),
        .S({res0_carry__4_i_1_n_0,res0_carry__4_i_2_n_0,res0_carry__4_i_3_n_0,res0_carry__4_i_4_n_0}));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__4_i_1
       (.I0(Rs1_in_EX[23]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[23]),
        .I3(Imm_in_EX[23]),
        .O(res0_carry__4_i_1_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__4_i_2
       (.I0(Rs1_in_EX[22]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[22]),
        .I3(Imm_in_EX[22]),
        .O(res0_carry__4_i_2_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__4_i_3
       (.I0(Rs1_in_EX[21]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[21]),
        .I3(Imm_in_EX[21]),
        .O(res0_carry__4_i_3_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__4_i_4
       (.I0(Rs1_in_EX[20]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[20]),
        .I3(Imm_in_EX[20]),
        .O(res0_carry__4_i_4_n_0));
  CARRY4 res0_carry__5
       (.CI(res0_carry__4_n_0),
        .CO({res0_carry__5_n_0,res0_carry__5_n_1,res0_carry__5_n_2,res0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(Rs1_in_EX[27:24]),
        .O(data4[27:24]),
        .S({res0_carry__5_i_1_n_0,res0_carry__5_i_2_n_0,res0_carry__5_i_3_n_0,res0_carry__5_i_4_n_0}));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__5_i_1
       (.I0(Rs1_in_EX[27]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[27]),
        .I3(Imm_in_EX[27]),
        .O(res0_carry__5_i_1_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__5_i_2
       (.I0(Rs1_in_EX[26]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[26]),
        .I3(Imm_in_EX[26]),
        .O(res0_carry__5_i_2_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__5_i_3
       (.I0(Rs1_in_EX[25]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[25]),
        .I3(Imm_in_EX[25]),
        .O(res0_carry__5_i_3_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__5_i_4
       (.I0(Rs1_in_EX[24]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[24]),
        .I3(Imm_in_EX[24]),
        .O(res0_carry__5_i_4_n_0));
  CARRY4 res0_carry__6
       (.CI(res0_carry__5_n_0),
        .CO({NLW_res0_carry__6_CO_UNCONNECTED[3],res0_carry__6_n_1,res0_carry__6_n_2,res0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,Rs1_in_EX[30:28]}),
        .O(data4[31:28]),
        .S({res0_carry__6_i_1_n_0,res0_carry__6_i_2_n_0,res0_carry__6_i_3_n_0,res0_carry__6_i_4_n_0}));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__6_i_1
       (.I0(Rs1_in_EX[31]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[31]),
        .I3(Imm_in_EX[31]),
        .O(res0_carry__6_i_1_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__6_i_2
       (.I0(Rs1_in_EX[30]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[30]),
        .I3(Imm_in_EX[30]),
        .O(res0_carry__6_i_2_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__6_i_3
       (.I0(Rs1_in_EX[29]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[29]),
        .I3(Imm_in_EX[29]),
        .O(res0_carry__6_i_3_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry__6_i_4
       (.I0(Rs1_in_EX[28]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[28]),
        .I3(Imm_in_EX[28]),
        .O(res0_carry__6_i_4_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry_i_1
       (.I0(Rs1_in_EX[3]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[3]),
        .I3(Imm_in_EX[3]),
        .O(res0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry_i_2
       (.I0(Rs1_in_EX[2]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[2]),
        .I3(Imm_in_EX[2]),
        .O(res0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'hA965)) 
    res0_carry_i_3
       (.I0(Rs1_in_EX[1]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[1]),
        .I3(Imm_in_EX[1]),
        .O(res0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'hAC53)) 
    res0_carry_i_4
       (.I0(Imm_in_EX[0]),
        .I1(Rs2_in_EX[0]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[0]),
        .O(res0_carry_i_4_n_0));
  CARRY4 res2_carry
       (.CI(1'b0),
        .CO({res2_carry_n_0,res2_carry_n_1,res2_carry_n_2,res2_carry_n_3}),
        .CYINIT(1'b0),
        .DI({res2_carry_i_1_n_0,res2_carry_i_2_n_0,res2_carry_i_3_n_0,res2_carry_i_4_n_0}),
        .O(NLW_res2_carry_O_UNCONNECTED[3:0]),
        .S({res2_carry_i_5_n_0,res2_carry_i_6_n_0,res2_carry_i_7_n_0,res2_carry_i_8__2_n_0}));
  CARRY4 res2_carry__0
       (.CI(res2_carry_n_0),
        .CO({res2_carry__0_n_0,res2_carry__0_n_1,res2_carry__0_n_2,res2_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({res2_carry_i_1__0_n_0,res2_carry_i_2__0_n_0,res2_carry_i_3__0_n_0,res2_carry_i_4__0_n_0}),
        .O(NLW_res2_carry__0_O_UNCONNECTED[3:0]),
        .S({res2_carry_i_5__0_n_0,res2_carry_i_6__0_n_0,res2_carry_i_7__0_n_0,res2_carry_i_8_n_0}));
  CARRY4 res2_carry__1
       (.CI(res2_carry__0_n_0),
        .CO({res2_carry__1_n_0,res2_carry__1_n_1,res2_carry__1_n_2,res2_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({res2_carry_i_1__1_n_0,res2_carry_i_2__1_n_0,res2_carry_i_3__1_n_0,res2_carry_i_4__1_n_0}),
        .O(NLW_res2_carry__1_O_UNCONNECTED[3:0]),
        .S({res2_carry_i_5__1_n_0,res2_carry_i_6__1_n_0,res2_carry_i_7__1_n_0,res2_carry_i_8__0_n_0}));
  CARRY4 res2_carry__2
       (.CI(res2_carry__1_n_0),
        .CO({data7,res2_carry__2_n_1,res2_carry__2_n_2,res2_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({res2_carry_i_1__2_n_0,res2_carry_i_2__2_n_0,res2_carry_i_3__2_n_0,res2_carry_i_4__2_n_0}),
        .O(NLW_res2_carry__2_O_UNCONNECTED[3:0]),
        .S({res2_carry_i_5__2_n_0,res2_carry_i_6__2_n_0,res2_carry_i_7__2_n_0,res2_carry_i_8__1_n_0}));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_1
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[6]),
        .I2(Imm_in_EX[6]),
        .I3(Rs1_in_EX[6]),
        .I4(Rs1_in_EX[7]),
        .I5(mux_o[3]),
        .O(res2_carry_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'hA965)) 
    res2_carry_i_10
       (.I0(Rs1_in_EX[13]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[13]),
        .I3(Imm_in_EX[13]),
        .O(res2_carry_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hA965)) 
    res2_carry_i_10__0
       (.I0(Rs1_in_EX[21]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[21]),
        .I3(Imm_in_EX[21]),
        .O(res2_carry_i_10__0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hA965)) 
    res2_carry_i_10__1
       (.I0(Rs1_in_EX[29]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[29]),
        .I3(Imm_in_EX[29]),
        .O(res2_carry_i_10__1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'hA965)) 
    res2_carry_i_11
       (.I0(Rs1_in_EX[11]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[11]),
        .I3(Imm_in_EX[11]),
        .O(res2_carry_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hA965)) 
    res2_carry_i_11__0
       (.I0(Rs1_in_EX[19]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[19]),
        .I3(Imm_in_EX[19]),
        .O(res2_carry_i_11__0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hA965)) 
    res2_carry_i_11__1
       (.I0(Rs1_in_EX[27]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[27]),
        .I3(Imm_in_EX[27]),
        .O(res2_carry_i_11__1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'hA965)) 
    res2_carry_i_12
       (.I0(Rs1_in_EX[9]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[9]),
        .I3(Imm_in_EX[9]),
        .O(res2_carry_i_12_n_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hA965)) 
    res2_carry_i_12__0
       (.I0(Rs1_in_EX[17]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[17]),
        .I3(Imm_in_EX[17]),
        .O(res2_carry_i_12__0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hA965)) 
    res2_carry_i_12__1
       (.I0(Rs1_in_EX[25]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[25]),
        .I3(Imm_in_EX[25]),
        .O(res2_carry_i_12__1_n_0));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_1__0
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[14]),
        .I2(Imm_in_EX[14]),
        .I3(Rs1_in_EX[14]),
        .I4(Rs1_in_EX[15]),
        .I5(mux_o[7]),
        .O(res2_carry_i_1__0_n_0));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_1__1
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[22]),
        .I2(Imm_in_EX[22]),
        .I3(Rs1_in_EX[22]),
        .I4(Rs1_in_EX[23]),
        .I5(mux_o[11]),
        .O(res2_carry_i_1__1_n_0));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_1__2
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[30]),
        .I2(Imm_in_EX[30]),
        .I3(Rs1_in_EX[30]),
        .I4(Rs1_in_EX[31]),
        .I5(mux_o[15]),
        .O(res2_carry_i_1__2_n_0));
  LUT6 #(
    .INIT(64'h2F022F022F2F0202)) 
    res2_carry_i_2
       (.I0(mux_o[2]),
        .I1(Rs1_in_EX[4]),
        .I2(Rs1_in_EX[5]),
        .I3(Imm_in_EX[5]),
        .I4(Rs2_in_EX[5]),
        .I5(ALUSrc_B_in_EX),
        .O(res2_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_2__0
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[12]),
        .I2(Imm_in_EX[12]),
        .I3(Rs1_in_EX[12]),
        .I4(Rs1_in_EX[13]),
        .I5(mux_o[6]),
        .O(res2_carry_i_2__0_n_0));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_2__1
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[20]),
        .I2(Imm_in_EX[20]),
        .I3(Rs1_in_EX[20]),
        .I4(Rs1_in_EX[21]),
        .I5(mux_o[10]),
        .O(res2_carry_i_2__1_n_0));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_2__2
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[28]),
        .I2(Imm_in_EX[28]),
        .I3(Rs1_in_EX[28]),
        .I4(Rs1_in_EX[29]),
        .I5(mux_o[14]),
        .O(res2_carry_i_2__2_n_0));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_3
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[2]),
        .I2(Imm_in_EX[2]),
        .I3(Rs1_in_EX[2]),
        .I4(Rs1_in_EX[3]),
        .I5(mux_o[1]),
        .O(res2_carry_i_3_n_0));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_3__0
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[10]),
        .I2(Imm_in_EX[10]),
        .I3(Rs1_in_EX[10]),
        .I4(Rs1_in_EX[11]),
        .I5(mux_o[5]),
        .O(res2_carry_i_3__0_n_0));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_3__1
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[18]),
        .I2(Imm_in_EX[18]),
        .I3(Rs1_in_EX[18]),
        .I4(Rs1_in_EX[19]),
        .I5(mux_o[9]),
        .O(res2_carry_i_3__1_n_0));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_3__2
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[26]),
        .I2(Imm_in_EX[26]),
        .I3(Rs1_in_EX[26]),
        .I4(Rs1_in_EX[27]),
        .I5(mux_o[13]),
        .O(res2_carry_i_3__2_n_0));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_4
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[0]),
        .I2(Imm_in_EX[0]),
        .I3(Rs1_in_EX[0]),
        .I4(Rs1_in_EX[1]),
        .I5(mux_o[0]),
        .O(res2_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_4__0
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[8]),
        .I2(Imm_in_EX[8]),
        .I3(Rs1_in_EX[8]),
        .I4(Rs1_in_EX[9]),
        .I5(mux_o[4]),
        .O(res2_carry_i_4__0_n_0));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_4__1
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[16]),
        .I2(Imm_in_EX[16]),
        .I3(Rs1_in_EX[16]),
        .I4(Rs1_in_EX[17]),
        .I5(mux_o[8]),
        .O(res2_carry_i_4__1_n_0));
  LUT6 #(
    .INIT(64'h00E4FFFF000000E4)) 
    res2_carry_i_4__2
       (.I0(ALUSrc_B_in_EX),
        .I1(Rs2_in_EX[24]),
        .I2(Imm_in_EX[24]),
        .I3(Rs1_in_EX[24]),
        .I4(Rs1_in_EX[25]),
        .I5(mux_o[12]),
        .O(res2_carry_i_4__2_n_0));
  LUT5 #(
    .INIT(32'hAC530000)) 
    res2_carry_i_5
       (.I0(Imm_in_EX[6]),
        .I1(Rs2_in_EX[6]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[6]),
        .I4(res2_carry_i_9_n_0),
        .O(res2_carry_i_5_n_0));
  LUT5 #(
    .INIT(32'hAC530000)) 
    res2_carry_i_5__0
       (.I0(Imm_in_EX[14]),
        .I1(Rs2_in_EX[14]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[14]),
        .I4(res2_carry_i_9__0_n_0),
        .O(res2_carry_i_5__0_n_0));
  LUT5 #(
    .INIT(32'hAC530000)) 
    res2_carry_i_5__1
       (.I0(Imm_in_EX[22]),
        .I1(Rs2_in_EX[22]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[22]),
        .I4(res2_carry_i_9__1_n_0),
        .O(res2_carry_i_5__1_n_0));
  LUT5 #(
    .INIT(32'hAC530000)) 
    res2_carry_i_5__2
       (.I0(Imm_in_EX[30]),
        .I1(Rs2_in_EX[30]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[30]),
        .I4(res2_carry_i_9__2_n_0),
        .O(res2_carry_i_5__2_n_0));
  LUT6 #(
    .INIT(64'h9090990009090099)) 
    res2_carry_i_6
       (.I0(mux_o[2]),
        .I1(Rs1_in_EX[4]),
        .I2(Imm_in_EX[5]),
        .I3(Rs2_in_EX[5]),
        .I4(ALUSrc_B_in_EX),
        .I5(Rs1_in_EX[5]),
        .O(res2_carry_i_6_n_0));
  LUT5 #(
    .INIT(32'hAC530000)) 
    res2_carry_i_6__0
       (.I0(Imm_in_EX[12]),
        .I1(Rs2_in_EX[12]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[12]),
        .I4(res2_carry_i_10_n_0),
        .O(res2_carry_i_6__0_n_0));
  LUT5 #(
    .INIT(32'hAC530000)) 
    res2_carry_i_6__1
       (.I0(Imm_in_EX[20]),
        .I1(Rs2_in_EX[20]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[20]),
        .I4(res2_carry_i_10__0_n_0),
        .O(res2_carry_i_6__1_n_0));
  LUT5 #(
    .INIT(32'hAC530000)) 
    res2_carry_i_6__2
       (.I0(Imm_in_EX[28]),
        .I1(Rs2_in_EX[28]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[28]),
        .I4(res2_carry_i_10__1_n_0),
        .O(res2_carry_i_6__2_n_0));
  LUT6 #(
    .INIT(64'hAC5300000000AC53)) 
    res2_carry_i_7
       (.I0(Imm_in_EX[2]),
        .I1(Rs2_in_EX[2]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[2]),
        .I4(mux_o[1]),
        .I5(Rs1_in_EX[3]),
        .O(res2_carry_i_7_n_0));
  LUT5 #(
    .INIT(32'hAC530000)) 
    res2_carry_i_7__0
       (.I0(Imm_in_EX[10]),
        .I1(Rs2_in_EX[10]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[10]),
        .I4(res2_carry_i_11_n_0),
        .O(res2_carry_i_7__0_n_0));
  LUT5 #(
    .INIT(32'hAC530000)) 
    res2_carry_i_7__1
       (.I0(Imm_in_EX[18]),
        .I1(Rs2_in_EX[18]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[18]),
        .I4(res2_carry_i_11__0_n_0),
        .O(res2_carry_i_7__1_n_0));
  LUT5 #(
    .INIT(32'hAC530000)) 
    res2_carry_i_7__2
       (.I0(Imm_in_EX[26]),
        .I1(Rs2_in_EX[26]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[26]),
        .I4(res2_carry_i_11__1_n_0),
        .O(res2_carry_i_7__2_n_0));
  LUT5 #(
    .INIT(32'hAC530000)) 
    res2_carry_i_8
       (.I0(Imm_in_EX[8]),
        .I1(Rs2_in_EX[8]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[8]),
        .I4(res2_carry_i_12_n_0),
        .O(res2_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hAC530000)) 
    res2_carry_i_8__0
       (.I0(Imm_in_EX[16]),
        .I1(Rs2_in_EX[16]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[16]),
        .I4(res2_carry_i_12__0_n_0),
        .O(res2_carry_i_8__0_n_0));
  LUT5 #(
    .INIT(32'hAC530000)) 
    res2_carry_i_8__1
       (.I0(Imm_in_EX[24]),
        .I1(Rs2_in_EX[24]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[24]),
        .I4(res2_carry_i_12__1_n_0),
        .O(res2_carry_i_8__1_n_0));
  LUT6 #(
    .INIT(64'hAC5300000000AC53)) 
    res2_carry_i_8__2
       (.I0(Imm_in_EX[1]),
        .I1(Rs2_in_EX[1]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[1]),
        .I4(zero_out_EX_0),
        .I5(Rs1_in_EX[0]),
        .O(res2_carry_i_8__2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'hA965)) 
    res2_carry_i_9
       (.I0(Rs1_in_EX[7]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[7]),
        .I3(Imm_in_EX[7]),
        .O(res2_carry_i_9_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hA965)) 
    res2_carry_i_9__0
       (.I0(Rs1_in_EX[15]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[15]),
        .I3(Imm_in_EX[15]),
        .O(res2_carry_i_9__0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hA965)) 
    res2_carry_i_9__1
       (.I0(Rs1_in_EX[23]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[23]),
        .I3(Imm_in_EX[23]),
        .O(res2_carry_i_9__1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hA965)) 
    res2_carry_i_9__2
       (.I0(Rs1_in_EX[31]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[31]),
        .I3(Imm_in_EX[31]),
        .O(res2_carry_i_9__2_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    zero_out_EX_INST_0
       (.I0(zero_out_EX_INST_0_i_1_n_0),
        .I1(zero_out_EX_INST_0_i_2_n_0),
        .I2(zero_out_EX_INST_0_i_3_n_0),
        .I3(zero_out_EX_INST_0_i_4_n_0),
        .I4(zero_out_EX_INST_0_i_5_n_0),
        .I5(zero_out_EX_INST_0_i_6_n_0),
        .O(zero_out_EX));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    zero_out_EX_INST_0_i_1
       (.I0(zero_out_EX_INST_0_i_7_n_0),
        .I1(zero_out_EX_INST_0_i_8_n_0),
        .I2(ALU_out_EX[17]),
        .I3(ALU_out_EX[16]),
        .I4(ALU_out_EX[19]),
        .I5(ALU_out_EX[18]),
        .O(zero_out_EX_INST_0_i_1_n_0));
  LUT6 #(
    .INIT(64'h30883088308830BB)) 
    zero_out_EX_INST_0_i_10
       (.I0(data4[21]),
        .I1(ALU_control_in_EX[1]),
        .I2(data6[1]),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o[10]),
        .I5(Rs1_in_EX[21]),
        .O(zero_out_EX_INST_0_i_10_n_0));
  LUT6 #(
    .INIT(64'h30883088308830BB)) 
    zero_out_EX_INST_0_i_11
       (.I0(data4[20]),
        .I1(ALU_control_in_EX[1]),
        .I2(data6[0]),
        .I3(ALU_control_in_EX[0]),
        .I4(ALUSrc_B_in_EX_28[0]),
        .I5(Rs1_in_EX[20]),
        .O(zero_out_EX_INST_0_i_11_n_0));
  LUT6 #(
    .INIT(64'h30883088308830BB)) 
    zero_out_EX_INST_0_i_12
       (.I0(data4[23]),
        .I1(ALU_control_in_EX[1]),
        .I2(data6[3]),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o[11]),
        .I5(Rs1_in_EX[23]),
        .O(zero_out_EX_INST_0_i_12_n_0));
  LUT6 #(
    .INIT(64'h30883088308830BB)) 
    zero_out_EX_INST_0_i_13
       (.I0(data4[22]),
        .I1(ALU_control_in_EX[1]),
        .I2(data6[2]),
        .I3(ALU_control_in_EX[0]),
        .I4(ALUSrc_B_in_EX_28[1]),
        .I5(Rs1_in_EX[22]),
        .O(zero_out_EX_INST_0_i_13_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    zero_out_EX_INST_0_i_2
       (.I0(zero_out_EX_INST_0_i_9_n_0),
        .I1(ALU_out_EX[25]),
        .I2(ALU_out_EX[24]),
        .I3(ALU_out_EX[27]),
        .I4(ALU_out_EX[26]),
        .O(zero_out_EX_INST_0_i_2_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    zero_out_EX_INST_0_i_3
       (.I0(ALU_out_EX[6]),
        .I1(ALU_out_EX[7]),
        .I2(ALU_out_EX[4]),
        .I3(ALU_out_EX[5]),
        .O(zero_out_EX_INST_0_i_3_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    zero_out_EX_INST_0_i_4
       (.I0(ALU_out_EX[2]),
        .I1(ALU_out_EX[3]),
        .I2(ALU_out_EX[0]),
        .I3(ALU_out_EX[1]),
        .O(zero_out_EX_INST_0_i_4_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    zero_out_EX_INST_0_i_5
       (.I0(ALU_out_EX[14]),
        .I1(ALU_out_EX[15]),
        .I2(ALU_out_EX[12]),
        .I3(ALU_out_EX[13]),
        .O(zero_out_EX_INST_0_i_5_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    zero_out_EX_INST_0_i_6
       (.I0(ALU_out_EX[10]),
        .I1(ALU_out_EX[11]),
        .I2(ALU_out_EX[8]),
        .I3(ALU_out_EX[9]),
        .O(zero_out_EX_INST_0_i_6_n_0));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    zero_out_EX_INST_0_i_7
       (.I0(\Imm_in_EX[0]_10 ),
        .I1(zero_out_EX_INST_0_i_10_n_0),
        .I2(\Imm_in_EX[0]_11 ),
        .I3(ALU_control_in_EX[2]),
        .I4(zero_out_EX_INST_0_i_11_n_0),
        .O(zero_out_EX_INST_0_i_7_n_0));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    zero_out_EX_INST_0_i_8
       (.I0(\Imm_in_EX[0]_8 ),
        .I1(zero_out_EX_INST_0_i_12_n_0),
        .I2(\Imm_in_EX[0]_9 ),
        .I3(ALU_control_in_EX[2]),
        .I4(zero_out_EX_INST_0_i_13_n_0),
        .O(zero_out_EX_INST_0_i_8_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    zero_out_EX_INST_0_i_9
       (.I0(ALU_out_EX[31]),
        .I1(ALU_out_EX[30]),
        .I2(ALU_out_EX[28]),
        .I3(ALU_out_EX[29]),
        .O(zero_out_EX_INST_0_i_9_n_0));
endmodule

(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module Pipeline_Ex
   (ALUSrc_B_in_EX,
    zero_out_EX,
    ALU_control_in_EX,
    ALU_out_EX,
    Imm_in_EX,
    PC4_out_EX,
    PC_in_EX,
    PC_out_EX,
    Rs1_in_EX,
    Rs2_in_EX,
    Rs2_out_EX);
  input ALUSrc_B_in_EX;
  output zero_out_EX;
  input [2:0]ALU_control_in_EX;
  output [31:0]ALU_out_EX;
  input [31:0]Imm_in_EX;
  output [31:0]PC4_out_EX;
  input [31:0]PC_in_EX;
  output [31:0]PC_out_EX;
  input [31:0]Rs1_in_EX;
  input [31:0]Rs2_in_EX;
  output [31:0]Rs2_out_EX;

  wire ALUSrc_B_in_EX;
  wire [2:0]ALU_control_in_EX;
  wire [31:0]ALU_out_EX;
  wire \ALU_out_EX[0]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[0]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[0]_INST_0_i_4_n_0 ;
  wire \ALU_out_EX[0]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[10]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[10]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[10]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[10]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[11]_INST_0_i_10_n_0 ;
  wire \ALU_out_EX[11]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[11]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[11]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[11]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[11]_INST_0_i_5_n_1 ;
  wire \ALU_out_EX[11]_INST_0_i_5_n_2 ;
  wire \ALU_out_EX[11]_INST_0_i_5_n_3 ;
  wire \ALU_out_EX[11]_INST_0_i_6_n_0 ;
  wire \ALU_out_EX[11]_INST_0_i_7_n_0 ;
  wire \ALU_out_EX[11]_INST_0_i_8_n_0 ;
  wire \ALU_out_EX[11]_INST_0_i_9_n_0 ;
  wire \ALU_out_EX[12]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[12]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[12]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[12]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[13]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[13]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[13]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[13]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[14]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[14]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[14]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[14]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[15]_INST_0_i_10_n_0 ;
  wire \ALU_out_EX[15]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[15]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[15]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[15]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[15]_INST_0_i_5_n_1 ;
  wire \ALU_out_EX[15]_INST_0_i_5_n_2 ;
  wire \ALU_out_EX[15]_INST_0_i_5_n_3 ;
  wire \ALU_out_EX[15]_INST_0_i_6_n_0 ;
  wire \ALU_out_EX[15]_INST_0_i_7_n_0 ;
  wire \ALU_out_EX[15]_INST_0_i_8_n_0 ;
  wire \ALU_out_EX[15]_INST_0_i_9_n_0 ;
  wire \ALU_out_EX[16]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[16]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[16]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[16]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[16]_INST_0_i_6_n_0 ;
  wire \ALU_out_EX[17]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[17]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[17]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[17]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[17]_INST_0_i_6_n_0 ;
  wire \ALU_out_EX[18]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[18]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[18]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[18]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[18]_INST_0_i_6_n_0 ;
  wire \ALU_out_EX[19]_INST_0_i_10_n_0 ;
  wire \ALU_out_EX[19]_INST_0_i_11_n_0 ;
  wire \ALU_out_EX[19]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[19]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[19]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[19]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[19]_INST_0_i_5_n_1 ;
  wire \ALU_out_EX[19]_INST_0_i_5_n_2 ;
  wire \ALU_out_EX[19]_INST_0_i_5_n_3 ;
  wire \ALU_out_EX[19]_INST_0_i_6_n_0 ;
  wire \ALU_out_EX[19]_INST_0_i_7_n_0 ;
  wire \ALU_out_EX[19]_INST_0_i_8_n_0 ;
  wire \ALU_out_EX[19]_INST_0_i_9_n_0 ;
  wire \ALU_out_EX[1]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[1]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[1]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[1]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[20]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[20]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[20]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[20]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[21]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[21]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[21]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[21]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[22]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[22]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[22]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[22]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[23]_INST_0_i_10_n_0 ;
  wire \ALU_out_EX[23]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[23]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[23]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[23]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[23]_INST_0_i_5_n_1 ;
  wire \ALU_out_EX[23]_INST_0_i_5_n_2 ;
  wire \ALU_out_EX[23]_INST_0_i_5_n_3 ;
  wire \ALU_out_EX[23]_INST_0_i_6_n_0 ;
  wire \ALU_out_EX[23]_INST_0_i_7_n_0 ;
  wire \ALU_out_EX[23]_INST_0_i_8_n_0 ;
  wire \ALU_out_EX[23]_INST_0_i_9_n_0 ;
  wire \ALU_out_EX[24]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[24]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[24]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[24]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[25]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[25]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[25]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[25]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[26]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[26]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[26]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[26]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[27]_INST_0_i_10_n_0 ;
  wire \ALU_out_EX[27]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[27]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[27]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[27]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[27]_INST_0_i_5_n_1 ;
  wire \ALU_out_EX[27]_INST_0_i_5_n_2 ;
  wire \ALU_out_EX[27]_INST_0_i_5_n_3 ;
  wire \ALU_out_EX[27]_INST_0_i_6_n_0 ;
  wire \ALU_out_EX[27]_INST_0_i_7_n_0 ;
  wire \ALU_out_EX[27]_INST_0_i_8_n_0 ;
  wire \ALU_out_EX[27]_INST_0_i_9_n_0 ;
  wire \ALU_out_EX[28]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[28]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[28]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[29]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[29]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[29]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[2]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[2]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[2]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[2]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[30]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[30]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[30]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[31]_INST_0_i_10_n_0 ;
  wire \ALU_out_EX[31]_INST_0_i_11_n_0 ;
  wire \ALU_out_EX[31]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[31]_INST_0_i_3_n_1 ;
  wire \ALU_out_EX[31]_INST_0_i_3_n_2 ;
  wire \ALU_out_EX[31]_INST_0_i_3_n_3 ;
  wire \ALU_out_EX[31]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[31]_INST_0_i_7_n_0 ;
  wire \ALU_out_EX[31]_INST_0_i_8_n_0 ;
  wire \ALU_out_EX[31]_INST_0_i_9_n_0 ;
  wire \ALU_out_EX[3]_INST_0_i_10_n_0 ;
  wire \ALU_out_EX[3]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[3]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[3]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[3]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[3]_INST_0_i_5_n_1 ;
  wire \ALU_out_EX[3]_INST_0_i_5_n_2 ;
  wire \ALU_out_EX[3]_INST_0_i_5_n_3 ;
  wire \ALU_out_EX[3]_INST_0_i_6_n_0 ;
  wire \ALU_out_EX[3]_INST_0_i_7_n_0 ;
  wire \ALU_out_EX[3]_INST_0_i_8_n_0 ;
  wire \ALU_out_EX[3]_INST_0_i_9_n_0 ;
  wire \ALU_out_EX[4]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[4]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[4]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[4]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[5]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[5]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[5]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[5]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[6]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[6]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[6]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[6]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[7]_INST_0_i_10_n_0 ;
  wire \ALU_out_EX[7]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[7]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[7]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[7]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[7]_INST_0_i_5_n_1 ;
  wire \ALU_out_EX[7]_INST_0_i_5_n_2 ;
  wire \ALU_out_EX[7]_INST_0_i_5_n_3 ;
  wire \ALU_out_EX[7]_INST_0_i_6_n_0 ;
  wire \ALU_out_EX[7]_INST_0_i_7_n_0 ;
  wire \ALU_out_EX[7]_INST_0_i_8_n_0 ;
  wire \ALU_out_EX[7]_INST_0_i_9_n_0 ;
  wire \ALU_out_EX[8]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[8]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[8]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[8]_INST_0_i_5_n_0 ;
  wire \ALU_out_EX[9]_INST_0_i_1_n_0 ;
  wire \ALU_out_EX[9]_INST_0_i_2_n_0 ;
  wire \ALU_out_EX[9]_INST_0_i_3_n_0 ;
  wire \ALU_out_EX[9]_INST_0_i_5_n_0 ;
  wire [31:0]Imm_in_EX;
  wire [31:0]\^PC4_out_EX ;
  wire [31:0]PC_in_EX;
  wire [31:0]PC_out_EX;
  wire [31:0]Rs1_in_EX;
  wire [31:0]Rs2_in_EX;
  wire [31:0]data2;
  wire [23:20]data6;
  wire [0:0]mux_o;
  wire [31:1]mux_o__0;
  wire zero_out_EX;
  wire [3:3]\NLW_ALU_out_EX[31]_INST_0_i_3_CO_UNCONNECTED ;

  assign PC4_out_EX[31:1] = \^PC4_out_EX [31:1];
  assign PC4_out_EX[0] = PC_in_EX[0];
  assign Rs2_out_EX[31:0] = Rs2_in_EX;
  LUT5 #(
    .INIT(32'hA0C0A0CF)) 
    \ALU_out_EX[0]_INST_0_i_2 
       (.I0(\ALU_out_EX[1]_INST_0_i_3_n_0 ),
        .I1(\ALU_out_EX[0]_INST_0_i_4_n_0 ),
        .I2(ALU_control_in_EX[0]),
        .I3(mux_o),
        .I4(Rs1_in_EX[0]),
        .O(\ALU_out_EX[0]_INST_0_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[0]_INST_0_i_3 
       (.I0(data2[0]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[0]),
        .I4(mux_o),
        .O(\ALU_out_EX[0]_INST_0_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[0]_INST_0_i_4 
       (.I0(\ALU_out_EX[6]_INST_0_i_5_n_0 ),
        .I1(\ALU_out_EX[2]_INST_0_i_5_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[4]_INST_0_i_5_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[0]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[0]_INST_0_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[0]_INST_0_i_5 
       (.I0(Rs1_in_EX[24]),
        .I1(Rs1_in_EX[8]),
        .I2(mux_o__0[3]),
        .I3(Rs1_in_EX[16]),
        .I4(mux_o__0[4]),
        .I5(Rs1_in_EX[0]),
        .O(\ALU_out_EX[0]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[10]_INST_0_i_1 
       (.I0(\ALU_out_EX[11]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[10]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[10]),
        .I5(Rs1_in_EX[10]),
        .O(\ALU_out_EX[10]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[10]_INST_0_i_2 
       (.I0(data2[10]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[10]),
        .I4(mux_o__0[10]),
        .O(\ALU_out_EX[10]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[10]_INST_0_i_3 
       (.I0(\ALU_out_EX[16]_INST_0_i_6_n_0 ),
        .I1(\ALU_out_EX[12]_INST_0_i_5_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[14]_INST_0_i_5_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[10]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[10]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[10]_INST_0_i_4 
       (.I0(Imm_in_EX[10]),
        .I1(Rs2_in_EX[10]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[10]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \ALU_out_EX[10]_INST_0_i_5 
       (.I0(Rs1_in_EX[18]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[26]),
        .I3(mux_o__0[4]),
        .I4(Rs1_in_EX[10]),
        .O(\ALU_out_EX[10]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[11]_INST_0_i_1 
       (.I0(\ALU_out_EX[12]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[11]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[11]),
        .I5(Rs1_in_EX[11]),
        .O(\ALU_out_EX[11]_INST_0_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[11]_INST_0_i_10 
       (.I0(Imm_in_EX[8]),
        .I1(Rs2_in_EX[8]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[8]),
        .O(\ALU_out_EX[11]_INST_0_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[11]_INST_0_i_2 
       (.I0(data2[11]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[11]),
        .I4(mux_o__0[11]),
        .O(\ALU_out_EX[11]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[11]_INST_0_i_3 
       (.I0(\ALU_out_EX[17]_INST_0_i_6_n_0 ),
        .I1(\ALU_out_EX[13]_INST_0_i_5_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[15]_INST_0_i_6_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[11]_INST_0_i_6_n_0 ),
        .O(\ALU_out_EX[11]_INST_0_i_3_n_0 ));
  CARRY4 \ALU_out_EX[11]_INST_0_i_5 
       (.CI(\ALU_out_EX[7]_INST_0_i_5_n_0 ),
        .CO({\ALU_out_EX[11]_INST_0_i_5_n_0 ,\ALU_out_EX[11]_INST_0_i_5_n_1 ,\ALU_out_EX[11]_INST_0_i_5_n_2 ,\ALU_out_EX[11]_INST_0_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI(Rs1_in_EX[11:8]),
        .O(data2[11:8]),
        .S({\ALU_out_EX[11]_INST_0_i_7_n_0 ,\ALU_out_EX[11]_INST_0_i_8_n_0 ,\ALU_out_EX[11]_INST_0_i_9_n_0 ,\ALU_out_EX[11]_INST_0_i_10_n_0 }));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \ALU_out_EX[11]_INST_0_i_6 
       (.I0(Rs1_in_EX[19]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[27]),
        .I3(mux_o__0[4]),
        .I4(Rs1_in_EX[11]),
        .O(\ALU_out_EX[11]_INST_0_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[11]_INST_0_i_7 
       (.I0(Imm_in_EX[11]),
        .I1(Rs2_in_EX[11]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[11]),
        .O(\ALU_out_EX[11]_INST_0_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[11]_INST_0_i_8 
       (.I0(Imm_in_EX[10]),
        .I1(Rs2_in_EX[10]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[10]),
        .O(\ALU_out_EX[11]_INST_0_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[11]_INST_0_i_9 
       (.I0(Imm_in_EX[9]),
        .I1(Rs2_in_EX[9]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[9]),
        .O(\ALU_out_EX[11]_INST_0_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[12]_INST_0_i_1 
       (.I0(\ALU_out_EX[13]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[12]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[12]),
        .I5(Rs1_in_EX[12]),
        .O(\ALU_out_EX[12]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[12]_INST_0_i_2 
       (.I0(data2[12]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[12]),
        .I4(mux_o__0[12]),
        .O(\ALU_out_EX[12]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[12]_INST_0_i_3 
       (.I0(\ALU_out_EX[18]_INST_0_i_6_n_0 ),
        .I1(\ALU_out_EX[14]_INST_0_i_5_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[16]_INST_0_i_6_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[12]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[12]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[12]_INST_0_i_4 
       (.I0(Imm_in_EX[12]),
        .I1(Rs2_in_EX[12]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[12]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \ALU_out_EX[12]_INST_0_i_5 
       (.I0(Rs1_in_EX[20]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[28]),
        .I3(mux_o__0[4]),
        .I4(Rs1_in_EX[12]),
        .O(\ALU_out_EX[12]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[13]_INST_0_i_1 
       (.I0(\ALU_out_EX[14]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[13]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[13]),
        .I5(Rs1_in_EX[13]),
        .O(\ALU_out_EX[13]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[13]_INST_0_i_2 
       (.I0(data2[13]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[13]),
        .I4(mux_o__0[13]),
        .O(\ALU_out_EX[13]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[13]_INST_0_i_3 
       (.I0(\ALU_out_EX[19]_INST_0_i_7_n_0 ),
        .I1(\ALU_out_EX[15]_INST_0_i_6_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[17]_INST_0_i_6_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[13]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[13]_INST_0_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \ALU_out_EX[13]_INST_0_i_5 
       (.I0(Rs1_in_EX[21]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[29]),
        .I3(mux_o__0[4]),
        .I4(Rs1_in_EX[13]),
        .O(\ALU_out_EX[13]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[14]_INST_0_i_1 
       (.I0(\ALU_out_EX[15]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[14]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[14]),
        .I5(Rs1_in_EX[14]),
        .O(\ALU_out_EX[14]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[14]_INST_0_i_2 
       (.I0(data2[14]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[14]),
        .I4(mux_o__0[14]),
        .O(\ALU_out_EX[14]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[14]_INST_0_i_3 
       (.I0(\ALU_out_EX[16]_INST_0_i_5_n_0 ),
        .I1(\ALU_out_EX[16]_INST_0_i_6_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[18]_INST_0_i_6_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[14]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[14]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[14]_INST_0_i_4 
       (.I0(Imm_in_EX[14]),
        .I1(Rs2_in_EX[14]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[14]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \ALU_out_EX[14]_INST_0_i_5 
       (.I0(Rs1_in_EX[22]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[30]),
        .I3(mux_o__0[4]),
        .I4(Rs1_in_EX[14]),
        .O(\ALU_out_EX[14]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[15]_INST_0_i_1 
       (.I0(\ALU_out_EX[16]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[15]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[15]),
        .I5(Rs1_in_EX[15]),
        .O(\ALU_out_EX[15]_INST_0_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[15]_INST_0_i_10 
       (.I0(Imm_in_EX[12]),
        .I1(Rs2_in_EX[12]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[12]),
        .O(\ALU_out_EX[15]_INST_0_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[15]_INST_0_i_2 
       (.I0(data2[15]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[15]),
        .I4(mux_o__0[15]),
        .O(\ALU_out_EX[15]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[15]_INST_0_i_3 
       (.I0(\ALU_out_EX[17]_INST_0_i_5_n_0 ),
        .I1(\ALU_out_EX[17]_INST_0_i_6_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[19]_INST_0_i_7_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[15]_INST_0_i_6_n_0 ),
        .O(\ALU_out_EX[15]_INST_0_i_3_n_0 ));
  CARRY4 \ALU_out_EX[15]_INST_0_i_5 
       (.CI(\ALU_out_EX[11]_INST_0_i_5_n_0 ),
        .CO({\ALU_out_EX[15]_INST_0_i_5_n_0 ,\ALU_out_EX[15]_INST_0_i_5_n_1 ,\ALU_out_EX[15]_INST_0_i_5_n_2 ,\ALU_out_EX[15]_INST_0_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI(Rs1_in_EX[15:12]),
        .O(data2[15:12]),
        .S({\ALU_out_EX[15]_INST_0_i_7_n_0 ,\ALU_out_EX[15]_INST_0_i_8_n_0 ,\ALU_out_EX[15]_INST_0_i_9_n_0 ,\ALU_out_EX[15]_INST_0_i_10_n_0 }));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \ALU_out_EX[15]_INST_0_i_6 
       (.I0(Rs1_in_EX[23]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[31]),
        .I3(mux_o__0[4]),
        .I4(Rs1_in_EX[15]),
        .O(\ALU_out_EX[15]_INST_0_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[15]_INST_0_i_7 
       (.I0(Imm_in_EX[15]),
        .I1(Rs2_in_EX[15]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[15]),
        .O(\ALU_out_EX[15]_INST_0_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[15]_INST_0_i_8 
       (.I0(Imm_in_EX[14]),
        .I1(Rs2_in_EX[14]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[14]),
        .O(\ALU_out_EX[15]_INST_0_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[15]_INST_0_i_9 
       (.I0(Imm_in_EX[13]),
        .I1(Rs2_in_EX[13]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[13]),
        .O(\ALU_out_EX[15]_INST_0_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[16]_INST_0_i_1 
       (.I0(\ALU_out_EX[17]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[16]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[16]),
        .I5(Rs1_in_EX[16]),
        .O(\ALU_out_EX[16]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[16]_INST_0_i_2 
       (.I0(data2[16]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[16]),
        .I4(mux_o__0[16]),
        .O(\ALU_out_EX[16]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[16]_INST_0_i_3 
       (.I0(\ALU_out_EX[18]_INST_0_i_5_n_0 ),
        .I1(\ALU_out_EX[18]_INST_0_i_6_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[16]_INST_0_i_5_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[16]_INST_0_i_6_n_0 ),
        .O(\ALU_out_EX[16]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[16]_INST_0_i_4 
       (.I0(Imm_in_EX[16]),
        .I1(Rs2_in_EX[16]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[16]));
  LUT6 #(
    .INIT(64'h000000B8B800B8B8)) 
    \ALU_out_EX[16]_INST_0_i_5 
       (.I0(Rs1_in_EX[28]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[20]),
        .I3(ALUSrc_B_in_EX),
        .I4(Rs2_in_EX[4]),
        .I5(Imm_in_EX[4]),
        .O(\ALU_out_EX[16]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h000000B8B800B8B8)) 
    \ALU_out_EX[16]_INST_0_i_6 
       (.I0(Rs1_in_EX[24]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[16]),
        .I3(ALUSrc_B_in_EX),
        .I4(Rs2_in_EX[4]),
        .I5(Imm_in_EX[4]),
        .O(\ALU_out_EX[16]_INST_0_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[17]_INST_0_i_1 
       (.I0(\ALU_out_EX[18]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[17]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[17]),
        .I5(Rs1_in_EX[17]),
        .O(\ALU_out_EX[17]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[17]_INST_0_i_2 
       (.I0(data2[17]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[17]),
        .I4(mux_o__0[17]),
        .O(\ALU_out_EX[17]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[17]_INST_0_i_3 
       (.I0(\ALU_out_EX[19]_INST_0_i_6_n_0 ),
        .I1(\ALU_out_EX[19]_INST_0_i_7_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[17]_INST_0_i_5_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[17]_INST_0_i_6_n_0 ),
        .O(\ALU_out_EX[17]_INST_0_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h000000B8B800B8B8)) 
    \ALU_out_EX[17]_INST_0_i_5 
       (.I0(Rs1_in_EX[29]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[21]),
        .I3(ALUSrc_B_in_EX),
        .I4(Rs2_in_EX[4]),
        .I5(Imm_in_EX[4]),
        .O(\ALU_out_EX[17]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h000000B8B800B8B8)) 
    \ALU_out_EX[17]_INST_0_i_6 
       (.I0(Rs1_in_EX[25]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[17]),
        .I3(ALUSrc_B_in_EX),
        .I4(Rs2_in_EX[4]),
        .I5(Imm_in_EX[4]),
        .O(\ALU_out_EX[17]_INST_0_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[18]_INST_0_i_1 
       (.I0(\ALU_out_EX[19]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[18]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[18]),
        .I5(Rs1_in_EX[18]),
        .O(\ALU_out_EX[18]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[18]_INST_0_i_2 
       (.I0(data2[18]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[18]),
        .I4(mux_o__0[18]),
        .O(\ALU_out_EX[18]_INST_0_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \ALU_out_EX[18]_INST_0_i_3 
       (.I0(\ALU_out_EX[20]_INST_0_i_5_n_0 ),
        .I1(mux_o__0[1]),
        .I2(\ALU_out_EX[18]_INST_0_i_5_n_0 ),
        .I3(mux_o__0[2]),
        .I4(\ALU_out_EX[18]_INST_0_i_6_n_0 ),
        .O(\ALU_out_EX[18]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[18]_INST_0_i_4 
       (.I0(Imm_in_EX[18]),
        .I1(Rs2_in_EX[18]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[18]));
  LUT6 #(
    .INIT(64'h000000B8B800B8B8)) 
    \ALU_out_EX[18]_INST_0_i_5 
       (.I0(Rs1_in_EX[30]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[22]),
        .I3(ALUSrc_B_in_EX),
        .I4(Rs2_in_EX[4]),
        .I5(Imm_in_EX[4]),
        .O(\ALU_out_EX[18]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h000000B8B800B8B8)) 
    \ALU_out_EX[18]_INST_0_i_6 
       (.I0(Rs1_in_EX[26]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[18]),
        .I3(ALUSrc_B_in_EX),
        .I4(Rs2_in_EX[4]),
        .I5(Imm_in_EX[4]),
        .O(\ALU_out_EX[18]_INST_0_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[19]_INST_0_i_1 
       (.I0(\ALU_out_EX[20]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[19]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[19]),
        .I5(Rs1_in_EX[19]),
        .O(\ALU_out_EX[19]_INST_0_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[19]_INST_0_i_10 
       (.I0(Imm_in_EX[17]),
        .I1(Rs2_in_EX[17]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[17]),
        .O(\ALU_out_EX[19]_INST_0_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[19]_INST_0_i_11 
       (.I0(Imm_in_EX[16]),
        .I1(Rs2_in_EX[16]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[16]),
        .O(\ALU_out_EX[19]_INST_0_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[19]_INST_0_i_2 
       (.I0(data2[19]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[19]),
        .I4(mux_o__0[19]),
        .O(\ALU_out_EX[19]_INST_0_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \ALU_out_EX[19]_INST_0_i_3 
       (.I0(\ALU_out_EX[21]_INST_0_i_5_n_0 ),
        .I1(mux_o__0[1]),
        .I2(\ALU_out_EX[19]_INST_0_i_6_n_0 ),
        .I3(mux_o__0[2]),
        .I4(\ALU_out_EX[19]_INST_0_i_7_n_0 ),
        .O(\ALU_out_EX[19]_INST_0_i_3_n_0 ));
  CARRY4 \ALU_out_EX[19]_INST_0_i_5 
       (.CI(\ALU_out_EX[15]_INST_0_i_5_n_0 ),
        .CO({\ALU_out_EX[19]_INST_0_i_5_n_0 ,\ALU_out_EX[19]_INST_0_i_5_n_1 ,\ALU_out_EX[19]_INST_0_i_5_n_2 ,\ALU_out_EX[19]_INST_0_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI(Rs1_in_EX[19:16]),
        .O(data2[19:16]),
        .S({\ALU_out_EX[19]_INST_0_i_8_n_0 ,\ALU_out_EX[19]_INST_0_i_9_n_0 ,\ALU_out_EX[19]_INST_0_i_10_n_0 ,\ALU_out_EX[19]_INST_0_i_11_n_0 }));
  LUT6 #(
    .INIT(64'h000000B8B800B8B8)) 
    \ALU_out_EX[19]_INST_0_i_6 
       (.I0(Rs1_in_EX[31]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[23]),
        .I3(ALUSrc_B_in_EX),
        .I4(Rs2_in_EX[4]),
        .I5(Imm_in_EX[4]),
        .O(\ALU_out_EX[19]_INST_0_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h000000B8B800B8B8)) 
    \ALU_out_EX[19]_INST_0_i_7 
       (.I0(Rs1_in_EX[27]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[19]),
        .I3(ALUSrc_B_in_EX),
        .I4(Rs2_in_EX[4]),
        .I5(Imm_in_EX[4]),
        .O(\ALU_out_EX[19]_INST_0_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[19]_INST_0_i_8 
       (.I0(Imm_in_EX[19]),
        .I1(Rs2_in_EX[19]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[19]),
        .O(\ALU_out_EX[19]_INST_0_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[19]_INST_0_i_9 
       (.I0(Imm_in_EX[18]),
        .I1(Rs2_in_EX[18]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[18]),
        .O(\ALU_out_EX[19]_INST_0_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[1]_INST_0_i_1 
       (.I0(\ALU_out_EX[2]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[1]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[1]),
        .I5(Rs1_in_EX[1]),
        .O(\ALU_out_EX[1]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[1]_INST_0_i_2 
       (.I0(data2[1]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[1]),
        .I4(mux_o__0[1]),
        .O(\ALU_out_EX[1]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[1]_INST_0_i_3 
       (.I0(\ALU_out_EX[7]_INST_0_i_6_n_0 ),
        .I1(\ALU_out_EX[3]_INST_0_i_6_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[5]_INST_0_i_5_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[1]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[1]_INST_0_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[1]_INST_0_i_5 
       (.I0(Rs1_in_EX[25]),
        .I1(Rs1_in_EX[9]),
        .I2(mux_o__0[3]),
        .I3(Rs1_in_EX[17]),
        .I4(mux_o__0[4]),
        .I5(Rs1_in_EX[1]),
        .O(\ALU_out_EX[1]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[20]_INST_0_i_1 
       (.I0(\ALU_out_EX[21]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[20]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[20]),
        .I5(Rs1_in_EX[20]),
        .O(\ALU_out_EX[20]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[20]_INST_0_i_2 
       (.I0(data2[20]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[20]),
        .I4(mux_o__0[20]),
        .O(\ALU_out_EX[20]_INST_0_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBBAF88A0)) 
    \ALU_out_EX[20]_INST_0_i_3 
       (.I0(\ALU_out_EX[22]_INST_0_i_5_n_0 ),
        .I1(Imm_in_EX[1]),
        .I2(Rs2_in_EX[1]),
        .I3(ALUSrc_B_in_EX),
        .I4(\ALU_out_EX[20]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[20]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[20]_INST_0_i_4 
       (.I0(Imm_in_EX[20]),
        .I1(Rs2_in_EX[20]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[20]));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \ALU_out_EX[20]_INST_0_i_5 
       (.I0(Rs1_in_EX[24]),
        .I1(mux_o__0[2]),
        .I2(Rs1_in_EX[28]),
        .I3(mux_o__0[3]),
        .I4(Rs1_in_EX[20]),
        .I5(mux_o__0[4]),
        .O(\ALU_out_EX[20]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[21]_INST_0_i_1 
       (.I0(\ALU_out_EX[22]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[21]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[21]),
        .I5(Rs1_in_EX[21]),
        .O(\ALU_out_EX[21]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[21]_INST_0_i_2 
       (.I0(data2[21]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[21]),
        .I4(mux_o__0[21]),
        .O(\ALU_out_EX[21]_INST_0_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBBAF88A0)) 
    \ALU_out_EX[21]_INST_0_i_3 
       (.I0(\ALU_out_EX[23]_INST_0_i_6_n_0 ),
        .I1(Imm_in_EX[1]),
        .I2(Rs2_in_EX[1]),
        .I3(ALUSrc_B_in_EX),
        .I4(\ALU_out_EX[21]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[21]_INST_0_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \ALU_out_EX[21]_INST_0_i_5 
       (.I0(Rs1_in_EX[25]),
        .I1(mux_o__0[2]),
        .I2(Rs1_in_EX[29]),
        .I3(mux_o__0[3]),
        .I4(Rs1_in_EX[21]),
        .I5(mux_o__0[4]),
        .O(\ALU_out_EX[21]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[22]_INST_0_i_1 
       (.I0(\ALU_out_EX[23]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[22]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[22]),
        .I5(Rs1_in_EX[22]),
        .O(\ALU_out_EX[22]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[22]_INST_0_i_2 
       (.I0(data2[22]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[22]),
        .I4(mux_o__0[22]),
        .O(\ALU_out_EX[22]_INST_0_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBBAF88A0)) 
    \ALU_out_EX[22]_INST_0_i_3 
       (.I0(\ALU_out_EX[24]_INST_0_i_5_n_0 ),
        .I1(Imm_in_EX[1]),
        .I2(Rs2_in_EX[1]),
        .I3(ALUSrc_B_in_EX),
        .I4(\ALU_out_EX[22]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[22]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[22]_INST_0_i_4 
       (.I0(Imm_in_EX[22]),
        .I1(Rs2_in_EX[22]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[22]));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \ALU_out_EX[22]_INST_0_i_5 
       (.I0(Rs1_in_EX[26]),
        .I1(mux_o__0[2]),
        .I2(Rs1_in_EX[30]),
        .I3(mux_o__0[3]),
        .I4(Rs1_in_EX[22]),
        .I5(mux_o__0[4]),
        .O(\ALU_out_EX[22]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[23]_INST_0_i_1 
       (.I0(\ALU_out_EX[24]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[23]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[23]),
        .I5(Rs1_in_EX[23]),
        .O(\ALU_out_EX[23]_INST_0_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[23]_INST_0_i_10 
       (.I0(Imm_in_EX[20]),
        .I1(Rs2_in_EX[20]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[20]),
        .O(\ALU_out_EX[23]_INST_0_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[23]_INST_0_i_2 
       (.I0(data2[23]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[23]),
        .I4(mux_o__0[23]),
        .O(\ALU_out_EX[23]_INST_0_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBBAF88A0)) 
    \ALU_out_EX[23]_INST_0_i_3 
       (.I0(\ALU_out_EX[25]_INST_0_i_5_n_0 ),
        .I1(Imm_in_EX[1]),
        .I2(Rs2_in_EX[1]),
        .I3(ALUSrc_B_in_EX),
        .I4(\ALU_out_EX[23]_INST_0_i_6_n_0 ),
        .O(\ALU_out_EX[23]_INST_0_i_3_n_0 ));
  CARRY4 \ALU_out_EX[23]_INST_0_i_5 
       (.CI(\ALU_out_EX[19]_INST_0_i_5_n_0 ),
        .CO({\ALU_out_EX[23]_INST_0_i_5_n_0 ,\ALU_out_EX[23]_INST_0_i_5_n_1 ,\ALU_out_EX[23]_INST_0_i_5_n_2 ,\ALU_out_EX[23]_INST_0_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI(Rs1_in_EX[23:20]),
        .O(data2[23:20]),
        .S({\ALU_out_EX[23]_INST_0_i_7_n_0 ,\ALU_out_EX[23]_INST_0_i_8_n_0 ,\ALU_out_EX[23]_INST_0_i_9_n_0 ,\ALU_out_EX[23]_INST_0_i_10_n_0 }));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \ALU_out_EX[23]_INST_0_i_6 
       (.I0(Rs1_in_EX[27]),
        .I1(mux_o__0[2]),
        .I2(Rs1_in_EX[31]),
        .I3(mux_o__0[3]),
        .I4(Rs1_in_EX[23]),
        .I5(mux_o__0[4]),
        .O(\ALU_out_EX[23]_INST_0_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[23]_INST_0_i_7 
       (.I0(Imm_in_EX[23]),
        .I1(Rs2_in_EX[23]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[23]),
        .O(\ALU_out_EX[23]_INST_0_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[23]_INST_0_i_8 
       (.I0(Imm_in_EX[22]),
        .I1(Rs2_in_EX[22]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[22]),
        .O(\ALU_out_EX[23]_INST_0_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[23]_INST_0_i_9 
       (.I0(Imm_in_EX[21]),
        .I1(Rs2_in_EX[21]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[21]),
        .O(\ALU_out_EX[23]_INST_0_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[24]_INST_0_i_1 
       (.I0(\ALU_out_EX[25]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[24]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[24]),
        .I5(Rs1_in_EX[24]),
        .O(\ALU_out_EX[24]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[24]_INST_0_i_2 
       (.I0(data2[24]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[24]),
        .I4(mux_o__0[24]),
        .O(\ALU_out_EX[24]_INST_0_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBBAF88A0)) 
    \ALU_out_EX[24]_INST_0_i_3 
       (.I0(\ALU_out_EX[26]_INST_0_i_5_n_0 ),
        .I1(Imm_in_EX[1]),
        .I2(Rs2_in_EX[1]),
        .I3(ALUSrc_B_in_EX),
        .I4(\ALU_out_EX[24]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[24]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[24]_INST_0_i_4 
       (.I0(Imm_in_EX[24]),
        .I1(Rs2_in_EX[24]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[24]));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \ALU_out_EX[24]_INST_0_i_5 
       (.I0(Rs1_in_EX[28]),
        .I1(mux_o__0[2]),
        .I2(mux_o__0[4]),
        .I3(Rs1_in_EX[24]),
        .I4(mux_o__0[3]),
        .O(\ALU_out_EX[24]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[25]_INST_0_i_1 
       (.I0(\ALU_out_EX[26]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[25]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[25]),
        .I5(Rs1_in_EX[25]),
        .O(\ALU_out_EX[25]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[25]_INST_0_i_2 
       (.I0(data2[25]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[25]),
        .I4(mux_o__0[25]),
        .O(\ALU_out_EX[25]_INST_0_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBBAF88A0)) 
    \ALU_out_EX[25]_INST_0_i_3 
       (.I0(\ALU_out_EX[27]_INST_0_i_6_n_0 ),
        .I1(Imm_in_EX[1]),
        .I2(Rs2_in_EX[1]),
        .I3(ALUSrc_B_in_EX),
        .I4(\ALU_out_EX[25]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[25]_INST_0_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \ALU_out_EX[25]_INST_0_i_5 
       (.I0(Rs1_in_EX[29]),
        .I1(mux_o__0[2]),
        .I2(mux_o__0[4]),
        .I3(Rs1_in_EX[25]),
        .I4(mux_o__0[3]),
        .O(\ALU_out_EX[25]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[26]_INST_0_i_1 
       (.I0(\ALU_out_EX[27]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[26]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[26]),
        .I5(Rs1_in_EX[26]),
        .O(\ALU_out_EX[26]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[26]_INST_0_i_2 
       (.I0(data2[26]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[26]),
        .I4(mux_o__0[26]),
        .O(\ALU_out_EX[26]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0004FFFF00040000)) 
    \ALU_out_EX[26]_INST_0_i_3 
       (.I0(mux_o__0[3]),
        .I1(Rs1_in_EX[28]),
        .I2(mux_o__0[4]),
        .I3(mux_o__0[2]),
        .I4(mux_o__0[1]),
        .I5(\ALU_out_EX[26]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[26]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[26]_INST_0_i_4 
       (.I0(Imm_in_EX[26]),
        .I1(Rs2_in_EX[26]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[26]));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \ALU_out_EX[26]_INST_0_i_5 
       (.I0(Rs1_in_EX[30]),
        .I1(mux_o__0[2]),
        .I2(mux_o__0[4]),
        .I3(Rs1_in_EX[26]),
        .I4(mux_o__0[3]),
        .O(\ALU_out_EX[26]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[27]_INST_0_i_1 
       (.I0(\ALU_out_EX[28]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[27]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[27]),
        .I5(Rs1_in_EX[27]),
        .O(\ALU_out_EX[27]_INST_0_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[27]_INST_0_i_10 
       (.I0(Imm_in_EX[24]),
        .I1(Rs2_in_EX[24]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[24]),
        .O(\ALU_out_EX[27]_INST_0_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[27]_INST_0_i_2 
       (.I0(data2[27]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[27]),
        .I4(mux_o__0[27]),
        .O(\ALU_out_EX[27]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0004FFFF00040000)) 
    \ALU_out_EX[27]_INST_0_i_3 
       (.I0(mux_o__0[3]),
        .I1(Rs1_in_EX[29]),
        .I2(mux_o__0[4]),
        .I3(mux_o__0[2]),
        .I4(mux_o__0[1]),
        .I5(\ALU_out_EX[27]_INST_0_i_6_n_0 ),
        .O(\ALU_out_EX[27]_INST_0_i_3_n_0 ));
  CARRY4 \ALU_out_EX[27]_INST_0_i_5 
       (.CI(\ALU_out_EX[23]_INST_0_i_5_n_0 ),
        .CO({\ALU_out_EX[27]_INST_0_i_5_n_0 ,\ALU_out_EX[27]_INST_0_i_5_n_1 ,\ALU_out_EX[27]_INST_0_i_5_n_2 ,\ALU_out_EX[27]_INST_0_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI(Rs1_in_EX[27:24]),
        .O(data2[27:24]),
        .S({\ALU_out_EX[27]_INST_0_i_7_n_0 ,\ALU_out_EX[27]_INST_0_i_8_n_0 ,\ALU_out_EX[27]_INST_0_i_9_n_0 ,\ALU_out_EX[27]_INST_0_i_10_n_0 }));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \ALU_out_EX[27]_INST_0_i_6 
       (.I0(Rs1_in_EX[31]),
        .I1(mux_o__0[2]),
        .I2(mux_o__0[4]),
        .I3(Rs1_in_EX[27]),
        .I4(mux_o__0[3]),
        .O(\ALU_out_EX[27]_INST_0_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[27]_INST_0_i_7 
       (.I0(Imm_in_EX[27]),
        .I1(Rs2_in_EX[27]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[27]),
        .O(\ALU_out_EX[27]_INST_0_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[27]_INST_0_i_8 
       (.I0(Imm_in_EX[26]),
        .I1(Rs2_in_EX[26]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[26]),
        .O(\ALU_out_EX[27]_INST_0_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[27]_INST_0_i_9 
       (.I0(Imm_in_EX[25]),
        .I1(Rs2_in_EX[25]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[25]),
        .O(\ALU_out_EX[27]_INST_0_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[28]_INST_0_i_1 
       (.I0(\ALU_out_EX[29]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[28]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[28]),
        .I5(Rs1_in_EX[28]),
        .O(\ALU_out_EX[28]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[28]_INST_0_i_2 
       (.I0(data2[28]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[28]),
        .I4(mux_o__0[28]),
        .O(\ALU_out_EX[28]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000B08)) 
    \ALU_out_EX[28]_INST_0_i_3 
       (.I0(Rs1_in_EX[30]),
        .I1(mux_o__0[1]),
        .I2(mux_o__0[3]),
        .I3(Rs1_in_EX[28]),
        .I4(mux_o__0[4]),
        .I5(mux_o__0[2]),
        .O(\ALU_out_EX[28]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[28]_INST_0_i_4 
       (.I0(Imm_in_EX[28]),
        .I1(Rs2_in_EX[28]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[28]));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[29]_INST_0_i_1 
       (.I0(\ALU_out_EX[30]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[29]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[29]),
        .I5(Rs1_in_EX[29]),
        .O(\ALU_out_EX[29]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[29]_INST_0_i_2 
       (.I0(data2[29]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[29]),
        .I4(mux_o__0[29]),
        .O(\ALU_out_EX[29]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000B08)) 
    \ALU_out_EX[29]_INST_0_i_3 
       (.I0(Rs1_in_EX[31]),
        .I1(mux_o__0[1]),
        .I2(mux_o__0[3]),
        .I3(Rs1_in_EX[29]),
        .I4(mux_o__0[4]),
        .I5(mux_o__0[2]),
        .O(\ALU_out_EX[29]_INST_0_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[2]_INST_0_i_1 
       (.I0(\ALU_out_EX[3]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[2]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[2]),
        .I5(Rs1_in_EX[2]),
        .O(\ALU_out_EX[2]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[2]_INST_0_i_2 
       (.I0(data2[2]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[2]),
        .I4(mux_o__0[2]),
        .O(\ALU_out_EX[2]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[2]_INST_0_i_3 
       (.I0(\ALU_out_EX[8]_INST_0_i_5_n_0 ),
        .I1(\ALU_out_EX[4]_INST_0_i_5_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[6]_INST_0_i_5_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[2]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[2]_INST_0_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[2]_INST_0_i_4 
       (.I0(Imm_in_EX[2]),
        .I1(Rs2_in_EX[2]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[2]_INST_0_i_5 
       (.I0(Rs1_in_EX[26]),
        .I1(Rs1_in_EX[10]),
        .I2(mux_o__0[3]),
        .I3(Rs1_in_EX[18]),
        .I4(mux_o__0[4]),
        .I5(Rs1_in_EX[2]),
        .O(\ALU_out_EX[2]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[30]_INST_0_i_1 
       (.I0(\ALU_out_EX[31]_INST_0_i_5_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[30]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[30]),
        .I5(Rs1_in_EX[30]),
        .O(\ALU_out_EX[30]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[30]_INST_0_i_2 
       (.I0(data2[30]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[30]),
        .I4(mux_o__0[30]),
        .O(\ALU_out_EX[30]_INST_0_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000010)) 
    \ALU_out_EX[30]_INST_0_i_3 
       (.I0(mux_o__0[2]),
        .I1(mux_o__0[4]),
        .I2(Rs1_in_EX[30]),
        .I3(mux_o__0[3]),
        .I4(mux_o__0[1]),
        .O(\ALU_out_EX[30]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[30]_INST_0_i_4 
       (.I0(Imm_in_EX[30]),
        .I1(Rs2_in_EX[30]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[30]));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[31]_INST_0_i_1 
       (.I0(data2[31]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[31]),
        .I4(mux_o__0[31]),
        .O(\ALU_out_EX[31]_INST_0_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[31]_INST_0_i_10 
       (.I0(Imm_in_EX[29]),
        .I1(Rs2_in_EX[29]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[29]),
        .O(\ALU_out_EX[31]_INST_0_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[31]_INST_0_i_11 
       (.I0(Imm_in_EX[28]),
        .I1(Rs2_in_EX[28]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[28]),
        .O(\ALU_out_EX[31]_INST_0_i_11_n_0 ));
  CARRY4 \ALU_out_EX[31]_INST_0_i_3 
       (.CI(\ALU_out_EX[27]_INST_0_i_5_n_0 ),
        .CO({\NLW_ALU_out_EX[31]_INST_0_i_3_CO_UNCONNECTED [3],\ALU_out_EX[31]_INST_0_i_3_n_1 ,\ALU_out_EX[31]_INST_0_i_3_n_2 ,\ALU_out_EX[31]_INST_0_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,Rs1_in_EX[30:28]}),
        .O(data2[31:28]),
        .S({\ALU_out_EX[31]_INST_0_i_8_n_0 ,\ALU_out_EX[31]_INST_0_i_9_n_0 ,\ALU_out_EX[31]_INST_0_i_10_n_0 ,\ALU_out_EX[31]_INST_0_i_11_n_0 }));
  LUT5 #(
    .INIT(32'h00000010)) 
    \ALU_out_EX[31]_INST_0_i_5 
       (.I0(mux_o__0[2]),
        .I1(mux_o__0[4]),
        .I2(Rs1_in_EX[31]),
        .I3(mux_o__0[3]),
        .I4(mux_o__0[1]),
        .O(\ALU_out_EX[31]_INST_0_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hFEBA)) 
    \ALU_out_EX[31]_INST_0_i_7 
       (.I0(Rs1_in_EX[31]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[31]),
        .I3(Imm_in_EX[31]),
        .O(\ALU_out_EX[31]_INST_0_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[31]_INST_0_i_8 
       (.I0(Imm_in_EX[31]),
        .I1(Rs2_in_EX[31]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[31]),
        .O(\ALU_out_EX[31]_INST_0_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[31]_INST_0_i_9 
       (.I0(Imm_in_EX[30]),
        .I1(Rs2_in_EX[30]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[30]),
        .O(\ALU_out_EX[31]_INST_0_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[3]_INST_0_i_1 
       (.I0(\ALU_out_EX[4]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[3]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[3]),
        .I5(Rs1_in_EX[3]),
        .O(\ALU_out_EX[3]_INST_0_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h569A)) 
    \ALU_out_EX[3]_INST_0_i_10 
       (.I0(Rs1_in_EX[0]),
        .I1(ALUSrc_B_in_EX),
        .I2(Rs2_in_EX[0]),
        .I3(Imm_in_EX[0]),
        .O(\ALU_out_EX[3]_INST_0_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[3]_INST_0_i_2 
       (.I0(data2[3]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[3]),
        .I4(mux_o__0[3]),
        .O(\ALU_out_EX[3]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[3]_INST_0_i_3 
       (.I0(\ALU_out_EX[9]_INST_0_i_5_n_0 ),
        .I1(\ALU_out_EX[5]_INST_0_i_5_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[7]_INST_0_i_6_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[3]_INST_0_i_6_n_0 ),
        .O(\ALU_out_EX[3]_INST_0_i_3_n_0 ));
  CARRY4 \ALU_out_EX[3]_INST_0_i_5 
       (.CI(1'b0),
        .CO({\ALU_out_EX[3]_INST_0_i_5_n_0 ,\ALU_out_EX[3]_INST_0_i_5_n_1 ,\ALU_out_EX[3]_INST_0_i_5_n_2 ,\ALU_out_EX[3]_INST_0_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI(Rs1_in_EX[3:0]),
        .O(data2[3:0]),
        .S({\ALU_out_EX[3]_INST_0_i_7_n_0 ,\ALU_out_EX[3]_INST_0_i_8_n_0 ,\ALU_out_EX[3]_INST_0_i_9_n_0 ,\ALU_out_EX[3]_INST_0_i_10_n_0 }));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[3]_INST_0_i_6 
       (.I0(Rs1_in_EX[27]),
        .I1(Rs1_in_EX[11]),
        .I2(mux_o__0[3]),
        .I3(Rs1_in_EX[19]),
        .I4(mux_o__0[4]),
        .I5(Rs1_in_EX[3]),
        .O(\ALU_out_EX[3]_INST_0_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[3]_INST_0_i_7 
       (.I0(Imm_in_EX[3]),
        .I1(Rs2_in_EX[3]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[3]),
        .O(\ALU_out_EX[3]_INST_0_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[3]_INST_0_i_8 
       (.I0(Imm_in_EX[2]),
        .I1(Rs2_in_EX[2]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[2]),
        .O(\ALU_out_EX[3]_INST_0_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[3]_INST_0_i_9 
       (.I0(Imm_in_EX[1]),
        .I1(Rs2_in_EX[1]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[1]),
        .O(\ALU_out_EX[3]_INST_0_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[4]_INST_0_i_1 
       (.I0(\ALU_out_EX[5]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[4]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[4]),
        .I5(Rs1_in_EX[4]),
        .O(\ALU_out_EX[4]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[4]_INST_0_i_2 
       (.I0(data2[4]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[4]),
        .I4(mux_o__0[4]),
        .O(\ALU_out_EX[4]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[4]_INST_0_i_3 
       (.I0(\ALU_out_EX[10]_INST_0_i_5_n_0 ),
        .I1(\ALU_out_EX[6]_INST_0_i_5_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[8]_INST_0_i_5_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[4]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[4]_INST_0_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[4]_INST_0_i_5 
       (.I0(Rs1_in_EX[28]),
        .I1(Rs1_in_EX[12]),
        .I2(mux_o__0[3]),
        .I3(Rs1_in_EX[20]),
        .I4(mux_o__0[4]),
        .I5(Rs1_in_EX[4]),
        .O(\ALU_out_EX[4]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[5]_INST_0_i_1 
       (.I0(\ALU_out_EX[6]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[5]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[5]),
        .I5(Rs1_in_EX[5]),
        .O(\ALU_out_EX[5]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[5]_INST_0_i_2 
       (.I0(data2[5]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[5]),
        .I4(mux_o__0[5]),
        .O(\ALU_out_EX[5]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[5]_INST_0_i_3 
       (.I0(\ALU_out_EX[11]_INST_0_i_6_n_0 ),
        .I1(\ALU_out_EX[7]_INST_0_i_6_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[9]_INST_0_i_5_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[5]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[5]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[5]_INST_0_i_4 
       (.I0(Imm_in_EX[5]),
        .I1(Rs2_in_EX[5]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[5]_INST_0_i_5 
       (.I0(Rs1_in_EX[29]),
        .I1(Rs1_in_EX[13]),
        .I2(mux_o__0[3]),
        .I3(Rs1_in_EX[21]),
        .I4(mux_o__0[4]),
        .I5(Rs1_in_EX[5]),
        .O(\ALU_out_EX[5]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[6]_INST_0_i_1 
       (.I0(\ALU_out_EX[7]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[6]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[6]),
        .I5(Rs1_in_EX[6]),
        .O(\ALU_out_EX[6]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[6]_INST_0_i_2 
       (.I0(data2[6]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[6]),
        .I4(mux_o__0[6]),
        .O(\ALU_out_EX[6]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[6]_INST_0_i_3 
       (.I0(\ALU_out_EX[12]_INST_0_i_5_n_0 ),
        .I1(\ALU_out_EX[8]_INST_0_i_5_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[10]_INST_0_i_5_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[6]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[6]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[6]_INST_0_i_4 
       (.I0(Imm_in_EX[6]),
        .I1(Rs2_in_EX[6]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[6]_INST_0_i_5 
       (.I0(Rs1_in_EX[30]),
        .I1(Rs1_in_EX[14]),
        .I2(mux_o__0[3]),
        .I3(Rs1_in_EX[22]),
        .I4(mux_o__0[4]),
        .I5(Rs1_in_EX[6]),
        .O(\ALU_out_EX[6]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[7]_INST_0_i_1 
       (.I0(\ALU_out_EX[8]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[7]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[7]),
        .I5(Rs1_in_EX[7]),
        .O(\ALU_out_EX[7]_INST_0_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[7]_INST_0_i_10 
       (.I0(Imm_in_EX[4]),
        .I1(Rs2_in_EX[4]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[4]),
        .O(\ALU_out_EX[7]_INST_0_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[7]_INST_0_i_2 
       (.I0(data2[7]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[7]),
        .I4(mux_o__0[7]),
        .O(\ALU_out_EX[7]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[7]_INST_0_i_3 
       (.I0(\ALU_out_EX[13]_INST_0_i_5_n_0 ),
        .I1(\ALU_out_EX[9]_INST_0_i_5_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[11]_INST_0_i_6_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[7]_INST_0_i_6_n_0 ),
        .O(\ALU_out_EX[7]_INST_0_i_3_n_0 ));
  CARRY4 \ALU_out_EX[7]_INST_0_i_5 
       (.CI(\ALU_out_EX[3]_INST_0_i_5_n_0 ),
        .CO({\ALU_out_EX[7]_INST_0_i_5_n_0 ,\ALU_out_EX[7]_INST_0_i_5_n_1 ,\ALU_out_EX[7]_INST_0_i_5_n_2 ,\ALU_out_EX[7]_INST_0_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI(Rs1_in_EX[7:4]),
        .O(data2[7:4]),
        .S({\ALU_out_EX[7]_INST_0_i_7_n_0 ,\ALU_out_EX[7]_INST_0_i_8_n_0 ,\ALU_out_EX[7]_INST_0_i_9_n_0 ,\ALU_out_EX[7]_INST_0_i_10_n_0 }));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[7]_INST_0_i_6 
       (.I0(Rs1_in_EX[31]),
        .I1(Rs1_in_EX[15]),
        .I2(mux_o__0[3]),
        .I3(Rs1_in_EX[23]),
        .I4(mux_o__0[4]),
        .I5(Rs1_in_EX[7]),
        .O(\ALU_out_EX[7]_INST_0_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[7]_INST_0_i_7 
       (.I0(Imm_in_EX[7]),
        .I1(Rs2_in_EX[7]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[7]),
        .O(\ALU_out_EX[7]_INST_0_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[7]_INST_0_i_8 
       (.I0(Imm_in_EX[6]),
        .I1(Rs2_in_EX[6]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[6]),
        .O(\ALU_out_EX[7]_INST_0_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h53AC)) 
    \ALU_out_EX[7]_INST_0_i_9 
       (.I0(Imm_in_EX[5]),
        .I1(Rs2_in_EX[5]),
        .I2(ALUSrc_B_in_EX),
        .I3(Rs1_in_EX[5]),
        .O(\ALU_out_EX[7]_INST_0_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[8]_INST_0_i_1 
       (.I0(\ALU_out_EX[9]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[8]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[8]),
        .I5(Rs1_in_EX[8]),
        .O(\ALU_out_EX[8]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[8]_INST_0_i_2 
       (.I0(data2[8]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[8]),
        .I4(mux_o__0[8]),
        .O(\ALU_out_EX[8]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[8]_INST_0_i_3 
       (.I0(\ALU_out_EX[14]_INST_0_i_5_n_0 ),
        .I1(\ALU_out_EX[10]_INST_0_i_5_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[12]_INST_0_i_5_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[8]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[8]_INST_0_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \ALU_out_EX[8]_INST_0_i_4 
       (.I0(Imm_in_EX[8]),
        .I1(Rs2_in_EX[8]),
        .I2(ALUSrc_B_in_EX),
        .O(mux_o__0[8]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \ALU_out_EX[8]_INST_0_i_5 
       (.I0(Rs1_in_EX[16]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[24]),
        .I3(mux_o__0[4]),
        .I4(Rs1_in_EX[8]),
        .O(\ALU_out_EX[8]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB800B800B800B8FF)) 
    \ALU_out_EX[9]_INST_0_i_1 
       (.I0(\ALU_out_EX[10]_INST_0_i_3_n_0 ),
        .I1(mux_o),
        .I2(\ALU_out_EX[9]_INST_0_i_3_n_0 ),
        .I3(ALU_control_in_EX[0]),
        .I4(mux_o__0[9]),
        .I5(Rs1_in_EX[9]),
        .O(\ALU_out_EX[9]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3BF8F808)) 
    \ALU_out_EX[9]_INST_0_i_2 
       (.I0(data2[9]),
        .I1(ALU_control_in_EX[1]),
        .I2(ALU_control_in_EX[0]),
        .I3(Rs1_in_EX[9]),
        .I4(mux_o__0[9]),
        .O(\ALU_out_EX[9]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \ALU_out_EX[9]_INST_0_i_3 
       (.I0(\ALU_out_EX[15]_INST_0_i_6_n_0 ),
        .I1(\ALU_out_EX[11]_INST_0_i_6_n_0 ),
        .I2(mux_o__0[1]),
        .I3(\ALU_out_EX[13]_INST_0_i_5_n_0 ),
        .I4(mux_o__0[2]),
        .I5(\ALU_out_EX[9]_INST_0_i_5_n_0 ),
        .O(\ALU_out_EX[9]_INST_0_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \ALU_out_EX[9]_INST_0_i_5 
       (.I0(Rs1_in_EX[17]),
        .I1(mux_o__0[3]),
        .I2(Rs1_in_EX[25]),
        .I3(mux_o__0[4]),
        .I4(Rs1_in_EX[9]),
        .O(\ALU_out_EX[9]_INST_0_i_5_n_0 ));
  add_32 add0
       (.Imm_in_EX(Imm_in_EX),
        .PC_in_EX(PC_in_EX),
        .PC_out_EX(PC_out_EX));
  add_32_0 add1
       (.PC4_out_EX(\^PC4_out_EX [31:1]),
        .PC_in_EX(PC_in_EX[31:1]));
  ALU alu
       (.ALUSrc_B_in_EX(ALUSrc_B_in_EX),
        .ALUSrc_B_in_EX_0(\ALU_out_EX[0]_INST_0_i_2_n_0 ),
        .ALUSrc_B_in_EX_1(\ALU_out_EX[30]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_10(\ALU_out_EX[18]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_11(\ALU_out_EX[17]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_12(\ALU_out_EX[16]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_13(\ALU_out_EX[15]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_14(\ALU_out_EX[14]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_15(\ALU_out_EX[13]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_16(\ALU_out_EX[12]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_17(\ALU_out_EX[11]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_18(\ALU_out_EX[10]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_19(\ALU_out_EX[9]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_2(\ALU_out_EX[29]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_20(\ALU_out_EX[8]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_21(\ALU_out_EX[7]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_22(\ALU_out_EX[6]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_23(\ALU_out_EX[5]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_24(\ALU_out_EX[4]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_25(\ALU_out_EX[3]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_26(\ALU_out_EX[2]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_27(\ALU_out_EX[1]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_28({mux_o__0[22],mux_o__0[20]}),
        .ALUSrc_B_in_EX_29(\ALU_out_EX[31]_INST_0_i_5_n_0 ),
        .ALUSrc_B_in_EX_3(\ALU_out_EX[28]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_4(\ALU_out_EX[24]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_5(\ALU_out_EX[23]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_6(\ALU_out_EX[22]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_7(\ALU_out_EX[21]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_8(\ALU_out_EX[20]_INST_0_i_1_n_0 ),
        .ALUSrc_B_in_EX_9(\ALU_out_EX[19]_INST_0_i_1_n_0 ),
        .ALU_control_in_EX(ALU_control_in_EX),
        .ALU_out_EX(ALU_out_EX),
        .Imm_in_EX(Imm_in_EX),
        .\Imm_in_EX[0]_0 (\ALU_out_EX[31]_INST_0_i_1_n_0 ),
        .\Imm_in_EX[0]_1 (\ALU_out_EX[30]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_10 (\ALU_out_EX[21]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_11 (\ALU_out_EX[20]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_12 (\ALU_out_EX[19]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_13 (\ALU_out_EX[18]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_14 (\ALU_out_EX[17]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_15 (\ALU_out_EX[16]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_16 (\ALU_out_EX[15]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_17 (\ALU_out_EX[14]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_18 (\ALU_out_EX[13]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_19 (\ALU_out_EX[12]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_2 (\ALU_out_EX[29]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_20 (\ALU_out_EX[11]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_21 (\ALU_out_EX[10]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_22 (\ALU_out_EX[9]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_23 (\ALU_out_EX[8]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_24 (\ALU_out_EX[7]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_25 (\ALU_out_EX[6]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_26 (\ALU_out_EX[5]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_27 (\ALU_out_EX[4]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_28 (\ALU_out_EX[3]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_29 (\ALU_out_EX[2]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_3 (\ALU_out_EX[28]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_30 (\ALU_out_EX[1]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_4 (\ALU_out_EX[27]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_5 (\ALU_out_EX[26]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_6 (\ALU_out_EX[25]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_7 (\ALU_out_EX[24]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_8 (\ALU_out_EX[23]_INST_0_i_2_n_0 ),
        .\Imm_in_EX[0]_9 (\ALU_out_EX[22]_INST_0_i_2_n_0 ),
        .Imm_in_EX_0_sp_1(\ALU_out_EX[0]_INST_0_i_3_n_0 ),
        .Imm_in_EX_31_sp_1(\ALU_out_EX[31]_INST_0_i_7_n_0 ),
        .Rs1_in_EX(Rs1_in_EX),
        .Rs1_in_EX_25_sp_1(\ALU_out_EX[25]_INST_0_i_1_n_0 ),
        .Rs1_in_EX_26_sp_1(\ALU_out_EX[26]_INST_0_i_1_n_0 ),
        .Rs1_in_EX_27_sp_1(\ALU_out_EX[27]_INST_0_i_1_n_0 ),
        .Rs2_in_EX(Rs2_in_EX),
        .data6(data6),
        .mux_o({mux_o__0[31],mux_o__0[29],mux_o__0[27],mux_o__0[25],mux_o__0[23],mux_o__0[21],mux_o__0[19],mux_o__0[17],mux_o__0[15],mux_o__0[13],mux_o__0[11],mux_o__0[9],mux_o__0[7],mux_o__0[4:3],mux_o__0[1]}),
        .zero_out_EX(zero_out_EX),
        .zero_out_EX_0(mux_o));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    zero_out_EX_INST_0_i_14
       (.I0(\ALU_out_EX[24]_INST_0_i_5_n_0 ),
        .I1(\ALU_out_EX[22]_INST_0_i_5_n_0 ),
        .I2(mux_o),
        .I3(\ALU_out_EX[23]_INST_0_i_6_n_0 ),
        .I4(mux_o__0[1]),
        .I5(\ALU_out_EX[21]_INST_0_i_5_n_0 ),
        .O(data6[21]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    zero_out_EX_INST_0_i_15
       (.I0(\ALU_out_EX[23]_INST_0_i_6_n_0 ),
        .I1(\ALU_out_EX[21]_INST_0_i_5_n_0 ),
        .I2(mux_o),
        .I3(\ALU_out_EX[22]_INST_0_i_5_n_0 ),
        .I4(mux_o__0[1]),
        .I5(\ALU_out_EX[20]_INST_0_i_5_n_0 ),
        .O(data6[20]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    zero_out_EX_INST_0_i_16
       (.I0(\ALU_out_EX[26]_INST_0_i_5_n_0 ),
        .I1(\ALU_out_EX[24]_INST_0_i_5_n_0 ),
        .I2(mux_o),
        .I3(\ALU_out_EX[25]_INST_0_i_5_n_0 ),
        .I4(mux_o__0[1]),
        .I5(\ALU_out_EX[23]_INST_0_i_6_n_0 ),
        .O(data6[23]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    zero_out_EX_INST_0_i_17
       (.I0(\ALU_out_EX[25]_INST_0_i_5_n_0 ),
        .I1(\ALU_out_EX[23]_INST_0_i_6_n_0 ),
        .I2(mux_o),
        .I3(\ALU_out_EX[24]_INST_0_i_5_n_0 ),
        .I4(mux_o__0[1]),
        .I5(\ALU_out_EX[22]_INST_0_i_5_n_0 ),
        .O(data6[22]));
endmodule

module add_32
   (Imm_in_EX,
    PC_in_EX,
    PC_out_EX);
  input [31:0]Imm_in_EX;
  input [31:0]PC_in_EX;
  output [31:0]PC_out_EX;

  wire [31:0]Imm_in_EX;
  wire [31:0]PC_in_EX;
  wire [31:0]PC_out_EX;
  wire c_carry__0_i_1_n_0;
  wire c_carry__0_i_2_n_0;
  wire c_carry__0_i_3_n_0;
  wire c_carry__0_i_4_n_0;
  wire c_carry__0_n_0;
  wire c_carry__0_n_1;
  wire c_carry__0_n_2;
  wire c_carry__0_n_3;
  wire c_carry__1_i_1_n_0;
  wire c_carry__1_i_2_n_0;
  wire c_carry__1_i_3_n_0;
  wire c_carry__1_i_4_n_0;
  wire c_carry__1_n_0;
  wire c_carry__1_n_1;
  wire c_carry__1_n_2;
  wire c_carry__1_n_3;
  wire c_carry__2_i_1_n_0;
  wire c_carry__2_i_2_n_0;
  wire c_carry__2_i_3_n_0;
  wire c_carry__2_i_4_n_0;
  wire c_carry__2_n_0;
  wire c_carry__2_n_1;
  wire c_carry__2_n_2;
  wire c_carry__2_n_3;
  wire c_carry__3_i_1_n_0;
  wire c_carry__3_i_2_n_0;
  wire c_carry__3_i_3_n_0;
  wire c_carry__3_i_4_n_0;
  wire c_carry__3_n_0;
  wire c_carry__3_n_1;
  wire c_carry__3_n_2;
  wire c_carry__3_n_3;
  wire c_carry__4_i_1_n_0;
  wire c_carry__4_i_2_n_0;
  wire c_carry__4_i_3_n_0;
  wire c_carry__4_i_4_n_0;
  wire c_carry__4_n_0;
  wire c_carry__4_n_1;
  wire c_carry__4_n_2;
  wire c_carry__4_n_3;
  wire c_carry__5_i_1_n_0;
  wire c_carry__5_i_2_n_0;
  wire c_carry__5_i_3_n_0;
  wire c_carry__5_i_4_n_0;
  wire c_carry__5_n_0;
  wire c_carry__5_n_1;
  wire c_carry__5_n_2;
  wire c_carry__5_n_3;
  wire c_carry__6_i_1_n_0;
  wire c_carry__6_i_2_n_0;
  wire c_carry__6_i_3_n_0;
  wire c_carry__6_i_4_n_0;
  wire c_carry__6_n_1;
  wire c_carry__6_n_2;
  wire c_carry__6_n_3;
  wire c_carry_i_1__0_n_0;
  wire c_carry_i_2_n_0;
  wire c_carry_i_3_n_0;
  wire c_carry_i_4_n_0;
  wire c_carry_n_0;
  wire c_carry_n_1;
  wire c_carry_n_2;
  wire c_carry_n_3;
  wire [3:3]NLW_c_carry__6_CO_UNCONNECTED;

  CARRY4 c_carry
       (.CI(1'b0),
        .CO({c_carry_n_0,c_carry_n_1,c_carry_n_2,c_carry_n_3}),
        .CYINIT(1'b0),
        .DI(PC_in_EX[3:0]),
        .O(PC_out_EX[3:0]),
        .S({c_carry_i_1__0_n_0,c_carry_i_2_n_0,c_carry_i_3_n_0,c_carry_i_4_n_0}));
  CARRY4 c_carry__0
       (.CI(c_carry_n_0),
        .CO({c_carry__0_n_0,c_carry__0_n_1,c_carry__0_n_2,c_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(PC_in_EX[7:4]),
        .O(PC_out_EX[7:4]),
        .S({c_carry__0_i_1_n_0,c_carry__0_i_2_n_0,c_carry__0_i_3_n_0,c_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__0_i_1
       (.I0(PC_in_EX[7]),
        .I1(Imm_in_EX[7]),
        .O(c_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__0_i_2
       (.I0(PC_in_EX[6]),
        .I1(Imm_in_EX[6]),
        .O(c_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__0_i_3
       (.I0(PC_in_EX[5]),
        .I1(Imm_in_EX[5]),
        .O(c_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__0_i_4
       (.I0(PC_in_EX[4]),
        .I1(Imm_in_EX[4]),
        .O(c_carry__0_i_4_n_0));
  CARRY4 c_carry__1
       (.CI(c_carry__0_n_0),
        .CO({c_carry__1_n_0,c_carry__1_n_1,c_carry__1_n_2,c_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(PC_in_EX[11:8]),
        .O(PC_out_EX[11:8]),
        .S({c_carry__1_i_1_n_0,c_carry__1_i_2_n_0,c_carry__1_i_3_n_0,c_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__1_i_1
       (.I0(PC_in_EX[11]),
        .I1(Imm_in_EX[11]),
        .O(c_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__1_i_2
       (.I0(PC_in_EX[10]),
        .I1(Imm_in_EX[10]),
        .O(c_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__1_i_3
       (.I0(PC_in_EX[9]),
        .I1(Imm_in_EX[9]),
        .O(c_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__1_i_4
       (.I0(PC_in_EX[8]),
        .I1(Imm_in_EX[8]),
        .O(c_carry__1_i_4_n_0));
  CARRY4 c_carry__2
       (.CI(c_carry__1_n_0),
        .CO({c_carry__2_n_0,c_carry__2_n_1,c_carry__2_n_2,c_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(PC_in_EX[15:12]),
        .O(PC_out_EX[15:12]),
        .S({c_carry__2_i_1_n_0,c_carry__2_i_2_n_0,c_carry__2_i_3_n_0,c_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__2_i_1
       (.I0(PC_in_EX[15]),
        .I1(Imm_in_EX[15]),
        .O(c_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__2_i_2
       (.I0(PC_in_EX[14]),
        .I1(Imm_in_EX[14]),
        .O(c_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__2_i_3
       (.I0(PC_in_EX[13]),
        .I1(Imm_in_EX[13]),
        .O(c_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__2_i_4
       (.I0(PC_in_EX[12]),
        .I1(Imm_in_EX[12]),
        .O(c_carry__2_i_4_n_0));
  CARRY4 c_carry__3
       (.CI(c_carry__2_n_0),
        .CO({c_carry__3_n_0,c_carry__3_n_1,c_carry__3_n_2,c_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(PC_in_EX[19:16]),
        .O(PC_out_EX[19:16]),
        .S({c_carry__3_i_1_n_0,c_carry__3_i_2_n_0,c_carry__3_i_3_n_0,c_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__3_i_1
       (.I0(PC_in_EX[19]),
        .I1(Imm_in_EX[19]),
        .O(c_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__3_i_2
       (.I0(PC_in_EX[18]),
        .I1(Imm_in_EX[18]),
        .O(c_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__3_i_3
       (.I0(PC_in_EX[17]),
        .I1(Imm_in_EX[17]),
        .O(c_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__3_i_4
       (.I0(PC_in_EX[16]),
        .I1(Imm_in_EX[16]),
        .O(c_carry__3_i_4_n_0));
  CARRY4 c_carry__4
       (.CI(c_carry__3_n_0),
        .CO({c_carry__4_n_0,c_carry__4_n_1,c_carry__4_n_2,c_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(PC_in_EX[23:20]),
        .O(PC_out_EX[23:20]),
        .S({c_carry__4_i_1_n_0,c_carry__4_i_2_n_0,c_carry__4_i_3_n_0,c_carry__4_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__4_i_1
       (.I0(PC_in_EX[23]),
        .I1(Imm_in_EX[23]),
        .O(c_carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__4_i_2
       (.I0(PC_in_EX[22]),
        .I1(Imm_in_EX[22]),
        .O(c_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__4_i_3
       (.I0(PC_in_EX[21]),
        .I1(Imm_in_EX[21]),
        .O(c_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__4_i_4
       (.I0(PC_in_EX[20]),
        .I1(Imm_in_EX[20]),
        .O(c_carry__4_i_4_n_0));
  CARRY4 c_carry__5
       (.CI(c_carry__4_n_0),
        .CO({c_carry__5_n_0,c_carry__5_n_1,c_carry__5_n_2,c_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(PC_in_EX[27:24]),
        .O(PC_out_EX[27:24]),
        .S({c_carry__5_i_1_n_0,c_carry__5_i_2_n_0,c_carry__5_i_3_n_0,c_carry__5_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__5_i_1
       (.I0(PC_in_EX[27]),
        .I1(Imm_in_EX[27]),
        .O(c_carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__5_i_2
       (.I0(PC_in_EX[26]),
        .I1(Imm_in_EX[26]),
        .O(c_carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__5_i_3
       (.I0(PC_in_EX[25]),
        .I1(Imm_in_EX[25]),
        .O(c_carry__5_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__5_i_4
       (.I0(PC_in_EX[24]),
        .I1(Imm_in_EX[24]),
        .O(c_carry__5_i_4_n_0));
  CARRY4 c_carry__6
       (.CI(c_carry__5_n_0),
        .CO({NLW_c_carry__6_CO_UNCONNECTED[3],c_carry__6_n_1,c_carry__6_n_2,c_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,PC_in_EX[30:28]}),
        .O(PC_out_EX[31:28]),
        .S({c_carry__6_i_1_n_0,c_carry__6_i_2_n_0,c_carry__6_i_3_n_0,c_carry__6_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__6_i_1
       (.I0(PC_in_EX[31]),
        .I1(Imm_in_EX[31]),
        .O(c_carry__6_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__6_i_2
       (.I0(PC_in_EX[30]),
        .I1(Imm_in_EX[30]),
        .O(c_carry__6_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__6_i_3
       (.I0(PC_in_EX[29]),
        .I1(Imm_in_EX[29]),
        .O(c_carry__6_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry__6_i_4
       (.I0(PC_in_EX[28]),
        .I1(Imm_in_EX[28]),
        .O(c_carry__6_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry_i_1__0
       (.I0(PC_in_EX[3]),
        .I1(Imm_in_EX[3]),
        .O(c_carry_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry_i_2
       (.I0(PC_in_EX[2]),
        .I1(Imm_in_EX[2]),
        .O(c_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry_i_3
       (.I0(PC_in_EX[1]),
        .I1(Imm_in_EX[1]),
        .O(c_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c_carry_i_4
       (.I0(PC_in_EX[0]),
        .I1(Imm_in_EX[0]),
        .O(c_carry_i_4_n_0));
endmodule

(* ORIG_REF_NAME = "add_32" *) 
module add_32_0
   (PC4_out_EX,
    PC_in_EX);
  output [30:0]PC4_out_EX;
  input [30:0]PC_in_EX;

  wire [30:0]PC4_out_EX;
  wire [30:0]PC_in_EX;
  wire c_carry__0_n_0;
  wire c_carry__0_n_1;
  wire c_carry__0_n_2;
  wire c_carry__0_n_3;
  wire c_carry__1_n_0;
  wire c_carry__1_n_1;
  wire c_carry__1_n_2;
  wire c_carry__1_n_3;
  wire c_carry__2_n_0;
  wire c_carry__2_n_1;
  wire c_carry__2_n_2;
  wire c_carry__2_n_3;
  wire c_carry__3_n_0;
  wire c_carry__3_n_1;
  wire c_carry__3_n_2;
  wire c_carry__3_n_3;
  wire c_carry__4_n_0;
  wire c_carry__4_n_1;
  wire c_carry__4_n_2;
  wire c_carry__4_n_3;
  wire c_carry__5_n_0;
  wire c_carry__5_n_1;
  wire c_carry__5_n_2;
  wire c_carry__5_n_3;
  wire c_carry__6_n_2;
  wire c_carry__6_n_3;
  wire c_carry_i_1_n_0;
  wire c_carry_n_0;
  wire c_carry_n_1;
  wire c_carry_n_2;
  wire c_carry_n_3;
  wire [3:2]NLW_c_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_c_carry__6_O_UNCONNECTED;

  CARRY4 c_carry
       (.CI(1'b0),
        .CO({c_carry_n_0,c_carry_n_1,c_carry_n_2,c_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,PC_in_EX[1],1'b0}),
        .O(PC4_out_EX[3:0]),
        .S({PC_in_EX[3:2],c_carry_i_1_n_0,PC_in_EX[0]}));
  CARRY4 c_carry__0
       (.CI(c_carry_n_0),
        .CO({c_carry__0_n_0,c_carry__0_n_1,c_carry__0_n_2,c_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(PC4_out_EX[7:4]),
        .S(PC_in_EX[7:4]));
  CARRY4 c_carry__1
       (.CI(c_carry__0_n_0),
        .CO({c_carry__1_n_0,c_carry__1_n_1,c_carry__1_n_2,c_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(PC4_out_EX[11:8]),
        .S(PC_in_EX[11:8]));
  CARRY4 c_carry__2
       (.CI(c_carry__1_n_0),
        .CO({c_carry__2_n_0,c_carry__2_n_1,c_carry__2_n_2,c_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(PC4_out_EX[15:12]),
        .S(PC_in_EX[15:12]));
  CARRY4 c_carry__3
       (.CI(c_carry__2_n_0),
        .CO({c_carry__3_n_0,c_carry__3_n_1,c_carry__3_n_2,c_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(PC4_out_EX[19:16]),
        .S(PC_in_EX[19:16]));
  CARRY4 c_carry__4
       (.CI(c_carry__3_n_0),
        .CO({c_carry__4_n_0,c_carry__4_n_1,c_carry__4_n_2,c_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(PC4_out_EX[23:20]),
        .S(PC_in_EX[23:20]));
  CARRY4 c_carry__5
       (.CI(c_carry__4_n_0),
        .CO({c_carry__5_n_0,c_carry__5_n_1,c_carry__5_n_2,c_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(PC4_out_EX[27:24]),
        .S(PC_in_EX[27:24]));
  CARRY4 c_carry__6
       (.CI(c_carry__5_n_0),
        .CO({NLW_c_carry__6_CO_UNCONNECTED[3:2],c_carry__6_n_2,c_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_c_carry__6_O_UNCONNECTED[3],PC4_out_EX[30:28]}),
        .S({1'b0,PC_in_EX[30:28]}));
  LUT1 #(
    .INIT(2'h1)) 
    c_carry_i_1
       (.I0(PC_in_EX[1]),
        .O(c_carry_i_1_n_0));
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
