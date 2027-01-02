module top_module( 
    input [99:0] a, b,
    input cin,
    output [99:0] cout,
    output [99:0] sum );
    
    full_adder adder_1 (a[0], b[0], cin, sum[0], cout[0]);
    
    genvar i;
    
    generate
        for (i = 1; i < 100; i = i + 1) begin : adders
            full_adder adder (a[i], b[i], cout[i-1], sum[i], cout[i]);
        end
    endgenerate

endmodule
             
module full_adder (input a, input b, input cin, output sum, output cout);
    wire sum_1;
    wire and_1;
    wire and_2;
    assign sum_1 = a ^ b;
    assign and_1 = a & b;
    assign sum = sum_1 ^ cin;
    assign and_2 = cin & sum_1;
    assign cout = and_2 | and_1;
endmodule
