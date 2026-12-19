`timescale 1ns/1ps
module tb_soc;
    reg clk=0,rst_n=0;
    wire [15:0] leds;
    wire [7:0] an,seg;
    wire [3:0] r,g,b;
    wire hs,vs;
    always #5 clk=~clk;
    CSSTE dut(clk,rst_n,4'b0,16'b0,leds,an,seg,b,g,r,hs,vs);
    integer stage, stores=0, loops=0, ticks=0, writes=0, syncs=0;
    reg [31:0] regs[0:31];
    reg [31:0] prev=0;
    initial begin
        if (!$value$plusargs("STAGE=%d",stage)) $fatal(1,"need STAGE");
        #303 rst_n=1;
        #55000;
        $fatal(1,"SoC timeout loops=%d stores=%d ticks=%d pc=%h",loops,stores,ticks,dut.PC_out);
    end
    always @(posedge hs) if (rst_n) syncs=syncs+1;
    always @(negedge dut.Clk_CPU) if (rst_n && !dut.rst) begin
        ticks=ticks+1;
        if(ticks<=4) $display("BOOT pc=%h inst=%h",dut.PC_out,dut.Inst_in);
        if(dut.data_ram_we) begin
            if(dut.ram_addr!==1 || dut.ram_data_in!==32'h80000000) $fatal(1,"wrong RAM store");
            stores=stores+1;
        end
        if(dut.U1.wr_w && dut.U1.rd_w!=0) begin
            if(loops<2) $display("W %0d %0d %h",ticks,dut.U1.rd_w,dut.wb);
            regs[dut.U1.rd_w]=dut.wb;
            writes=writes+1;
        end
        if(dut.PC_out==0 && prev!=0) begin
            loops=loops+1;
            if(regs[5]!==32'h80000000 || regs[18]!==32'h80000000 ||
               regs[31]!==32'h80000000 || stores!=loops || writes!=31*loops)
                $fatal(1,"SoC state mismatch x5=%h x18=%h x31=%h stores=%d writes=%d",regs[5],regs[18],regs[31],stores,writes);
            if(regs[6]!== (stage==4 ? 32'h80000001 : 32'd2) ||
                regs[21]!== (stage==4 ? 1 : 0) || regs[23]!==2 || regs[25]!==0)
                $fatal(1,"SoC register mismatch");
            if(loops>=2 && syncs>=2) begin
                $display("PASS SOC stage=%0d loops=%0d writes=%0d stores=%0d hsync=%0d x6=%h x18=%h",stage,loops,writes,stores,syncs,regs[6],regs[18]);
                $finish;
            end
        end
        prev=dut.PC_out;
    end
endmodule
