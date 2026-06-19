module alu_input_mux (
    input sel,                      // 0: use rs2, 1: use immediate
    input [7:0] rs2_data,
    input [7:0] immediate,
    output reg [7:0] alu_b
);

    always @(*) begin
        if (sel)
            alu_b = immediate;
        else
            alu_b = rs2_data;
    end
    
endmodule