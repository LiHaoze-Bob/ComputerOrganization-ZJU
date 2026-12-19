module SCPU(
    input clk, rst, MIO_ready,
`ifdef LAB4_IRQ
    input INT,
`endif
    input [31:0] inst_in, Data_in,
    output CPU_MIO, MemRW,
    output [31:0] PC_out, Data_out, Addr_out
);
`ifdef LAB4_IRQ
    localparam TRAPS=1;
    wire irq=INT;
`else
    localparam TRAPS=0;
    wire irq=1'b0;
`endif
    wire [2:0] imm_sel;
    wire [3:0] alu_op;
    wire [1:0] wb_sel, jump;
    wire use_imm, branch_eq, branch_ne, reg_write, illegal, ecall, mret, mem_write;
    assign CPU_MIO = 1'b0;
    assign MemRW = mem_write && !rst;
    Decoder #(.TRAPS(TRAPS)) control(.inst(inst_in), .imm_sel(imm_sel), .alu_op(alu_op),
        .wb_sel(wb_sel), .jump(jump), .use_imm(use_imm), .branch_eq(branch_eq),
        .branch_ne(branch_ne), .reg_write(reg_write), .mem_write(mem_write),
        .illegal(illegal), .ecall(ecall), .mret(mret));
    Execute #(.TRAPS(TRAPS)) path(.clk(clk), .rst(rst), .inst(inst_in), .load_data(Data_in),
        .imm_sel(imm_sel), .alu_op(alu_op), .wb_sel(wb_sel), .jump(jump),
        .use_imm(use_imm), .branch_eq(branch_eq), .branch_ne(branch_ne), .reg_write(reg_write),
        .irq(irq), .illegal(illegal), .ecall(ecall), .mret(mret),
        .pc(PC_out), .store_data(Data_out), .alu_result(Addr_out));
endmodule
