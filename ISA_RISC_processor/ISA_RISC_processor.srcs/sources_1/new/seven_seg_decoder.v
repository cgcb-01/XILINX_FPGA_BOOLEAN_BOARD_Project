module seven_seg_display (
    input clk,                  // 100 MHz clock
    input rst,
    input [7:0] value,          // 0–255
    output reg [6:0] seg,       // active LOW (common anode)
    output reg [3:0] an         // active LOW
);

    // BCD digits
    reg [3:0] hundreds_digit;
    reg [3:0] tens_digit;
    reg [3:0] ones_digit;
    reg [3:0] current_digit;

    // Scan logic
    reg [15:0] scan_counter;   // enough for 25,000
    reg [1:0] scan_position;

    // -------------------------------
    // Binary ? BCD (simple method)
    // -------------------------------
    always @(*) begin
        hundreds_digit = value / 100;
        tens_digit     = (value % 100) / 10;
        ones_digit     = value % 10;
    end

    // -------------------------------
    // Scan counter (?4 kHz total)
    // 100 MHz / 25000 = 4 kHz
    // Each digit ?1 kHz
    // -------------------------------
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            scan_counter  <= 0;
            scan_position <= 0;
        end else begin
            if (scan_counter == 16'd24999) begin
                scan_counter  <= 0;
                scan_position <= scan_position + 1;
            end else begin
                scan_counter <= scan_counter + 1;
            end
        end
    end

    // -------------------------------
    // Digit selection (multiplexing)
    // -------------------------------
    always @(*) begin
        case (scan_position)
            2'b00: begin
                current_digit = hundreds_digit;
                an = 4'b1110;   // enable digit 0
            end
            2'b01: begin
                current_digit = tens_digit;
                an = 4'b1101;   // enable digit 1
            end
            2'b10: begin
                current_digit = ones_digit;
                an = 4'b1011;   // enable digit 2
            end
            2'b11: begin
                current_digit = 4'b1111;  // blank
                an = 4'b0111;   // enable digit 3
            end
        endcase
    end

    // -------------------------------
    // 7-segment decoder (active LOW)
    // -------------------------------
    always @(*) begin
        if (current_digit == 4'b1111) begin
            seg = 7'b1111111;  // blank
        end else begin
            case (current_digit)
                4'd0: seg = 7'b1000000;
                4'd1: seg = 7'b1111001;
                4'd2: seg = 7'b0100100;
                4'd3: seg = 7'b0110000;
                4'd4: seg = 7'b0011001;
                4'd5: seg = 7'b0010010;
                4'd6: seg = 7'b0000010;
                4'd7: seg = 7'b1111000;
                4'd8: seg = 7'b0000000;
                4'd9: seg = 7'b0010000;
                default: seg = 7'b1111111;
            endcase
        end
    end

endmodule