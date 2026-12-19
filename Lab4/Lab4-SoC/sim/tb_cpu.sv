`timescale 1ns/1ps
module tb_cpu;
    reg clk=0, rst=1, irq=0, probe=0;
    reg [31:0] probe_inst;
    reg [31:0] rom[0:1023], ram[0:1023];
    wire [31:0] pc, addr, dout;
    wire [31:0] inst = probe ? probe_inst : rom[pc[11:2]];
    wire [31:0] din = ram[addr[11:2]];
    wire wr;
    SCPU dut(.clk(clk), .rst(rst), .MIO_ready(1'b0), .inst_in(inst), .Data_in(din),
`ifdef LAB4_IRQ
        .INT(irq),
`endif
        .PC_out(pc), .Data_out(dout), .Addr_out(addr), .CPU_MIO(), .MemRW(wr));
    integer test_case, cycles=0, checks=0, entries_bad=0, entries_sys=0, entries_irq=0;
    reg [31:0] display_word, leds;
    string image;
    task automatic check_word(input string what, input [31:0] got, expected);
        begin
            if (got !== expected)
                $fatal(1,"%s at pc=%h got=%h expected=%h",what,pc,got,expected);
            checks=checks+1;
            $display("CHECK %s %08h",what,got);
        end
    endtask
    task automatic tick;
        begin
            #10;
            if (!rst) begin
                if ((^pc === 1'bx) || pc[1:0] != 0 || pc >= 4096)
                    $fatal(1,"invalid PC %h",pc);
                if (cycles>180) $fatal(1,"timeout pc=%h",pc);
                if (pc==4) entries_bad=entries_bad+1;
                if (pc==8) entries_sys=entries_sys+1;
                if (pc==12) entries_irq=entries_irq+1;
                if (wr) begin
                    if (addr<4096) ram[addr[11:2]]=dout;
                    else if (addr==32'he0000000) display_word=dout;
                    else if (addr==32'hf0000000) leds=dout;
                    else $fatal(1,"unexpected store %h -> %h at pc=%h",dout,addr,pc);
                end
                $display("TRACE %0d pc=%08h inst=%08h wr=%b addr=%08h data=%08h irq=%b",
                         cycles,pc,inst,wr,addr,dout,irq);
                cycles=cycles+1;
            end
            clk=1; #10; clk=0; #2;
        end
    endtask
    // Read architectural state through the public data bus with the clock stopped.
    // ADD x0,x0,xN exposes xN at Data_out. No instruction retires during a probe.
    task automatic reg_is(input [4:0] n, input [31:0] expected);
        begin
            probe_inst={7'b0,n,5'b0,3'b0,5'b0,7'h33};
            probe=1; #5;
            check_word($sformatf("x%0d",n),dout,expected);
            probe=0; #5;
        end
    endtask
    task automatic until_pc(input [31:0] target);
        while (pc !== target) tick();
    endtask

    initial begin
        if (!$value$plusargs("CASE=%d",test_case)) test_case=0;
        if (!$value$plusargs("ROM=%s",image)) image="program.mem";
        for (integer i=0;i<1024;i=i+1) begin rom[i]=32'h13; ram[i]=0; end
        $readmemh(image,rom);
        #120; tick(); rst=0; #5;
        if (test_case == 0) begin
            while (leds !== 66) tick();
            check_word("seven-segment",display_word,66);
            check_word("RAM[0x100]",ram[64],13);
            for(integer i=0;i<4;i=i+1) check_word("RAM fill and reload",ram[68+i],4-i);
            reg_is(0,0); reg_is(1,5); reg_is(2,-8); reg_is(3,-3); reg_is(4,13);
            reg_is(5,0); reg_is(6,-3); reg_is(7,-3); reg_is(8,1); reg_is(9,32'h07ffffff);
            reg_is(10,8); reg_is(11,21); reg_is(12,-6); reg_is(13,1); reg_is(14,1);
            reg_is(15,13); reg_is(16,84); reg_is(17,66);
        end else if (test_case == 3) begin
            while (leds !== 67) tick();
            check_word("seven-segment",display_word,67);
            check_word("RAM[0x100]",ram[64],67);
            reg_is(1,32'h80000000); reg_is(2,33); reg_is(3,32'hc0000000);
            reg_is(4,32'h40000000); reg_is(5,66); reg_is(6,1); reg_is(7,0);
            reg_is(8,-1); reg_is(9,32'h80000000); reg_is(10,1); reg_is(11,0);
            reg_is(13,68); reg_is(16,104);
        end else begin
            until_pc(24); tick(); check_word("illegal vector",pc,4);
            until_pc(96); tick(); check_word("illegal return",pc,28);
            irq=1; tick(); check_word("ECALL wins over simultaneous IRQ",pc,8);
            until_pc(108); tick(); check_word("ECALL return",pc,32);
            tick(); check_word("pending IRQ after load retires",pc,12);
            until_pc(120); tick(); check_word("IRQ return after load",pc,36);
            while (leds !== 69) tick();
            repeat (12) tick();
            check_word("held IRQ serviced once",entries_irq,1);
            irq=0; tick(); until_pc(72);
            irq=1; tick(); check_word("second IRQ vector",pc,12);
            irq=0; until_pc(120); tick();
            check_word("IRQ returns to taken jump target",pc,60);
            while (leds !== 70) tick();
            check_word("seven-segment",display_word,70);
            check_word("illegal count",entries_bad,1); check_word("ecall count",entries_sys,1);
            check_word("external count",entries_irq,2);
            check_word("illegal handler store",ram[65],1);
            check_word("ecall handler store",ram[66],1);
            check_word("IRQ handler store",ram[67],2);
            reg_is(1,7); reg_is(2,7); reg_is(20,1); reg_is(21,1); reg_is(22,2);
        end
        rst=1; tick(); check_word("reset PC",pc,0); reg_is(1,0);
        $display("PASS CASE=%0d CHECKS=%0d CYCLES=%0d",test_case,checks,cycles);
        $finish;
    end
endmodule
