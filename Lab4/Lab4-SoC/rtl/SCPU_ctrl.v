module SCPU_ctrl(
    input [4:0] OPcode, input [2:0] Fun3, input Fun7, MIO_ready,
    output reg [1:0] ImmSel, output reg ALUSrc_B, output reg [1:0] MemtoReg,
    output reg Jump, Branch, RegWrite, MemRW, output reg [2:0] ALU_Control,
    output CPU_MIO
);
    assign CPU_MIO = 1'b0;
    localparam OP_REG=5'b01100, OP_IMM=5'b00100, LOAD=5'b00000,
               STORE=5'b01000, BR=5'b11000, JAL=5'b11011;
    always @* begin
        ImmSel=0; ALUSrc_B=0; MemtoReg=0; Jump=0; Branch=0;
        RegWrite=0; MemRW=0; ALU_Control=3'd2;
        case (OPcode)
            OP_REG, OP_IMM: begin
                ALUSrc_B = OPcode == OP_IMM;
                RegWrite = 1;
                case (Fun3)
                    3'b000: ALU_Control = (OPcode == OP_REG && Fun7) ? 6 : 2;
                    3'b010: ALU_Control = 7;
                    3'b100: ALU_Control = 3;
                    3'b101: begin ALU_Control = 5; RegWrite = !Fun7; end
                    3'b110: ALU_Control = 1;
                    3'b111: ALU_Control = 0;
                    default: RegWrite = 0;
                endcase
            end
            LOAD: begin ALUSrc_B=1; MemtoReg=1; RegWrite=(Fun3==2); end
            STORE: begin ALUSrc_B=1; ImmSel=1; MemRW=(Fun3==2); end
            BR: begin ImmSel=2; ALU_Control=6; Branch=(Fun3==0); end
            JAL: begin ImmSel=3; Jump=1; RegWrite=1; MemtoReg=2; ALUSrc_B=1; end
            default: ;
        endcase
    end
endmodule
