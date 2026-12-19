module Pipeline_ID(
    input clk_ID,rst_ID,RegWrite_in_ID, input [4:0] Rd_addr_ID,
    input [31:0] Wt_data_ID,Inst_in_ID,
    output [4:0] Rd_addr_out_ID,output [31:0] Rs1_out_ID,Rs2_out_ID,
    output reg [31:0] Imm_out_ID,output reg ALUSrc_B_ID,
    output reg [2:0] ALU_control_ID,
    output reg Branch_ID,BranchN_ID,MemRW_ID,Jump_ID,
    output reg [1:0] MemtoReg_ID,output reg RegWrite_out_ID,
    output [4:0] Rs1_addr_ID,Rs2_addr_ID,output reg Rs1_used,Rs2_used
);
    wire [31:0] i=Inst_in_ID;
    wire [2:0] f=i[14:12];
    assign Rd_addr_out_ID=i[11:7];
    assign Rs1_addr_ID=i[19:15];
    assign Rs2_addr_ID=i[24:20];
    reg [31:0] regs[1:31];
    integer k;
    // In Lab5-4 WB writes halfway through the ID cycle (double bump).
`ifdef INTERLOCK
    always @(negedge clk_ID or posedge rst_ID)
`else
    always @(posedge clk_ID or posedge rst_ID)
`endif
        if (rst_ID) begin
            for(k=1;k<32;k=k+1) regs[k]<=0;
        end else if (RegWrite_in_ID && Rd_addr_ID!=0) regs[Rd_addr_ID]<=Wt_data_ID;
    assign Rs1_out_ID = Rs1_addr_ID==0 ? 0 : regs[Rs1_addr_ID];
    assign Rs2_out_ID = Rs2_addr_ID==0 ? 0 : regs[Rs2_addr_ID];

    localparam AND_OP=0, OR_OP=1, ADD=2, XOR_OP=3, SLL=4, SRL=5, SUB=6, SLT=7;
    wire immediate = i[6:0]==7'h13;
    always @* begin
        {Branch_ID,BranchN_ID,MemRW_ID,Jump_ID,RegWrite_out_ID}=0;
        Rs1_used=0; Rs2_used=0; ALUSrc_B_ID=0;
        MemtoReg_ID=0; ALU_control_ID=ADD;
        Imm_out_ID={{20{i[31]}},i[31:20]};
        case(i[6:0])
            7'h33,7'h13: begin
                ALUSrc_B_ID=immediate;
                RegWrite_out_ID=immediate || i[31:25]==0 || (i[31:25]==7'h20 && f==0);
                case(f)
                    0: ALU_control_ID=(!immediate && i[30]) ? SUB : ADD;
                    1: begin
`ifdef COURSE_EX
                        RegWrite_out_ID=0; // no left shift in the supplied EX
`else
                        ALU_control_ID=SLL; RegWrite_out_ID=(i[31:25]==0);
`endif
                    end
                    2: ALU_control_ID=SLT;
                    4: ALU_control_ID=XOR_OP;
                    5: begin ALU_control_ID=SRL; RegWrite_out_ID=(i[31:25]==0); end
                    6: ALU_control_ID=OR_OP;
                    7: ALU_control_ID=AND_OP;
                    default: RegWrite_out_ID=0;
                endcase
                Rs1_used=RegWrite_out_ID; Rs2_used=RegWrite_out_ID && !immediate;
            end
            7'h03: if(f==2) begin
                Rs1_used=1; ALUSrc_B_ID=1; MemtoReg_ID=1; RegWrite_out_ID=1;
            end
            7'h23: if(f==2) begin
                Rs1_used=1; Rs2_used=1; ALUSrc_B_ID=1; MemRW_ID=1;
                Imm_out_ID={{20{i[31]}},i[31:25],i[11:7]};
            end
            7'h63: if(f==0 || f==1) begin
                Rs1_used=1; Rs2_used=1; Branch_ID=(f==0); BranchN_ID=(f==1);
                ALU_control_ID=SUB;
                Imm_out_ID={{19{i[31]}},i[31],i[7],i[30:25],i[11:8],1'b0};
            end
            7'h6f: begin
                Jump_ID=1; RegWrite_out_ID=1; MemtoReg_ID=2;
                Imm_out_ID={{11{i[31]}},i[31],i[19:12],i[20],i[30:21],1'b0};
            end
            default: ;
        endcase
    end
endmodule
