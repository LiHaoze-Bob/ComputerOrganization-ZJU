module Mem_reg_WB(
    input clk_MemWB,
    input rst_MemWB,
    input en_MemWB,
    input [31:0] PC4_in_MemWB,
    input [4:0] Rd_addr_MemWB,
    input [31:0] ALU_in_MemWB,
    input [31:0] DMem_data_MemWB,
    input [1:0] MemtoReg_in_MemWB,
    input RegWrite_in_MemWB,
    output reg [31:0] PC4_out_MemWB,
    output reg [4:0] Rd_addr_out_MemWB,
    output reg [31:0] ALU_out_MemWB,
    output reg [31:0] DMem_data_out_MemWB,
    output reg [1:0] MemtoReg_out_MemWB,
    output reg RegWrite_out_MemWB
`ifdef INTERLOCK
    ,input valid_in, input [31:0] Inst_in, output reg valid_out, output reg [31:0] Inst_out,
    input [31:0] PC_in, output reg [31:0] PC_out
`endif
);
    always @(posedge clk_MemWB or posedge rst_MemWB) begin
        if (rst_MemWB) begin
            PC4_out_MemWB <= 0;
            Rd_addr_out_MemWB <= 0;
            ALU_out_MemWB <= 0;
            DMem_data_out_MemWB <= 0;
            MemtoReg_out_MemWB <= 0;
            RegWrite_out_MemWB <= 0;
`ifdef INTERLOCK
            valid_out <= 0; Inst_out <= 32'h13; PC_out <= 0;
`endif
        end else if (en_MemWB) begin
            PC4_out_MemWB <= PC4_in_MemWB;
            Rd_addr_out_MemWB <= Rd_addr_MemWB;
            ALU_out_MemWB <= ALU_in_MemWB;
            DMem_data_out_MemWB <= DMem_data_MemWB;
            MemtoReg_out_MemWB <= MemtoReg_in_MemWB;
            RegWrite_out_MemWB <= RegWrite_in_MemWB;
`ifdef INTERLOCK
            valid_out <= valid_in; Inst_out <= Inst_in; PC_out <= PC_in;
`endif
        end
    end
endmodule
