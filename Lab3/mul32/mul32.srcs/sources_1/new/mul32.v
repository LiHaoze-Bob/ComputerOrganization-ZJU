`timescale 1ns / 1ps

module mul32(
    input clk,
    input rst,
    input [31:0] multiplicand,
    input [31:0] multiplier,
    input start,
    output [63:0] product,
    output reg finish
);

    localparam IDLE = 2'd0,
               RUN  = 2'd1,
               DONE = 2'd2;

    reg [1:0] state;
    reg [31:0] M;
    reg [63:0] P;
    reg [4:0] count;

    wire [32:0] sum;

    assign product = P;

    assign sum = {1'b0, P[63:32]} + (P[0] ? {1'b0, M} : 33'b0);

    always @(posedge clk) begin
        if (rst) begin
            state  <= IDLE;
            M      <= 32'b0;
            P      <= 64'b0;
            count  <= 5'd0;
            finish <= 1'b0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        M     <= multiplicand;
                        P     <= {32'b0, multiplier};
                        count <= 5'd0;
                        finish <= 1'b0;
                        state  <= RUN;
                    end
                end

                RUN: begin
                    P <= {sum, P[31:1]};
                    if (count == 5'd31) begin
                        finish <= 1'b1;
                        state  <= DONE;
                    end else begin
                        count <= count + 5'd1;
                    end
                end

                DONE: begin
                    if (!start)
                        state <= IDLE;
                end

                default: state <= IDLE;
            endcase
        end
    end
endmodule