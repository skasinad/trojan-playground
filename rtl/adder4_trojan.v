`timescale 1ns/1ps 
`default_nettype none 

module adder4_trojan (
    input wire [3:0] A, 
    input wire [3:0] B, 
    output wire [3:0] SUM, 
    output wire COUT
);
    wire [3:0] s; 
    wire c1, c2, c3; 
    wire cout_golden;
    
    full_adder u0(
        .a(A[0]),
        .b(B[0]),
        .cin(1'b0),
        .s(s[0]),
        .cout(c1)
    );

    full_adder u1(
        .a(A[1]),
        .b(B[1]),
        .cin(c1),
        .s(s[1]),
        .cout(c2)
    );

    full_adder u2(
        .a(A[2]), 
        .b(B[2]),
        .cin(c2),
        .s(s[2]),
        .cout(c3)
    );

    full_adder u3(
        .a(A[3]),
        .b(B[3]),
        .cin(c3),
        .s(s[3]),
        .cout(cout_golden)
    );

    // rare trigger 
    localparam [3:0] first_trigger = 4'b1010; 
    localparam [3:0] second_trigger = 4'b1101;
    wire activated_trojan = (A==first_trigger) && (B == second_trigger);

    // regular payload 
    assign SUM[3:1] = s[3:1]; 
    assign SUM[0] = activated_trojan ? ~s[0]:s[0]; 
    assign COUT = cout_golden; // unchanged carry out

endmodule 

`default_nettype wire