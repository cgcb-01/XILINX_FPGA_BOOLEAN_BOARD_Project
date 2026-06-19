module gcd_top (
    input  wire       clk,
    input  wire       rst,
    input  wire       start,
    input  wire [7:0] A_in,
    input  wire [7:0] B_in,
    output wire [7:0] gcd_out,    // Change from reg to wire
    output wire       done,
    output wire       busy,
    output wire       idle,
    output wire       error
);

    // Control signals between datapath and control unit
    wire        load_inputs;
    wire        sel_a_mux;
    wire        sel_b_mux;
    wire        en_a;
    wire        en_b;
    wire        clr_a;
    wire        clr_b;
    wire        en_gcd;
    wire [1:0]  a_mux_sel;
    wire [1:0]  b_mux_sel;
    
    // Status signals from datapath to control unit
    wire        a_zero;
    wire        b_zero;
    wire        a_eq_b;
    wire        a_gt_b;
    wire        both_zero;
    
    // Datapath instance
    gcd_datapath datapath (
        .clk(clk),
        .rst(rst),
        .A_in(A_in),
        .B_in(B_in),
        .load_inputs(load_inputs),
        .sel_a_mux(sel_a_mux),
        .sel_b_mux(sel_b_mux),
        .en_a(en_a),
        .en_b(en_b),
        .clr_a(clr_a),
        .clr_b(clr_b),
        .en_gcd(en_gcd),
        .a_zero(a_zero),
        .b_zero(b_zero),
        .a_eq_b(a_eq_b),
        .a_gt_b(a_gt_b),
        .both_zero(both_zero),
        .gcd_out(gcd_out)         // Now gcd_out is wire, OK
    );
    
    // Control unit instance
    gcd_control control (
        .clk(clk),
        .rst(rst),
        .start(start),
        .a_zero(a_zero),
        .b_zero(b_zero),
        .a_eq_b(a_eq_b),
        .a_gt_b(a_gt_b),
        .both_zero(both_zero),
        .load_inputs(load_inputs),
        .sel_a_mux(sel_a_mux),
        .sel_b_mux(sel_b_mux),
        .en_a(en_a),
        .en_b(en_b),
        .clr_a(clr_a),
        .clr_b(clr_b),
        .en_gcd(en_gcd),
        .done(done),
        .busy(busy),
        .idle(idle),
        .error(error)
    );

endmodule