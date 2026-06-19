module digit_extractor (
    input [7:0] value,
    output reg [3:0] ones,
    output reg [3:0] tens,
    output reg [3:0] hundreds
);

    always @(*) begin
        hundreds = (value / 100) % 10;
        tens = (value / 10) % 10;
        ones = value % 10;
    end
    
endmodule