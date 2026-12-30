module top_module ( 
    input clk, 
    input [7:0] d, 
    input [1:0] sel, 
    output [7:0] q 
);
    wire [7:0] d_flip_1_wire;
    wire [7:0] d_flip_2_wire;
    wire [7:0] d_flip_3_wire;
    my_dff8 d_flip_1 (clk, d, d_flip_1_wire);
    my_dff8 d_flip_2 (clk, d_flip_1_wire, d_flip_2_wire);
    my_dff8 d_flip_3 (clk, d_flip_2_wire, d_flip_3_wire);
    assign q = ({8{~sel[1] & ~sel[0]}} & d) | ({8{~sel[1] & sel[0]}} & d_flip_1_wire) | ({8{sel[1] & ~sel[0]}} & d_flip_2_wire) | ({8{sel[1] & sel[0]}} & d_flip_3_wire);
endmodule
