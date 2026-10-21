`timescale 1ns / 1ps

module div32_tb();

    reg clk;
    reg rst;
    reg start;
    reg [31:0] dividend;
    reg [31:0] divisor;

    wire finish;
    wire [31:0] quotient;
    wire [31:0] remainder;

    reg [31:0] expected_quotient;
    reg [31:0] expected_remainder;

    div32 uut (
        .clk       (clk),
        .rst       (rst),
        .start     (start),
        .dividend  (dividend),
        .divisor   (divisor),
        .finish    (finish),
        .quotient  (quotient),
        .remainder (remainder)
    );

    always #5 clk = ~clk;

    task run_case;
        input [31:0] a;
        input [31:0] b;
        input [31:0] expected_q;
        input [31:0] expected_r;

        begin
            @(negedge clk);
            dividend           = a;
            divisor            = b;
            expected_quotient  = expected_q;
            expected_remainder = expected_r;
            start              = 1'b1;

            @(negedge clk);
            start = 1'b0;

            wait (finish == 1'b1);

            repeat (3) @(negedge clk);
        end
    endtask

    initial begin
        clk                = 1'b0;
        rst                = 1'b1;
        start              = 1'b0;
        dividend           = 32'd0;
        divisor            = 32'd0;
        expected_quotient  = 32'd0;
        expected_remainder = 32'd0;

        repeat (3) @(negedge clk);
        rst = 1'b0;


        run_case(32'd13, 32'd3, 32'd4, 32'd1);

        run_case(32'd20, 32'd4, 32'd5, 32'd0);

        run_case(32'd7, 32'd10, 32'd0, 32'd7);

        run_case(32'd0, 32'd5, 32'd0, 32'd0);

        run_case(32'd27, 32'd1, 32'd27, 32'd0);

        run_case(32'd25, 32'd25, 32'd1, 32'd0);

        run_case(
            32'hFFFF_FFFF, 32'd2,
            32'h7FFF_FFFF, 32'd1
        );

        run_case(
            32'h8000_0000, 32'd3,
            32'h2AAA_AAAA, 32'd2
        );

        run_case(
            32'hFFFF_FFFF, 32'hFFFF_FFFF,
            32'd1, 32'd0
        );

        run_case(
            32'hFFFF_FFFF, 32'd1,
            32'hFFFF_FFFF, 32'd0
        );

        $finish;
    end

    initial begin
        #10000;
        $finish;
    end

endmodule