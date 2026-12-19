module Decoder #(parameter TRAPS = 0)(
    input [31:0] inst,
    output reg [2:0] imm_sel,
    output reg [3:0] alu_op,
    output reg [1:0] wb_sel, jump,
    output reg use_imm, branch_eq, branch_ne, reg_write, mem_write,
    output reg illegal, ecall, mret
);
    wire [2:0] f3 = inst[14:12];
    wire [6:0] f7 = inst[31:25];
    wire is_imm = inst[6:0] == 7'h13;
    always @* begin
        imm_sel=1; alu_op=2; wb_sel=0; jump=0; use_imm=0;
        branch_eq=0; branch_ne=0; reg_write=0; mem_write=0;
        illegal=0; ecall=0; mret=0;
        case (inst[6:0])
            7'h33, 7'h13: begin
                use_imm = is_imm;
                case (f3)
                    0: begin
                        alu_op = (!is_imm && f7 == 7'h20) ? 6 : 2;
                        illegal = !is_imm && f7 != 0 && f7 != 7'h20;
                    end
                    1: begin alu_op=4'he; illegal=(f7 != 0); end
                    2: begin alu_op=7; illegal=!is_imm && f7 != 0; end
                    3: begin alu_op=9; illegal=!is_imm && f7 != 0; end
                    4: begin alu_op=4'hc; illegal=!is_imm && f7 != 0; end
                    5: begin
                        alu_op = f7 == 7'h20 ? 4'hf : 4'hd;
                        illegal = f7 != 0 && f7 != 7'h20;
                    end
                    6: begin alu_op=1; illegal=!is_imm && f7 != 0; end
                    7: begin alu_op=0; illegal=!is_imm && f7 != 0; end
                endcase
                reg_write = !illegal;
            end
            7'h03: begin
                use_imm=1; wb_sel=1; illegal=(f3 != 2); reg_write=!illegal;
            end
            7'h23: begin
                use_imm=1; imm_sel=2; illegal=(f3 != 2); mem_write=!illegal;
            end
            7'h63: begin
                imm_sel=3; alu_op=6; branch_eq=(f3==0); branch_ne=(f3==1);
                illegal=!(branch_eq || branch_ne);
            end
            7'h6f: begin imm_sel=4; jump=1; wb_sel=2; reg_write=1; use_imm=1; end
            7'h67: begin
                use_imm=1; wb_sel=2; illegal=(f3 != 0);
                if (!illegal) begin reg_write=1; jump=2; end
            end
            7'h37: begin imm_sel=0; wb_sel=3; reg_write=1; end
            7'h73: begin
                ecall = TRAPS && inst == 32'h00000073;
                mret = TRAPS && inst == 32'h30200073;
                illegal = !(ecall || mret);
            end
            default: illegal=1;
        endcase
    end
endmodule
