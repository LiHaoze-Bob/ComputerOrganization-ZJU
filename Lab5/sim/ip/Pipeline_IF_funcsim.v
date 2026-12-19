// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Wed Dec 16 14:16:57 2026
// Host        : sychostar-virtual-machine running 64-bit Ubuntu 20.04 LTS
// Command     : write_verilog -force -mode funcsim /home/sychostar/CO-ZJU/Lab5/sim/ip/Pipeline_IF_funcsim.v
// Design      : Pipeline_IF
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module Pipeline_IF
   (PCSrc,
    clk_IF,
    en_IF,
    rst_IF,
    PC_in_IF,
    PC_out_IF);
  input PCSrc;
  input clk_IF;
  input en_IF;
  input rst_IF;
  input [31:0]PC_in_IF;
  output [31:0]PC_out_IF;

  wire PCSrc;
  wire [31:0]PC_in_IF;
  wire [31:0]PC_out_IF;
  wire clk_IF;
  wire en_IF;
  wire rst_IF;

  REG32 REG32_U
       (.PCSrc(PCSrc),
        .PC_in_IF(PC_in_IF),
        .PC_out_IF(PC_out_IF),
        .clk_IF(clk_IF),
        .en_IF(en_IF),
        .rst_IF(rst_IF));
endmodule

