module data_mem (
    input clk,
    input rst,
    input [8:0] addr,
    input mem_read,
    input mem_write,
    input [7:0] write_data,
    output reg [7:0] read_data
);
    reg [7:0] memory [0:511];
    integer i;
    
    // ? INITIALIZE WITH ZERO (synthesizable)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < 512; i = i + 1)
                memory[i] <= 8'b0;
        end
        else if (mem_write) begin
            memory[addr] <= write_data;
        end
    end
    
    // ? Separate read logic (combinational)
    always @(*) begin
        if (mem_read)
            read_data = memory[addr];
        else
            read_data = 8'b0;
    end
endmodule