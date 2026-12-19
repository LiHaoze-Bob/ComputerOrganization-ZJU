`timescale 1ns/1ps
module Pipeline_CPU(
    input clk, rst, input [31:0] Data_in, inst_IF,
    output [31:0] PC_out_IF, PC_out_ID, inst_ID, PC_out_Ex,
    output MemRW_Ex, MemRW_Mem, output [31:0] Addr_out, Data_out, Data_out_WB
);
    wire [31:0] a_d,b_d,imm_d, a_e,b_e,imm_e, target_e,pc4_e,alu_e,raw_alu,store_e,
                target_m,pc4_m,pc4_w,alu_w,load_w;
    wire [4:0] rd_e,rd_m,rd_w;
    wire [2:0] op_d,op_e;
    wire [1:0] sel_d,sel_e,sel_m,sel_w;
    wire src_d,src_e, be_d,bn_d,j_d,mem_d,wr_d, be_e,bn_e,j_e,wr_e,z_e,
         be_m,bn_m,j_m,wr_m,z_m,wr_w,take;
    wire en_pc,en_fd,bubble_fd,bubble_de;
`ifdef COURSE_ID
    // The provided EDIF zero-extends rd to 32 bits.
    wire [31:0] rd_d;
`else
    wire [4:0] rd_d,rs1,rs2;
    wire use1,use2;
`endif
`ifdef INTERLOCK
    wire valid_d,valid_e,valid_m,valid_w;
    wire [31:0] inst_e,inst_m,inst_w,pc_m,pc_w;
    stall hazards(
        .rst_stall(rst), .take_mem(take), .RegWrite_out_IDEX(wr_e), .Rd_addr_out_IDEX(rd_e),
        .RegWrite_out_EXMem(wr_m), .Rd_addr_out_EXMem(rd_m),
        .Rs1_addr_ID(rs1), .Rs2_addr_ID(rs2), .Rs1_used(use1), .Rs2_used(use2),
        .Branch_ID(be_d), .BranchN_ID(bn_d), .Jump_ID(j_d),
        .Branch_out_IDEX(be_e), .BranchN_out_IDEX(bn_e), .Jump_out_IDEX(j_e),
        .Branch_out_EXMem(be_m), .BranchN_out_EXMem(bn_m), .Jump_out_EXMem(j_m),
        .en_IF(en_pc), .en_IFID(en_fd), .NOP_IFID(bubble_fd), .NOP_IDEx(bubble_de)
    );
`else
    assign en_pc=1; assign en_fd=1; assign bubble_fd=0; assign bubble_de=0;
`endif

    Pipeline_IF fetch(
        .clk_IF(clk), .rst_IF(rst), .en_IF(en_pc),
        .PC_in_IF(target_m), .PCSrc(take), .PC_out_IF(PC_out_IF)
    );
    IF_reg_ID fd(
        .clk_IFID(clk), .rst_IFID(rst), .en_IFID(en_fd),
        .PC_in_IFID(PC_out_IF), .inst_in_IFID(inst_IF), .PC_out_IFID(PC_out_ID),
        .inst_out_IFID(inst_ID)
`ifdef INTERLOCK
        ,.NOP_IFID(bubble_fd), .valid_IFID(valid_d)
`endif
    );
    Pipeline_ID decode(
        .clk_ID(clk), .rst_ID(rst), .RegWrite_in_ID(wr_w),
        .Rd_addr_ID(rd_w), .Wt_data_ID(Data_out_WB), .Inst_in_ID(inst_ID),
        .Rd_addr_out_ID(rd_d), .Rs1_out_ID(a_d), .Rs2_out_ID(b_d),
        .Imm_out_ID(imm_d), .ALUSrc_B_ID(src_d), .ALU_control_ID(op_d),
        .Branch_ID(be_d), .BranchN_ID(bn_d), .MemRW_ID(mem_d),
        .Jump_ID(j_d), .MemtoReg_ID(sel_d), .RegWrite_out_ID(wr_d)
`ifndef COURSE_ID
        ,.Rs1_addr_ID(rs1), .Rs2_addr_ID(rs2), .Rs1_used(use1), .Rs2_used(use2)
