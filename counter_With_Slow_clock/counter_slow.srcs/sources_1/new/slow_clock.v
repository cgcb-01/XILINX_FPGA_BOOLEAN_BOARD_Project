module slow_clock(
    input clk,       
    input rst,       
    output reg clk_1hz 
);
    
    parameter max_count = 50_000_000 - 1;
    reg [31:0] counter;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter <= 0;
            clk_1hz <= 0;
        end else begin
            if (counter == max_count) begin
                counter <= 0;
                clk_1hz <= ~clk_1hz;
            end else begin
                counter <= counter + 1;
            end
        end
    end
    
endmodule