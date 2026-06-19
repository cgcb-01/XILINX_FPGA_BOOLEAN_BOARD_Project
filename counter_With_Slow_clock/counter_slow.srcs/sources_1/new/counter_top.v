module top (
    input fast_clk,
    input rst,
    input load,
    input [1:0] mode,
    input [7:0] din,
    output [3:0] an,
    output [6:0] seg
);
    wire clk_1hz;
    wire [7:0] count;

    slow_clock slow_clk (
        .clk(fast_clk),
        .rst(rst),
        .clk_1hz(clk_1hz)
    );

    counter counter_inst (
        .clk_1hz(clk_1hz),
        .rst(rst),
        .load(load),
        .mode(mode),
        .din(din),
        .count(count)
    );

    display_mux disp_mux (
        .fast_clk(fast_clk),
        .count(count),
        .an(an),
        .seg(seg)
    );
endmodule