module processor (
    input clk,
    input rst,
    input [2:0] display_reg_sel,
    output [6:0] seg7,
    output [3:0] an
);

    // -------------------------------
    // State definitions
    // -------------------------------
    localparam FETCH     = 2'b00;
    localparam EXECUTE   = 2'b01;
    localparam WRITEBACK = 2'b10;

    reg [1:0] current_state, next_state;
    wire [1:0] next_state_wire;

    // -------------------------------
    // Core Signals
    // -------------------------------
    wire [8:0] pc_current;
    wire [15:0] ir_out;
    reg z_reg;

    // -------------------------------
    // Instruction fields
    // -------------------------------
    wire [3:0] opcode;
    wire [2:0] rd_addr, rs1_addr, rs2_addr;
    wire [8:0] offset;

    // -------------------------------
    // Control Unit
    // -------------------------------
    wire [1:0] alu_op;
    wire reg_write, mem_read, mem_write;
    wire pc_update_en, ir_load, hlt;
    wire [1:0] sel_wr;
    wire [8:0] pc_next;

    // -------------------------------
    // Register File
    // -------------------------------
    wire [7:0] rd_data1, rd_data2;
    wire [7:0] wr_data;
    wire [7:0] display_data;

    // -------------------------------
    // ALU + Multiplier
    // -------------------------------
    wire [7:0] alu_result;
    wire alu_g, alu_l, alu_z;
    wire [7:0] mult_result;

    // -------------------------------
    // Memory
    // -------------------------------
    wire [8:0] mem_addr;
    wire [7:0] mem_read_data;

    // -------------------------------
    // Instruction Memory
    // -------------------------------
    wire [15:0] imem_instr;

    // -------------------------------
    // Program Counter
    // -------------------------------
    pc_unit u_pc (
        .clk(clk),
        .rst(rst),
        .pc_update_en(pc_update_en),
        .hlt(hlt),
        .pc_next(pc_next),
        .pc_current(pc_current)
    );

    // -------------------------------
    // Instruction Memory
    // -------------------------------
    imem u_imem (
        .addr(pc_current),
        .instr(imem_instr)
    );

    // -------------------------------
    // Instruction Register
    // -------------------------------
    instr_reg u_instr_reg (
        .clk(clk),
        .rst(rst),
        .ir_load(ir_load),
        .instr_in(imem_instr),
        .instr_out(ir_out)
    );

    // -------------------------------
    // Decoder
    // -------------------------------
    decoder u_decoder (
        .instr(ir_out),
        .opcode(opcode),
        .rd_addr(rd_addr),
        .rs1_addr(rs1_addr),
        .rs2_addr(rs2_addr),
        .offset(offset)
    );

    // -------------------------------
    // Control Unit
    // -------------------------------
    cu u_cu (
        .opcode(opcode),
        .current_state(current_state),
        .z_flag(z_reg),
        .alu_op(alu_op),
        .reg_write(reg_write),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .sel_wr(sel_wr),
        .pc_update_en(pc_update_en),
        .ir_load(ir_load),
        .hlt(hlt),
        .pc_next(pc_next),
        .next_state(next_state_wire)
    );

    // -------------------------------
    // Assign wire ? reg
    // -------------------------------
    always @(*) begin
        next_state = next_state_wire;
    end

    // -------------------------------
    // Register File
    // -------------------------------
    reg_file u_reg_file (
        .clk(clk),
        .rst(rst),
        .rd_addr1(rs1_addr),
        .rd_addr2(rs2_addr),
        .rd_addr3(3'b0),
        .reg_write(reg_write),
        .wr_addr(rd_addr),
        .wr_data(wr_data),
        .display_addr(display_reg_sel),
        .rd_data1(rd_data1),
        .rd_data2(rd_data2),
        .rd_data3(),
        .display_data(display_data)
    );

    // -------------------------------
    // ALU
    // -------------------------------
    alu u_alu (
        .a(rd_data1),
        .b(rd_data2),
        .alu_op(alu_op),
        .result(alu_result),
        .g(alu_g),
        .l(alu_l),
        .z(alu_z)
    );

    // -------------------------------
    // Multiplier
    // -------------------------------
    multiplier u_multiplier (
        .a(rd_data1),
        .b(rd_data2),
        .product(mult_result)
    );

    // -------------------------------
    // Write Back MUX - FIXED
    // -------------------------------
    wb_mux u_wb_mux (
        .alu_result(alu_result),
        .mult_result(mult_result),      // ? NOW CONNECTED
        .mem_read_data(mem_read_data),
        .sel_wr(sel_wr),                // ? 2 BITS MATCH
        .wr_data(wr_data)
    );

    // -------------------------------
    // Memory Address (DIRECT)
    // -------------------------------
    assign mem_addr = offset;

    // -------------------------------
    // Data Memory
    // -------------------------------
    data_mem u_data_mem (
        .clk(clk),
        .rst(rst),
        .addr(mem_addr),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .write_data(rd_data1),
        .read_data(mem_read_data)
    );

    // -------------------------------
    // Zero Flag Register
    // -------------------------------
    always @(posedge clk or posedge rst) begin
        if (rst)
            z_reg <= 0;
        else if (opcode == 4'b0101)
            z_reg <= alu_z;
    end

    // -------------------------------
    // FSM State Update
    // -------------------------------
    always @(posedge clk or posedge rst) begin
        if (rst)
            current_state <= FETCH;
        else
            current_state <= next_state;
    end

    // -------------------------------
    // Seven Segment Display
    // -------------------------------
    seven_seg_display u_display (
        .clk(clk),
        .rst(rst),
        .value(display_data),
        .seg(seg7),
        .an(an)
    );

endmodule