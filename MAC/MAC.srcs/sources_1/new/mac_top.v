module mac_top(
    input clk,
    input rst,
    input load,
    input [3:0] a,
    input [3:0] b,
    output [7:0] y,
    output [3:0] an,
    output [6:0] seg
);
    
    wire load_pulse;
    wire [7:0] product;
    wire [7:0] acc_out;
    
    reg load_prev;
    always @(posedge clk) begin
        if (rst)
            load_prev <= 0;
        else
            load_prev <= load;
    end
    assign load_pulse = load & ~load_prev;
    
    multiplier_4x4 mult (
        .a(a),
        .b(b),
        .product(product)
    );
    
    accumulator_8bit acc (
        .clk(clk),
        .rst(rst),
        .enable(load_pulse),
        .data_in(product),
        .data_out(acc_out)
    );
    
    assign y = acc_out;
    
    display_mux disp (
        .clk(clk),
        .value(acc_out),
        .an(an),
        .seg(seg)
    );
    
endmodule