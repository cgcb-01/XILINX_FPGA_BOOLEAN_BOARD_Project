module adder_4bit (
    input [3:0] A,
    input [3:0] B,
    output [7:0] sum
);
       assign sum = A + B;  

endmodule