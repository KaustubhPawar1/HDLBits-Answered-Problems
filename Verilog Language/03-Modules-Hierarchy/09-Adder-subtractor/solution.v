module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);
    wire [15:0] lower_sum;
    wire [15:0] upper_sum;
    wire [31:0] b_xor;
    wire lower_cout;
    wire upper_cout;
    
    assign b_xor = b ^ {32{sub}};
    
    add16 lower_adder (a[15:0], b_xor[15:0], sub, lower_sum, lower_cout);
    add16 upper_adder (a[31:16], b_xor[31:16], lower_cout, upper_sum, upper_cout);
    
    assign sum = {upper_sum, lower_sum};
endmodule
