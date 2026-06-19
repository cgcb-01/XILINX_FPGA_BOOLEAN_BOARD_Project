// decoder.v
module decoder (
    input [15:0] instr,
    output reg [3:0] opcode,
    output reg [2:0] rd_addr,
    output reg [2:0] rs1_addr,
    output reg [2:0] rs2_addr,
    output reg [8:0] offset
);
    always @(*) begin
        opcode = instr[15:12];
        rd_addr = instr[11:9];
        rs1_addr = instr[8:6];
        rs2_addr = instr[5:3];
        offset = instr[8:0];
    end
endmodule