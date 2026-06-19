// File: clock_divider.v
module clock_divider (
    input clk,          // 100 MHz FPGA clock
    output reg slow_clk // Slow clock (~1 Hz)
);

    reg [25:0] count = 0;   // enough bits for 50M

    always @(posedge clk) begin
        if (count == 50_000_000 - 1) begin
            count <= 0;
            slow_clk <= ~slow_clk;  // toggle every 0.5 sec
        end 
        else begin
            count <= count + 1;
        end
    end

endmodule