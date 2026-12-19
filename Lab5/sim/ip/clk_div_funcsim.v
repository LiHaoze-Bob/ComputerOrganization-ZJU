// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Wed Dec 16 14:17:03 2026
// Host        : sychostar-virtual-machine running 64-bit Ubuntu 20.04 LTS
// Command     : write_verilog -force -mode funcsim /home/sychostar/CO-ZJU/Lab5/sim/ip/clk_div_funcsim.v
// Design      : clk_div
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module clk_div
   (Clk_CPU,
    STEP,
    SW2,
    SW8,
    clk,
    rst,
    clkdiv);
  output Clk_CPU;
  input STEP;
  input SW2;
  input SW8;
  input clk;
  input rst;
  output [31:0]clkdiv;

  wire Clk_CPU;
  wire STEP;
  wire SW2;
  wire SW8;
  wire clk;
  wire [31:0]clkdiv;
  wire \clkdiv[3]_i_2_n_0 ;
  wire \clkdiv_reg[11]_i_1_n_0 ;
  wire \clkdiv_reg[11]_i_1_n_1 ;
  wire \clkdiv_reg[11]_i_1_n_2 ;
  wire \clkdiv_reg[11]_i_1_n_3 ;
  wire \clkdiv_reg[11]_i_1_n_4 ;
  wire \clkdiv_reg[11]_i_1_n_5 ;
  wire \clkdiv_reg[11]_i_1_n_6 ;
  wire \clkdiv_reg[11]_i_1_n_7 ;
  wire \clkdiv_reg[15]_i_1_n_0 ;
  wire \clkdiv_reg[15]_i_1_n_1 ;
  wire \clkdiv_reg[15]_i_1_n_2 ;
  wire \clkdiv_reg[15]_i_1_n_3 ;
  wire \clkdiv_reg[15]_i_1_n_4 ;
  wire \clkdiv_reg[15]_i_1_n_5 ;
  wire \clkdiv_reg[15]_i_1_n_6 ;
  wire \clkdiv_reg[15]_i_1_n_7 ;
  wire \clkdiv_reg[19]_i_1_n_0 ;
  wire \clkdiv_reg[19]_i_1_n_1 ;
  wire \clkdiv_reg[19]_i_1_n_2 ;
  wire \clkdiv_reg[19]_i_1_n_3 ;
  wire \clkdiv_reg[19]_i_1_n_4 ;
  wire \clkdiv_reg[19]_i_1_n_5 ;
  wire \clkdiv_reg[19]_i_1_n_6 ;
  wire \clkdiv_reg[19]_i_1_n_7 ;
  wire \clkdiv_reg[23]_i_1_n_0 ;
  wire \clkdiv_reg[23]_i_1_n_1 ;
  wire \clkdiv_reg[23]_i_1_n_2 ;
  wire \clkdiv_reg[23]_i_1_n_3 ;
  wire \clkdiv_reg[23]_i_1_n_4 ;
  wire \clkdiv_reg[23]_i_1_n_5 ;
  wire \clkdiv_reg[23]_i_1_n_6 ;
  wire \clkdiv_reg[23]_i_1_n_7 ;
  wire \clkdiv_reg[27]_i_1_n_0 ;
  wire \clkdiv_reg[27]_i_1_n_1 ;
  wire \clkdiv_reg[27]_i_1_n_2 ;
  wire \clkdiv_reg[27]_i_1_n_3 ;
  wire \clkdiv_reg[27]_i_1_n_4 ;
  wire \clkdiv_reg[27]_i_1_n_5 ;
  wire \clkdiv_reg[27]_i_1_n_6 ;
  wire \clkdiv_reg[27]_i_1_n_7 ;
  wire \clkdiv_reg[31]_i_1_n_1 ;
  wire \clkdiv_reg[31]_i_1_n_2 ;
  wire \clkdiv_reg[31]_i_1_n_3 ;
  wire \clkdiv_reg[31]_i_1_n_4 ;
  wire \clkdiv_reg[31]_i_1_n_5 ;
  wire \clkdiv_reg[31]_i_1_n_6 ;
  wire \clkdiv_reg[31]_i_1_n_7 ;
  wire \clkdiv_reg[3]_i_1_n_0 ;
  wire \clkdiv_reg[3]_i_1_n_1 ;
  wire \clkdiv_reg[3]_i_1_n_2 ;
  wire \clkdiv_reg[3]_i_1_n_3 ;
  wire \clkdiv_reg[3]_i_1_n_4 ;
  wire \clkdiv_reg[3]_i_1_n_5 ;
  wire \clkdiv_reg[3]_i_1_n_6 ;
  wire \clkdiv_reg[3]_i_1_n_7 ;
  wire \clkdiv_reg[7]_i_1_n_0 ;
  wire \clkdiv_reg[7]_i_1_n_1 ;
  wire \clkdiv_reg[7]_i_1_n_2 ;
  wire \clkdiv_reg[7]_i_1_n_3 ;
  wire \clkdiv_reg[7]_i_1_n_4 ;
  wire \clkdiv_reg[7]_i_1_n_5 ;
  wire \clkdiv_reg[7]_i_1_n_6 ;
  wire \clkdiv_reg[7]_i_1_n_7 ;
  wire rst;
  wire [3:3]\NLW_clkdiv_reg[31]_i_1_CO_UNCONNECTED ;

  LUT5 #(
    .INIT(32'hB8BBB888)) 
    Clk_CPU_INST_0
       (.I0(STEP),
        .I1(SW8),
        .I2(clkdiv[24]),
        .I3(SW2),
        .I4(clkdiv[2]),
        .O(Clk_CPU));
  LUT1 #(
    .INIT(2'h1)) 
    \clkdiv[3]_i_2 
       (.I0(clkdiv[0]),
        .O(\clkdiv[3]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[3]_i_1_n_7 ),
        .Q(clkdiv[0]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[11]_i_1_n_5 ),
        .Q(clkdiv[10]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[11]_i_1_n_4 ),
        .Q(clkdiv[11]));
  CARRY4 \clkdiv_reg[11]_i_1 
       (.CI(\clkdiv_reg[7]_i_1_n_0 ),
        .CO({\clkdiv_reg[11]_i_1_n_0 ,\clkdiv_reg[11]_i_1_n_1 ,\clkdiv_reg[11]_i_1_n_2 ,\clkdiv_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\clkdiv_reg[11]_i_1_n_4 ,\clkdiv_reg[11]_i_1_n_5 ,\clkdiv_reg[11]_i_1_n_6 ,\clkdiv_reg[11]_i_1_n_7 }),
        .S(clkdiv[11:8]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[15]_i_1_n_7 ),
        .Q(clkdiv[12]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[15]_i_1_n_6 ),
        .Q(clkdiv[13]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[15]_i_1_n_5 ),
        .Q(clkdiv[14]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[15]_i_1_n_4 ),
        .Q(clkdiv[15]));
  CARRY4 \clkdiv_reg[15]_i_1 
       (.CI(\clkdiv_reg[11]_i_1_n_0 ),
        .CO({\clkdiv_reg[15]_i_1_n_0 ,\clkdiv_reg[15]_i_1_n_1 ,\clkdiv_reg[15]_i_1_n_2 ,\clkdiv_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\clkdiv_reg[15]_i_1_n_4 ,\clkdiv_reg[15]_i_1_n_5 ,\clkdiv_reg[15]_i_1_n_6 ,\clkdiv_reg[15]_i_1_n_7 }),
        .S(clkdiv[15:12]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[19]_i_1_n_7 ),
        .Q(clkdiv[16]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[19]_i_1_n_6 ),
        .Q(clkdiv[17]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[19]_i_1_n_5 ),
        .Q(clkdiv[18]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[19]_i_1_n_4 ),
        .Q(clkdiv[19]));
  CARRY4 \clkdiv_reg[19]_i_1 
       (.CI(\clkdiv_reg[15]_i_1_n_0 ),
        .CO({\clkdiv_reg[19]_i_1_n_0 ,\clkdiv_reg[19]_i_1_n_1 ,\clkdiv_reg[19]_i_1_n_2 ,\clkdiv_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\clkdiv_reg[19]_i_1_n_4 ,\clkdiv_reg[19]_i_1_n_5 ,\clkdiv_reg[19]_i_1_n_6 ,\clkdiv_reg[19]_i_1_n_7 }),
        .S(clkdiv[19:16]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[3]_i_1_n_6 ),
        .Q(clkdiv[1]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[23]_i_1_n_7 ),
        .Q(clkdiv[20]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[23]_i_1_n_6 ),
        .Q(clkdiv[21]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[23]_i_1_n_5 ),
        .Q(clkdiv[22]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[23]_i_1_n_4 ),
        .Q(clkdiv[23]));
  CARRY4 \clkdiv_reg[23]_i_1 
       (.CI(\clkdiv_reg[19]_i_1_n_0 ),
        .CO({\clkdiv_reg[23]_i_1_n_0 ,\clkdiv_reg[23]_i_1_n_1 ,\clkdiv_reg[23]_i_1_n_2 ,\clkdiv_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\clkdiv_reg[23]_i_1_n_4 ,\clkdiv_reg[23]_i_1_n_5 ,\clkdiv_reg[23]_i_1_n_6 ,\clkdiv_reg[23]_i_1_n_7 }),
        .S(clkdiv[23:20]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[27]_i_1_n_7 ),
        .Q(clkdiv[24]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[27]_i_1_n_6 ),
        .Q(clkdiv[25]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[27]_i_1_n_5 ),
        .Q(clkdiv[26]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[27]_i_1_n_4 ),
        .Q(clkdiv[27]));
  CARRY4 \clkdiv_reg[27]_i_1 
       (.CI(\clkdiv_reg[23]_i_1_n_0 ),
        .CO({\clkdiv_reg[27]_i_1_n_0 ,\clkdiv_reg[27]_i_1_n_1 ,\clkdiv_reg[27]_i_1_n_2 ,\clkdiv_reg[27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\clkdiv_reg[27]_i_1_n_4 ,\clkdiv_reg[27]_i_1_n_5 ,\clkdiv_reg[27]_i_1_n_6 ,\clkdiv_reg[27]_i_1_n_7 }),
        .S(clkdiv[27:24]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[31]_i_1_n_7 ),
        .Q(clkdiv[28]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[31]_i_1_n_6 ),
        .Q(clkdiv[29]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[3]_i_1_n_5 ),
        .Q(clkdiv[2]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[31]_i_1_n_5 ),
        .Q(clkdiv[30]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[31]_i_1_n_4 ),
        .Q(clkdiv[31]));
  CARRY4 \clkdiv_reg[31]_i_1 
       (.CI(\clkdiv_reg[27]_i_1_n_0 ),
        .CO({\NLW_clkdiv_reg[31]_i_1_CO_UNCONNECTED [3],\clkdiv_reg[31]_i_1_n_1 ,\clkdiv_reg[31]_i_1_n_2 ,\clkdiv_reg[31]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\clkdiv_reg[31]_i_1_n_4 ,\clkdiv_reg[31]_i_1_n_5 ,\clkdiv_reg[31]_i_1_n_6 ,\clkdiv_reg[31]_i_1_n_7 }),
        .S(clkdiv[31:28]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[3]_i_1_n_4 ),
        .Q(clkdiv[3]));
  CARRY4 \clkdiv_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\clkdiv_reg[3]_i_1_n_0 ,\clkdiv_reg[3]_i_1_n_1 ,\clkdiv_reg[3]_i_1_n_2 ,\clkdiv_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\clkdiv_reg[3]_i_1_n_4 ,\clkdiv_reg[3]_i_1_n_5 ,\clkdiv_reg[3]_i_1_n_6 ,\clkdiv_reg[3]_i_1_n_7 }),
        .S({clkdiv[3:1],\clkdiv[3]_i_2_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[7]_i_1_n_7 ),
        .Q(clkdiv[4]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[7]_i_1_n_6 ),
        .Q(clkdiv[5]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[7]_i_1_n_5 ),
        .Q(clkdiv[6]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[7]_i_1_n_4 ),
        .Q(clkdiv[7]));
  CARRY4 \clkdiv_reg[7]_i_1 
       (.CI(\clkdiv_reg[3]_i_1_n_0 ),
        .CO({\clkdiv_reg[7]_i_1_n_0 ,\clkdiv_reg[7]_i_1_n_1 ,\clkdiv_reg[7]_i_1_n_2 ,\clkdiv_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\clkdiv_reg[7]_i_1_n_4 ,\clkdiv_reg[7]_i_1_n_5 ,\clkdiv_reg[7]_i_1_n_6 ,\clkdiv_reg[7]_i_1_n_7 }),
        .S(clkdiv[7:4]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[11]_i_1_n_7 ),
        .Q(clkdiv[8]));
  FDCE #(
    .INIT(1'b0)) 
    \clkdiv_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\clkdiv_reg[11]_i_1_n_6 ),
        .Q(clkdiv[9]));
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
