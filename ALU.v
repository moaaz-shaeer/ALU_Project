module ALU (
    input clk,
    input [3:0] a,
    input [3:0] b,
    input [3:0] sel,
    output reg [3:0] y
);

    // Input flip-flops
    reg [3:0] a_reg, b_reg, sel_reg;

    always @(posedge clk) begin
        a_reg   <= a;
        b_reg   <= b;
        sel_reg <= sel;
    end

    wire [3:0] trans_a, inc_b, sum, diff, prdct, b_over_a, dec_a;
    wire [3:0] a_1comp, b_neg, and_out, xor_out, nand_out, xnor_out, nor_out, or_out;
    wire [3:0] y_comb;

    Arithmetic u_arith (
        .a(a_reg),
        .b(b_reg),
        .sel(sel_reg),
        .trans_a(trans_a),
        .inc_b(inc_b),
        .sum(sum),
        .diff(diff),
        .prdct(prdct),
        .b_over_a(b_over_a),
        .dec_a(dec_a)
    );

    Logic u_logic (
        .a(a_reg),
        .b(b_reg),
        .sel(sel_reg),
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
        .sel(sel_reg),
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
        .y(y_comb)
    );

    // Output flip-flops
    always @(posedge clk) begin
        y <= y_comb;
    end

endmodule
