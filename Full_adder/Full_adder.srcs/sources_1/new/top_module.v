module top (
    input A,          // Switch 0
    input B,          // Switch 1
    input Cin,        // Switch 2
    output Sum,       
    output Cout      
);
    full_adder fa (
        .a(A),
        .b(B),
        .cin(Cin),
        .sum(Sum),
        .cout(Cout)
    );
endmodule