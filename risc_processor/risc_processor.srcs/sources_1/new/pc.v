`timescale 1ns / 1ps

module program_counter (
    input wire clk,           // Main clock input
    output reg [3:0] pc_addr, // Program counter address
    output reg done           // Done signal when finished
);
    parameter MAX_ADDR = 15;  // Last address
    
    reg running;
    reg [31:0] counter;       // Counter to slow down increment
    parameter INCREMENT_RATE = 100000000; // Increment every 1 second at 100 MHz
    
    initial begin
        pc_addr = 4'b0000;    // Start at address 0
        running = 1'b1;       // Start running
        done = 1'b0;          // Not done initially
        counter = 0;
    end
    
    always @(posedge clk) begin
        if (running) begin
            // Count to slow down PC increment
            if (counter == INCREMENT_RATE - 1) begin
                counter <= 0;
                if (pc_addr == MAX_ADDR) begin
                    running <= 1'b0;  // Stop after last address
                    done <= 1'b1;     // Assert done signal
                end
                else begin
                    pc_addr <= pc_addr + 1;  // Increment to next address
                end
            end
            else begin
                counter <= counter + 1;
            end
        end
        // else: stopped, do nothing
    end
    
endmodule