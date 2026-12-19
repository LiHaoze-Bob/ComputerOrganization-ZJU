`timescale 1ns/1ps
// Check the pixels from the real RAMB36E1s using the source ASCII and font images.
// Values are held stable as in board single-step mode.
module tb_vga;
    reg clk=0,rst=1;
    always #20 clk=~clk;
    wire hs,vs; wire [3:0] r,g,b;
    VGA dut(clk,clk,rst,32'h1234abcd,32'h00802283,32'h89abcdef,32'h00128333,
            32'hfedcba98,1'b1,1'b0,32'h00000011,32'h80000000,32'h80000001,hs,vs,r,g,b);
    reg [7:0] chars[0:4095],font[0:4095];
    integer count=0,lit=0,hp=0,vp=0,x,y;
    reg expected,d1,d2;
    task automatic field(input integer offset,input [63:0] str);
        integer i;
        for(i=0;i<8;i=i+1) chars[offset+i]=str[63-i*8 -: 8];
    endtask
    initial begin
        $readmemh("font_8x16.mem",font);
        $readmemh("vga_debugger.mem",chars);
        field(499,"1234abcd"); field(520,"00802283");
        field(819,"89abcdef"); field(840,"00128333");
        field(1139,"fedcba98"); field(1160,"00000001");
        field(1459,"80000000"); field(1480,"00000011"); field(1501,"00000000");
        field(1779,"80000001");
        #310 rst=0;
        repeat(800*525) begin
            @(negedge clk);
            if(!hs) hp=hp+1;
            if(!vs) vp=vp+1;
            if(count>2 && {r,g,b}!=={12{d2}}) $fatal(1,"pixel mismatch tick=%d expected=%b got=%h",count,d2,r);
            d2=d1;
            x=count%800-144; y=count/800-35;
            expected=0;
            if(x>=0 && x<640 && y>=0 && y<480)
                expected=font[chars[(y/16)*80+x/8]*16+y%16][7-x%8];
            d1=expected;
            if(expected) lit=lit+1;
            count=count+1;
        end
        if(hp!=96*525 || vp!=2*800 || lit<500) $fatal(1,"invalid frame");
        $display("PASS VGA ticks=%d lit=%d hsync_low=%d vsync_low=%d",count,lit,hp,vp);
        $finish;
    end
endmodule
