// test bench for 4 bit adder - console testing no waveform

`timescale 1ns/1ps
`default_nettype none

module console_tb;
    // DUT ports 
    reg [3:0] A, B; 
    wire [3:0] SUM; 
    wire COUT;

    // DUT instances 
    adder4_golden dut (
        .A(A), 
        .B(B),
        .SUM(SUM), 
        .COUT(COUT)
    );

    reg [4:0] final_expected; 
    integer errors;

    initial begin
        errors = 0; 
        for(int i = 0; i < 16; i++) begin
            for(int j = 0; j < 16; j++) begin 
                A = i; 
                B = j; 
                #1 
                final_expected = i + j; 

                if ({COUT, SUM}!== final_expected) begin
                    $display("Error!: A=%d, B=%d, DUT=%b%b EXP=%b", A,B, COUT,SUM, final_expected);
                    errors++;  
                end 
            end  
        end

        if (errors == 0)
            $display("congrats! All tests passed");
        else 
            $display("%0d mismatches found!", errors);
        $finish;  
    end
  
endmodule 