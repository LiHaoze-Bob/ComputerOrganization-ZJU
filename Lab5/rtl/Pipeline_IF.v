module Pipeline_IF(input clk_IF,rst_IF,en_IF,input [31:0] PC_in_IF,
                   input PCSrc,output reg [31:0] PC_out_IF);
    always @(posedge clk_IF or posedge rst_IF)
        if (rst_IF) PC_out_IF <= 0;
        else if (en_IF) PC_out_IF <= PCSrc ? PC_in_IF : PC_out_IF + 4;
endmodule
