module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire [15:0] lower_sum;
    wire [15:0] upper_sum_0;
    wire [15:0] upper_sum_1;
    wire [15:0] upper_sum;
    wire lower_cout;
    wire upper_cout_0;
    wire upper_cout_1;
    
    add16 lower_adder (a[15:0], b[15:0], 0, lower_sum, lower_cout);
    add16 upper_adder_0 (a[31:16], b[31:16], 0, upper_sum_0, upper_cout_0);
    add16 upper_adder_1 (a[31:16], b[31:16], 1, upper_sum_1, upper_cout_1);
    
    assign upper_sum = ({16{~lower_cout}} & upper_sum_0) | ({16{lower_cout}} & upper_sum_1);
    
    assign sum = {upper_sum, lower_sum};
endmodule
