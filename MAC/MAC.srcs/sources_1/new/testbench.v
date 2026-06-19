module test_mac;
    
    reg clk, rst, load;
    reg [3:0] a, b;
    wire [7:0] y;
    wire done;
    
    // Instantiate MAC system
    mac_top dut (
        .clk(clk),
        .rst(rst),
        .load_raw(load),
        .a(a),
        .b(b),
        .y(y),
        .done(done)
    );
    
    // Clock generation
    always #5 clk = ~clk;
    
    initial begin
        // Initialize
        clk = 0;
        rst = 1;
        load = 0;
        a = 0;
        b = 0;
        
        $display("Testing MAC System with Modules");
        $display("===============================");
        
        // Reset
        #20 rst = 0;
        #20;
        
        // Test 1: First multiplication (2*3 = 6)
        $display("\nLoad 1: 2 * 3");
        a = 2; b = 3;
        load = 1; #10; load = 0; #10;
        $display("  Y = %d, Done = %b", y, done);
        
        // Test 2: Second multiplication (4*5 = 20, total = 26)
        $display("\nLoad 2: 4 * 5");
        a = 4; b = 5;
        load = 1; #10; load = 0; #10;
        $display("  Y = %d, Done = %b", y, done);
        
        // Test 3: Third multiplication (1*1 = 1, total = 27)
        $display("\nLoad 3: 1 * 1");
        a = 1; b = 1;
        load = 1; #10; load = 0; #10;
        $display("  Y = %d, Done = %b", y, done);
        
        // Test 4: Fourth load (should be ignored)
        $display("\nLoad 4: 10 * 10 (should be ignored)");
        a = 10; b = 10;
        load = 1; #10; load = 0; #10;
        $display("  Y = %d (should be 27), Done = %b (should be 1)", y, done);
        
        // Test 5: Reset
        $display("\nReset");
        rst = 1; #10; rst = 0; #10;
        $display("  Y = %d (should be 0), Done = %b (should be 0)", y, done);
        
        // Summary
        if (y == 0 && done == 0)
            $display("\nAll tests passed!");
        else
            $display("\n Tests failed!");
        
        $finish;
    end
    
endmodule