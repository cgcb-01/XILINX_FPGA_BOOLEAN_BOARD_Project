// alu_op_gen.v
module alu_op_gen (
    input [3:0] opcode,
    input [1:0] current_state,
    output reg [1:0] alu_op
);
    localparam FETCH = 2'b00;
    localparam EXECUTE = 2'b01;
    localparam WRITEBACK = 2'b10;
    
    always @(*) begin
        alu_op = 2'b00;  // Default ADD
        
        case (current_state)
            EXECUTE: begin
                case (opcode)
                    4'b0000: alu_op = 2'b00;  // ADD
                    4'b0001: alu_op = 2'b01;  // SUB
                    4'b0010: alu_op = 2'b10;  // MULT (will use multiplier)
                    4'b0011: alu_op = 2'b00;  // LOAD (address calculation)
                    4'b0100: alu_op = 2'b00;  // STORE (address calculation)
                    4'b0101: alu_op = 2'b01;  // CMP (SUB for comparison)
                    default: alu_op = 2'b00;
                endcase
            end
            default: alu_op = 2'b00;
        endcase
    end
endmodule