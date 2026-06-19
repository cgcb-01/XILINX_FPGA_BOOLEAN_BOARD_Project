module counter_3 (
    input clk,
    input rst,
    input inc,
    output reg [1:0] count,
    output reg done
);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count <= 0;
            done <= 0;
        end
        else if (inc && !done) begin
            if (count == 2) begin
                count <= 0;
                done <= 1;
            end
            else
                count <= count + 1;
        end
    end
endmodule