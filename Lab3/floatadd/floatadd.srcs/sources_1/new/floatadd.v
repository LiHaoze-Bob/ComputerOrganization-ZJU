`timescale 1ns / 1ps

module float_add32(
    input clk,
    input rst,
    input en,
    input [31:0] A,
    input [31:0] B,
    output reg [31:0] result,
    output reg fin
);

    localparam IDLE  = 3'd0,
               ALIGN = 3'd1,
               CALC  = 3'd2,
               NORM  = 3'd3,
               PACK  = 3'd4,
               DONE  = 3'd5;

    reg [2:0] state;
    reg sign_r;
    reg sign_small;
    reg [8:0] exp_r;
    reg [8:0] exp_small;
    reg [26:0] mant_big;
    reg [26:0] mant_small;
    reg [27:0] mant_r;

    wire a_ge_b;
    wire nan_a;
    wire nan_b;
    wire inf_a;
    wire inf_b;
    wire zero_a;
    wire zero_b;
    wire round_up;
    wire [24:0] rounded_mant;

    assign a_ge_b = A[30:0] >= B[30:0];

    assign nan_a = (A[30:23] == 8'hff) &&
                   (A[22:0] != 23'b0);

    assign nan_b = (B[30:23] == 8'hff) &&
                   (B[22:0] != 23'b0);

    assign inf_a = A[30:0] == 31'h7f800000;
    assign inf_b = B[30:0] == 31'h7f800000;

    assign zero_a = A[30:0] == 31'b0;
    assign zero_b = B[30:0] == 31'b0;

    assign round_up = mant_r[2] &&
                      (mant_r[1] || mant_r[0] || mant_r[3]);

    assign rounded_mant = {1'b0, mant_r[26:3]} +
                          {{24{1'b0}}, round_up};

    function [26:0] shift_right_jam;
        input [26:0] value;
        input [8:0] amount;

        integer i;
        reg sticky;
        reg [26:0] shifted;

        begin
            shifted = value >> amount;
            sticky = 1'b0;

            for (i = 0; i < 27; i = i + 1)
                if (i < amount)
                    sticky = sticky | value[i];

            shift_right_jam = shifted;
            shift_right_jam[0] = shifted[0] | sticky;
        end
    endfunction

    always @(posedge clk) begin
        if (rst) begin
            state      <= IDLE;
            result     <= 32'b0;
            fin        <= 1'b0;
            sign_r     <= 1'b0;
            sign_small <= 1'b0;
            exp_r      <= 9'b0;
            exp_small  <= 9'b0;
            mant_big   <= 27'b0;
            mant_small <= 27'b0;
            mant_r     <= 28'b0;
        end else begin
            case (state)

                IDLE: begin
                    if (en) begin
                        fin <= 1'b0;

                        if (nan_a || nan_b ||
                            (inf_a && inf_b && (A[31] != B[31]))) begin

                            result <= 32'h7fc00000;
                            fin <= 1'b1;
                            state <= DONE;

                        end else if (inf_a || inf_b) begin

                            result <= inf_a ? A : B;
                            fin <= 1'b1;
                            state <= DONE;

                        end else if (zero_a && zero_b) begin

                            result <= {A[31] & B[31], 31'b0};
                            fin <= 1'b1;
                            state <= DONE;

                        end else if (zero_a || zero_b) begin

                            result <= zero_a ? B : A;
                            fin <= 1'b1;
                            state <= DONE;

                        end else begin
                            if (a_ge_b) begin
                                sign_r     <= A[31];
                                sign_small <= B[31];

                                exp_r <= (A[30:23] == 0) ?
                                         9'd1 : {1'b0, A[30:23]};

                                exp_small <= (B[30:23] == 0) ?
                                             9'd1 : {1'b0, B[30:23]};

                                mant_big <= {
                                    |A[30:23], A[22:0], 3'b0
                                };

                                mant_small <= {
                                    |B[30:23], B[22:0], 3'b0
                                };
                            end else begin
                                sign_r     <= B[31];
                                sign_small <= A[31];

                                exp_r <= (B[30:23] == 0) ?
                                         9'd1 : {1'b0, B[30:23]};

                                exp_small <= (A[30:23] == 0) ?
                                             9'd1 : {1'b0, A[30:23]};

                                mant_big <= {
                                    |B[30:23], B[22:0], 3'b0
                                };

                                mant_small <= {
                                    |A[30:23], A[22:0], 3'b0
                                };
                            end

                            state <= ALIGN;
                        end
                    end
                end

                ALIGN: begin
                    mant_small <= shift_right_jam(
                        mant_small,
                        exp_r - exp_small
                    );

                    state <= CALC;
                end

                CALC: begin
                    if (sign_r == sign_small)
                        mant_r <= {1'b0, mant_big} +
                                  {1'b0, mant_small};
                    else
                        mant_r <= {1'b0, mant_big} -
                                  {1'b0, mant_small};

                    state <= NORM;
                end

                NORM: begin
                    if (mant_r == 0) begin
                        sign_r <= 1'b0;
                        exp_r <= 9'd1;
                        state <= PACK;

                    end else if (mant_r[27]) begin
                        mant_r <= {
                            1'b0,
                            mant_r[27:2],
                            mant_r[1] | mant_r[0]
                        };

                        exp_r <= exp_r + 9'd1;
                        state <= PACK;

                    end else if (!mant_r[26] && exp_r > 9'd1) begin
                        mant_r <= mant_r << 1;
                        exp_r <= exp_r - 9'd1;

                    end else begin
                        state <= PACK;
                    end
                end

                PACK: begin
                    if (exp_r >= 9'd255) begin

                        result <= {sign_r, 8'hff, 23'b0};

                    end else if (rounded_mant[24]) begin

                        if (exp_r >= 9'd254)
                            result <= {sign_r, 8'hff, 23'b0};
                        else
                            result <= {
                                sign_r,
                                (exp_r[7:0] + 8'd1),
                                rounded_mant[23:1]
                            };

                    end else if (!rounded_mant[23]) begin

                        result <= {
                            sign_r,
                            8'b0,
                            rounded_mant[22:0]
                        };

                    end else begin

                        result <= {
                            sign_r,
                            exp_r[7:0],
                            rounded_mant[22:0]
                        };
                    end

                    fin <= 1'b1;
                    state <= DONE;
                end

                DONE: begin
                    if (!en)
                        state <= IDLE;
                end

                default: state <= IDLE;

            endcase
        end
    end

endmodule