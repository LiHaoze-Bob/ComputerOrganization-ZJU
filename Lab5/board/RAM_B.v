module RAM_B(input clka, wea, input [9:0] addra, input [31:0] dina, output [31:0] douta);
    LabData ram(clka,addra,addra,wea,dina,douta);
endmodule
