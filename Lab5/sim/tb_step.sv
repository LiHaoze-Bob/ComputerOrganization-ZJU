`timescale 1ns/1ps
module tb_step;
    reg clk=0, rstn=0;
    always #5 clk=~clk;
    CSSTE dut(.clk_100mhz(clk),.RSTN(rstn),.BTN_y(4'b0),.SW(16'b0));
    integer k,edges=0;
    reg [31:0] expected[0:15];
    always @(posedge dut.Clk_CPU) if (!dut.rst) edges=edges+1;
    initial begin
        $readmemh("step.mem",expected);
        // Drive the outputs of the debouncer. Exercise the actual clock mux.
        #205;
        force dut.SW_OK[8]=1'b1;
        force dut.SW_OK[10]=1'b0;
        #98 rstn=1;
        #500;
        if (dut.PC_out!==0 || edges!=0) $fatal(1,"not held at reset PC");
        for(k=0;k<16;k=k+1) begin
            force dut.SW_OK[10]=1'b1;
            #210;
            force dut.SW_OK[10]=1'b0;
            #250;
            $display("STEP %0d pc=%h id=%h wb=%h",k+1,dut.PC_out,dut.inst_id,dut.wb);
            if(edges!=k+1 || dut.PC_out!==expected[k]) $fatal(1,"bad manual step");
        end
        if(dut.U1.decode.regs[6]!==32'h80000001) $fatal(1,"load use in manual mode");
        force dut.SW_OK[2]=1'b1;
        force dut.SW_OK[8]=1'b0;
        #500;
        if(edges!=16) $fatal(1,"slow clock advanced early");
        force dut.U8.clkdiv[24]=1'b1;
        #100;
        if(edges!=17) $fatal(1,"slow clock input was not selected");
        $display("PASS STEP 16 manual edges, slow mux, x6=%h",dut.U1.decode.regs[6]);
        $finish;
    end
endmodule
