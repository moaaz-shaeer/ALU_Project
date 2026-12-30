module Output_Mux (
    input [3:0] sel,
    // Arithmetic unit outputs
    input [3:0] trans_a,
    input [3:0] inc_b,
    input [3:0] sum,
    input [3:0] diff,
    input [3:0] prdct,
    input [3:0] b_over_a,
    input [3:0] dec_a,
    // Logic unit outputs
    input [3:0] a_1comp,
    input [3:0] b_neg,
    input [3:0] and_out,
    input [3:0] xor_out,
    input [3:0] nand_out,
    input [3:0] xnor_out,
    input [3:0] nor_out,
    input [3:0] or_out,
    output reg [3:0] y
);

    always @* begin
        case (sel)
            // Arithmetic operations (sel[3] = 0)
            4'b0000: y = trans_a;
            4'b0001: y = inc_b;
            4'b0010: y = sum;
            4'b0011: y = diff;
            4'b0100: y = prdct;
            4'b0101,
            4'b0110: y = b_over_a;
            4'b0111: y = dec_a;
            // Logic operations (sel[3] = 1)
            4'b1000: y = a_1comp;
            4'b1001: y = b_neg;
            4'b1010: y = and_out;
            4'b1011: y = xor_out;
            4'b1100: y = nand_out;
            4'b1101: y = xnor_out;
            4'b1110: y = nor_out;
            4'b1111: y = or_out;
            default: y = 4'b0000;
        endcase
    end

endmodule
