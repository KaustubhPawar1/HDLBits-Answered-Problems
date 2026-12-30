module top_module ( 
    input p1a, p1b, p1c, p1d, p1e, p1f,
    output p1y,
    input p2a, p2b, p2c, p2d,
    output p2y );
	wire and_a_c_b;
    wire and_a_b;
    wire and_c_d;
    wire and_f_e_d;
    assign and_a_c_b = (p1a & p1c & p1b);
    assign and_a_b = (p2a & p2b);
    assign and_c_d = (p2c & p2d);
    assign and_f_e_d = (p1f & p1e & p1d);
    assign p2y = (and_c_d || and_a_b);
    assign p1y = (and_a_c_b || and_f_e_d);

endmodule
