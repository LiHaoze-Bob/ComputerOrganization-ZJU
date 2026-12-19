`timescale 1ns/1ps
module tb_units;
    reg clk=0, rst=0;
    reg [31:0] inst=0, din=0;
    reg [2:0] op=2;
    reg [1:0] fmt=0, wb=0;
    reg use_imm=0, jump=0, branch=0, write_reg=0;
    wire [31:0] pc, store, result;
    DataPath data(.clk(clk),.rst(rst),.inst_field(inst),.Data_in(din),.ALU_Control(op),
        .ImmSel(fmt),.MemtoReg(wb),.ALUSrc_B(use_imm),.Jump(jump),.Branch(branch),
        .RegWrite(write_reg),.PC_out(pc),.Data_out(store),.ALU_out(result));
    wire [2:0] alu_b;
    wire [1:0] fmt_b, wb_b;
    wire imm_b, jump_b, branch_b, write_b, mem_b;
    SCPU_ctrl base(.OPcode(inst[6:2]),.Fun3(inst[14:12]),.Fun7(inst[30]),.MIO_ready(1'b0),
        .ImmSel(fmt_b),.ALUSrc_B(imm_b),.MemtoReg(wb_b),.Jump(jump_b),.Branch(branch_b),
        .RegWrite(write_b),.MemRW(mem_b),.ALU_Control(alu_b),.CPU_MIO());
    wire [3:0] alu;
    wire [1:0] j, w;
    wire [2:0] f;
    wire imm, eq, ne, wr, mw, bad, sys, ret;
    Decoder #(.TRAPS(1)) ext(.inst(inst),.imm_sel(f),.alu_op(alu),.wb_sel(w),.jump(j),
        .use_imm(imm),.branch_eq(eq),.branch_ne(ne),.reg_write(wr),.mem_write(mw),
        .illegal(bad),.ecall(sys),.mret(ret));
    integer count=0;
    task automatic verify(input string what, input logic pred);
        if(pred !== 1'b1) $fatal(1,"%s failed inst=%h",what,inst);
        else begin count=count+1; $display("CHECK %s",what); end
    endtask
    task automatic step;
        #5; clk=1; #5; clk=0; #2;
    endtask
    initial begin
        #2; rst=1; step(); rst=0;
        inst=32'hff800093; use_imm=1; write_reg=1; #2;
        verify("negative I immediate", result == -8);
        verify("base ADDI with imm[10]=1", alu_b==2 && write_b && imm_b);
        step();
        inst=32'h4010d113; #2; verify("SRAI decode",alu==15 && wr && !bad);
        inst=32'h4010d133; #2; verify("SRA decode",alu==15 && !imm && wr);
        inst=32'h80000137; #2; verify("LUI selects immediate writeback",f==0 && w==3 && wr);
        inst=32'hfe112e23; fmt=1; write_reg=0; #2;
        verify("SW address independent of rs2",result==-4 && store==-8);
        verify("base store controls",mem_b && !write_b && fmt_b==1 && imm_b);
        inst=32'h00002103; wb=1; fmt=0; write_reg=1; din=32'h80000001; step();
        inst=32'h002111b3; write_reg=0; #2;
        verify("memory writeback",store==32'h80000001);
        inst=32'hfe000ee3; fmt=2; branch=1; op=6; use_imm=0; #2;
        verify("base BEQ subtract",alu_b==6 && branch_b && fmt_b==2);
        step(); verify("negative B target",pc==4);
        inst=32'h008000ef; fmt=3; branch=0; jump=1; wb=2; write_reg=1;
        step(); verify("J target",pc==12);
        jump=0; write_reg=0; inst=32'h00100033; #2; verify("J link",store==8);
        inst=32'h00101063; #2; verify("BNE",ne && !eq && !bad);
        inst=32'h001080e7; #2; verify("JALR controls",j==2 && w==2 && imm && wr);
        inst=32'h020080b3; #2; verify("unsupported funct7",bad && !wr && !mw);
        inst=32'h00102022; #2; verify("malformed store opcode",bad && !mw);
        inst=32'h00100073; #2; verify("unsupported SYSTEM word",bad && !sys && !ret);
        inst=32'h00000073; #2; verify("exact ECALL",sys && !bad && !wr && !mw);
        inst=32'h30200073; #2; verify("exact MRET",ret && !bad && !wr && !mw);
        $display("PASS UNITS CHECKS=%0d",count); $finish;
    end
endmodule
