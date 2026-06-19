module slow_clk (
    input wire clk,
    input wire rst,
    output reg slow_clk_out
);
    // For 100 MHz input clock, count to 50,000,000 for 1 Hz
    parameter DIVISOR = 50000000;  // 50,000,000 for 100 MHz input
    
    reg [31:0] counter;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter <= 0;
            slow_clk_out <= 0;
        end
        else begin
            if (counter == DIVISOR - 1) begin
                counter <= 0;
                slow_clk_out <= ~slow_clk_out;
            end
            else begin
                counter <= counter + 1;
            end
        end
    end
    
endmodule