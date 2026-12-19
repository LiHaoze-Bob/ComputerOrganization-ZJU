`timescale 1ns/1ps
module tb_cpu;
    reg clk=0,rst=1;
    always #40 clk=~clk;
    wire [31:0] pc,inst,dpc,di,epc,addr,data,wb,load;
    wire we,exwe;
    ROM_D rom(pc[11:2],inst);
    RAM_B ram(~clk,we,addr[11:2],data,load);
    Pipeline_CPU dut(clk,rst,load,inst,pc,dpc,di,epc,exwe,we,addr,data,wb);
    integer cycle=0, ds=0,cs=0,loops=0,stores=0,writes=0;
    reg [31:0] shadow[0:31];
    reg [31:0] lastpc,lastdi;
    reg lastwait=0;
    integer i,scenario;
    initial begin
        for(i=0;i<32;i=i+1) shadow[i]=0;
        if(!$value$plusargs("CASE=%d",scenario)) scenario=0;
        #205 rst=0;
    end
    always @(negedge clk) if(!rst) begin
        cycle=cycle+1;
        if(cycle>320 || ^pc===1'bx) $fatal(1,"timeout or unknown PC");
        if(lastwait && (lastpc!==pc || lastdi!==di || exwe!==0 || dut.wr_e!==0))
            $fatal(1,"RAW freeze/bubble failed");
        lastwait=dut.bubble_de;lastpc=pc;lastdi=di;
        ds=ds+dut.bubble_de; cs=cs+dut.bubble_fd;
        $display("C %0d %h %h %h %h %b %b %b",cycle,pc,dpc,di,epc,dut.bubble_de,dut.bubble_fd,dut.take);
`ifdef INTERLOCK
        if(!dut.valid_m && we || !dut.valid_w && dut.wr_w) $fatal(1,"bubble side effect");
        if(dut.valid_w) $display("RET %0d %h %h",cycle,dut.pc_w,dut.inst_w);
`endif
        if(we) begin
            $display("S %0d %h %h",cycle,addr,data);
            stores=stores+1;
            if(addr[1:0]!==0 || addr>=4096) $fatal(1,"bad store");
        end
        if(dut.wr_w && dut.rd_w!=0) begin
            $display("W %0d %0d %h",cycle,dut.rd_w,wb);
            writes=writes+1; shadow[dut.rd_w]=wb;
        end
        if(pc==0 && cycle>2 && lastwait==0) loops=loops+1;
        if(loops==2) begin
            for(i=0;i<32;i=i+1) $display("X %0d %h",i,shadow[i]);
            if(scenario==0 || scenario==1) begin
                if(shadow[5]!==32'h80000000 || shadow[18]!==32'h80000000 ||
                   shadow[31]!==32'h80000000 || ram.words[1]!==32'h80000000 || stores!=2)
                    $fatal(1,"load/store mismatch");
                if(scenario==0 && (shadow[6]!==2 || shadow[11]!==0 || shadow[22]!==32'h7fffffff))
                    $fatal(1,"P arithmetic mismatch");
`ifdef INTERLOCK
                if(scenario==1 && (shadow[6]!==32'h80000001 || shadow[21]!==1 ||
                   shadow[23]!==2 || shadow[25]!==0)) $fatal(1,"h hazard mismatch");
`endif
            end
            $display("DONE case=%0d cycles=%0d writes=%0d stores=%0d raw=%0d control=%0d",scenario,cycle,writes,stores,ds,cs);
            $finish;
        end
    end
endmodule
