// Lab5 data image. Single-port synchronous memory on the falling CPU edge.
module RAM_B(input clka, wea, input [9:0] addra, input [31:0] dina, output reg [31:0] douta);
    (* ram_style = "block" *) reg [31:0] words [0:1023];
    initial $readmemh("data.mem",words);
    always @(posedge clka) begin
        if (wea) words[addra] <= dina;
        douta <= words[addra];
    end
endmodule
