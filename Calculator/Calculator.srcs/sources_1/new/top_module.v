module top_basys3 (
    input [3:0] A,          
    input [3:0] B,         
    input [1:0] mode,      
    output [7:0] led        
);
    arithmetic_circuit arith (
        .A(A),
        .B(B),
        .mode(mode),
        .Y(led)              
    );
    
endmodule