module accumulator_8bit (
    input clk,
    input rst,
    input enable,
    input [7:0] data_in,
    output reg [7:0] data_out
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            data_out <= 0;
        else if (enable)
            data_out <= data_out + data_in;  
    end
endmodule