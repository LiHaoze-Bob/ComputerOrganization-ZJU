// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Wed Dec 16 14:17:01 2026
// Host        : sychostar-virtual-machine running 64-bit Ubuntu 20.04 LTS
// Command     : write_verilog -force -mode funcsim /home/sychostar/CO-ZJU/Lab5/sim/ip/SAnti_jitter_funcsim.v
// Design      : SAnti_jitter
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module InputAntiJitter
   (clk,
    BTN_OK,
    Key_y,
    SW,
    SW_OK);
  input clk;
  output [3:0]BTN_OK;
  input [3:0]Key_y;
  input [15:0]SW;
  output [15:0]SW_OK;

  wire [3:0]BTN_OK;
  wire [3:0]Key_y;
  wire [15:0]SW;
  wire [15:0]SW_OK;
  wire clk;
  wire \key_counter[0]_i_1_n_0 ;
  wire \key_counter[0]_i_2_n_0 ;
  wire \key_counter[0]_i_4_n_0 ;
  wire \key_counter[0]_i_5_n_0 ;
  wire \key_counter[0]_i_6_n_0 ;
  wire \key_counter[0]_i_7_n_0 ;
  wire \key_counter[0]_i_8_n_0 ;
  wire \key_counter[0]_i_9_n_0 ;
  wire [31:6]key_counter_reg;
  wire \key_counter_reg[0]_i_3_n_0 ;
  wire \key_counter_reg[0]_i_3_n_1 ;
  wire \key_counter_reg[0]_i_3_n_2 ;
  wire \key_counter_reg[0]_i_3_n_3 ;
  wire \key_counter_reg[0]_i_3_n_4 ;
  wire \key_counter_reg[0]_i_3_n_5 ;
  wire \key_counter_reg[0]_i_3_n_6 ;
  wire \key_counter_reg[0]_i_3_n_7 ;
  wire \key_counter_reg[12]_i_1_n_0 ;
  wire \key_counter_reg[12]_i_1_n_1 ;
  wire \key_counter_reg[12]_i_1_n_2 ;
  wire \key_counter_reg[12]_i_1_n_3 ;
  wire \key_counter_reg[12]_i_1_n_4 ;
  wire \key_counter_reg[12]_i_1_n_5 ;
  wire \key_counter_reg[12]_i_1_n_6 ;
  wire \key_counter_reg[12]_i_1_n_7 ;
  wire \key_counter_reg[16]_i_1_n_0 ;
  wire \key_counter_reg[16]_i_1_n_1 ;
  wire \key_counter_reg[16]_i_1_n_2 ;
  wire \key_counter_reg[16]_i_1_n_3 ;
  wire \key_counter_reg[16]_i_1_n_4 ;
  wire \key_counter_reg[16]_i_1_n_5 ;
  wire \key_counter_reg[16]_i_1_n_6 ;
  wire \key_counter_reg[16]_i_1_n_7 ;
  wire \key_counter_reg[20]_i_1_n_0 ;
  wire \key_counter_reg[20]_i_1_n_1 ;
  wire \key_counter_reg[20]_i_1_n_2 ;
  wire \key_counter_reg[20]_i_1_n_3 ;
  wire \key_counter_reg[20]_i_1_n_4 ;
  wire \key_counter_reg[20]_i_1_n_5 ;
  wire \key_counter_reg[20]_i_1_n_6 ;
  wire \key_counter_reg[20]_i_1_n_7 ;
  wire \key_counter_reg[24]_i_1_n_0 ;
  wire \key_counter_reg[24]_i_1_n_1 ;
  wire \key_counter_reg[24]_i_1_n_2 ;
  wire \key_counter_reg[24]_i_1_n_3 ;
  wire \key_counter_reg[24]_i_1_n_4 ;
  wire \key_counter_reg[24]_i_1_n_5 ;
  wire \key_counter_reg[24]_i_1_n_6 ;
  wire \key_counter_reg[24]_i_1_n_7 ;
  wire \key_counter_reg[28]_i_1_n_1 ;
  wire \key_counter_reg[28]_i_1_n_2 ;
  wire \key_counter_reg[28]_i_1_n_3 ;
  wire \key_counter_reg[28]_i_1_n_4 ;
  wire \key_counter_reg[28]_i_1_n_5 ;
  wire \key_counter_reg[28]_i_1_n_6 ;
  wire \key_counter_reg[28]_i_1_n_7 ;
  wire \key_counter_reg[4]_i_1_n_0 ;
  wire \key_counter_reg[4]_i_1_n_1 ;
  wire \key_counter_reg[4]_i_1_n_2 ;
  wire \key_counter_reg[4]_i_1_n_3 ;
  wire \key_counter_reg[4]_i_1_n_4 ;
  wire \key_counter_reg[4]_i_1_n_5 ;
  wire \key_counter_reg[4]_i_1_n_6 ;
  wire \key_counter_reg[4]_i_1_n_7 ;
  wire \key_counter_reg[8]_i_1_n_0 ;
  wire \key_counter_reg[8]_i_1_n_1 ;
  wire \key_counter_reg[8]_i_1_n_2 ;
  wire \key_counter_reg[8]_i_1_n_3 ;
  wire \key_counter_reg[8]_i_1_n_4 ;
  wire \key_counter_reg[8]_i_1_n_5 ;
  wire \key_counter_reg[8]_i_1_n_6 ;
  wire \key_counter_reg[8]_i_1_n_7 ;
  wire [5:0]key_counter_reg_n_0_;
  wire [3:0]key_temp;
  wire \key_x[3]_i_1_n_0 ;
  wire \key_x[3]_i_2_n_0 ;
  wire \sw[15]_i_1_n_0 ;
  wire \sw[15]_i_2_n_0 ;
  wire \sw[15]_i_3_n_0 ;
  wire \sw[15]_i_4_n_0 ;
  wire \sw[15]_i_5_n_0 ;
  wire \sw[15]_i_6_n_0 ;
  wire sw_counter0_carry__0_n_2;
  wire sw_counter0_carry__0_n_3;
  wire sw_counter0_carry_i_1__0_n_0;
  wire sw_counter0_carry_i_1_n_0;
  wire sw_counter0_carry_i_2__0_n_0;
  wire sw_counter0_carry_i_2_n_0;
  wire sw_counter0_carry_i_3_n_0;
  wire sw_counter0_carry_i_4_n_0;
  wire sw_counter0_carry_n_0;
  wire sw_counter0_carry_n_1;
  wire sw_counter0_carry_n_2;
  wire sw_counter0_carry_n_3;
  wire \sw_counter[0]_i_1_n_0 ;
  wire \sw_counter[0]_i_3_n_0 ;
  wire [31:6]sw_counter_reg;
  wire \sw_counter_reg[0]_i_2_n_0 ;
  wire \sw_counter_reg[0]_i_2_n_1 ;
  wire \sw_counter_reg[0]_i_2_n_2 ;
  wire \sw_counter_reg[0]_i_2_n_3 ;
  wire \sw_counter_reg[0]_i_2_n_4 ;
  wire \sw_counter_reg[0]_i_2_n_5 ;
  wire \sw_counter_reg[0]_i_2_n_6 ;
  wire \sw_counter_reg[0]_i_2_n_7 ;
  wire \sw_counter_reg[12]_i_1_n_0 ;
  wire \sw_counter_reg[12]_i_1_n_1 ;
  wire \sw_counter_reg[12]_i_1_n_2 ;
  wire \sw_counter_reg[12]_i_1_n_3 ;
  wire \sw_counter_reg[12]_i_1_n_4 ;
  wire \sw_counter_reg[12]_i_1_n_5 ;
  wire \sw_counter_reg[12]_i_1_n_6 ;
  wire \sw_counter_reg[12]_i_1_n_7 ;
  wire \sw_counter_reg[16]_i_1_n_0 ;
  wire \sw_counter_reg[16]_i_1_n_1 ;
  wire \sw_counter_reg[16]_i_1_n_2 ;
  wire \sw_counter_reg[16]_i_1_n_3 ;
  wire \sw_counter_reg[16]_i_1_n_4 ;
  wire \sw_counter_reg[16]_i_1_n_5 ;
  wire \sw_counter_reg[16]_i_1_n_6 ;
  wire \sw_counter_reg[16]_i_1_n_7 ;
  wire \sw_counter_reg[20]_i_1_n_0 ;
  wire \sw_counter_reg[20]_i_1_n_1 ;
  wire \sw_counter_reg[20]_i_1_n_2 ;
  wire \sw_counter_reg[20]_i_1_n_3 ;
  wire \sw_counter_reg[20]_i_1_n_4 ;
  wire \sw_counter_reg[20]_i_1_n_5 ;
  wire \sw_counter_reg[20]_i_1_n_6 ;
  wire \sw_counter_reg[20]_i_1_n_7 ;
  wire \sw_counter_reg[24]_i_1_n_0 ;
  wire \sw_counter_reg[24]_i_1_n_1 ;
  wire \sw_counter_reg[24]_i_1_n_2 ;
  wire \sw_counter_reg[24]_i_1_n_3 ;
  wire \sw_counter_reg[24]_i_1_n_4 ;
  wire \sw_counter_reg[24]_i_1_n_5 ;
  wire \sw_counter_reg[24]_i_1_n_6 ;
  wire \sw_counter_reg[24]_i_1_n_7 ;
  wire \sw_counter_reg[28]_i_1_n_1 ;
  wire \sw_counter_reg[28]_i_1_n_2 ;
  wire \sw_counter_reg[28]_i_1_n_3 ;
  wire \sw_counter_reg[28]_i_1_n_4 ;
  wire \sw_counter_reg[28]_i_1_n_5 ;
  wire \sw_counter_reg[28]_i_1_n_6 ;
  wire \sw_counter_reg[28]_i_1_n_7 ;
  wire \sw_counter_reg[4]_i_1_n_0 ;
  wire \sw_counter_reg[4]_i_1_n_1 ;
  wire \sw_counter_reg[4]_i_1_n_2 ;
  wire \sw_counter_reg[4]_i_1_n_3 ;
  wire \sw_counter_reg[4]_i_1_n_4 ;
  wire \sw_counter_reg[4]_i_1_n_5 ;
  wire \sw_counter_reg[4]_i_1_n_6 ;
  wire \sw_counter_reg[4]_i_1_n_7 ;
  wire \sw_counter_reg[8]_i_1_n_0 ;
  wire \sw_counter_reg[8]_i_1_n_1 ;
  wire \sw_counter_reg[8]_i_1_n_2 ;
  wire \sw_counter_reg[8]_i_1_n_3 ;
  wire \sw_counter_reg[8]_i_1_n_4 ;
  wire \sw_counter_reg[8]_i_1_n_5 ;
  wire \sw_counter_reg[8]_i_1_n_6 ;
  wire \sw_counter_reg[8]_i_1_n_7 ;
  wire [5:0]sw_counter_reg_n_0_;
  wire [15:0]sw_temp;
  wire [3:3]\NLW_key_counter_reg[28]_i_1_CO_UNCONNECTED ;
  wire [3:0]NLW_sw_counter0_carry_O_UNCONNECTED;
  wire [3:2]NLW_sw_counter0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_sw_counter0_carry__0_O_UNCONNECTED;
  wire [3:3]\NLW_sw_counter_reg[28]_i_1_CO_UNCONNECTED ;

  LUT3 #(
    .INIT(8'hF6)) 
    \key_counter[0]_i_1 
       (.I0(Key_y[3]),
        .I1(key_temp[3]),
        .I2(\key_x[3]_i_2_n_0 ),
        .O(\key_counter[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h8F000000)) 
    \key_counter[0]_i_2 
       (.I0(\key_counter[0]_i_4_n_0 ),
        .I1(\key_counter[0]_i_5_n_0 ),
        .I2(\key_counter[0]_i_6_n_0 ),
        .I3(\key_counter[0]_i_7_n_0 ),
        .I4(\key_counter[0]_i_8_n_0 ),
        .O(\key_counter[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \key_counter[0]_i_4 
       (.I0(key_counter_reg[12]),
        .I1(key_counter_reg[13]),
        .I2(key_counter_reg[15]),
        .I3(key_counter_reg[10]),
        .I4(key_counter_reg[11]),
        .O(\key_counter[0]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h5557)) 
    \key_counter[0]_i_5 
       (.I0(key_counter_reg[9]),
        .I1(key_counter_reg[6]),
        .I2(key_counter_reg[8]),
        .I3(key_counter_reg[7]),
        .O(\key_counter[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hE000000000000000)) 
    \key_counter[0]_i_6 
       (.I0(key_counter_reg[14]),
        .I1(key_counter_reg[15]),
        .I2(key_counter_reg[18]),
        .I3(key_counter_reg[19]),
        .I4(key_counter_reg[16]),
        .I5(key_counter_reg[17]),
        .O(\key_counter[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \key_counter[0]_i_7 
       (.I0(key_counter_reg[30]),
        .I1(key_counter_reg[29]),
        .I2(key_counter_reg[31]),
        .I3(key_counter_reg[26]),
        .I4(key_counter_reg[27]),
        .I5(key_counter_reg[28]),
        .O(\key_counter[0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \key_counter[0]_i_8 
       (.I0(key_counter_reg[25]),
        .I1(key_counter_reg[23]),
        .I2(key_counter_reg[24]),
        .I3(key_counter_reg[20]),
        .I4(key_counter_reg[21]),
        .I5(key_counter_reg[22]),
        .O(\key_counter[0]_i_8_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \key_counter[0]_i_9 
       (.I0(key_counter_reg_n_0_[0]),
        .O(\key_counter[0]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[0] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[0]_i_3_n_7 ),
        .Q(key_counter_reg_n_0_[0]),
        .R(\key_counter[0]_i_1_n_0 ));
  CARRY4 \key_counter_reg[0]_i_3 
       (.CI(1'b0),
        .CO({\key_counter_reg[0]_i_3_n_0 ,\key_counter_reg[0]_i_3_n_1 ,\key_counter_reg[0]_i_3_n_2 ,\key_counter_reg[0]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\key_counter_reg[0]_i_3_n_4 ,\key_counter_reg[0]_i_3_n_5 ,\key_counter_reg[0]_i_3_n_6 ,\key_counter_reg[0]_i_3_n_7 }),
        .S({key_counter_reg_n_0_[3:1],\key_counter[0]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[10] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[8]_i_1_n_5 ),
        .Q(key_counter_reg[10]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[11] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[8]_i_1_n_4 ),
        .Q(key_counter_reg[11]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[12] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[12]_i_1_n_7 ),
        .Q(key_counter_reg[12]),
        .R(\key_counter[0]_i_1_n_0 ));
  CARRY4 \key_counter_reg[12]_i_1 
       (.CI(\key_counter_reg[8]_i_1_n_0 ),
        .CO({\key_counter_reg[12]_i_1_n_0 ,\key_counter_reg[12]_i_1_n_1 ,\key_counter_reg[12]_i_1_n_2 ,\key_counter_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\key_counter_reg[12]_i_1_n_4 ,\key_counter_reg[12]_i_1_n_5 ,\key_counter_reg[12]_i_1_n_6 ,\key_counter_reg[12]_i_1_n_7 }),
        .S(key_counter_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[13] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[12]_i_1_n_6 ),
        .Q(key_counter_reg[13]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[14] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[12]_i_1_n_5 ),
        .Q(key_counter_reg[14]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[15] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[12]_i_1_n_4 ),
        .Q(key_counter_reg[15]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[16] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[16]_i_1_n_7 ),
        .Q(key_counter_reg[16]),
        .R(\key_counter[0]_i_1_n_0 ));
  CARRY4 \key_counter_reg[16]_i_1 
       (.CI(\key_counter_reg[12]_i_1_n_0 ),
        .CO({\key_counter_reg[16]_i_1_n_0 ,\key_counter_reg[16]_i_1_n_1 ,\key_counter_reg[16]_i_1_n_2 ,\key_counter_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\key_counter_reg[16]_i_1_n_4 ,\key_counter_reg[16]_i_1_n_5 ,\key_counter_reg[16]_i_1_n_6 ,\key_counter_reg[16]_i_1_n_7 }),
        .S(key_counter_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[17] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[16]_i_1_n_6 ),
        .Q(key_counter_reg[17]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[18] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[16]_i_1_n_5 ),
        .Q(key_counter_reg[18]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[19] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[16]_i_1_n_4 ),
        .Q(key_counter_reg[19]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[1] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[0]_i_3_n_6 ),
        .Q(key_counter_reg_n_0_[1]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[20] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[20]_i_1_n_7 ),
        .Q(key_counter_reg[20]),
        .R(\key_counter[0]_i_1_n_0 ));
  CARRY4 \key_counter_reg[20]_i_1 
       (.CI(\key_counter_reg[16]_i_1_n_0 ),
        .CO({\key_counter_reg[20]_i_1_n_0 ,\key_counter_reg[20]_i_1_n_1 ,\key_counter_reg[20]_i_1_n_2 ,\key_counter_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\key_counter_reg[20]_i_1_n_4 ,\key_counter_reg[20]_i_1_n_5 ,\key_counter_reg[20]_i_1_n_6 ,\key_counter_reg[20]_i_1_n_7 }),
        .S(key_counter_reg[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[21] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[20]_i_1_n_6 ),
        .Q(key_counter_reg[21]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[22] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[20]_i_1_n_5 ),
        .Q(key_counter_reg[22]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[23] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[20]_i_1_n_4 ),
        .Q(key_counter_reg[23]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[24] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[24]_i_1_n_7 ),
        .Q(key_counter_reg[24]),
        .R(\key_counter[0]_i_1_n_0 ));
  CARRY4 \key_counter_reg[24]_i_1 
       (.CI(\key_counter_reg[20]_i_1_n_0 ),
        .CO({\key_counter_reg[24]_i_1_n_0 ,\key_counter_reg[24]_i_1_n_1 ,\key_counter_reg[24]_i_1_n_2 ,\key_counter_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\key_counter_reg[24]_i_1_n_4 ,\key_counter_reg[24]_i_1_n_5 ,\key_counter_reg[24]_i_1_n_6 ,\key_counter_reg[24]_i_1_n_7 }),
        .S(key_counter_reg[27:24]));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[25] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[24]_i_1_n_6 ),
        .Q(key_counter_reg[25]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[26] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[24]_i_1_n_5 ),
        .Q(key_counter_reg[26]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[27] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[24]_i_1_n_4 ),
        .Q(key_counter_reg[27]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[28] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[28]_i_1_n_7 ),
        .Q(key_counter_reg[28]),
        .R(\key_counter[0]_i_1_n_0 ));
  CARRY4 \key_counter_reg[28]_i_1 
       (.CI(\key_counter_reg[24]_i_1_n_0 ),
        .CO({\NLW_key_counter_reg[28]_i_1_CO_UNCONNECTED [3],\key_counter_reg[28]_i_1_n_1 ,\key_counter_reg[28]_i_1_n_2 ,\key_counter_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\key_counter_reg[28]_i_1_n_4 ,\key_counter_reg[28]_i_1_n_5 ,\key_counter_reg[28]_i_1_n_6 ,\key_counter_reg[28]_i_1_n_7 }),
        .S(key_counter_reg[31:28]));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[29] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[28]_i_1_n_6 ),
        .Q(key_counter_reg[29]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[2] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[0]_i_3_n_5 ),
        .Q(key_counter_reg_n_0_[2]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[30] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[28]_i_1_n_5 ),
        .Q(key_counter_reg[30]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[31] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[28]_i_1_n_4 ),
        .Q(key_counter_reg[31]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[3] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[0]_i_3_n_4 ),
        .Q(key_counter_reg_n_0_[3]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[4] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[4]_i_1_n_7 ),
        .Q(key_counter_reg_n_0_[4]),
        .R(\key_counter[0]_i_1_n_0 ));
  CARRY4 \key_counter_reg[4]_i_1 
       (.CI(\key_counter_reg[0]_i_3_n_0 ),
        .CO({\key_counter_reg[4]_i_1_n_0 ,\key_counter_reg[4]_i_1_n_1 ,\key_counter_reg[4]_i_1_n_2 ,\key_counter_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\key_counter_reg[4]_i_1_n_4 ,\key_counter_reg[4]_i_1_n_5 ,\key_counter_reg[4]_i_1_n_6 ,\key_counter_reg[4]_i_1_n_7 }),
        .S({key_counter_reg[7:6],key_counter_reg_n_0_[5:4]}));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[5] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[4]_i_1_n_6 ),
        .Q(key_counter_reg_n_0_[5]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[6] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[4]_i_1_n_5 ),
        .Q(key_counter_reg[6]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[7] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[4]_i_1_n_4 ),
        .Q(key_counter_reg[7]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[8] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[8]_i_1_n_7 ),
        .Q(key_counter_reg[8]),
        .R(\key_counter[0]_i_1_n_0 ));
  CARRY4 \key_counter_reg[8]_i_1 
       (.CI(\key_counter_reg[4]_i_1_n_0 ),
        .CO({\key_counter_reg[8]_i_1_n_0 ,\key_counter_reg[8]_i_1_n_1 ,\key_counter_reg[8]_i_1_n_2 ,\key_counter_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\key_counter_reg[8]_i_1_n_4 ,\key_counter_reg[8]_i_1_n_5 ,\key_counter_reg[8]_i_1_n_6 ,\key_counter_reg[8]_i_1_n_7 }),
        .S(key_counter_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \key_counter_reg[9] 
       (.C(clk),
        .CE(\key_counter[0]_i_2_n_0 ),
        .D(\key_counter_reg[8]_i_1_n_6 ),
        .Q(key_counter_reg[9]),
        .R(\key_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_temp_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(Key_y[0]),
        .Q(key_temp[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \key_temp_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(Key_y[1]),
        .Q(key_temp[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \key_temp_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(Key_y[2]),
        .Q(key_temp[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \key_temp_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(Key_y[3]),
        .Q(key_temp[3]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h0009)) 
    \key_x[3]_i_1 
       (.I0(Key_y[3]),
        .I1(key_temp[3]),
        .I2(\key_x[3]_i_2_n_0 ),
        .I3(\key_counter[0]_i_2_n_0 ),
        .O(\key_x[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    \key_x[3]_i_2 
       (.I0(Key_y[0]),
        .I1(key_temp[0]),
        .I2(key_temp[2]),
        .I3(Key_y[2]),
        .I4(key_temp[1]),
        .I5(Key_y[1]),
        .O(\key_x[3]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \key_x_reg[0] 
       (.C(clk),
        .CE(\key_x[3]_i_1_n_0 ),
        .D(Key_y[0]),
        .Q(BTN_OK[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \key_x_reg[1] 
       (.C(clk),
        .CE(\key_x[3]_i_1_n_0 ),
        .D(Key_y[1]),
        .Q(BTN_OK[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \key_x_reg[2] 
       (.C(clk),
        .CE(\key_x[3]_i_1_n_0 ),
        .D(Key_y[2]),
        .Q(BTN_OK[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \key_x_reg[3] 
       (.C(clk),
        .CE(\key_x[3]_i_1_n_0 ),
        .D(Key_y[3]),
        .Q(BTN_OK[3]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000000070FFFFFF)) 
    \sw[15]_i_1 
       (.I0(\sw[15]_i_2_n_0 ),
        .I1(\sw[15]_i_3_n_0 ),
        .I2(\sw[15]_i_4_n_0 ),
        .I3(\sw[15]_i_5_n_0 ),
        .I4(\sw[15]_i_6_n_0 ),
        .I5(sw_counter0_carry__0_n_2),
        .O(\sw[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \sw[15]_i_2 
       (.I0(sw_counter_reg[12]),
        .I1(sw_counter_reg[13]),
        .I2(sw_counter_reg[15]),
        .I3(sw_counter_reg[10]),
        .I4(sw_counter_reg[11]),
        .O(\sw[15]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h5557)) 
    \sw[15]_i_3 
       (.I0(sw_counter_reg[9]),
        .I1(sw_counter_reg[6]),
        .I2(sw_counter_reg[8]),
        .I3(sw_counter_reg[7]),
        .O(\sw[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hE000000000000000)) 
    \sw[15]_i_4 
       (.I0(sw_counter_reg[14]),
        .I1(sw_counter_reg[15]),
        .I2(sw_counter_reg[18]),
        .I3(sw_counter_reg[19]),
        .I4(sw_counter_reg[16]),
        .I5(sw_counter_reg[17]),
        .O(\sw[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \sw[15]_i_5 
       (.I0(sw_counter_reg[30]),
        .I1(sw_counter_reg[29]),
        .I2(sw_counter_reg[31]),
        .I3(sw_counter_reg[26]),
        .I4(sw_counter_reg[27]),
        .I5(sw_counter_reg[28]),
        .O(\sw[15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \sw[15]_i_6 
       (.I0(sw_counter_reg[25]),
        .I1(sw_counter_reg[23]),
        .I2(sw_counter_reg[24]),
        .I3(sw_counter_reg[20]),
        .I4(sw_counter_reg[21]),
        .I5(sw_counter_reg[22]),
        .O(\sw[15]_i_6_n_0 ));
  CARRY4 sw_counter0_carry
       (.CI(1'b0),
        .CO({sw_counter0_carry_n_0,sw_counter0_carry_n_1,sw_counter0_carry_n_2,sw_counter0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b1,1'b1,1'b1,1'b1}),
        .O(NLW_sw_counter0_carry_O_UNCONNECTED[3:0]),
        .S({sw_counter0_carry_i_1_n_0,sw_counter0_carry_i_2_n_0,sw_counter0_carry_i_3_n_0,sw_counter0_carry_i_4_n_0}));
  CARRY4 sw_counter0_carry__0
       (.CI(sw_counter0_carry_n_0),
        .CO({NLW_sw_counter0_carry__0_CO_UNCONNECTED[3:2],sw_counter0_carry__0_n_2,sw_counter0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b1,1'b1}),
        .O(NLW_sw_counter0_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,sw_counter0_carry_i_1__0_n_0,sw_counter0_carry_i_2__0_n_0}));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    sw_counter0_carry_i_1
       (.I0(SW[9]),
        .I1(sw_temp[9]),
        .I2(sw_temp[11]),
        .I3(SW[11]),
        .I4(sw_temp[10]),
        .I5(SW[10]),
        .O(sw_counter0_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sw_counter0_carry_i_1__0
       (.I0(sw_temp[15]),
        .I1(SW[15]),
        .O(sw_counter0_carry_i_1__0_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    sw_counter0_carry_i_2
       (.I0(SW[6]),
        .I1(sw_temp[6]),
        .I2(sw_temp[8]),
        .I3(SW[8]),
        .I4(sw_temp[7]),
        .I5(SW[7]),
        .O(sw_counter0_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    sw_counter0_carry_i_2__0
       (.I0(SW[12]),
        .I1(sw_temp[12]),
        .I2(sw_temp[14]),
        .I3(SW[14]),
        .I4(sw_temp[13]),
        .I5(SW[13]),
        .O(sw_counter0_carry_i_2__0_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    sw_counter0_carry_i_3
       (.I0(SW[3]),
        .I1(sw_temp[3]),
        .I2(sw_temp[5]),
        .I3(SW[5]),
        .I4(sw_temp[4]),
        .I5(SW[4]),
        .O(sw_counter0_carry_i_3_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    sw_counter0_carry_i_4
       (.I0(SW[0]),
        .I1(sw_temp[0]),
        .I2(sw_temp[2]),
        .I3(SW[2]),
        .I4(sw_temp[1]),
        .I5(SW[1]),
        .O(sw_counter0_carry_i_4_n_0));
  LUT5 #(
    .INIT(32'h8F000000)) 
    \sw_counter[0]_i_1 
       (.I0(\sw[15]_i_2_n_0 ),
        .I1(\sw[15]_i_3_n_0 ),
        .I2(\sw[15]_i_4_n_0 ),
        .I3(\sw[15]_i_5_n_0 ),
        .I4(\sw[15]_i_6_n_0 ),
        .O(\sw_counter[0]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sw_counter[0]_i_3 
       (.I0(sw_counter_reg_n_0_[0]),
        .O(\sw_counter[0]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[0] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[0]_i_2_n_7 ),
        .Q(sw_counter_reg_n_0_[0]),
        .R(sw_counter0_carry__0_n_2));
  CARRY4 \sw_counter_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\sw_counter_reg[0]_i_2_n_0 ,\sw_counter_reg[0]_i_2_n_1 ,\sw_counter_reg[0]_i_2_n_2 ,\sw_counter_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\sw_counter_reg[0]_i_2_n_4 ,\sw_counter_reg[0]_i_2_n_5 ,\sw_counter_reg[0]_i_2_n_6 ,\sw_counter_reg[0]_i_2_n_7 }),
        .S({sw_counter_reg_n_0_[3:1],\sw_counter[0]_i_3_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[10] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[8]_i_1_n_5 ),
        .Q(sw_counter_reg[10]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[11] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[8]_i_1_n_4 ),
        .Q(sw_counter_reg[11]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[12] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[12]_i_1_n_7 ),
        .Q(sw_counter_reg[12]),
        .R(sw_counter0_carry__0_n_2));
  CARRY4 \sw_counter_reg[12]_i_1 
       (.CI(\sw_counter_reg[8]_i_1_n_0 ),
        .CO({\sw_counter_reg[12]_i_1_n_0 ,\sw_counter_reg[12]_i_1_n_1 ,\sw_counter_reg[12]_i_1_n_2 ,\sw_counter_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sw_counter_reg[12]_i_1_n_4 ,\sw_counter_reg[12]_i_1_n_5 ,\sw_counter_reg[12]_i_1_n_6 ,\sw_counter_reg[12]_i_1_n_7 }),
        .S(sw_counter_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[13] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[12]_i_1_n_6 ),
        .Q(sw_counter_reg[13]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[14] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[12]_i_1_n_5 ),
        .Q(sw_counter_reg[14]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[15] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[12]_i_1_n_4 ),
        .Q(sw_counter_reg[15]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[16] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[16]_i_1_n_7 ),
        .Q(sw_counter_reg[16]),
        .R(sw_counter0_carry__0_n_2));
  CARRY4 \sw_counter_reg[16]_i_1 
       (.CI(\sw_counter_reg[12]_i_1_n_0 ),
        .CO({\sw_counter_reg[16]_i_1_n_0 ,\sw_counter_reg[16]_i_1_n_1 ,\sw_counter_reg[16]_i_1_n_2 ,\sw_counter_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sw_counter_reg[16]_i_1_n_4 ,\sw_counter_reg[16]_i_1_n_5 ,\sw_counter_reg[16]_i_1_n_6 ,\sw_counter_reg[16]_i_1_n_7 }),
        .S(sw_counter_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[17] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[16]_i_1_n_6 ),
        .Q(sw_counter_reg[17]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[18] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[16]_i_1_n_5 ),
        .Q(sw_counter_reg[18]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[19] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[16]_i_1_n_4 ),
        .Q(sw_counter_reg[19]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[1] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[0]_i_2_n_6 ),
        .Q(sw_counter_reg_n_0_[1]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[20] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[20]_i_1_n_7 ),
        .Q(sw_counter_reg[20]),
        .R(sw_counter0_carry__0_n_2));
  CARRY4 \sw_counter_reg[20]_i_1 
       (.CI(\sw_counter_reg[16]_i_1_n_0 ),
        .CO({\sw_counter_reg[20]_i_1_n_0 ,\sw_counter_reg[20]_i_1_n_1 ,\sw_counter_reg[20]_i_1_n_2 ,\sw_counter_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sw_counter_reg[20]_i_1_n_4 ,\sw_counter_reg[20]_i_1_n_5 ,\sw_counter_reg[20]_i_1_n_6 ,\sw_counter_reg[20]_i_1_n_7 }),
        .S(sw_counter_reg[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[21] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[20]_i_1_n_6 ),
        .Q(sw_counter_reg[21]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[22] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[20]_i_1_n_5 ),
        .Q(sw_counter_reg[22]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[23] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[20]_i_1_n_4 ),
        .Q(sw_counter_reg[23]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[24] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[24]_i_1_n_7 ),
        .Q(sw_counter_reg[24]),
        .R(sw_counter0_carry__0_n_2));
  CARRY4 \sw_counter_reg[24]_i_1 
       (.CI(\sw_counter_reg[20]_i_1_n_0 ),
        .CO({\sw_counter_reg[24]_i_1_n_0 ,\sw_counter_reg[24]_i_1_n_1 ,\sw_counter_reg[24]_i_1_n_2 ,\sw_counter_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sw_counter_reg[24]_i_1_n_4 ,\sw_counter_reg[24]_i_1_n_5 ,\sw_counter_reg[24]_i_1_n_6 ,\sw_counter_reg[24]_i_1_n_7 }),
        .S(sw_counter_reg[27:24]));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[25] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[24]_i_1_n_6 ),
        .Q(sw_counter_reg[25]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[26] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[24]_i_1_n_5 ),
        .Q(sw_counter_reg[26]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[27] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[24]_i_1_n_4 ),
        .Q(sw_counter_reg[27]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[28] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[28]_i_1_n_7 ),
        .Q(sw_counter_reg[28]),
        .R(sw_counter0_carry__0_n_2));
  CARRY4 \sw_counter_reg[28]_i_1 
       (.CI(\sw_counter_reg[24]_i_1_n_0 ),
        .CO({\NLW_sw_counter_reg[28]_i_1_CO_UNCONNECTED [3],\sw_counter_reg[28]_i_1_n_1 ,\sw_counter_reg[28]_i_1_n_2 ,\sw_counter_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sw_counter_reg[28]_i_1_n_4 ,\sw_counter_reg[28]_i_1_n_5 ,\sw_counter_reg[28]_i_1_n_6 ,\sw_counter_reg[28]_i_1_n_7 }),
        .S(sw_counter_reg[31:28]));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[29] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[28]_i_1_n_6 ),
        .Q(sw_counter_reg[29]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[2] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[0]_i_2_n_5 ),
        .Q(sw_counter_reg_n_0_[2]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[30] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[28]_i_1_n_5 ),
        .Q(sw_counter_reg[30]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[31] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[28]_i_1_n_4 ),
        .Q(sw_counter_reg[31]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[3] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[0]_i_2_n_4 ),
        .Q(sw_counter_reg_n_0_[3]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[4] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[4]_i_1_n_7 ),
        .Q(sw_counter_reg_n_0_[4]),
        .R(sw_counter0_carry__0_n_2));
  CARRY4 \sw_counter_reg[4]_i_1 
       (.CI(\sw_counter_reg[0]_i_2_n_0 ),
        .CO({\sw_counter_reg[4]_i_1_n_0 ,\sw_counter_reg[4]_i_1_n_1 ,\sw_counter_reg[4]_i_1_n_2 ,\sw_counter_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sw_counter_reg[4]_i_1_n_4 ,\sw_counter_reg[4]_i_1_n_5 ,\sw_counter_reg[4]_i_1_n_6 ,\sw_counter_reg[4]_i_1_n_7 }),
        .S({sw_counter_reg[7:6],sw_counter_reg_n_0_[5:4]}));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[5] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[4]_i_1_n_6 ),
        .Q(sw_counter_reg_n_0_[5]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[6] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[4]_i_1_n_5 ),
        .Q(sw_counter_reg[6]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[7] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[4]_i_1_n_4 ),
        .Q(sw_counter_reg[7]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[8] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[8]_i_1_n_7 ),
        .Q(sw_counter_reg[8]),
        .R(sw_counter0_carry__0_n_2));
  CARRY4 \sw_counter_reg[8]_i_1 
       (.CI(\sw_counter_reg[4]_i_1_n_0 ),
        .CO({\sw_counter_reg[8]_i_1_n_0 ,\sw_counter_reg[8]_i_1_n_1 ,\sw_counter_reg[8]_i_1_n_2 ,\sw_counter_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sw_counter_reg[8]_i_1_n_4 ,\sw_counter_reg[8]_i_1_n_5 ,\sw_counter_reg[8]_i_1_n_6 ,\sw_counter_reg[8]_i_1_n_7 }),
        .S(sw_counter_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \sw_counter_reg[9] 
       (.C(clk),
        .CE(\sw_counter[0]_i_1_n_0 ),
        .D(\sw_counter_reg[8]_i_1_n_6 ),
        .Q(sw_counter_reg[9]),
        .R(sw_counter0_carry__0_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[0] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[0]),
        .Q(SW_OK[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[10] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[10]),
        .Q(SW_OK[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[11] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[11]),
        .Q(SW_OK[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[12] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[12]),
        .Q(SW_OK[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[13] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[13]),
        .Q(SW_OK[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[14] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[14]),
        .Q(SW_OK[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[15] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[15]),
        .Q(SW_OK[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[1] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[1]),
        .Q(SW_OK[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[2] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[2]),
        .Q(SW_OK[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[3] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[3]),
        .Q(SW_OK[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[4] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[4]),
        .Q(SW_OK[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[5] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[5]),
        .Q(SW_OK[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[6] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[6]),
        .Q(SW_OK[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[7] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[7]),
        .Q(SW_OK[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[8] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[8]),
        .Q(SW_OK[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_reg[9] 
       (.C(clk),
        .CE(\sw[15]_i_1_n_0 ),
        .D(SW[9]),
        .Q(SW_OK[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[0]),
        .Q(sw_temp[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[10]),
        .Q(sw_temp[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[11]),
        .Q(sw_temp[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[12]),
        .Q(sw_temp[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[13]),
        .Q(sw_temp[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[14]),
        .Q(sw_temp[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[15]),
        .Q(sw_temp[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[1]),
        .Q(sw_temp[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[2]),
        .Q(sw_temp[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[3]),
        .Q(sw_temp[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[4]),
        .Q(sw_temp[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[5]),
        .Q(sw_temp[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[6]),
        .Q(sw_temp[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[7]),
        .Q(sw_temp[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[8]),
        .Q(sw_temp[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sw_temp_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(SW[9]),
        .Q(sw_temp[9]),
        .R(1'b0));
endmodule

(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module SAnti_jitter
   (CR,
    Key_ready,
    RSTN,
    clk,
    readn,
    rst,
    BTN_OK,
    Key_out,
    Key_x,
    Key_y,
    SW,
    SW_OK,
    pulse_out);
  output CR;
  output Key_ready;
  input RSTN;
  input clk;
  input readn;
  output rst;
  output [3:0]BTN_OK;
  output [4:0]Key_out;
  output [4:0]Key_x;
  input [3:0]Key_y;
  input [15:0]SW;
  output [15:0]SW_OK;
  output [3:0]pulse_out;

  wire [3:0]BTN_OK;
  wire [3:0]Key_y;
  wire RSTN;
  wire [15:0]SW;
  wire [15:0]SW_OK;
  wire clk;
  wire rst;

  LUT1 #(
    .INIT(2'h1)) 
    rst_INST_0
       (.I0(RSTN),
        .O(rst));
  InputAntiJitter u1
       (.BTN_OK(BTN_OK),
        .Key_y(Key_y),
        .SW(SW),
        .SW_OK(SW_OK),
        .clk(clk));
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
