module VgaDisplay(input clk,video_on, input [9:0] vga_x, input [8:0] vga_y,
    output [3:0] vga_r,vga_g,vga_b, input wen,input [11:0] w_addr,input [7:0] w_data);
    wire [11:0] index=vga_y[8:4]*80+vga_x[9:3];
    wire [7:0] codepoint,pixels;
    reg [3:0] row;
    reg [2:0] x1,x2;
    reg on1,on2;
    LabText text_mem(clk,index,w_addr,wen,w_data,codepoint);
    LabFont glyphs(clk,{codepoint,row},12'd0,1'b0,8'd0,pixels);
    always @(posedge clk) begin
        row<=vga_y[3:0]; x1<=vga_x[2:0]; on1<=video_on;
        x2<=x1; on2<=on1;
    end
    wire [2:0] bit_num=~x2;
    assign {vga_r,vga_g,vga_b}={12{on2 && pixels[bit_num]}};
endmodule
