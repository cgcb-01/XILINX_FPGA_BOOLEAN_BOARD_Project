`timescale 1ns / 1ps

module top_module (
    input wire clk,           // Main clock (e.g., 100 MHz)
    output wire [15:0] data_out,  // Raw data output for waveform
    output wire [3:0] pc_addr_out, // PC address output for waveform
    output wire done_out      // Done signal when all instructions displayed
);
    
    // Internal signals
    wire [15:0] instr_data;
    wire [3:0] pc_addr;
    wire pc_done;
    
    // Program counter (runs once and stops)
    program_counter u_program_counter (
        .clk(clk),
        .pc_addr(pc_addr),
        .done(pc_done)
    );
    
    // Instruction memory
    instr_mem u_instr_mem (
        .clk(clk),
        .addr(pc_addr),
        .data(instr_data)
    );
    
    // Assign outputs for waveform viewing
    assign data_out = instr_data;
    assign pc_addr_out = pc_addr;
    assign done_out = pc_done;
    
endmodule