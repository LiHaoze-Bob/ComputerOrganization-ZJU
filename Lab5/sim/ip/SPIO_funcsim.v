// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Wed Dec 16 14:17:01 2026
// Host        : sychostar-virtual-machine running 64-bit Ubuntu 20.04 LTS
// Command     : write_verilog -force -mode funcsim /home/sychostar/CO-ZJU/Lab5/sim/ip/SPIO_funcsim.v
// Design      : SPIO
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module SPIO
   (EN,
    LED_PEN,
    Start,
    clk,
    led_clk,
    led_clrn,
    led_sout,
    rst,
    GPIOf0,
    LED_out,
    P_Data,
    counter_set);
  input EN;
  output LED_PEN;
  input Start;
  input clk;
  output led_clk;
  output led_clrn;
  output led_sout;
  input rst;
  output [13:0]GPIOf0;
  output [15:0]LED_out;
  input [31:0]P_Data;
  output [1:0]counter_set;

  wire EN;
  wire [13:0]GPIOf0;
  wire \GPIOf0[13]_i_1_n_0 ;
  wire [15:0]LED_out;
  wire [31:0]P_Data;
  wire clk;
  wire [1:0]counter_set;
  wire rst;

  LUT2 #(
    .INIT(4'h2)) 
    \GPIOf0[13]_i_1 
       (.I0(EN),
        .I1(rst),
        .O(\GPIOf0[13]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \GPIOf0_reg[0] 
       (.C(clk),
        .CE(\GPIOf0[13]_i_1_n_0 ),
        .D(P_Data[18]),
        .Q(GPIOf0[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \GPIOf0_reg[10] 
       (.C(clk),
        .CE(\GPIOf0[13]_i_1_n_0 ),
        .D(P_Data[28]),
        .Q(GPIOf0[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \GPIOf0_reg[11] 
       (.C(clk),
        .CE(\GPIOf0[13]_i_1_n_0 ),
        .D(P_Data[29]),
        .Q(GPIOf0[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \GPIOf0_reg[12] 
       (.C(clk),
        .CE(\GPIOf0[13]_i_1_n_0 ),
        .D(P_Data[30]),
        .Q(GPIOf0[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \GPIOf0_reg[13] 
       (.C(clk),
        .CE(\GPIOf0[13]_i_1_n_0 ),
        .D(P_Data[31]),
        .Q(GPIOf0[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \GPIOf0_reg[1] 
       (.C(clk),
        .CE(\GPIOf0[13]_i_1_n_0 ),
        .D(P_Data[19]),
        .Q(GPIOf0[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \GPIOf0_reg[2] 
       (.C(clk),
        .CE(\GPIOf0[13]_i_1_n_0 ),
        .D(P_Data[20]),
        .Q(GPIOf0[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \GPIOf0_reg[3] 
       (.C(clk),
        .CE(\GPIOf0[13]_i_1_n_0 ),
        .D(P_Data[21]),
        .Q(GPIOf0[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \GPIOf0_reg[4] 
       (.C(clk),
        .CE(\GPIOf0[13]_i_1_n_0 ),
        .D(P_Data[22]),
        .Q(GPIOf0[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \GPIOf0_reg[5] 
       (.C(clk),
        .CE(\GPIOf0[13]_i_1_n_0 ),
        .D(P_Data[23]),
        .Q(GPIOf0[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \GPIOf0_reg[6] 
       (.C(clk),
        .CE(\GPIOf0[13]_i_1_n_0 ),
        .D(P_Data[24]),
        .Q(GPIOf0[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \GPIOf0_reg[7] 
       (.C(clk),
        .CE(\GPIOf0[13]_i_1_n_0 ),
        .D(P_Data[25]),
        .Q(GPIOf0[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \GPIOf0_reg[8] 
       (.C(clk),
        .CE(\GPIOf0[13]_i_1_n_0 ),
        .D(P_Data[26]),
        .Q(GPIOf0[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \GPIOf0_reg[9] 
       (.C(clk),
        .CE(\GPIOf0[13]_i_1_n_0 ),
        .D(P_Data[27]),
        .Q(GPIOf0[9]),
        .R(1'b0));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[0] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[2]),
        .Q(LED_out[0]));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[10] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[12]),
        .Q(LED_out[10]));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[11] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[13]),
        .Q(LED_out[11]));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[12] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[14]),
        .Q(LED_out[12]));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[13] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[15]),
        .Q(LED_out[13]));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[14] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[16]),
        .Q(LED_out[14]));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[15] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[17]),
        .Q(LED_out[15]));
  FDPE #(
    .INIT(1'b1),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[1] 
       (.C(clk),
        .CE(EN),
        .D(P_Data[3]),
        .PRE(rst),
        .Q(LED_out[1]));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[2] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[4]),
        .Q(LED_out[2]));
  FDPE #(
    .INIT(1'b1),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[3] 
       (.C(clk),
        .CE(EN),
        .D(P_Data[5]),
        .PRE(rst),
        .Q(LED_out[3]));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[4] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[6]),
        .Q(LED_out[4]));
  FDPE #(
    .INIT(1'b1),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[5] 
       (.C(clk),
        .CE(EN),
        .D(P_Data[7]),
        .PRE(rst),
        .Q(LED_out[5]));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[6] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[8]),
        .Q(LED_out[6]));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[7] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[9]),
        .Q(LED_out[7]));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[8] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[10]),
        .Q(LED_out[8]));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \LED_reg[9] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[11]),
        .Q(LED_out[9]));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \counter_set_reg[0] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[0]),
        .Q(counter_set[0]));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \counter_set_reg[1] 
       (.C(clk),
        .CE(EN),
        .CLR(rst),
        .D(P_Data[1]),
        .Q(counter_set[1]));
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
