module display_controller (
    input clk,
    input rst,
    input btn_next,
    input btn_reset,
    input [7:0] reg0, reg1, reg2, reg3,
    input [7:0] reg4, reg5, reg6, reg7,
    output [6:0] seg,
    output [2:0] an
);

    reg [2:0] reg_sel;
    reg [7:0] display_value;
    
    // Simple debounce
    reg [1:0] next_sync, reset_sync;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            reg_sel <= 3'd0;
            next_sync <= 2'd0;
            reset_sync <= 2'd0;
        end else begin
            next_sync <= {next_sync[0], btn_next};
            if (next_sync == 2'b01)
                reg_sel <= reg_sel + 3'd1;
                
            reset_sync <= {reset_sync[0], btn_reset};
            if (reset_sync == 2'b01)
                reg_sel <= 3'd0;
        end
    end
    
    // Select which register to display
    always @(*) begin
        case (reg_sel)
            3'd0: display_value = reg0;
            3'd1: display_value = reg1;
            3'd2: display_value = reg2;
            3'd3: display_value = reg3;
            3'd4: display_value = reg4;
            3'd5: display_value = reg5;
            3'd6: display_value = reg6;
            3'd7: display_value = reg7;
            default: display_value = 8'd0;
        endcase
    end
    
    // Seven segment display
    seven_seg_display u_seg_display (
        .clk(clk),
        .rst(rst),
        .value(display_value),
        .seg(seg),
        .an(an)
    );
    
endmodule