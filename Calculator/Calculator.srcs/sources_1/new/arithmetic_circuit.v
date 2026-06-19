module arithmetic_circuit (
    input [3:0] A,          
    input [3:0] B,          
    input [1:0] mode,        
    output reg [7:0] Y       
);
    wire [7:0] add_result;
    wire [7:0] mul_result;
    wire [7:0] div_result;

    adder_4bit adder (
        .A(A),
        .B(B),
        .sum(add_result)
    );

    multiplier_4bit multiplier (
        .A(A),
        .B(B),
        .product(mul_result)
    );

    divider_4bit divider (
        .A(A),
        .result(div_result)
    );

    always @(*) begin
        case (mode)
            2'b00: Y = add_result;     
            2'b01: Y = mul_result;      
            2'b10: Y = div_result;      
            2'b11: Y = 8'b11111111;     
            default: Y = 8'b00000000;
        endcase
    end
endmodule