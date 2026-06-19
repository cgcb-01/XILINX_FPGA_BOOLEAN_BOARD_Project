module debounce(
    input clk,        
    input button_in,  
    output reg button_out 
);
    
    reg [19:0] counter;  
    
    always @(posedge clk) begin
        if (button_in != button_out) begin
            counter <= 0;
        end else if (counter < 1_000_000) begin  
            counter <= counter + 1;
        end else begin
            button_out <= button_in;
        end
    end
    
endmodule