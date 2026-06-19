module anode_choosing_mux (
    input wire [1:0] digit_select,  // 2-bit counter for 4 digits
    input wire [15:0] display_data, // 16-bit data to display
    output reg [3:0] current_digit, // Current hex digit to display
    output reg [3:0] anode          // 4-bit anode control signals (active low)
);
    
    always @(*) begin
        // Default values
        anode = 4'b1111;
        current_digit = 4'b0000;
        
        case(digit_select)
            2'b00: begin
                anode = 4'b1110;  // Enable digit 0 (rightmost)
                current_digit = display_data[3:0];   // Least significant digit
            end
            2'b01: begin
                anode = 4'b1101;  // Enable digit 1
                current_digit = display_data[7:4];
            end
            2'b10: begin
                anode = 4'b1011;  // Enable digit 2
                current_digit = display_data[11:8];
            end
            2'b11: begin
                anode = 4'b0111;  // Enable digit 3 (leftmost)
                current_digit = display_data[15:12];  // Most significant digit
            end
        endcase
    end
    
endmodule