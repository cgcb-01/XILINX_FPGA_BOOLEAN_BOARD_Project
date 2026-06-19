module display_mux_10bit (
    input clk,
    input [9:0] value,
    output reg [3:0] an,
    output [6:0] seg
);
    wire [3:0] bcd_out;
    reg [19:0] refresh_counter;
    wire [1:0] mux_sel;
    
    always @(posedge clk) begin
        refresh_counter <= refresh_counter + 1;
    end
    
    assign mux_sel = refresh_counter[19:18];
    
    bit_extract_10bit be (
        .value(value),
        .digit_sel(mux_sel),
        .bcd(bcd_out)
    );
    
    seven_seg_decoder ssd (
        .bin(bcd_out),
        .seg(seg)
    );
    
    always @(*) begin
        case (mux_sel)
            2'b00:   an = 4'b1110;
            2'b01:   an = 4'b1101;
            2'b10:   an = 4'b1011;
            2'b11:   an = 4'b0111;
            default: an = 4'b1111;
        endcase
    end
endmodule