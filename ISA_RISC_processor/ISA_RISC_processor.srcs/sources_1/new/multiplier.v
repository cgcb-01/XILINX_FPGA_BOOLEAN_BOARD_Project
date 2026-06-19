// multiplier.v
module multiplier (
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] product
);
    always @(*) begin
        product = a * b;
    end
endmodule