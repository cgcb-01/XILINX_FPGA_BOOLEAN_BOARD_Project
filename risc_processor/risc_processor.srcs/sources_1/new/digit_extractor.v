module hex_digit_extractor (
    input wire [15:0] hex_data,
    output reg [3:0] digit0,  // Least significant digit
    output reg [3:0] digit1,
    output reg [3:0] digit2,
    output reg [3:0] digit3   // Most significant digit
);
    
    always @(*) begin
        digit0 = hex_data[3:0];   // Bits 3-0
        digit1 = hex_data[7:4];   // Bits 7-4
        digit2 = hex_data[11:8];  // Bits 11-8
        digit3 = hex_data[15:12]; // Bits 15-12
    end
    
endmodule