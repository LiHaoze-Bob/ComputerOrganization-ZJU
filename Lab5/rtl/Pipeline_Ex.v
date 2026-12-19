module Pipeline_Ex(input [31:0] PC_in_EX,Rs1_in_EX,Rs2_in_EX,Imm_in_EX,
    input ALUSrc_B_in_EX, input [2:0] ALU_control_in_EX,
    output [31:0] PC_out_EX,PC4_out_EX,output zero_out_EX,
    output reg [31:0] ALU_out_EX,output [31:0] Rs2_out_EX);
    wire [31:0] a=Rs1_in_EX;
    wire [31:0] b=ALUSrc_B_in_EX ? Imm_in_EX : Rs2_in_EX;
    assign PC_out_EX=PC_in_EX+Imm_in_EX;
    assign PC4_out_EX=PC_in_EX+4;
    assign Rs2_out_EX=Rs2_in_EX;
    always @* case(ALU_control_in_EX)
        0: ALU_out_EX=a & b;
        1: ALU_out_EX=a | b;
        2: ALU_out_EX=a + b;
        3: ALU_out_EX=a ^ b;
        4: ALU_out_EX=a << b[4:0];
        5: ALU_out_EX=a >> b[4:0];
        6: ALU_out_EX=a - b;
        7: ALU_out_EX={31'b0,$signed(a)<$signed(b)};
    endcase
    assign zero_out_EX=(ALU_out_EX==0);
endmodule
