`timescale 1ns / 1ps

module instr_mem (
    input wire clk,
    input wire [3:0] addr,
    output reg [15:0] data
);
    // Instruction memory array (16 locations, 16-bit each)
    reg [15:0] mem [0:15];
    
    // Initialize memory from instr.mem file
    initial begin
        $readmemh("instr.mem", mem);
    end
    
    always @(posedge clk) begin
        data <= mem[addr];
    end
    
endmodule