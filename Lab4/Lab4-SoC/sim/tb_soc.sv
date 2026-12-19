`timescale 1ns/1ps
module tb_soc;
    reg clk=0, rst_n=0;
    reg [15:0] switches=0;
    wire [15:0] leds;
    wire [7:0] anodes, segments;
    always #5 clk=~clk;
    CSSTE dut(.clk_100mhz(clk),.RSTN(rst_n),.BTN_y(4'b0),.SW(switches),
              .LED_out(leds),.AN(anodes),.segment(segments),
              .Blue(),.Green(),.Red(),.HSYNC(),.VSYNC());

    integer stage;
    reg [7:0] digit;
    reg [15:0] expected_leds;

    task automatic expect_outputs(input [7:0] expected_digit);
        integer cycles;
        begin
            cycles=0;
            while (!(anodes===8'hfe && segments===expected_digit && leds===expected_leds)) begin
                @(negedge clk);
                cycles=cycles+1;
                if(cycles==1500)
                    $fatal(1,"board signature timeout: AN=%h segment=%h LED=%h expected=%h,%h",
                           anodes,segments,leds,expected_digit,expected_leds);
            end
            $display("CHECK SOC STAGE=%0d time=%0t AN=%h segment=%h LED=%h",
                     stage,$time,anodes,segments,leds);
        end
    endtask

    initial begin
        if (!$value$plusargs("STAGE=%d",stage)) $fatal(1,"missing STAGE");
        case(stage)
            3: digit=8'h0d;       // 0x43
            4: digit=8'h99;       // 0x44
            default: digit=8'h25; // 0x42
        endcase
        expected_leds=stage==4 ? 17 : 16; // SPIO maps P_Data[17:2] to LED[15:0].
`ifdef LAB4_TIMING
        #208; rst_n=1; // Keep reset release away from the routed divider clock edge.
`else
        #203; rst_n=1;
`endif
        expect_outputs(digit);
`ifdef LAB4_TIMED_IRQ
        // Inject at the debounced switch output; the mechanical switch and
        // its settling time are outside this test. Pin outputs are observed.
        #7; force dut.SW_OK[13]=1'b1;
        expect_outputs(8'h49); // 0x45
        repeat(120) begin
            @(negedge clk);
            if (segments!==8'h49) $fatal(1,"held IRQ changed the displayed result");
        end
        force dut.SW_OK[13]=1'b0;
        repeat(24) @(negedge clk);
        #7; force dut.SW_OK[13]=1'b1;
        expect_outputs(8'h41); // 0x46
        release dut.SW_OK[13];
`endif
        $display("PASS SOC STAGE=%0d time=%0t AN=%h segment=%h LED=%h",
                 stage,$time,anodes,segments,leds);
        $finish;
    end
endmodule
