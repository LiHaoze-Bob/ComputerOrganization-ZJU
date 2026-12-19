// Only write fields driven by the Lab5 CPU. Each field occupies eight columns.
module VgaDebugger(input clk, input [31:0] pc,inst,id_pc,id_inst,ex_pc,
    input ex_we,mem_we, input [31:0] store,addr,wb,
    output reg wen, output [11:0] w_addr, output [7:0] w_data);
    reg [3:0] field=0;
    reg [2:0] col=0;
    reg [11:0] base;
    reg [31:0] value;
    always @(posedge clk) begin
        col <= col + 1'b1;
        if (col==7) field <= field==9 ? 0 : field+1'b1;
    end
    always @* begin
        wen=1;
        case(field)
            0: begin base= 499; value=pc; end
            1: begin base= 520; value=inst; end
            2: begin base= 819; value=id_pc; end
            3: begin base= 840; value=id_inst; end
            4: begin base=1139; value=ex_pc; end
            5: begin base=1160; value={31'b0,ex_we}; end
            6: begin base=1459; value=addr; end
            7: begin base=1480; value=store; end
            8: begin base=1501; value={31'b0,mem_we}; end
            9: begin base=1779; value=wb; end
            default: begin base=0; value=0; wen=0; end
        endcase
    end
    assign w_addr=base+col;
    wire [4:0] bit_offset={~col,2'b00};
    Hex2Ascii convert(value[bit_offset +: 4],w_data);
endmodule
