module full_adder (
    input a, b, cin,
    output sum, cout
);
    wire ha1_sum, ha1_carry;
    wire ha2_sum, ha2_carry;

    half_adder ha1 (
        .a(a),
        .b(b),
        .sum(ha1_sum),
        .carry(ha1_carry)
    );

    half_adder ha2 (
        .a(ha1_sum),
        .b(cin),
        .sum(ha2_sum),
        .carry(ha2_carry)
    );

    assign sum = ha2_sum;
    assign cout = ha1_carry | ha2_carry;
    
endmodule