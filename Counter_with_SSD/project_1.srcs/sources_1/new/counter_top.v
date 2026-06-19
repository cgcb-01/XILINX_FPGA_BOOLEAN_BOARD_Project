module counter_top_10bit(
    input clk_100m,
    input rst,
    input load,
    input [9:0] din,
    output [9:0] q,
    output [3:0] an,
    output [6:0] seg
);
    wire clk_1hz;
    wire [9:0] count;
    
    slow_clock slw (
        .clk(clk_100m),
        .rst(rst),
        .clk_1hz(clk_1hz)
    );
    
    counter_10bit cnt (
        .clk(clk_1hz),
        .rst(rst),
        .load(load),
        .din(din),
        .q(count)
    );
    
    assign q = count;
    
    display_mux_10bit disp (
        .clk(clk_100m),
        .value(count),
        .an(an),
        .seg(seg)
    );
endmodule