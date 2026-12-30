module top_module (
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);//
    wire [15:0] lower_sum;
    wire [15:0] upper_sum;
    wire lower_cout;
    wire upper_cout;
    
    add16 lower_adder (a[15:0], b[15:0], 0, lower_sum, lower_cout);
    add16 upper_adder (a[31:16], b[31:16], lower_cout, upper_sum, upper_cout);
    
    assign sum = {upper_sum, lower_sum};

endmodule

module add1 ( input a, input b, input cin,   output sum, output cout );

// Full adder module here
    wire sum_1;
    wire and_1;
    wire and_2;
    
    // wire math
    assign sum_1 = a ^ b;
    assign and_1 = a & b;
    assign and_2 = sum_1 & cin;

    // outputs
   	assign sum = sum_1 ^ cin;
    assign cout = and_1 | and_2;

endmodule
