// random tesbench for showing golden v. trojan 
`timescale 1ns/1ps 
`default_nettype none 

module random_tb;
    reg [3:0] A, B; 
    wire [3:0] golden_SUM, trojan_SUM; 
    wire golden_COUT, trojan_COUT; 

    // DUTs 
    adder4_golden u_golden (
        .A(A), 
        .B(B), 
        .SUM(golden_SUM),
        .COUT(golden_COUT)
    ); 
    adder4_trojan u_trojan (
        .A(A), 
        .B(B), 
        .SUM(trojan_SUM), 
        .COUT(trojan_COUT)
    );

    integer i; 
    integer errors; 
    
    initial begin 
        errors = 0; 
        for(i = 0; i < 500; i++) begin 
            A = $random % 16; 
            B = $random % 16; 
            #1; 
            if ({golden_COUT, golden_SUM} !== {trojan_COUT, trojan_SUM}) begin
                $display("There is a mismatch at A=%d B=%d golden=%b%b trojan=%b%b", A,B, golden_COUT,golden_SUM, trojan_COUT,trojan_SUM);
                errors++; 
            end 
        end

        if(errors == 0)
            $display("congrats! All random tests have been passed.");
        else 
            $display("%0d mismatches found in random test." ,errors);
        $finish; 

    end 

endmodule 