module REG32
   (PCSrc,
    clk_IF,
    en_IF,
    rst_IF,
    PC_in_IF,
    PC_out_IF);
  input PCSrc;
  input clk_IF;
  input en_IF;
  input rst_IF;
  input [31:0]PC_in_IF;
  output [31:0]PC_out_IF;

  wire PCSrc;
  wire [31:0]PC_in_IF;
  wire [31:0]PC_out_IF;
  wire \Q[0]_i_1_n_0 ;
  wire \Q[12]_i_2_n_0 ;
  wire \Q[12]_i_3_n_0 ;
  wire \Q[12]_i_4_n_0 ;
  wire \Q[12]_i_5_n_0 ;
  wire \Q[16]_i_2_n_0 ;
  wire \Q[16]_i_3_n_0 ;
  wire \Q[16]_i_4_n_0 ;
  wire \Q[16]_i_5_n_0 ;
  wire \Q[20]_i_2_n_0 ;
  wire \Q[20]_i_3_n_0 ;
  wire \Q[20]_i_4_n_0 ;
  wire \Q[20]_i_5_n_0 ;
  wire \Q[24]_i_2_n_0 ;
  wire \Q[24]_i_3_n_0 ;
  wire \Q[24]_i_4_n_0 ;
  wire \Q[24]_i_5_n_0 ;
  wire \Q[28]_i_2_n_0 ;
  wire \Q[28]_i_3_n_0 ;
  wire \Q[28]_i_4_n_0 ;
  wire \Q[28]_i_5_n_0 ;
  wire \Q[31]_i_2_n_0 ;
  wire \Q[31]_i_3_n_0 ;
  wire \Q[31]_i_4_n_0 ;
  wire \Q[4]_i_2_n_0 ;
  wire \Q[4]_i_3_n_0 ;
  wire \Q[4]_i_4_n_0 ;
  wire \Q[4]_i_5_n_0 ;
  wire \Q[4]_i_6_n_0 ;
  wire \Q[8]_i_2_n_0 ;
  wire \Q[8]_i_3_n_0 ;
  wire \Q[8]_i_4_n_0 ;
  wire \Q[8]_i_5_n_0 ;
  wire \Q_reg[12]_i_1_n_0 ;
  wire \Q_reg[12]_i_1_n_1 ;
  wire \Q_reg[12]_i_1_n_2 ;
  wire \Q_reg[12]_i_1_n_3 ;
  wire \Q_reg[12]_i_1_n_4 ;
  wire \Q_reg[12]_i_1_n_5 ;
  wire \Q_reg[12]_i_1_n_6 ;
  wire \Q_reg[12]_i_1_n_7 ;
  wire \Q_reg[16]_i_1_n_0 ;
  wire \Q_reg[16]_i_1_n_1 ;
  wire \Q_reg[16]_i_1_n_2 ;
  wire \Q_reg[16]_i_1_n_3 ;
  wire \Q_reg[16]_i_1_n_4 ;
  wire \Q_reg[16]_i_1_n_5 ;
  wire \Q_reg[16]_i_1_n_6 ;
  wire \Q_reg[16]_i_1_n_7 ;
  wire \Q_reg[20]_i_1_n_0 ;
  wire \Q_reg[20]_i_1_n_1 ;
  wire \Q_reg[20]_i_1_n_2 ;
  wire \Q_reg[20]_i_1_n_3 ;
  wire \Q_reg[20]_i_1_n_4 ;
  wire \Q_reg[20]_i_1_n_5 ;
  wire \Q_reg[20]_i_1_n_6 ;
  wire \Q_reg[20]_i_1_n_7 ;
  wire \Q_reg[24]_i_1_n_0 ;
  wire \Q_reg[24]_i_1_n_1 ;
  wire \Q_reg[24]_i_1_n_2 ;
  wire \Q_reg[24]_i_1_n_3 ;
  wire \Q_reg[24]_i_1_n_4 ;
  wire \Q_reg[24]_i_1_n_5 ;
  wire \Q_reg[24]_i_1_n_6 ;
  wire \Q_reg[24]_i_1_n_7 ;
  wire \Q_reg[28]_i_1_n_0 ;
  wire \Q_reg[28]_i_1_n_1 ;
  wire \Q_reg[28]_i_1_n_2 ;
  wire \Q_reg[28]_i_1_n_3 ;
  wire \Q_reg[28]_i_1_n_4 ;
  wire \Q_reg[28]_i_1_n_5 ;
  wire \Q_reg[28]_i_1_n_6 ;
  wire \Q_reg[28]_i_1_n_7 ;
  wire \Q_reg[31]_i_1_n_2 ;
  wire \Q_reg[31]_i_1_n_3 ;
  wire \Q_reg[31]_i_1_n_5 ;
  wire \Q_reg[31]_i_1_n_6 ;
  wire \Q_reg[31]_i_1_n_7 ;
  wire \Q_reg[4]_i_1_n_0 ;
  wire \Q_reg[4]_i_1_n_1 ;
  wire \Q_reg[4]_i_1_n_2 ;
  wire \Q_reg[4]_i_1_n_3 ;
  wire \Q_reg[4]_i_1_n_4 ;
  wire \Q_reg[4]_i_1_n_5 ;
  wire \Q_reg[4]_i_1_n_6 ;
  wire \Q_reg[4]_i_1_n_7 ;
  wire \Q_reg[8]_i_1_n_0 ;
  wire \Q_reg[8]_i_1_n_1 ;
  wire \Q_reg[8]_i_1_n_2 ;
  wire \Q_reg[8]_i_1_n_3 ;
  wire \Q_reg[8]_i_1_n_4 ;
  wire \Q_reg[8]_i_1_n_5 ;
  wire \Q_reg[8]_i_1_n_6 ;
  wire \Q_reg[8]_i_1_n_7 ;
  wire clk_IF;
  wire en_IF;
  wire rst_IF;
  wire [3:2]\NLW_Q_reg[31]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_Q_reg[31]_i_1_O_UNCONNECTED ;

  LUT3 #(
    .INIT(8'hB8)) 
    \Q[0]_i_1 
       (.I0(PC_in_IF[0]),
        .I1(PCSrc),
        .I2(PC_out_IF[0]),
        .O(\Q[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[12]_i_2 
       (.I0(PC_in_IF[12]),
        .I1(PCSrc),
        .I2(PC_out_IF[12]),
        .O(\Q[12]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[12]_i_3 
       (.I0(PC_in_IF[11]),
        .I1(PCSrc),
        .I2(PC_out_IF[11]),
        .O(\Q[12]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[12]_i_4 
       (.I0(PC_in_IF[10]),
        .I1(PCSrc),
        .I2(PC_out_IF[10]),
        .O(\Q[12]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[12]_i_5 
       (.I0(PC_in_IF[9]),
        .I1(PCSrc),
        .I2(PC_out_IF[9]),
        .O(\Q[12]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[16]_i_2 
       (.I0(PC_in_IF[16]),
        .I1(PCSrc),
        .I2(PC_out_IF[16]),
        .O(\Q[16]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[16]_i_3 
       (.I0(PC_in_IF[15]),
        .I1(PCSrc),
        .I2(PC_out_IF[15]),
        .O(\Q[16]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[16]_i_4 
       (.I0(PC_in_IF[14]),
        .I1(PCSrc),
        .I2(PC_out_IF[14]),
        .O(\Q[16]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[16]_i_5 
       (.I0(PC_in_IF[13]),
        .I1(PCSrc),
        .I2(PC_out_IF[13]),
        .O(\Q[16]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[20]_i_2 
       (.I0(PC_in_IF[20]),
        .I1(PCSrc),
        .I2(PC_out_IF[20]),
        .O(\Q[20]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[20]_i_3 
       (.I0(PC_in_IF[19]),
        .I1(PCSrc),
        .I2(PC_out_IF[19]),
        .O(\Q[20]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[20]_i_4 
       (.I0(PC_in_IF[18]),
        .I1(PCSrc),
        .I2(PC_out_IF[18]),
        .O(\Q[20]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[20]_i_5 
       (.I0(PC_in_IF[17]),
        .I1(PCSrc),
        .I2(PC_out_IF[17]),
        .O(\Q[20]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[24]_i_2 
       (.I0(PC_in_IF[24]),
        .I1(PCSrc),
        .I2(PC_out_IF[24]),
        .O(\Q[24]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[24]_i_3 
       (.I0(PC_in_IF[23]),
        .I1(PCSrc),
        .I2(PC_out_IF[23]),
        .O(\Q[24]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[24]_i_4 
       (.I0(PC_in_IF[22]),
        .I1(PCSrc),
        .I2(PC_out_IF[22]),
        .O(\Q[24]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[24]_i_5 
       (.I0(PC_in_IF[21]),
        .I1(PCSrc),
        .I2(PC_out_IF[21]),
        .O(\Q[24]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[28]_i_2 
       (.I0(PC_in_IF[28]),
        .I1(PCSrc),
        .I2(PC_out_IF[28]),
        .O(\Q[28]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[28]_i_3 
       (.I0(PC_in_IF[27]),
        .I1(PCSrc),
        .I2(PC_out_IF[27]),
        .O(\Q[28]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[28]_i_4 
       (.I0(PC_in_IF[26]),
        .I1(PCSrc),
        .I2(PC_out_IF[26]),
        .O(\Q[28]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[28]_i_5 
       (.I0(PC_in_IF[25]),
        .I1(PCSrc),
        .I2(PC_out_IF[25]),
        .O(\Q[28]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[31]_i_2 
       (.I0(PC_in_IF[31]),
        .I1(PCSrc),
        .I2(PC_out_IF[31]),
        .O(\Q[31]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[31]_i_3 
       (.I0(PC_in_IF[30]),
        .I1(PCSrc),
        .I2(PC_out_IF[30]),
        .O(\Q[31]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[31]_i_4 
       (.I0(PC_in_IF[29]),
        .I1(PCSrc),
        .I2(PC_out_IF[29]),
        .O(\Q[31]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[4]_i_2 
       (.I0(PC_in_IF[2]),
        .I1(PCSrc),
        .I2(PC_out_IF[2]),
        .O(\Q[4]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[4]_i_3 
       (.I0(PC_in_IF[4]),
        .I1(PCSrc),
        .I2(PC_out_IF[4]),
        .O(\Q[4]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[4]_i_4 
       (.I0(PC_in_IF[3]),
        .I1(PCSrc),
        .I2(PC_out_IF[3]),
        .O(\Q[4]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \Q[4]_i_5 
       (.I0(PC_out_IF[2]),
        .I1(PC_in_IF[2]),
        .I2(PCSrc),
        .O(\Q[4]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[4]_i_6 
       (.I0(PC_in_IF[1]),
        .I1(PCSrc),
        .I2(PC_out_IF[1]),
        .O(\Q[4]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[8]_i_2 
       (.I0(PC_in_IF[8]),
        .I1(PCSrc),
        .I2(PC_out_IF[8]),
        .O(\Q[8]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[8]_i_3 
       (.I0(PC_in_IF[7]),
        .I1(PCSrc),
        .I2(PC_out_IF[7]),
        .O(\Q[8]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[8]_i_4 
       (.I0(PC_in_IF[6]),
        .I1(PCSrc),
        .I2(PC_out_IF[6]),
        .O(\Q[8]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \Q[8]_i_5 
       (.I0(PC_in_IF[5]),
        .I1(PCSrc),
        .I2(PC_out_IF[5]),
        .O(\Q[8]_i_5_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[0] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q[0]_i_1_n_0 ),
        .Q(PC_out_IF[0]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[10] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[12]_i_1_n_6 ),
        .Q(PC_out_IF[10]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[11] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[12]_i_1_n_5 ),
        .Q(PC_out_IF[11]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[12] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[12]_i_1_n_4 ),
        .Q(PC_out_IF[12]));
  CARRY4 \Q_reg[12]_i_1 
       (.CI(\Q_reg[8]_i_1_n_0 ),
        .CO({\Q_reg[12]_i_1_n_0 ,\Q_reg[12]_i_1_n_1 ,\Q_reg[12]_i_1_n_2 ,\Q_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\Q_reg[12]_i_1_n_4 ,\Q_reg[12]_i_1_n_5 ,\Q_reg[12]_i_1_n_6 ,\Q_reg[12]_i_1_n_7 }),
        .S({\Q[12]_i_2_n_0 ,\Q[12]_i_3_n_0 ,\Q[12]_i_4_n_0 ,\Q[12]_i_5_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[13] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[16]_i_1_n_7 ),
        .Q(PC_out_IF[13]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[14] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[16]_i_1_n_6 ),
        .Q(PC_out_IF[14]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[15] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[16]_i_1_n_5 ),
        .Q(PC_out_IF[15]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[16] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[16]_i_1_n_4 ),
        .Q(PC_out_IF[16]));
  CARRY4 \Q_reg[16]_i_1 
       (.CI(\Q_reg[12]_i_1_n_0 ),
        .CO({\Q_reg[16]_i_1_n_0 ,\Q_reg[16]_i_1_n_1 ,\Q_reg[16]_i_1_n_2 ,\Q_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\Q_reg[16]_i_1_n_4 ,\Q_reg[16]_i_1_n_5 ,\Q_reg[16]_i_1_n_6 ,\Q_reg[16]_i_1_n_7 }),
        .S({\Q[16]_i_2_n_0 ,\Q[16]_i_3_n_0 ,\Q[16]_i_4_n_0 ,\Q[16]_i_5_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[17] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[20]_i_1_n_7 ),
        .Q(PC_out_IF[17]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[18] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[20]_i_1_n_6 ),
        .Q(PC_out_IF[18]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[19] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[20]_i_1_n_5 ),
        .Q(PC_out_IF[19]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[1] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[4]_i_1_n_7 ),
        .Q(PC_out_IF[1]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[20] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[20]_i_1_n_4 ),
        .Q(PC_out_IF[20]));
  CARRY4 \Q_reg[20]_i_1 
       (.CI(\Q_reg[16]_i_1_n_0 ),
        .CO({\Q_reg[20]_i_1_n_0 ,\Q_reg[20]_i_1_n_1 ,\Q_reg[20]_i_1_n_2 ,\Q_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\Q_reg[20]_i_1_n_4 ,\Q_reg[20]_i_1_n_5 ,\Q_reg[20]_i_1_n_6 ,\Q_reg[20]_i_1_n_7 }),
        .S({\Q[20]_i_2_n_0 ,\Q[20]_i_3_n_0 ,\Q[20]_i_4_n_0 ,\Q[20]_i_5_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[21] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[24]_i_1_n_7 ),
        .Q(PC_out_IF[21]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[22] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[24]_i_1_n_6 ),
        .Q(PC_out_IF[22]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[23] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[24]_i_1_n_5 ),
        .Q(PC_out_IF[23]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[24] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[24]_i_1_n_4 ),
        .Q(PC_out_IF[24]));
  CARRY4 \Q_reg[24]_i_1 
       (.CI(\Q_reg[20]_i_1_n_0 ),
        .CO({\Q_reg[24]_i_1_n_0 ,\Q_reg[24]_i_1_n_1 ,\Q_reg[24]_i_1_n_2 ,\Q_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\Q_reg[24]_i_1_n_4 ,\Q_reg[24]_i_1_n_5 ,\Q_reg[24]_i_1_n_6 ,\Q_reg[24]_i_1_n_7 }),
        .S({\Q[24]_i_2_n_0 ,\Q[24]_i_3_n_0 ,\Q[24]_i_4_n_0 ,\Q[24]_i_5_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[25] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[28]_i_1_n_7 ),
        .Q(PC_out_IF[25]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[26] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[28]_i_1_n_6 ),
        .Q(PC_out_IF[26]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[27] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[28]_i_1_n_5 ),
        .Q(PC_out_IF[27]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[28] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[28]_i_1_n_4 ),
        .Q(PC_out_IF[28]));
  CARRY4 \Q_reg[28]_i_1 
       (.CI(\Q_reg[24]_i_1_n_0 ),
        .CO({\Q_reg[28]_i_1_n_0 ,\Q_reg[28]_i_1_n_1 ,\Q_reg[28]_i_1_n_2 ,\Q_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\Q_reg[28]_i_1_n_4 ,\Q_reg[28]_i_1_n_5 ,\Q_reg[28]_i_1_n_6 ,\Q_reg[28]_i_1_n_7 }),
        .S({\Q[28]_i_2_n_0 ,\Q[28]_i_3_n_0 ,\Q[28]_i_4_n_0 ,\Q[28]_i_5_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[29] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[31]_i_1_n_7 ),
        .Q(PC_out_IF[29]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[2] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[4]_i_1_n_6 ),
        .Q(PC_out_IF[2]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[30] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[31]_i_1_n_6 ),
        .Q(PC_out_IF[30]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[31] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[31]_i_1_n_5 ),
        .Q(PC_out_IF[31]));
  CARRY4 \Q_reg[31]_i_1 
       (.CI(\Q_reg[28]_i_1_n_0 ),
        .CO({\NLW_Q_reg[31]_i_1_CO_UNCONNECTED [3:2],\Q_reg[31]_i_1_n_2 ,\Q_reg[31]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_Q_reg[31]_i_1_O_UNCONNECTED [3],\Q_reg[31]_i_1_n_5 ,\Q_reg[31]_i_1_n_6 ,\Q_reg[31]_i_1_n_7 }),
        .S({1'b0,\Q[31]_i_2_n_0 ,\Q[31]_i_3_n_0 ,\Q[31]_i_4_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[3] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[4]_i_1_n_5 ),
        .Q(PC_out_IF[3]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[4] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[4]_i_1_n_4 ),
        .Q(PC_out_IF[4]));
  CARRY4 \Q_reg[4]_i_1 
       (.CI(1'b0),
        .CO({\Q_reg[4]_i_1_n_0 ,\Q_reg[4]_i_1_n_1 ,\Q_reg[4]_i_1_n_2 ,\Q_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\Q[4]_i_2_n_0 ,1'b0}),
        .O({\Q_reg[4]_i_1_n_4 ,\Q_reg[4]_i_1_n_5 ,\Q_reg[4]_i_1_n_6 ,\Q_reg[4]_i_1_n_7 }),
        .S({\Q[4]_i_3_n_0 ,\Q[4]_i_4_n_0 ,\Q[4]_i_5_n_0 ,\Q[4]_i_6_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[5] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[8]_i_1_n_7 ),
        .Q(PC_out_IF[5]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[6] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[8]_i_1_n_6 ),
        .Q(PC_out_IF[6]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[7] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[8]_i_1_n_5 ),
        .Q(PC_out_IF[7]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[8] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[8]_i_1_n_4 ),
        .Q(PC_out_IF[8]));
  CARRY4 \Q_reg[8]_i_1 
       (.CI(\Q_reg[4]_i_1_n_0 ),
        .CO({\Q_reg[8]_i_1_n_0 ,\Q_reg[8]_i_1_n_1 ,\Q_reg[8]_i_1_n_2 ,\Q_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\Q_reg[8]_i_1_n_4 ,\Q_reg[8]_i_1_n_5 ,\Q_reg[8]_i_1_n_6 ,\Q_reg[8]_i_1_n_7 }),
        .S({\Q[8]_i_2_n_0 ,\Q[8]_i_3_n_0 ,\Q[8]_i_4_n_0 ,\Q[8]_i_5_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[9] 
       (.C(clk_IF),
        .CE(en_IF),
        .CLR(rst_IF),
        .D(\Q_reg[12]_i_1_n_7 ),
        .Q(PC_out_IF[9]));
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
