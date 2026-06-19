module gcd_control (
    input  wire       clk,
    input  wire       rst,
    input  wire       start,
    // Status inputs from datapath
    input  wire       a_zero,
    input  wire       b_zero,
    input  wire       a_eq_b,
    input  wire       a_gt_b,
    input  wire       both_zero,
    // Control outputs to datapath
    output reg        load_inputs,
    output reg        sel_a_mux,
    output reg        sel_b_mux,
    output reg        en_a,
    output reg        en_b,
    output reg        clr_a,
    output reg        clr_b,
    output reg        en_gcd,
    // Status outputs
    output reg        done,
    output reg        busy,
    output reg        idle,
    output reg        error
);

    // FSM states
    localparam IDLE    = 3'b000;
    localparam LOAD    = 3'b001;
    localparam CHECK   = 3'b010;
    localparam COMPUTE = 3'b011;
    localparam DONE_ST = 3'b100;
    localparam ERROR   = 3'b101;
    
    reg [2:0] state, next_state;
    
    // State register
    always @(posedge clk) begin
        if (rst)
            state <= IDLE;
        else
            state <= next_state;
    end
    
    // Next state logic
    always @(*) begin
        next_state = state;
        
        case (state)
            IDLE: begin
                if (start)
                    next_state = LOAD;
            end
            
            LOAD: begin
                next_state = CHECK;
            end
            
            CHECK: begin
                if (both_zero)
                    next_state = ERROR;
                else if (a_zero || b_zero)
                    next_state = DONE_ST;
                else if (a_eq_b)
                    next_state = DONE_ST;
                else
                    next_state = COMPUTE;
            end
            
            COMPUTE: begin
                next_state = CHECK;
            end
            
            DONE_ST: begin
                next_state = IDLE;
            end
            
            ERROR: begin
                next_state = IDLE;
            end
        endcase
    end
    
    // Output logic
    always @(*) begin
        // Default assignments
        load_inputs = 1'b0;
        sel_a_mux = 1'b0;
        sel_b_mux = 1'b0;
        en_a = 1'b0;
        en_b = 1'b0;
        clr_a = 1'b0;
        clr_b = 1'b0;
        en_gcd = 1'b0;
        done = 1'b0;
        busy = 1'b0;
        idle = 1'b0;
        error = 1'b0;
        
        case (state)
            IDLE: begin
                idle = 1'b1;
                busy = 1'b0;
                clr_a = 1'b1;
                clr_b = 1'b1;
            end
            
            LOAD: begin
                idle = 1'b0;
                busy = 1'b1;
                load_inputs = 1'b1;
            end
            
            CHECK: begin
                idle = 1'b0;
                busy = 1'b1;
            end
            
            COMPUTE: begin
                idle = 1'b0;
                busy = 1'b1;
                en_a = 1'b1;
                en_b = 1'b1;
                
                if (a_gt_b) begin
                    sel_a_mux = 1'b1;  // Select A - B for A register
                    sel_b_mux = 1'b0;  // Keep B unchanged
                end else begin
                    sel_a_mux = 1'b0;  // Keep A unchanged
                    sel_b_mux = 1'b1;  // Select B - A for B register
                end
            end
            
            DONE_ST: begin
                idle = 1'b0;
                busy = 1'b0;
                done = 1'b1;
                en_gcd = 1'b1;
            end
            
            ERROR: begin
                idle = 1'b0;
                busy = 1'b0;
                error = 1'b1;
                clr_a = 1'b1;
                clr_b = 1'b1;
            end
        endcase
    end

endmodule