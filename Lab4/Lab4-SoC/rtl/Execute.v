module LabALU(input [31:0] a, b, input [3:0] op, output reg [31:0] result);
    wire [2:0] base_op = op == 4'hc ? 3'd3 : op[2:0];
    wire [31:0] base_result;
    BaseALU base(.A(a), .B(b), .ALU_operation(base_op), .res(base_result), .zero());
    always @* begin
        case (op)
            4'h9: result = a < b;
            4'he: result = a << b[4:0];
            4'hf: result = $signed(a) >>> b[4:0];
            default: result = base_result;
        endcase
    end
endmodule

// Extended format selection follows the Lab4-3 control table (U,I,S,B,J).
module ImmGen(input [31:0] inst, input [2:0] sel, output reg [31:0] imm);
    always @* begin
        case (sel)
            0: imm = {inst[31:12], 12'b0};
            1: imm = {{20{inst[31]}}, inst[31:20]};
            2: imm = {{20{inst[31]}}, inst[31:25], inst[11:7]};
            3: imm = {{19{inst[31]}}, inst[31], inst[7], inst[30:25], inst[11:8], 1'b0};
            4: imm = {{11{inst[31]}}, inst[31], inst[19:12], inst[20], inst[30:21], 1'b0};
            default: imm = 0;
        endcase
    end
endmodule

module Execute #(parameter TRAPS = 0)(
    input clk, rst,
    input [31:0] inst, load_data,
    input [2:0] imm_sel,
    input [3:0] alu_op,
    input [1:0] wb_sel, jump,
    input use_imm, branch_eq, branch_ne, reg_write,
    input irq, illegal, ecall, mret,
    output reg [31:0] pc,
    output [31:0] store_data, alu_result
);
    wire [31:0] a, imm;
    wire [31:0] pc4 = pc + 4;
    wire [31:0] write_data = wb_sel == 1 ? load_data :
                             wb_sel == 2 ? pc4 :
                             wb_sel == 3 ? imm : alu_result;
    Regs regs(.clk(clk), .rst(rst), .Rs1_addr(inst[19:15]), .Rs2_addr(inst[24:20]),
              .Wt_addr(inst[11:7]), .Wt_data(write_data), .RegWrite(reg_write),
              .Rs1_data(a), .Rs2_data(store_data));
    ImmGen immediates(.inst(inst), .sel(imm_sel), .imm(imm));
    LabALU alu(.a(a), .b(use_imm ? imm : store_data), .op(alu_op), .result(alu_result));

    wire taken = (branch_eq && alu_result == 0) || (branch_ne && alu_result != 0);
    wire [31:0] next_pc = jump == 2 ? (alu_result & 32'hfffffffe) :
                          (taken || jump == 1) ? pc + imm : pc4;

    generate if (TRAPS) begin : traps
        reg [31:0] mepc;
        reg in_handler, irq_seen, pending_irq;
        wire irq_edge = irq && !irq_seen;
        always @(posedge clk or posedge rst) begin
            if (rst) begin
                pc <= 0;
                mepc <= 0;
                in_handler <= 0;
                pending_irq <= 0;
                irq_seen <= 0;
            end else begin
                irq_seen <= irq;
                if (irq_edge) pending_irq <= 1;
                if (!in_handler && (illegal || ecall)) begin
                    pc <= illegal ? 32'h4 : 32'h8;
                    mepc <= pc4;
                    in_handler <= 1;
                end else if (in_handler && mret) begin
                    pc <= mepc;
                    in_handler <= 0;
                end else if (!in_handler && (irq_edge || pending_irq)) begin
                    pc <= 32'hc;
                    mepc <= next_pc; // The interrupted instruction has retired.
                    in_handler <= 1;
                    pending_irq <= 0;
                end else begin
                    pc <= next_pc;
                end
            end
        end
    end else begin : basic_pc
        always @(posedge clk or posedge rst)
            if (rst) pc <= 0;
            else pc <= next_pc;
    end endgenerate
endmodule
