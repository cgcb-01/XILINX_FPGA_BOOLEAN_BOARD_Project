module calculator(
input [3:0]a,
input [3:0]b,
input clk,
input rst,
input s1,
input s2,
input s3,
output reg [7:0] y
);
reg [1:0] ps, ns;
always @(posedge clk or posedge rst)
begin
    if (rst)
        ps <= 2'b00;
    else
        ps <= ns;
end

always @(*)
begin
    ns = ps;
    if (rst)
        ns = 2'b00;
    else if (ps == 2'b00 && s1 == 1)
        ns = 2'b01;
    else if (ps == 2'b01 && s2 == 1)
        ns = 2'b10;
    else if (ps == 2'b10 && s3 == 1)
        ns = 2'b11;
end

always @(posedge clk)
begin
    case(ps)
        2'b00 : y <= 8'b0;
        2'b01 : y <= a + b;
        2'b10 : y <= a * b;
        2'b11 : y <= a >> 2;
        default : y <= 8'b0;
    endcase
end
endmodule
