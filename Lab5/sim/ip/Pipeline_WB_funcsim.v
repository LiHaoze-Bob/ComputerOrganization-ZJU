// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Wed Dec 16 14:16:51 2026
// Host        : sychostar-virtual-machine running 64-bit Ubuntu 20.04 LTS
// Command     : write_verilog -force -mode funcsim /home/sychostar/CO-ZJU/Lab5/sim/ip/Pipeline_WB_funcsim.v
// Design      : Pipeline_WB
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module MUX4T1_32
   (ALU_in_WB,
    DMem_data_WB,
    Data_out_WB,
    MemtoReg_in_WB,
    PC4_in_WB);
  input [31:0]ALU_in_WB;
  input [31:0]DMem_data_WB;
  output [31:0]Data_out_WB;
  input [1:0]MemtoReg_in_WB;
  input [31:0]PC4_in_WB;

  wire [31:0]ALU_in_WB;
  wire [31:0]DMem_data_WB;
  wire [31:0]Data_out_WB;
  wire [1:0]MemtoReg_in_WB;
  wire [31:0]PC4_in_WB;

  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[0]_INST_0 
       (.I0(DMem_data_WB[0]),
        .I1(ALU_in_WB[0]),
        .I2(PC4_in_WB[0]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[0]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[10]_INST_0 
       (.I0(DMem_data_WB[10]),
        .I1(ALU_in_WB[10]),
        .I2(PC4_in_WB[10]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[10]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[11]_INST_0 
       (.I0(DMem_data_WB[11]),
        .I1(ALU_in_WB[11]),
        .I2(PC4_in_WB[11]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[11]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[12]_INST_0 
       (.I0(DMem_data_WB[12]),
        .I1(ALU_in_WB[12]),
        .I2(PC4_in_WB[12]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[12]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[13]_INST_0 
       (.I0(DMem_data_WB[13]),
        .I1(ALU_in_WB[13]),
        .I2(PC4_in_WB[13]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[13]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[14]_INST_0 
       (.I0(DMem_data_WB[14]),
        .I1(ALU_in_WB[14]),
        .I2(PC4_in_WB[14]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[14]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[15]_INST_0 
       (.I0(DMem_data_WB[15]),
        .I1(ALU_in_WB[15]),
        .I2(PC4_in_WB[15]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[15]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[16]_INST_0 
       (.I0(DMem_data_WB[16]),
        .I1(ALU_in_WB[16]),
        .I2(PC4_in_WB[16]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[16]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[17]_INST_0 
       (.I0(DMem_data_WB[17]),
        .I1(ALU_in_WB[17]),
        .I2(PC4_in_WB[17]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[17]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[18]_INST_0 
       (.I0(DMem_data_WB[18]),
        .I1(ALU_in_WB[18]),
        .I2(PC4_in_WB[18]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[18]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[19]_INST_0 
       (.I0(DMem_data_WB[19]),
        .I1(ALU_in_WB[19]),
        .I2(PC4_in_WB[19]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[19]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[1]_INST_0 
       (.I0(DMem_data_WB[1]),
        .I1(ALU_in_WB[1]),
        .I2(PC4_in_WB[1]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[1]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[20]_INST_0 
       (.I0(DMem_data_WB[20]),
        .I1(ALU_in_WB[20]),
        .I2(PC4_in_WB[20]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[20]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[21]_INST_0 
       (.I0(DMem_data_WB[21]),
        .I1(ALU_in_WB[21]),
        .I2(PC4_in_WB[21]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[21]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[22]_INST_0 
       (.I0(DMem_data_WB[22]),
        .I1(ALU_in_WB[22]),
        .I2(PC4_in_WB[22]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[22]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[23]_INST_0 
       (.I0(DMem_data_WB[23]),
        .I1(ALU_in_WB[23]),
        .I2(PC4_in_WB[23]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[23]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[24]_INST_0 
       (.I0(DMem_data_WB[24]),
        .I1(ALU_in_WB[24]),
        .I2(PC4_in_WB[24]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[24]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[25]_INST_0 
       (.I0(DMem_data_WB[25]),
        .I1(ALU_in_WB[25]),
        .I2(PC4_in_WB[25]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[25]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[26]_INST_0 
       (.I0(DMem_data_WB[26]),
        .I1(ALU_in_WB[26]),
        .I2(PC4_in_WB[26]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[26]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[27]_INST_0 
       (.I0(DMem_data_WB[27]),
        .I1(ALU_in_WB[27]),
        .I2(PC4_in_WB[27]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[27]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[28]_INST_0 
       (.I0(DMem_data_WB[28]),
        .I1(ALU_in_WB[28]),
        .I2(PC4_in_WB[28]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[28]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[29]_INST_0 
       (.I0(DMem_data_WB[29]),
        .I1(ALU_in_WB[29]),
        .I2(PC4_in_WB[29]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[29]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[2]_INST_0 
       (.I0(DMem_data_WB[2]),
        .I1(ALU_in_WB[2]),
        .I2(PC4_in_WB[2]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[2]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[30]_INST_0 
       (.I0(DMem_data_WB[30]),
        .I1(ALU_in_WB[30]),
        .I2(PC4_in_WB[30]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[30]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[31]_INST_0 
       (.I0(DMem_data_WB[31]),
        .I1(ALU_in_WB[31]),
        .I2(PC4_in_WB[31]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[31]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[3]_INST_0 
       (.I0(DMem_data_WB[3]),
        .I1(ALU_in_WB[3]),
        .I2(PC4_in_WB[3]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[3]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[4]_INST_0 
       (.I0(DMem_data_WB[4]),
        .I1(ALU_in_WB[4]),
        .I2(PC4_in_WB[4]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[4]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[5]_INST_0 
       (.I0(DMem_data_WB[5]),
        .I1(ALU_in_WB[5]),
        .I2(PC4_in_WB[5]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[5]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[6]_INST_0 
       (.I0(DMem_data_WB[6]),
        .I1(ALU_in_WB[6]),
        .I2(PC4_in_WB[6]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[6]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[7]_INST_0 
       (.I0(DMem_data_WB[7]),
        .I1(ALU_in_WB[7]),
        .I2(PC4_in_WB[7]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[7]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[8]_INST_0 
       (.I0(DMem_data_WB[8]),
        .I1(ALU_in_WB[8]),
        .I2(PC4_in_WB[8]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[8]));
  LUT5 #(
    .INIT(32'hF0AAF0CC)) 
    \Data_out_WB[9]_INST_0 
       (.I0(DMem_data_WB[9]),
        .I1(ALU_in_WB[9]),
        .I2(PC4_in_WB[9]),
        .I3(MemtoReg_in_WB[1]),
        .I4(MemtoReg_in_WB[0]),
        .O(Data_out_WB[9]));
endmodule

(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module Pipeline_WB
   (ALU_in_WB,
    DMem_data_WB,
    Data_out_WB,
    MemtoReg_in_WB,
    PC4_in_WB);
  input [31:0]ALU_in_WB;
  input [31:0]DMem_data_WB;
  output [31:0]Data_out_WB;
  input [1:0]MemtoReg_in_WB;
  input [31:0]PC4_in_WB;

  wire [31:0]ALU_in_WB;
  wire [31:0]DMem_data_WB;
  wire [31:0]Data_out_WB;
  wire [1:0]MemtoReg_in_WB;
  wire [31:0]PC4_in_WB;

  MUX4T1_32 MUX
       (.ALU_in_WB(ALU_in_WB),
        .DMem_data_WB(DMem_data_WB),
        .Data_out_WB(Data_out_WB),
        .MemtoReg_in_WB(MemtoReg_in_WB),
        .PC4_in_WB(PC4_in_WB));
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
