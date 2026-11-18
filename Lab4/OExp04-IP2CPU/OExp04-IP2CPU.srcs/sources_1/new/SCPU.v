module SCPU(
    input  wire        clk,
    input  wire        rst,
    input  wire        MIO_ready,
    input  wire [31:0] inst_in,
    input  wire [31:0] Data_in,

    output wire        CPU_MIO,
    output wire        MemRW,
    output wire [31:0] PC_out,
    output wire [31:0] Data_out,
    output wire [31:0] Addr_out
);

    // 控制器与数据通路之间的连线
    wire [1:0] ImmSel;
    wire [1:0] MemtoReg;
    wire [2:0] ALU_Control;
    wire       ALUSrc_B;
    wire       Jump;
    wire       Branch;
    wire       RegWrite;

    // 控制器
    SCPU_ctrl u_ctrl (
        .OPcode      (inst_in[6:2]),
        .Fun3        (inst_in[14:12]),
        .Fun7        (inst_in[30]),
        .MIO_ready   (MIO_ready),

        .ImmSel      (ImmSel),
        .ALUSrc_B    (ALUSrc_B),
        .MemtoReg    (MemtoReg),
        .Jump        (Jump),
        .Branch      (Branch),
        .RegWrite    (RegWrite),
        .ALU_Control (ALU_Control),

        .MemRW       (MemRW),
        .CPU_MIO     (CPU_MIO)
    );

    // 数据通路
    DataPath u_datapath (
        .clk         (clk),
        .rst         (rst),
        .inst_field  (inst_in),
        .Data_in     (Data_in),

        .ImmSel      (ImmSel),
        .ALUSrc_B    (ALUSrc_B),
        .MemtoReg    (MemtoReg),
        .Jump        (Jump),
        .Branch      (Branch),
        .RegWrite    (RegWrite),
        .ALU_Control (ALU_Control),

        .PC_out      (PC_out),
        .Data_out    (Data_out),
        .ALU_out     (Addr_out)
    );

endmodule