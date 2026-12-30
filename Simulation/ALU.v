module ALU (
    input [3:0] a,
    input [3:0] b,
    input [3:0] sel,
    output [3:0] y
);

    wire [3:0] trans_a, inc_b, sum, diff, prdct, b_over_a, dec_a;
    wire [3:0] a_1comp, b_neg, and_out, xor_out, nand_out, xnor_out, nor_out, or_out;

    Arithmetic u_arith (
        .a(a),
        .b(b),
        .sel(sel),
        .trans_a(trans_a),
        .inc_b(inc_b),
        .sum(sum),
        .diff(diff),
        .prdct(prdct),
        .b_over_a(b_over_a),
        .dec_a(dec_a)
    );

    Logic u_logic (
        .a(a),
        .b(b),
        .sel(sel),
        .a_1comp(a_1comp),
        .b_neg(b_neg),
        .and_out(and_out),
        .xor_out(xor_out),
        .nand_out(nand_out),
        .xnor_out(xnor_out),
        .nor_out(nor_out),
        .or_out(or_out)
    );

    Output_Mux u_mux (
        .sel(sel),
        .trans_a(trans_a),
        .inc_b(inc_b),
        .sum(sum),
        .diff(diff),
        .prdct(prdct),
        .b_over_a(b_over_a),
        .dec_a(dec_a),
        .a_1comp(a_1comp),
        .b_neg(b_neg),
        .and_out(and_out),
        .xor_out(xor_out),
        .nand_out(nand_out),
        .xnor_out(xnor_out),
        .nor_out(nor_out),
        .or_out(or_out),
        .y(y)
    );

endmodule
