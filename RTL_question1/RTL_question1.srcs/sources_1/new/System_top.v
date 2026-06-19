
module System_top(
input sw1, input sw2, input sw3,input a, input b, input rst, input clk,output reg y);
reg [1:0]ns;
always @ (sw1,sw2,sw3 or rst) begin
if(sw1 || rst)
ns=2'b00;
else if(sw2)
ns=2'b01;
else if(sw3)
ns=2'b10;
end
always@(posedge clk) begin
if(ns==2'b00)
y=a^b;
else if(ns==2'b01)
y=a&b;
else if(ns==2'b10)
y=a|b;
end
endmodule

//Without Asynchronous Storing of the switch 
module System_top(
    input sw1,
    input sw2,
    input sw3,
    input a,
    input b,
    input rst,
    input clk,
    output reg y
);
reg [1:0] ns;
always @(posedge clk or posedge rst) begin
    if (rst)
        ns <= 2'b00;
    else if (sw1)
        ns <= 2'b00;
    else if (sw2)
        ns <= 2'b01;
    else if (sw3)
        ns <= 2'b10;
end
always @(posedge clk) begin
    if (ns == 2'b00)
        y <= a ^ b;
    else if (ns == 2'b01)
        y <= a & b;
    else if (ns == 2'b10)
        y <= a | b;
end

endmodule