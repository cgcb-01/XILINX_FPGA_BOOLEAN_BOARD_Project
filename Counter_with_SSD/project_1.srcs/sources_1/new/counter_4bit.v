module counter_10bit(
    input clk,
    input rst,
    input load,
    input [9:0] din,
    output reg [9:0] q
);
    wire [9:0] next;
    
    incrementer_10bit inc (
        .in(q),
        .out(next)
    );
    
    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 10'b0;
        else if (load)
            q <= din;
        else
            q <= next;
    end
endmodule