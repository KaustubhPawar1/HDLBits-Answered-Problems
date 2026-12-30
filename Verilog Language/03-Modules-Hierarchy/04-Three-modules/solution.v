module top_module ( input clk, input d, output q );
    wire instance1_q;
    wire instance2_q;
    my_dff instance1 (clk, d, instance1_q);
    my_dff instance2 (clk, instance1_q, instance2_q);
    my_dff instance3 (clk, instance2_q, q);
endmodule
