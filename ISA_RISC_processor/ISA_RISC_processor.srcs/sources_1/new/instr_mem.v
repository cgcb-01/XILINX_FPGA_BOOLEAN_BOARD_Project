// imem.v
module imem (
    input [8:0] addr,
    output reg [15:0] instr
);
    reg [15:0] rom [0:511];
    
    initial begin
        $readmemh("program1.mem", rom);
    end
    
    always @(*) begin
        instr = rom[addr];
    end
endmodule