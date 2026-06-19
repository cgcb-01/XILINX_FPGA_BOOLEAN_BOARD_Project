// cu.v
module cu (
    input [3:0] opcode,
    input [1:0] current_state,
    input z_flag,
    output reg [1:0] alu_op,      // To ALU: 00=ADD, 01=SUB
    output reg reg_write,
    output reg mem_read,
    output reg mem_write,
    output reg [1:0] sel_wr,      // 00=ALU, 01=MULT, 10=MEM
    output reg pc_update_en,
    output reg ir_load,           // Load instruction register
    output reg hlt,               // Halt signal to PC
    output reg [8:0] pc_next,
    output reg [1:0] next_state
);
    localparam FETCH = 2'b00;
    localparam EXECUTE = 2'b01;
    localparam WRITEBACK = 2'b10;
    
    reg [8:0] pc_increment;
    
    always @(*) begin
        // Default values
        alu_op = 2'b00;
        reg_write = 1'b0;
        mem_read = 1'b0;
        mem_write = 1'b0;
        sel_wr = 2'b00;
        pc_update_en = 1'b0;
        ir_load = 1'b0;
        hlt = 1'b0;
        pc_next = 9'b0;
        pc_increment = 9'b1;
        next_state = FETCH;
        
        case (current_state)
            FETCH: begin
                ir_load = 1'b1;           // Load instruction into IR
                next_state = EXECUTE;
            end
            
            EXECUTE: begin
                case (opcode)
                    4'b0001: begin  // ADD
                        alu_op = 2'b00;
                        reg_write = 1'b1;
                        sel_wr = 2'b00;   // Select ALU result
                        next_state = WRITEBACK;
                    end
                    
                    4'b0010: begin  // SUB
                        alu_op = 2'b01;
                        reg_write = 1'b1;
                        sel_wr = 2'b00;   // Select ALU result
                        next_state = WRITEBACK;
                    end
                    
                    4'b0011: begin  // MULT
                        reg_write = 1'b1;
                        sel_wr = 2'b01;   // Select MULT result
                        next_state = WRITEBACK;
                    end
                    
                    4'b0110: begin  // LOAD
                        alu_op = 2'b00;   // ADD for address calculation
                        mem_read = 1'b1;
                        reg_write = 1'b1;
                        sel_wr = 2'b10;   // Select memory data
                        next_state = WRITEBACK;
                    end
                    
                    4'b0111: begin  // STORE
                        alu_op = 2'b00;   // ADD for address calculation
                        mem_write = 1'b1;
                        reg_write = 1'b0;
                        next_state = WRITEBACK;
                    end
                    
                    4'b0100: begin  // CMP
                        alu_op = 2'b01;   // SUB for comparison
                        reg_write = 1'b0;
                        next_state = WRITEBACK;
                    end
                    
                    4'b0000: begin  // NOP
                        reg_write = 1'b0;
                        pc_update_en = 1'b1;
                        pc_next = pc_increment;
                        next_state = FETCH;
                    end
                    
                    4'b1111: begin  // HLT
                        hlt = 1'b1;
                        pc_update_en = 1'b0;
                        next_state = FETCH;
                    end
                    
                    default: begin
                        next_state = FETCH;
                    end
                endcase
            end
            
            WRITEBACK: begin
                pc_update_en = 1'b1;
                pc_next = pc_increment;
                next_state = FETCH;
            end
        endcase
    end
endmodule