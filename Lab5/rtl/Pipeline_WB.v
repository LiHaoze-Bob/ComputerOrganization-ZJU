module Pipeline_WB(input [31:0] PC4_in_WB,ALU_in_WB,DMem_data_WB,
    input [1:0] MemtoReg_in_WB,output [31:0] Data_out_WB);
    assign Data_out_WB=MemtoReg_in_WB==1 ? DMem_data_WB :
                       MemtoReg_in_WB==2 ? PC4_in_WB : ALU_in_WB;
endmodule
