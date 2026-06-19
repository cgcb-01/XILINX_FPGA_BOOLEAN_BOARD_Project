`timescale 1ns / 1ps

module binary_counter(
    input wire clk,
    input wire rst,
    input wire enable,
    output reg [7:0] count,
    output wire overflow
);
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count <= 8'b0;
        end else if (enable) begin
            count <= count + 1;
        end
    end
    
    // Overflow indicator (when count wraps from 255 to 0)
    assign overflow = (count == 8'hFF) & enable;
    
endmodule