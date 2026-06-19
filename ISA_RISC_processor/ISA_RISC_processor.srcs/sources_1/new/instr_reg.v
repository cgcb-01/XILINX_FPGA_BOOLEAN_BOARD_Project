// instr_reg.v
module instr_reg (
    input clk,
    input rst,
    input ir_load,                
    input [15:0] instr_in,
    output reg [15:0] instr_out
);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            instr_out <= 16'b0;
        end
        else if (ir_load) begin
            instr_out <= instr_in;
        end
    end
endmodule