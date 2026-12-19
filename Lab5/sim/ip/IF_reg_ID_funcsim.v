// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Wed Dec 16 14:16:52 2026
// Host        : sychostar-virtual-machine running 64-bit Ubuntu 20.04 LTS
// Command     : write_verilog -force -mode funcsim /home/sychostar/CO-ZJU/Lab5/sim/ip/IF_reg_ID_funcsim.v
// Design      : IF_reg_ID
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module IF_reg_ID
   (clk_IFID,
    en_IFID,
    rst_IFID,
    PC_in_IFID,
    PC_out_IFID,
    inst_in_IFID,
    inst_out_IFID);
  input clk_IFID;
  input en_IFID;
  input rst_IFID;
  input [31:0]PC_in_IFID;
  output [31:0]PC_out_IFID;
  input [31:0]inst_in_IFID;
  output [31:0]inst_out_IFID;

  wire [31:0]PC_in_IFID;
  wire [31:0]PC_out_IFID;
  wire clk_IFID;
  wire en_IFID;
  wire [31:0]inst_in_IFID;
  wire [31:0]inst_out_IFID;
  wire rst_IFID;

  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[0] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[0]),
        .Q(PC_out_IFID[0]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[10] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[10]),
        .Q(PC_out_IFID[10]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[11] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[11]),
        .Q(PC_out_IFID[11]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[12] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[12]),
        .Q(PC_out_IFID[12]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[13] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[13]),
        .Q(PC_out_IFID[13]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[14] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[14]),
        .Q(PC_out_IFID[14]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[15] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[15]),
        .Q(PC_out_IFID[15]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[16] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[16]),
        .Q(PC_out_IFID[16]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[17] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[17]),
        .Q(PC_out_IFID[17]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[18] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[18]),
        .Q(PC_out_IFID[18]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[19] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[19]),
        .Q(PC_out_IFID[19]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[1] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[1]),
        .Q(PC_out_IFID[1]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[20] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[20]),
        .Q(PC_out_IFID[20]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[21] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[21]),
        .Q(PC_out_IFID[21]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[22] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[22]),
        .Q(PC_out_IFID[22]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[23] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[23]),
        .Q(PC_out_IFID[23]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[24] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[24]),
        .Q(PC_out_IFID[24]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[25] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[25]),
        .Q(PC_out_IFID[25]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[26] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[26]),
        .Q(PC_out_IFID[26]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[27] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[27]),
        .Q(PC_out_IFID[27]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[28] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[28]),
        .Q(PC_out_IFID[28]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[29] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[29]),
        .Q(PC_out_IFID[29]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[2] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[2]),
        .Q(PC_out_IFID[2]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[30] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[30]),
        .Q(PC_out_IFID[30]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[31] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[31]),
        .Q(PC_out_IFID[31]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[3] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[3]),
        .Q(PC_out_IFID[3]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[4] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[4]),
        .Q(PC_out_IFID[4]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[5] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[5]),
        .Q(PC_out_IFID[5]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[6] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[6]),
        .Q(PC_out_IFID[6]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[7] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[7]),
        .Q(PC_out_IFID[7]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[8] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[8]),
        .Q(PC_out_IFID[8]));
  FDCE #(
    .INIT(1'b0)) 
    \PC_out_IFID_reg[9] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(PC_in_IFID[9]),
        .Q(PC_out_IFID[9]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[0] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[0]),
        .Q(inst_out_IFID[0]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[10] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[10]),
        .Q(inst_out_IFID[10]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[11] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[11]),
        .Q(inst_out_IFID[11]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[12] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[12]),
        .Q(inst_out_IFID[12]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[13] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[13]),
        .Q(inst_out_IFID[13]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[14] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[14]),
        .Q(inst_out_IFID[14]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[15] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[15]),
        .Q(inst_out_IFID[15]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[16] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[16]),
        .Q(inst_out_IFID[16]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[17] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[17]),
        .Q(inst_out_IFID[17]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[18] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[18]),
        .Q(inst_out_IFID[18]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[19] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[19]),
        .Q(inst_out_IFID[19]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[1] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[1]),
        .Q(inst_out_IFID[1]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[20] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[20]),
        .Q(inst_out_IFID[20]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[21] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[21]),
        .Q(inst_out_IFID[21]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[22] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[22]),
        .Q(inst_out_IFID[22]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[23] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[23]),
        .Q(inst_out_IFID[23]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[24] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[24]),
        .Q(inst_out_IFID[24]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[25] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[25]),
        .Q(inst_out_IFID[25]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[26] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[26]),
        .Q(inst_out_IFID[26]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[27] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[27]),
        .Q(inst_out_IFID[27]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[28] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[28]),
        .Q(inst_out_IFID[28]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[29] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[29]),
        .Q(inst_out_IFID[29]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[2] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[2]),
        .Q(inst_out_IFID[2]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[30] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[30]),
        .Q(inst_out_IFID[30]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[31] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[31]),
        .Q(inst_out_IFID[31]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[3] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[3]),
        .Q(inst_out_IFID[3]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[4] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[4]),
        .Q(inst_out_IFID[4]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[5] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[5]),
        .Q(inst_out_IFID[5]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[6] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[6]),
        .Q(inst_out_IFID[6]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[7] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[7]),
        .Q(inst_out_IFID[7]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[8] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[8]),
        .Q(inst_out_IFID[8]));
  FDCE #(
    .INIT(1'b0)) 
    \inst_out_IFID_reg[9] 
       (.C(clk_IFID),
        .CE(en_IFID),
        .CLR(rst_IFID),
        .D(inst_in_IFID[9]),
        .Q(inst_out_IFID[9]));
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
