module incrementer_10bit (
    input [9:0] in,
    output [9:0] out
);
    assign out = in + 1;
endmodule