// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Wed Dec  9 16:27:44 2026
// Host        : sychostar-virtual-machine running 64-bit Ubuntu 20.04 LTS
// Command     : write_verilog -force -mode funcsim /home/sychostar/CO-ZJU/Lab4/Lab4-SoC/sim/ip/SCPU_ctrl_funcsim.v
// Design      : SCPU_ctrl
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module SCPU_ctrl
   (ALUSrc_B,
    Branch,
    CPU_MIO,
    Fun7,
    Jump,
    MIO_ready,
    MemRW,
    RegWrite,
    ALU_Control,
    Fun3,
    ImmSel,
    MemtoReg,
    OPcode);
  output ALUSrc_B;
  output Branch;
  output CPU_MIO;
  input Fun7;
  output Jump;
  input MIO_ready;
  output MemRW;
  output RegWrite;
  output [2:0]ALU_Control;
  input [2:0]Fun3;
  output [1:0]ImmSel;
  output [1:0]MemtoReg;
  input [4:0]OPcode;

  wire \<const0> ;
  wire ALUSrc_B;
  wire [2:0]ALU_Control;
  wire \ALU_Control[2]_INST_0_i_1_n_0 ;
  wire \ALU_Control[2]_INST_0_i_2_n_0 ;
  wire Branch;
  wire [2:0]Fun3;
  wire Fun7;
  wire [1:0]ImmSel;
  wire \ImmSel_reg[0]_i_1_n_0 ;
  wire \ImmSel_reg[1]_i_1_n_0 ;
  wire MemRW;
  wire [1:0]MemtoReg;
  wire [4:0]OPcode;
  wire RegWrite;

  assign CPU_MIO = \<const0> ;
  assign Jump = MemtoReg[1];
  LUT5 #(
    .INIT(32'h00000007)) 
    ALUSrc_B_INST_0
       (.I0(OPcode[2]),
        .I1(OPcode[3]),
        .I2(OPcode[0]),
        .I3(OPcode[1]),
        .I4(OPcode[4]),
        .O(ALUSrc_B));
  LUT4 #(
    .INIT(16'h0454)) 
    \ALU_Control[0]_INST_0 
       (.I0(\ALU_Control[2]_INST_0_i_1_n_0 ),
        .I1(Fun3[2]),
        .I2(Fun3[1]),
        .I3(Fun3[0]),
        .O(ALU_Control[0]));
  LUT4 #(
    .INIT(16'hFF57)) 
    \ALU_Control[1]_INST_0 
       (.I0(Fun3[2]),
        .I1(Fun3[0]),
        .I2(Fun3[1]),
        .I3(\ALU_Control[2]_INST_0_i_1_n_0 ),
        .O(ALU_Control[1]));
  LUT6 #(
    .INIT(64'h9898DD98DDDDDD98)) 
    \ALU_Control[2]_INST_0 
       (.I0(\ALU_Control[2]_INST_0_i_1_n_0 ),
        .I1(\ALU_Control[2]_INST_0_i_2_n_0 ),
        .I2(Fun7),
        .I3(Fun3[0]),
        .I4(Fun3[1]),
        .I5(Fun3[2]),
        .O(ALU_Control[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h20020003)) 
    \ALU_Control[2]_INST_0_i_1 
       (.I0(OPcode[3]),
        .I1(OPcode[2]),
        .I2(OPcode[1]),
        .I3(OPcode[0]),
        .I4(OPcode[4]),
        .O(\ALU_Control[2]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00011000)) 
    \ALU_Control[2]_INST_0_i_2 
       (.I0(OPcode[0]),
        .I1(OPcode[1]),
        .I2(OPcode[4]),
        .I3(OPcode[3]),
        .I4(OPcode[2]),
        .O(\ALU_Control[2]_INST_0_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000040)) 
    Branch_INST_0
       (.I0(OPcode[1]),
        .I1(OPcode[3]),
        .I2(OPcode[4]),
        .I3(OPcode[0]),
        .I4(OPcode[2]),
        .O(Branch));
  GND GND
       (.G(\<const0> ));
  (* XILINX_LEGACY_PRIM = "LD" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ImmSel_reg[0] 
       (.CLR(1'b0),
        .D(\ImmSel_reg[0]_i_1_n_0 ),
        .G(\ImmSel_reg[1]_i_1_n_0 ),
        .GE(1'b1),
        .Q(ImmSel[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hAE)) 
    \ImmSel_reg[0]_i_1 
       (.I0(OPcode[0]),
        .I1(OPcode[3]),
        .I2(OPcode[4]),
        .O(\ImmSel_reg[0]_i_1_n_0 ));
  (* XILINX_LEGACY_PRIM = "LD" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ImmSel_reg[1] 
       (.CLR(1'b0),
        .D(OPcode[4]),
        .G(\ImmSel_reg[1]_i_1_n_0 ),
        .GE(1'b1),
        .Q(ImmSel[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00019101)) 
    \ImmSel_reg[1]_i_1 
       (.I0(OPcode[1]),
        .I1(OPcode[0]),
        .I2(OPcode[4]),
        .I3(OPcode[3]),
        .I4(OPcode[2]),
        .O(\ImmSel_reg[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00008000)) 
    Jump_INST_0
       (.I0(OPcode[1]),
        .I1(OPcode[0]),
        .I2(OPcode[4]),
        .I3(OPcode[3]),
        .I4(OPcode[2]),
        .O(MemtoReg[1]));
  LUT5 #(
    .INIT(32'h00000010)) 
    MemRW_INST_0
       (.I0(OPcode[2]),
        .I1(OPcode[0]),
        .I2(OPcode[3]),
        .I3(OPcode[1]),
        .I4(OPcode[4]),
        .O(MemRW));
  LUT5 #(
    .INIT(32'h00000001)) 
    \MemtoReg[0]_INST_0 
       (.I0(OPcode[4]),
        .I1(OPcode[1]),
        .I2(OPcode[0]),
        .I3(OPcode[2]),
        .I4(OPcode[3]),
        .O(MemtoReg[0]));
  LUT5 #(
    .INIT(32'h08000051)) 
    RegWrite_INST_0
       (.I0(OPcode[0]),
        .I1(OPcode[3]),
        .I2(OPcode[2]),
        .I3(OPcode[4]),
        .I4(OPcode[1]),
        .O(RegWrite));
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
