module instr_mem(
    input [3:0] addr,
    output [15:0] instr
);

    reg [15:0] memory [0:15];

    initial begin
        $readmemh("program1.mem", memory);
    end

    assign instr = memory[addr];

endmodule