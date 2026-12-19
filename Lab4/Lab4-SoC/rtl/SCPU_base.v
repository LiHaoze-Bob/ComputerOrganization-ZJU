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

    wire [2:0] datapath_op;
    wire [1:0] datapath_wb;
    wire [31:0] datapath_in, raw_alu;
`ifdef LAB4_EDF_COMPARE
    // The supplied EDF compares unlike-sign operands as unsigned. Its XOR
    // operation exposes A ^ B without changing either read port or the IP.
    wire signed_compare = (ALU_Control == 3'b111);
    wire [31:0] operand_b = ALUSrc_B ? {{20{inst_in[31]}}, inst_in[31:20]} : Data_out;
    wire [31:0] operand_a = raw_alu ^ operand_b;
    wire [31:0] less_than = {31'd0, $signed(operand_a) < $signed(operand_b)};
    assign datapath_op = signed_compare ? 3'b011 : ALU_Control;
    assign datapath_wb = signed_compare ? 2'b01 : MemtoReg;
    assign datapath_in = signed_compare ? less_than : Data_in;
    assign Addr_out = signed_compare ? less_than : raw_alu;
`else
    assign datapath_op = ALU_Control;
    assign datapath_wb = MemtoReg;
    assign datapath_in = Data_in;
    assign Addr_out = raw_alu;
`endif

    // 数据通路
    DataPath u_datapath (
        .clk         (clk),
        .rst         (rst),
        .inst_field  (inst_in),
        .Data_in     (datapath_in),

        .ImmSel      (ImmSel),
        .ALUSrc_B    (ALUSrc_B),
        .MemtoReg    (datapath_wb),
        .Jump        (Jump),
        .Branch      (Branch),
        .RegWrite    (RegWrite),
        .ALU_Control (datapath_op),

        .PC_out      (PC_out),
        .Data_out    (Data_out),
        .ALU_out     (raw_alu)
    );

endmodule
