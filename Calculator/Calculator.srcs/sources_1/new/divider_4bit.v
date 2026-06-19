module divider_4bit (
    input [3:0] A,
    output [7:0] result
);
     assign result = A >> 2;
endmodule