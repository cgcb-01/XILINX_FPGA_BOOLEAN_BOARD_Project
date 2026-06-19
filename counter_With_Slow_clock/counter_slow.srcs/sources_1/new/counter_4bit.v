module counter (
    input clk_1hz,
    input rst,
    input load,
    input [1:0] mode,
    input [7:0] din,
    output reg [7:0] count
);
    wire [7:0] inc_out, dec_out;

    incrementer inc (.din(count), .dout(inc_out));
    decrementer dec (.din(count), .dout(dec_out));

    always @(posedge clk_1hz or posedge rst) begin
        if (rst) begin
            count <= 8'd0;
        end
        else if (load) begin
            count <= din;              // Load anytime
        end
        else begin
            case (mode)
                2'b01: count <= dec_out;    // DOWN
                2'b10: count <= inc_out;    // UP
                2'b11: count <= count;      // FREEZE (hold)
                default: count <= count;    // mode 00: continue (no change)
            endcase
        end
    end
endmodule