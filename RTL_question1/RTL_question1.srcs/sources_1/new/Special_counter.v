
module Special_calculator(
input [3:0]a,input [3:0]b, input clk,input rst,
input mode,input go,input stop,output reg [3:0]y
    );
 reg go_reg,active,mode_reg,stop_reg;
 reg [3:0]a_reg,b_reg,y_reg,count;
always @(posedge go or posedge rst) begin
if(rst) begin
go_reg<=0;
count<=0;
end
if(go && ~go_reg)begin
go_reg <=1;
count<=0;
end
end

always @(posedge clk) begin
if (go_reg && count<20)
count<=count+1;
else if(go_reg && count>=20)
active<=1;
else if(~go_reg)
active<=0;
else if(stop_reg && active) begin
if(count<=0) begin
go_reg<=0;
stop_reg<=0;
end
else
count<=count-1;
end
end

always @(posedge clk) begin
a_reg<=a;
b_reg<=b;
mode_reg<=mode;
y<=y_reg;
end

always @(mode_reg,a_reg,b_reg) begin
if(active)begin
if(mode_reg==0)
y_reg<=a+b;
else if (mode_reg==1)
y_reg<=a*b;
end
end

always @(posedge clk) begin
if(stop)
stop_reg<=stop;
end
endmodule
