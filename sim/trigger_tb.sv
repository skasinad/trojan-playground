// trigger testbench for forcing the Trojan condition 
`timescale 1ns/1ps 
`default_nettype none 

module trigger_tb;
    reg [3:0] A, B; 
    wire [3:0] golden_SUM, trojan_SUM; 
    wire golden_COUT, trojan_COUT; 

    // DUTs 
    adder4_golden u_golden(
        .A(A), 
        .B(B), 
        .SUM(golden_SUM),
        .COUT(golden_COUT)
    );

    adder4_trojan u_trojan(
        .A(A), 
        .B(B), 
        .SUM(trojan_SUM), 
        .COUT(trojan_COUT)
    );
    initial begin
        A = 4'b1010; 
        B = 4'b1101;
        #1; 

        if({golden_COUT, golden_SUM} !== {trojan_COUT, trojan_SUM})
            $display("Trojan has been activated! golden=%b%b trojan=%b%b", golden_COUT, golden_SUM, trojan_COUT, trojan_SUM);
        else 
            $display("No mismatch is on trigger.");
        $finish;  
    end 
endmodule 
`default_nettype wire 