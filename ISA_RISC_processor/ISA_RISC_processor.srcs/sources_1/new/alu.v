// alu.v
module alu (
    input [7:0] a,
    input [7:0] b,
    input [1:0] alu_op,        // From CU: 00=ADD, 01=SUB
    output reg [7:0] result,
    output reg g,              // Greater than flag
    output reg l,              // Less than flag
    output reg z               // Equal flag
);
    always @(*) begin
        case (alu_op)
            2'b00: result = a + b;  // ADD
            2'b01: result = a - b;  // SUB
            default: result = 8'b0;
        endcase
        
        // Set comparison flags
        if (a > b) begin
            g = 1'b1;
            l = 1'b0;
            z = 1'b0;
        end
        else if (a < b) begin
            g = 1'b0;
            l = 1'b1;
            z = 1'b0;
        end
        else begin
            g = 1'b0;
            l = 1'b0;
            z = 1'b1;
        end
    end
endmodule