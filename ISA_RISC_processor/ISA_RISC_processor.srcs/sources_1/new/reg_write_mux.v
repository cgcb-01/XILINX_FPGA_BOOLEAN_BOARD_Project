module wb_mux (
    input [7:0] alu_result,
    input [7:0] mult_result,      // ? ADD THIS
    input [7:0] mem_read_data,
    input [1:0] sel_wr,            // ? Change to 2 bits
    output reg [7:0] wr_data
);
    always @(*) begin
        case (sel_wr)
            2'b00: wr_data = alu_result;      // ALU result
            2'b01: wr_data = mult_result;     // Multiplier result
            2'b10: wr_data = mem_read_data;   // Memory data
            default: wr_data = 8'b0;
        endcase
    end
endmodule