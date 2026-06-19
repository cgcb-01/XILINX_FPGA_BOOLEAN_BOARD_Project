// reg_file.v
module reg_file (
    input clk,
    input rst,
    input [2:0] rd_addr1,
    input [2:0] rd_addr2,
    input [2:0] rd_addr3,
    input reg_write,
    input [2:0] wr_addr,
    input [7:0] wr_data,
    input [2:0] display_addr,      // NEW: Address for display
    output reg [7:0] rd_data1,
    output reg [7:0] rd_data2,
    output reg [7:0] rd_data3,
    output reg [7:0] display_data  // NEW: Output for 7-segment display
);
    reg [7:0] registers [0:7];
    integer i;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < 8; i = i + 1)
                registers[i] <= 8'b0;
        end
        else if (reg_write) begin
            registers[wr_addr] <= wr_data;
        end
    end
    
    always @(*) begin
        rd_data1 = registers[rd_addr1];
        rd_data2 = registers[rd_addr2];
        rd_data3 = registers[rd_addr3];
        display_data = registers[display_addr];  // NEW: For 7-segment
    end
endmodule