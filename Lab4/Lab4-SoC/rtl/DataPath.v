// Pin-compatible with the DataPath supplied in Lab4-0.
module DataPath(
    input clk, rst,
    input [31:0] inst_field, Data_in,
    input [2:0] ALU_Control,
    input [1:0] ImmSel, MemtoReg,
    input ALUSrc_B, Jump, Branch, RegWrite,
    output [31:0] PC_out, Data_out, ALU_out
);
    wire [2:0] format = {1'b0, ImmSel} + 3'd1;
    Execute path(.clk(clk), .rst(rst), .inst(inst_field), .load_data(Data_in),
        .imm_sel(format), .alu_op({1'b0, ALU_Control}), .wb_sel(MemtoReg),
        .jump({1'b0, Jump}), .use_imm(ALUSrc_B), .branch_eq(Branch), .branch_ne(1'b0),
        .reg_write(RegWrite), .irq(1'b0), .illegal(1'b0), .ecall(1'b0), .mret(1'b0),
        .pc(PC_out), .store_data(Data_out), .alu_result(ALU_out));
endmodule
