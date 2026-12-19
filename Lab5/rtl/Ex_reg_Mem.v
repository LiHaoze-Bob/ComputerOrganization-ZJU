module Ex_reg_Mem(
    input clk_EXMem,
    input rst_EXMem,
    input en_EXMem,
    input [31:0] PC_in_EXMem,
    input [31:0] PC4_in_EXMem,
    input [4:0] Rd_addr_EXMem,
    input zero_in_EXMem,
    input [31:0] ALU_in_EXMem,
    input [31:0] Rs2_in_EXMem,
    input Branch_in_EXMem,
    input BranchN_in_EXMem,
    input MemRW_in_EXMem,
    input Junp_in_EXMem,
    input [1:0] MemtoReg_in_EXMem,
    input RegWrite_in_EXMem,
    output reg [31:0] PC_out_EXMem,
    output reg [31:0] PC4_out_EXMem,
    output reg [4:0] Rd_addr_out_EXMem,
    output reg zero_out_EXMem,
    output reg [31:0] ALU_out_EXMem,
    output reg [31:0] Rs2_out_EXMem,
    output reg Branch_out_EXMem,
    output reg BranchN_out_EXMem,
    output reg MemRW_out_EXMem,
    output reg Jump_out_EXMem,
    output reg [1:0] MemtoReg_out_EXMem,
    output reg RegWrite_out_EXMem
`ifdef INTERLOCK
    ,input valid_in, input [31:0] Inst_in, output reg valid_out, output reg [31:0] Inst_out,
    input [31:0] PC_in, output reg [31:0] PC_out
`endif
);
    always @(posedge clk_EXMem or posedge rst_EXMem) begin
        if (rst_EXMem) begin
            PC_out_EXMem <= 0;
            PC4_out_EXMem <= 0;
            Rd_addr_out_EXMem <= 0;
            zero_out_EXMem <= 0;
            ALU_out_EXMem <= 0;
            Rs2_out_EXMem <= 0;
            Branch_out_EXMem <= 0;
            BranchN_out_EXMem <= 0;
            MemRW_out_EXMem <= 0;
            Jump_out_EXMem <= 0;
            MemtoReg_out_EXMem <= 0;
            RegWrite_out_EXMem <= 0;
`ifdef INTERLOCK
            valid_out <= 0; Inst_out <= 32'h13; PC_out <= 0;
`endif
        end else if (en_EXMem) begin
            PC_out_EXMem <= PC_in_EXMem;
            PC4_out_EXMem <= PC4_in_EXMem;
            Rd_addr_out_EXMem <= Rd_addr_EXMem;
            zero_out_EXMem <= zero_in_EXMem;
            ALU_out_EXMem <= ALU_in_EXMem;
            Rs2_out_EXMem <= Rs2_in_EXMem;
            Branch_out_EXMem <= Branch_in_EXMem;
            BranchN_out_EXMem <= BranchN_in_EXMem;
            MemRW_out_EXMem <= MemRW_in_EXMem;
            Jump_out_EXMem <= Junp_in_EXMem;
            MemtoReg_out_EXMem <= MemtoReg_in_EXMem;
            RegWrite_out_EXMem <= RegWrite_in_EXMem;
`ifdef INTERLOCK
            valid_out <= valid_in; Inst_out <= Inst_in; PC_out <= PC_in;
`endif
        end
    end
endmodule