`endif
    );
    ID_reg_Ex de(
        .clk_IDEX(clk), .rst_IDEX(rst), .en_IDEX(1'b1),
        .PC_in_IDEX(PC_out_ID), .Rd_addr_IDEX(rd_d[4:0]), .Rs1_in_IDEx(a_d),
        .Rs2_in_IDEX(b_d), .Imm_in_IDEX(imm_d), .ALUSrc_B_in_IDEX(src_d),
        .ALU_control_in_IDEX(op_d), .Branch_in_IDEX(be_d), .BranchN_in_IDEX(bn_d),
        .MemRW_in_IDEX(mem_d), .Jump_in_IDEX(j_d), .MemtoReg_in_IDEX(sel_d),
        .RegWrite_in_IDEX(wr_d), .PC_out_IDEX(PC_out_Ex), .Rd_addr_out_IDEX(rd_e),
        .Rs1_out_IDEX(a_e), .Rs2_out_IDEX(b_e), .Imm_out_IDEX(imm_e),
        .ALUSrc_B_out_IDEX(src_e), .ALU_control_out_IDEX(op_e), .Branch_out_IDEX(be_e),
        .BranchN_out_IDEX(bn_e), .MemRW_out_IDEX(MemRW_Ex), .Jump_out_IDEX(j_e),
        .MemtoReg_out_IDEX(sel_e), .RegWrite_out_IDEX(wr_e)
`ifdef INTERLOCK
        ,.NOP_IDEX(bubble_de), .valid_in(valid_d), .Inst_in(inst_ID),
        .valid_out(valid_e), .Inst_out(inst_e)
`endif
    );
    Pipeline_Ex execute(
        .PC_in_EX(PC_out_Ex), .Rs1_in_EX(a_e), .Rs2_in_EX(b_e),
        .Imm_in_EX(imm_e), .ALUSrc_B_in_EX(src_e), .ALU_control_in_EX(op_e),
        .PC_out_EX(target_e), .PC4_out_EX(pc4_e), .zero_out_EX(z_e),
        .ALU_out_EX(raw_alu), .Rs2_out_EX(store_e)
    );
    // The course ALU fails some signed comparisons across the sign bit.
`ifdef COURSE_EX
    wire [31:0] rhs = src_e ? imm_e : b_e;
    assign alu_e = op_e==7 ? {31'b0, $signed(a_e)<$signed(rhs)} : raw_alu;
`else
    assign alu_e = raw_alu;
`endif
    Ex_reg_Mem em(
        .clk_EXMem(clk), .rst_EXMem(rst), .en_EXMem(1'b1),
        .PC_in_EXMem(target_e), .PC4_in_EXMem(pc4_e), .Rd_addr_EXMem(rd_e),
        .zero_in_EXMem(z_e), .ALU_in_EXMem(alu_e), .Rs2_in_EXMem(store_e),
        .Branch_in_EXMem(be_e), .BranchN_in_EXMem(bn_e), .MemRW_in_EXMem(MemRW_Ex),
        .Junp_in_EXMem(j_e), .MemtoReg_in_EXMem(sel_e), .RegWrite_in_EXMem(wr_e),
        .PC_out_EXMem(target_m), .PC4_out_EXMem(pc4_m), .Rd_addr_out_EXMem(rd_m),
        .zero_out_EXMem(z_m), .ALU_out_EXMem(Addr_out), .Rs2_out_EXMem(Data_out),
        .Branch_out_EXMem(be_m), .BranchN_out_EXMem(bn_m), .MemRW_out_EXMem(MemRW_Mem),
        .Jump_out_EXMem(j_m), .MemtoReg_out_EXMem(sel_m), .RegWrite_out_EXMem(wr_m)
`ifdef INTERLOCK
        ,.valid_in(valid_e), .Inst_in(inst_e), .PC_in(PC_out_Ex),
        .valid_out(valid_m), .Inst_out(inst_m), .PC_out(pc_m)
`endif
    );
    Pipeline_Mem memory(
        .zero_in_Mem(z_m), .Branch_in_Mem(be_m), .BranchN_in_Mem(bn_m),
        .Jump_in_Mem(j_m), .PCSrc(take)
    );
    Mem_reg_WB mw(
        .clk_MemWB(clk), .rst_MemWB(rst), .en_MemWB(1'b1),
        .PC4_in_MemWB(pc4_m), .Rd_addr_MemWB(rd_m), .ALU_in_MemWB(Addr_out),
        .DMem_data_MemWB(Data_in), .MemtoReg_in_MemWB(sel_m), .RegWrite_in_MemWB(wr_m),
        .PC4_out_MemWB(pc4_w), .Rd_addr_out_MemWB(rd_w), .ALU_out_MemWB(alu_w),
        .DMem_data_out_MemWB(load_w), .MemtoReg_out_MemWB(sel_w), .RegWrite_out_MemWB(wr_w)
`ifdef INTERLOCK
        ,.valid_in(valid_m), .Inst_in(inst_m), .PC_in(pc_m),
        .valid_out(valid_w), .Inst_out(inst_w), .PC_out(pc_w)
`endif
    );
    Pipeline_WB writeback(
        .PC4_in_WB(pc4_w), .ALU_in_WB(alu_w), .DMem_data_WB(load_w),
        .MemtoReg_in_WB(sel_w), .Data_out_WB(Data_out_WB)
    );
endmodule
