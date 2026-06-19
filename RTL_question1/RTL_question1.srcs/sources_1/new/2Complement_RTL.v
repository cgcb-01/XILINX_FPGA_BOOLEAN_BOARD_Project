module complement(input a,input sw1,
input sw2,input sw3,input clk,input rst,output reg y);
wire a2=a;
reg[1:0] ns;
always@(sw1 or sw2 or sw3 or rst)begin
if(sw1)
ns<=2'b00;
else if(sw2)
ns<=2'b01;
else if(sw3)
ns<=2'b10;
else if(rst)
ns<=2'b11;
end
always @(posedge clk) begin
if(ns ==2'b00)
y<=a;
else if(ns==2'b01)
y<=~a;
else if(ns==2'b10)
y<=~a+1;
else if(ns==2'b11)
y<=a2;
end
endmodule

//Another version of the Above Question. Here asynchronous storage of the switch pulse 
//is not stored 
module complement(input a,input sw1,
input sw2,input sw3,input clk,input rst,output reg y);
wire a2=a;
reg[1:0] state;
always @(posedge clk or posedge rst) begin
    if (rst)
        state <= 2'b00;     
    else if (sw1)
        state <= 2'b00;
    else if (sw2)
        state <= 2'b01;
    else if (sw3)
        state <= 2'b10;
end
always @(posedge clk) begin
    case(state)
        2'b00: y <= a;        
        2'b01: y <= ~a;         
        2'b10: y <= ~a + 1;     
        default: y <= a2;
    endcase
end
endmodule


// another verison of it with synchronous Switch and no asynchronous storage.
//Here not allowing any change in a at the middle of operation.
module complement(
    input  wire a,
    input  wire sw1,
    input  wire sw2,
    input  wire sw3,
    input  wire clk,
    input  wire rst,
    output reg  y
);

reg [1:0] state;
reg a_stored;
always @(posedge clk or posedge rst) begin
    if (rst)
        a_stored <= a;  
end
always @(posedge clk or posedge rst) begin
    if (rst)
        state <= 2'b00;     
    else if (sw1)
        state <= 2'b00;
    else if (sw2)
        state <= 2'b01;
    else if (sw3)
        state <= 2'b10;
end
always @(posedge clk) begin
    case(state)
        2'b00: y <= a_stored;        
        2'b01: y <= ~a_stored;         
        2'b10: y <= ~a_stored + 1;     
        default: y <= a_stored;
    endcase
end

endmodule