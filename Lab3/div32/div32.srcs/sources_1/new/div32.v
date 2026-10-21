`timescale 1ns / 1ps

module div32(
    input clk,
    input rst,
    input start,
    input [31:0] dividend,
    input [31:0] divisor,

    output reg finish,
    output [31:0] quotient,
    output [31:0] remainder
);

    localparam IDLE = 2'd0,
               RUN  = 2'd1,
               DONE = 2'd2;

    reg [1:0] state;
    reg [31:0] D;
    reg [63:0] P;
    reg [4:0] count;

    wire [32:0] shifted_r;

    wire [32:0] diff;

    assign quotient = P[31:0];

    assign remainder = P[63:32];

    assign shifted_r = P[63:31];

    assign diff = shifted_r - {1'b0, D};

    always @(posedge clk) begin
        if (rst) begin
            state  <= IDLE;
            D      <= 32'b0;
            P      <= 64'b0;
            count  <= 5'd0;
            finish <= 1'b0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        D <= divisor;
                        P <= {32'b0, dividend};

                        count  <= 5'd0;
                        finish <= 1'b0;
                        state  <= RUN;
                    end
                end

                RUN: begin
                    if (diff[32] == 1'b0) begin

                        P <= {diff[31:0], P[30:0], 1'b1};
                    end else begin

                        P <= {shifted_r[31:0], P[30:0], 1'b0};
                    end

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