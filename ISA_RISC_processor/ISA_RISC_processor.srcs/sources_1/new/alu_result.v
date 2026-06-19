// alu_result_sel.v
module alu_result_sel (
    input [3:0] opcode,
    input [7:0] alu_result,
    input [7:0] multiplier_result,
    output reg [7:0] final_result
);
    always @(*) begin
        case (opcode)
            4'b0010: final_result = multiplier_result;
            default: final_result = alu_result;
        endcase
    end
endmodule