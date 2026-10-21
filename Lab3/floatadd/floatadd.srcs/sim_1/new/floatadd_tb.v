`timescale 1ns / 1ps

module float_add32_tb();

    localparam GROUP_BASIC     = 4'd0,
               GROUP_NAN       = 4'd1,
               GROUP_INFINITY  = 4'd2,
               GROUP_ZERO      = 4'd3,
               GROUP_SUBNORMAL = 4'd4,
               GROUP_OVERFLOW  = 4'd5,
               GROUP_ROUNDING  = 4'd6;

    reg clk;
    reg rst;
    reg en;

    reg [31:0] A;
    reg [31:0] B;

    wire [31:0] result;
    wire fin;

    reg [31:0] expected_result;
    reg expected_nan;

    reg [31:0] case_id;
    reg [3:0] group_id;

    reg case_done;
    reg case_pass;
    reg case_timeout;

    reg [31:0] total_count;
    reg [31:0] passed_count;
    reg [31:0] failed_count;
    reg [31:0] timeout_count;

    reg all_done;
    reg global_timeout;

    float_add32 uut (
        .clk    (clk),
        .rst    (rst),
        .en     (en),
        .A      (A),
        .B      (B),
        .result (result),
        .fin    (fin)
    );

    always #5 clk = ~clk;

    task run_case;
        input [31:0] input_a;
        input [31:0] input_b;
        input [31:0] expected;
        input [3:0] test_group;

        integer cycles;

        begin
            @(negedge clk);

            A = input_a;
            B = input_b;
            expected_result = expected;

            expected_nan = (expected[30:23] == 8'hff) &&
                           (expected[22:0] != 23'b0);

            case_id = case_id + 1;
            group_id = test_group;

            case_done = 1'b0;
            case_pass = 1'b0;
            case_timeout = 1'b0;

            en = 1'b1;

            @(negedge clk);
            en = 1'b0;

            cycles = 0;

            while ((fin !== 1'b1) && (cycles < 64)) begin
                @(posedge clk);
                #1;
                cycles = cycles + 1;
            end

            case_timeout = (fin !== 1'b1);

            if (case_timeout) begin
                timeout_count = timeout_count + 1;
                case_pass = 1'b0;

            end else if (expected_nan) begin
                case_pass = (result[30:23] === 8'hff) &&
                            (result[22] === 1'b1);

            end else begin
                case_pass = (result === expected_result);
            end

            total_count = total_count + 1;

            if (case_pass)
                passed_count = passed_count + 1;
            else
                failed_count = failed_count + 1;

            case_done = 1'b1;

            repeat (3) @(negedge clk);

            if (case_timeout) begin
                rst = 1'b1;
                @(negedge clk);
                rst = 1'b0;
            end
        end
    endtask

    initial begin
        clk = 1'b0;
        rst = 1'b1;
        en = 1'b0;

        A = 32'b0;
        B = 32'b0;

        expected_result = 32'b0;
        expected_nan = 1'b0;

        case_id = 32'b0;
        group_id = GROUP_BASIC;

        case_done = 1'b0;
        case_pass = 1'b0;
        case_timeout = 1'b0;

        total_count = 32'b0;
        passed_count = 32'b0;
        failed_count = 32'b0;
        timeout_count = 32'b0;

        all_done = 1'b0;
        global_timeout = 1'b0;

        repeat (3) @(negedge clk);
        rst = 1'b0;

        run_case(32'h40A00000, 32'h40900000, 32'h41180000, GROUP_BASIC);
        run_case(32'hC0A00000, 32'hC0900000, 32'hC1180000, GROUP_BASIC);
        run_case(32'h3FC00000, 32'h3F400000, 32'h40100000, GROUP_BASIC);
        run_case(32'h3F400000, 32'h3FC00000, 32'h40100000, GROUP_BASIC);
        run_case(32'h40A00000, 32'hC0900000, 32'h3F000000, GROUP_BASIC);
        run_case(32'h40900000, 32'hC0A00000, 32'hBF000000, GROUP_BASIC);
        run_case(32'h3FC00000, 32'h3FC00000, 32'h40400000, GROUP_BASIC);
        run_case(32'h40A00000, 32'hC0A00000, 32'h00000000, GROUP_BASIC);

        run_case(32'h7FC00001, 32'h3F800000, 32'h7FC00000, GROUP_NAN);
        run_case(32'h3F800000, 32'hFFC12345, 32'h7FC00000, GROUP_NAN);
        run_case(32'h7F800001, 32'h3F800000, 32'h7FC00000, GROUP_NAN);
        run_case(32'h7FC00001, 32'h7F800000, 32'h7FC00000, GROUP_NAN);

        run_case(32'h7F800000, 32'h3F800000, 32'h7F800000, GROUP_INFINITY);
        run_case(32'h3F800000, 32'h7F800000, 32'h7F800000, GROUP_INFINITY);
        run_case(32'hFF800000, 32'h3F800000, 32'hFF800000, GROUP_INFINITY);
        run_case(32'h7F800000, 32'h7F800000, 32'h7F800000, GROUP_INFINITY);
        run_case(32'hFF800000, 32'hFF800000, 32'hFF800000, GROUP_INFINITY);
        run_case(32'h7F800000, 32'hFF800000, 32'h7FC00000, GROUP_INFINITY);
        run_case(32'hFF800000, 32'h7F800000, 32'h7FC00000, GROUP_INFINITY);

        run_case(32'h00000000, 32'h00000000, 32'h00000000, GROUP_ZERO);
        run_case(32'h80000000, 32'h80000000, 32'h80000000, GROUP_ZERO);
        run_case(32'h00000000, 32'h80000000, 32'h00000000, GROUP_ZERO);
        run_case(32'h80000000, 32'h00000000, 32'h00000000, GROUP_ZERO);
        run_case(32'h00000000, 32'h3F800000, 32'h3F800000, GROUP_ZERO);
        run_case(32'h80000000, 32'hBF800000, 32'hBF800000, GROUP_ZERO);
        run_case(32'h3F800000, 32'h80000000, 32'h3F800000, GROUP_ZERO);
        run_case(32'hBF800000, 32'h00000000, 32'hBF800000, GROUP_ZERO);

        run_case(32'h00000001, 32'h00000001, 32'h00000002, GROUP_SUBNORMAL);
        run_case(32'h007FFFFF, 32'h00000001, 32'h00800000, GROUP_SUBNORMAL);
        run_case(32'h00800000, 32'h80000001, 32'h007FFFFF, GROUP_SUBNORMAL);
        run_case(32'h00800001, 32'h80800000, 32'h00000001, GROUP_SUBNORMAL);
        run_case(32'h00000001, 32'h80000001, 32'h00000000, GROUP_SUBNORMAL);
        run_case(32'h80000001, 32'h80000001, 32'h80000002, GROUP_SUBNORMAL);
        run_case(32'h00000001, 32'h00000000, 32'h00000001, GROUP_SUBNORMAL);

        run_case(32'h7F7FFFFF, 32'h7F7FFFFF, 32'h7F800000, GROUP_OVERFLOW);
        run_case(32'hFF7FFFFF, 32'hFF7FFFFF, 32'hFF800000, GROUP_OVERFLOW);
        run_case(32'h7F7FFFFF, 32'hFF7FFFFF, 32'h00000000, GROUP_OVERFLOW);

        run_case(32'h3F800000, 32'h33800000, 32'h3F800000, GROUP_ROUNDING);
        run_case(32'h3F800001, 32'h33800000, 32'h3F800002, GROUP_ROUNDING);
        run_case(32'h3F800000, 32'h33C00000, 32'h3F800001, GROUP_ROUNDING);
        run_case(32'h3F800000, 32'h33000000, 32'h3F800000, GROUP_ROUNDING);
        run_case(32'h3F800000, 32'h34400000, 32'h3F800002, GROUP_ROUNDING);
        run_case(32'hBF800000, 32'hB3C00000, 32'hBF800001, GROUP_ROUNDING);
        run_case(32'h3FFFFFFF, 32'h33800000, 32'h40000000, GROUP_ROUNDING);
        run_case(32'h3F800000, 32'hB3400000, 32'h3F7FFFFF, GROUP_ROUNDING);

        all_done = 1'b1;

        repeat (2) @(negedge clk);
        $finish;
    end

    initial begin
        #100000;
        global_timeout = 1'b1;
        $finish;
    end

endmodule