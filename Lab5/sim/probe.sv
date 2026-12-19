`timescale 1ns/1ps
module probe;
 reg clk=0,rst=1; reg [31:0] inst;
 wire [31:0] rd,rs1,rs2,imm,alu,targ,pc4,b; wire src,be,bn,mw,j,rw,z; wire [2:0] op; wire [1:0] sel;
     Pipeline_ID id(
        .clk_ID(clk), .rst_ID(rst), .RegWrite_in_ID(1'b0),
        .Rd_addr_ID(5'd0), .Wt_data_ID(32'd0), .Inst_in_ID(inst),
        .Rd_addr_out_ID(rd), .Rs1_out_ID(rs1), .Rs2_out_ID(rs2),
        .Imm_out_ID(imm), .ALUSrc_B_ID(src), .ALU_control_ID(op),
        .Branch_ID(be), .BranchN_ID(bn), .MemRW_ID(mw),
        .Jump_ID(j), .MemtoReg_ID(sel), .RegWrite_out_ID(rw)
    );

     Pipeline_Ex ex(
        .PC_in_EX(32'd8), .Rs1_in_EX(32'h80000000), .Rs2_in_EX(32'h1),
        .Imm_in_EX(imm), .ALUSrc_B_in_EX(src), .ALU_control_in_EX(op),
        .PC_out_EX(targ), .PC4_out_EX(pc4), .zero_out_EX(z),
        .ALU_out_EX(alu), .Rs2_out_EX(b)
    );

 reg [31:0] words[0:1023];integer i;
 initial begin
 $readmemh("program.mem",words); #150;rst=0;
 for(i=0;i<42;i=i+1) begin
 inst=words[i];#5;
 $display("%h rd=%d imm=%h src=%b op=%d ctrl=%b%b%b%b sel=%d wr=%b ALU=%h targ=%h",inst,rd,imm,src,op,be,bn,mw,j,sel,rw,alu,targ);
 end
 $finish;
 end
endmodule
