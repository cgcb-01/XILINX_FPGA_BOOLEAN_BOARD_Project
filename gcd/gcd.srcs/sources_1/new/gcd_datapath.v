module gcd_datapath (
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] A_in,
    input  wire [7:0] B_in,
    // Control inputs
    input  wire       load_inputs,
    input  wire       sel_a_mux,
    input  wire       sel_b_mux,
    input  wire       en_a,
    input  wire       en_b,
    input  wire       clr_a,
    input  wire       clr_b,
    input  wire       en_gcd,
    // Status outputs
    output reg        a_zero,
    output reg        b_zero,
    output reg        a_eq_b,
    output reg        a_gt_b,
    output reg        both_zero,
    // Data output
    output reg  [7:0] gcd_out
);

    reg [7:0] A_reg, B_reg;
    reg [7:0] A_next, B_next;
    wire [7:0] A_minus_B, B_minus_A;
    
    // Subtraction units
    assign A_minus_B = A_reg - B_reg;
    assign B_minus_A = B_reg - A_reg;
    
    // Next state logic for A
    always @(*) begin
        if (clr_a)
            A_next = 8'd0;
        else if (load_inputs)
            A_next = A_in;
        else if (en_a) begin
            if (sel_a_mux)
                A_next = A_minus_B;
            else
                A_next = A_reg;
        end else
            A_next = A_reg;
    end
    
    // Next state logic for B
    always @(*) begin
        if (clr_b)
            B_next = 8'd0;
        else if (load_inputs)
            B_next = B_in;
        else if (en_b) begin
            if (sel_b_mux)
                B_next = B_minus_A;
            else
                B_next = B_reg;
        end else
            B_next = B_reg;
    end
    
    // A register
    always @(posedge clk) begin
        if (rst)
            A_reg <= 8'd0;
        else
            A_reg <= A_next;
    end
    
    // B register
    always @(posedge clk) begin
        if (rst)
            B_reg <= 8'd0;
        else
            B_reg <= B_next;
    end
    
    // Status flags (combinational)
    always @(*) begin
        a_zero = (A_reg == 8'd0);
        b_zero = (B_reg == 8'd0);
        a_eq_b = (A_reg == B_reg);
        a_gt_b = (A_reg > B_reg);
        both_zero = (A_reg == 8'd0 && B_reg == 8'd0);
    end
    
    // GCD output register
    always @(posedge clk) begin
        if (rst)
            gcd_out <= 8'd0;
        else if (en_gcd) begin
            if (A_reg == 8'd0)
                gcd_out <= B_reg;
            else
                gcd_out <= A_reg;
        end
    end

endmodule