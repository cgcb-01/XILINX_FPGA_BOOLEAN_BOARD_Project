// pc_unit.v
module pc_unit (
    input clk,
    input rst,
    input pc_update_en,
    input hlt,                    // Halt signal from CU
    input [8:0] pc_next,
    output reg [8:0] pc_current
);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pc_current <= 9'b0;
        end
        else if (hlt) begin
            pc_current <= pc_current;  // Stay at current address
        end
        else if (pc_update_en) begin
            pc_current <= pc_next;
        end
    end
endmodule