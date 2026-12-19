// Lab1 structural ALU and its original RTL cells; SRL and SLT adapted for RV32I.
module BaseALU(
    input  wire [31:0] A,
    input  wire [2:0]  ALU_operation,
    input  wire [31:0] B,
    output wire [31:0] res,
    output wire        zero
);
    wire [31:0] and_res, or_res, xor_res, nor_res, srl_res;
    wire [31:0] sub_mask, b_for_add;
    wire [32:0] add_s;

    and32 u_and(.A(A), .B(B), .res(and_res));
    or32  u_or (.A(A), .B(B), .res(or_res));
    xor32 u_xor(.A(A), .B(B), .res(xor_res));
    nor32 u_nor(.A(A), .B(B), .res(nor_res));
    srl32 u_srl(.A(A), .B(B), .res(srl_res));

    // 操作码最高位为 1 时，计算 A - B。
    SignalExt_32 u_ext(
        .S(ALU_operation[2]),
        .So(sub_mask)
    );
    xor32 u_invert_b(
        .A(sub_mask),
        .B(B),
        .res(b_for_add)
    );
    ADC32 u_add(
        .A(A),
        .B(b_for_add),
        .C0(ALU_operation[2]),
        .S(add_s)
    );

    mux8to1_32 u_mux(
        .s(ALU_operation),
        .I0(and_res),
        .I1(or_res),
        .I2(add_s[31:0]),
        .I3(xor_res),
        .I4(nor_res),
        .I5(srl_res),
        .I6(add_s[31:0]),
        .I7({31'b0, (A[31] != B[31]) ? A[31] : add_s[31]}),
        .o(res)
    );

    or_bit_32 u_zero(.A(res), .o(zero));
endmodule
module and32(
    input  wire [31:0] A,
    input  wire [31:0] B,
    output wire [31:0] res
);
    assign res = A & B;
endmodule

module or32(
    input  wire [31:0] A,
    input  wire [31:0] B,
    output wire [31:0] res
);
    assign res = A | B;
endmodule

module xor32(
    input  wire [31:0] A,
    input  wire [31:0] B,
    output wire [31:0] res
);
    assign res = A ^ B;
endmodule

module nor32(
    input  wire [31:0] A,
    input  wire [31:0] B,
    output wire [31:0] res
);
    assign res = ~(A | B);
endmodule

module srl32(
    input  wire [31:0] A,
    input  wire [31:0] B,
    output wire [31:0] res
);
    // RV32I uses the low five bits of B as the shift amount.
    assign res = A >> B[4:0];
endmodule

module ADC32(
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire        C0,
    output wire [32:0] S
);
    // 减法时由 ALU 在输入前按 C0 取反 B；第 33 位供无符号比较使用。
    assign S = {1'b0, A} + {C0, B} + C0;
endmodule

module mux8to1_32(
    input  wire [2:0]  s,
    input  wire [31:0] I0,
    input  wire [31:0] I1,
    input  wire [31:0] I2,
    input  wire [31:0] I3,
    input  wire [31:0] I4,
    input  wire [31:0] I5,
    input  wire [31:0] I6,
    input  wire [31:0] I7,
    output reg  [31:0] o
);
    always @(*) begin
        case (s)
            3'b000: o = I0;
            3'b001: o = I1;
            3'b010: o = I2;
            3'b011: o = I3;
            3'b100: o = I4;
            3'b101: o = I5;
            3'b110: o = I6;
            3'b111: o = I7;
            default: o = 32'b0;
        endcase
    end
endmodule

module or_bit_32(
    input  wire [31:0] A,
    output wire        o
);
    assign o = (A == 32'b0);
endmodule

module SignalExt_32(
    input  wire        S,
    output wire [31:0] So
);
    assign So = {32{S}};
endmodule

