module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
	wire cout_add_1;
    wire [15:0] sum_add_1;
    wire [15:0] sum_add_2;
    wire cout_add_2;
    add16 lower_adder (a[15:0], b[15:0], 0, sum_add_1, cout_add_1);
    add16 upper_adder (a[31:16], b[31:16], cout_add_1, sum_add_2, cout_add_2);
    assign sum = {sum_add_2, sum_add_1};
endmodule
