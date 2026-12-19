module stall(
    input rst_stall, RegWrite_out_IDEX, input [4:0] Rd_addr_out_IDEX,
    input RegWrite_out_EXMem, input [4:0] Rd_addr_out_EXMem,
    input [4:0] Rs1_addr_ID,Rs2_addr_ID, input Rs1_used,Rs2_used,
    input Branch_ID,BranchN_ID,Jump_ID,
    input Branch_out_IDEX,BranchN_out_IDEX,Jump_out_IDEX,
    input Branch_out_EXMem,BranchN_out_EXMem,Jump_out_EXMem,
    input take_mem, output en_IF,en_IFID,NOP_IFID,NOP_IDEx
);
    wire ex_dep = RegWrite_out_IDEX && Rd_addr_out_IDEX!=0 &&
        ((Rs1_used && Rs1_addr_ID==Rd_addr_out_IDEX) ||
         (Rs2_used && Rs2_addr_ID==Rd_addr_out_IDEX));
    wire mem_dep = RegWrite_out_EXMem && Rd_addr_out_EXMem!=0 &&
        ((Rs1_used && Rs1_addr_ID==Rd_addr_out_EXMem) ||
         (Rs2_used && Rs2_addr_ID==Rd_addr_out_EXMem));
    wire data_wait = ex_dep || mem_dep;
    wire ctrl_d = Branch_ID || BranchN_ID || Jump_ID;
    wire ctrl_e = Branch_out_IDEX || BranchN_out_IDEX || Jump_out_IDEX;
    wire ctrl_m = Branch_out_EXMem || BranchN_out_EXMem || Jump_out_EXMem;
    // Hold PC at fall-through while the branch advances. On the MEM edge
    // allow only a taken target to replace it. Keep a dependent branch in ID.
    wire redirect = ctrl_m && take_mem;
    assign en_IF = rst_stall || (!data_wait && (!(ctrl_d||ctrl_e||ctrl_m) || redirect));
    assign en_IFID = rst_stall || !data_wait;
    assign NOP_IFID = !rst_stall && !data_wait && (ctrl_d || ctrl_e || ctrl_m);
    assign NOP_IDEx = !rst_stall && data_wait;
endmodule
