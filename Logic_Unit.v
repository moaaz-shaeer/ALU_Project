module Logic(
    input [3:0] a,
    input [3:0] b,
    input [3:0] sel,
    output reg [3:0] a_1comp, b_neg, and_out, xor_out, nand_out, xnor_out, nor_out, or_out
);

    //Wires for Logic Operations
    wire [3:0] not_a, not_b;
    wire [3:0] b_2comp;
    assign not_a = ~a;
    assign not_b = ~b;

    wire [3:0] cout_comp;
    Adder neg_b0(.a(not_b[0]), .b(1'b1), .cin(1'b0), .s(b_2comp[0]), .cout(cout_comp[0]));
    Adder neg_b1(.a(not_b[1]), .b(1'b0), .cin(cout_comp[0]), .s(b_2comp[1]), .cout(cout_comp[1]));
    Adder neg_b2(.a(not_b[2]), .b(1'b0), .cin(cout_comp[1]), .s(b_2comp[2]), .cout(cout_comp[2]));
    Adder neg_b3(.a(not_b[3]), .b(1'b0), .cin(cout_comp[2]), .s(b_2comp[3]), .cout(cout_comp[3]));

    //Output
    always @* begin
        a_1comp = not_a;
        b_neg = b_2comp;
        and_out = a & b;
        xor_out = a ^ b;
        nand_out = ~(a & b);
        xnor_out = ~(a ^ b);
        nor_out = ~(a | b);
        or_out = a | b;
    end
endmodule