module IF_reg_ID(input clk_IFID,rst_IFID,en_IFID,
    input [31:0] PC_in_IFID,inst_in_IFID,output reg [31:0] PC_out_IFID,inst_out_IFID
`ifdef INTERLOCK
    ,input NOP_IFID,output reg valid_IFID
`endif
);
    always @(posedge clk_IFID or posedge rst_IFID) begin
        if(rst_IFID) begin
            PC_out_IFID<=0; inst_out_IFID<=32'h13;
`ifdef INTERLOCK
            valid_IFID<=0;
        end else if(en_IFID && NOP_IFID) begin
            PC_out_IFID<=0; inst_out_IFID<=32'h13; valid_IFID<=0;
`endif
        end else if(en_IFID) begin
            PC_out_IFID<=PC_in_IFID; inst_out_IFID<=inst_in_IFID;
`ifdef INTERLOCK
            valid_IFID<=1;
`endif
        end
    end
endmodule
