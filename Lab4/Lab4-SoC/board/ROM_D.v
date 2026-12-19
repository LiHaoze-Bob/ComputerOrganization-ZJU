module ROM_D(input [9:0] a, output [31:0] spo);
    reg [31:0] words [0:1023];
    initial $readmemh("program.mem", words);
    assign spo = words[a];
endmodule
