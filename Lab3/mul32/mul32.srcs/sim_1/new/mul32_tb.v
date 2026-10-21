`timescale 1ns / 1ps

module tb();

    reg clk;
    reg rst;
    reg [31:0] multiplicand;
    reg [31:0] multiplier;
    reg start;

    wire [63:0] product;
    wire finish;

    mul32 uut (
        .clk          (clk),
        .rst          (rst),
        .multiplicand (multiplicand),
        .multiplier   (multiplier),
        .start        (start),
        .product      (product),
        .finish       (finish)
    );


    always #5 clk = ~clk;

    initial begin
        clk          = 1'b0;
        rst          = 1'b1;
        start        = 1'b0;
        multiplicand = 32'd0;
        multiplier   = 32'd0;

        repeat (3) @(negedge clk);
        rst = 1'b0;

        @(negedge clk);
        multiplicand = 32'd2;
        multiplier   = 32'd3;

        start = 1'b1;

        @(negedge clk);

        start = 1'b0;

        wait (finish == 1'b1);

        @(negedge clk);


        repeat (2) @(negedge clk);

        @(negedge clk);
        multiplicand = 32'd10;
        multiplier   = 32'd8;
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;

        wait (finish == 1'b1);
        @(negedge clk);
        repeat (2) @(negedge clk);

        @(negedge clk);
        multiplicand = 32'd9;
        multiplier   = 32'd9;
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;

        wait (finish == 1'b1);
        @(negedge clk);
        repeat (2) @(negedge clk);

        @(negedge clk);
        multiplicand = 32'd50;
        multiplier   = 32'd6;
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;

        wait (finish == 1'b1);
        @(negedge clk);
        repeat (2) @(negedge clk);

        @(negedge clk);
        multiplicand = 32'd6;
        multiplier   = 32'd60;
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;

        wait (finish == 1'b1);
        @(negedge clk);
        repeat (2) @(negedge clk);

        @(negedge clk);
        multiplicand = 32'd0;
        multiplier   = 32'd123;
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;

        wait (finish == 1'b1);
        @(negedge clk);
        repeat (2) @(negedge clk);

        @(negedge clk);
        multiplicand = 32'd123;
        multiplier   = 32'd0;
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;

        wait (finish == 1'b1);
        @(negedge clk);
        repeat (2) @(negedge clk);

        @(negedge clk);
        multiplicand = 32'd1;
        multiplier   = 32'hFFFF_FFFF;
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;

        wait (finish == 1'b1);
        @(negedge clk);
        repeat (2) @(negedge clk);

        @(negedge clk);
        multiplicand = 32'hFFFF_FFFF;
        multiplier   = 32'd1;
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;

        wait (finish == 1'b1);
        @(negedge clk);
        repeat (2) @(negedge clk);

        @(negedge clk);
        multiplicand = 32'd65536;
        multiplier   = 32'd65536;
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;

        wait (finish == 1'b1);
        @(negedge clk);
        repeat (2) @(negedge clk);

        @(negedge clk);
        multiplicand = 32'h8000_0000;
        multiplier   = 32'd2;
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;

        wait (finish == 1'b1);
        @(negedge clk);
        repeat (2) @(negedge clk);

        @(negedge clk);
        multiplicand = 32'hFFFF_FFFF;
        multiplier   = 32'hFFFF_FFFF;
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;

        wait (finish == 1'b1);
        @(negedge clk);
        repeat (2) @(negedge clk);

        $finish;
    end

    initial begin
        #10000;
        $finish;
    end

endmodule