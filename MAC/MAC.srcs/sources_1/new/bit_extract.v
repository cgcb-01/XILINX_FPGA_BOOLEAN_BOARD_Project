module bit_extract (
    input [7:0] value,
    input [1:0] digit_sel,
    output reg [3:0] bcd
);
    reg [3:0] hundreds, tens, units;
    
    always @(*) begin
        units = value % 10;
        tens = (value / 10) % 10;
        hundreds = (value / 100) % 10;
        
        case (digit_sel)
            2'b00: bcd = units;
            2'b01: bcd = tens;
            2'b10: bcd = hundreds;
            2'b11: bcd = 4'd0;
            default: bcd = 4'd0;
        endcase
    end
endmodule