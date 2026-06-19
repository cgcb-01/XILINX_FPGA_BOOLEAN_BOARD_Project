`timescale 1ns / 1ps

module testbench;
    reg clk;
    wire [15:0] data_out;
    wire [2:0] pc_addr_out;
    wire done_out;
    
    // Instantiate top module
    top_module uut (
        .clk(clk),
        .data_out(data_out),
        .pc_addr_out(pc_addr_out),
        .done_out(done_out)
    );
    
    // Clock generation (100 MHz - 10 ns period)
    always #5 clk = ~clk;
    
    initial begin
        clk = 0;
        $display("\n");
        $display("=================================================");
        $display("INSTRUCTION MEMORY FETCH TEST - PC 0 to 7");
        $display("=================================================\n");
        $display("Time(ns) | PC | Data Output | Done");
        $display("---------|----|-------------|-----");
        
        // Generate waveform file
        $dumpfile("waveform.vcd");
        $dumpvars(0, testbench);
        
        // Run simulation for 100 ns (enough for 8 clock cycles)
        #100;
        
        $display("\n=================================================");
        $display("TEST COMPLETE");
        $display("=================================================");
        
        $finish;
    end
    
    // Monitor PC changes and print output from top module
    reg [2:0] last_pc = 3'b111;
    
    always @(posedge clk) begin
        if (pc_addr_out != last_pc) begin
            last_pc = pc_addr_out;
            $display("%8d | %2d |    %4h    |  %b", 
                     $time, pc_addr_out, data_out, done_out);
        end
    end
    
endmodule