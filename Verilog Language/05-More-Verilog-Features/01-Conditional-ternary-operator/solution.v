module top_module (
    input [7:0] a, b, c, d,
    output [7:0] min);//

    // assign intermediate_result1 = compare? true: false;
    wire [7:0] middle_1;
    assign middle_1 = (a < b) ? a : b;
    wire [7:0] middle_2;
    assign middle_2 = (middle_1 < c) ? middle_1 : c;
    assign min = (middle_2 < d) ? middle_2 : d;

endmodule
