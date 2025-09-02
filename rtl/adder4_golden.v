`timescale 1ns/1ps 
`default_nettype none 

module adder4_golden ( // main module
    input wire [3:0] A, 
    input wire [3:0] B, 
    output wire [3:0] SUM, 
    output wire COUT
);
    wire c1, c2, c3;
    full_adder u0(
        .a(A[0]), 
        .b(B[0]), 
        .cin(1'b0), 
        .s(SUM[0]), 
        .cout(c1)
    );

    full_adder u1(
        .a(A[1]), 
        .b(B[1]),
        .cin(c1), 
        .s(SUM[1]),
        .cout(c2)  
    );

    full_adder u2(
        .a(A[2]),
        .b(B[2]),
        .cin(c2),
        .s(SUM[2]),
        .cout(c3)
    );

    full_adder u3(
        .a(A[3]),
        .b(B[3]),
        .cin(c3),
        .s(SUM[3]),
        .cout(COUT)
    ); 
    
endmodule

// helper module which is 1 bit full adder
module full_adder (
    input wire a, 
    input wire b, 
    input wire cin, 
    output wire s, 
    output wire cout
);

    assign s = a^b^cin; 
    assign cout = (a & b) | (a & cin) | (b & cin);

endmodule