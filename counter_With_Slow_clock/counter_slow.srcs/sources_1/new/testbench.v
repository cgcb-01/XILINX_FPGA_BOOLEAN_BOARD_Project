`timescale 1ns / 1ps

module tb_counter_8bit;
    
    // ===================================================
    // Testbench Parameters
    // ===================================================
    parameter CLK_PERIOD = 10;      // 100 MHz = 10 ns period
    parameter SIM_TIME = 10000000;  // 10 ms simulation time
    parameter ONE_SECOND_CYCLES = 100_000_000; // Cycles for 1 second
    
    // ===================================================
    // DUT Signals
    // ===================================================
    reg clk;
    reg rst;
    wire [7:0] led;
    
    // ===================================================
    // Test Variables
    // ===================================================
    integer error_count;
    integer test_count;
    reg [7:0] expected_value;
    integer cycle_count;
    
    // ===================================================
    // Instantiate DUT
    // ===================================================
    counter_8bit dut (
        .clk(clk),
        .rst(rst),
        .led(led)
    );
    
    // ===================================================
    // Clock Generation
    // ===================================================
    initial begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end
    
    // ===================================================
    // Main Test Sequence
    // ===================================================
    initial begin
        // Initialize
        error_count = 0;
        test_count = 0;
        expected_value = 8'h00;
        cycle_count = 0;
        
        $display("==========================================");
        $display("Testing 8-bit Up Counter with 1 Hz Clock");
        $display("==========================================");
        
        // Test 1: Reset Test
        $display("\nTest 1: Reset Functionality");
        $display("--------------------------");
        rst = 1'b1;
        #100; // Hold reset for 100 ns
        
        // Check reset state
        if (led !== 8'h00) begin
            $display("ERROR: Reset failed! LED = %h, Expected = 00", led);
            error_count = error_count + 1;
        end else begin
            $display("PASS: Reset sets LEDs to 00");
        end
        test_count = test_count + 1;
        
        // Release reset
        rst = 1'b0;
        #100;
        
        // Test 2: Counting Test (simulate 3 seconds)
        $display("\nTest 2: Counting Sequence");
        $display("-------------------------");
        
        // Monitor for 3.5 seconds of simulation
        for (integer i = 0; i < 3.5 * ONE_SECOND_CYCLES; i = i + 1) begin
            @(posedge clk);
            cycle_count = cycle_count + 1;
            
            // Check at expected 1-second intervals
            if (cycle_count % ONE_SECOND_CYCLES == 0) begin
                $display("At %0d seconds: LED = %h, Expected = %h", 
                        cycle_count / ONE_SECOND_CYCLES, led, expected_value);
                
                if (led !== expected_value) begin
                    $display("ERROR: Mismatch at time %0d ns", $time);
                    error_count = error_count + 1;
                end
                
                // Update expected value for next second
                if (expected_value == 8'hFF) begin
                    expected_value = 8'h00; // Wrap around
                end else begin
                    expected_value = expected_value + 1;
                end
                test_count = test_count + 1;
            end
        end
        
        // Test 3: Wrap-around Test (255 ? 0)
        $display("\nTest 3: Wrap-around Test");
        $display("------------------------");
        
        // Force counter to 255 and wait for increment
        force dut.counter_reg = 8'hFF;
        #(ONE_SECOND_CYCLES * CLK_PERIOD); // Wait 1 second
        
        // Check wrap-around
        if (led !== 8'h00) begin
            $display("ERROR: Wrap-around failed! LED = %h, Expected = 00", led);
            error_count = error_count + 1;
        end else begin
            $display("PASS: Counter wraps from FF to 00");
        end
        test_count = test_count + 1;
        
        release dut.counter_reg;
        
        // Test 4: Reset during counting
        $display("\nTest 4: Reset During Counting");
        $display("----------------------------");
        
        // Let counter count to some value
        #(2.5 * ONE_SECOND_CYCLES * CLK_PERIOD);
        
        // Apply reset
        rst = 1'b1;
        #100;
        
        if (led !== 8'h00) begin
            $display("ERROR: Reset during counting failed! LED = %h", led);
            error_count = error_count + 1;
        end else begin
            $display("PASS: Reset during counting works correctly");
        end
        test_count = test_count + 1;
        
        // Summary
        $display("\n==========================================");
        $display("Test Summary");
        $display("==========================================");
        $display("Total Tests: %0d", test_count);
        $display("Passed: %0d", test_count - error_count);
        $display("Failed: %0d", error_count);
        
        if (error_count == 0) begin
            $display("\n? ALL TESTS PASSED!");
        end else begin
            $display("\n? SOME TESTS FAILED!");
        end
        
        $display("==========================================");
        $finish;
    end
    
    // ===================================================
    // Waveform Dump (for visualization)
    // ===================================================
    initial begin
        $dumpfile("counter_8bit.vcd");
        $dumpvars(0, tb_counter_8bit);
        #(SIM_TIME * CLK_PERIOD);
        $display("\nSimulation timeout!");
        $finish;
    end
    
    // ===================================================
    // Monitor Process (optional)
    // ===================================================
    initial begin
        $monitor("Time = %0t ns, clk = %b, rst = %b, LED = %b (%h)", 
                $time, clk, rst, led, led);
    end
    
endmodule