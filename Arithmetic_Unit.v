module Arithmetic (
    input [3:0] a,
    input [3:0] b,
    input [3:0] sel,
    output reg [3:0] trans_a, inc_b, sum, diff, prdct, b_over_a, dec_a
);

    // Wires for Addition and Subtraction
    wire b_neg;
    wire [3:0] signed_a, signed_b, cout, addsub;
    
    Comparator comp(.a(a), .b(b), .gte(b_neg));
    assign signed_a = a ^ {4{~b_neg}};
    assign signed_b = b ^ {4{b_neg}};

    Adder add0(.a(signed_a[0]), .b(signed_b[0]), .cin(sel[0]), .s(addsub[0]), .cout(cout[0]));
    Adder add1(.a(signed_a[1]), .b(signed_b[1]), .cin(cout[0]), .s(addsub[1]), .cout(cout[1]));
    Adder add2(.a(signed_a[2]), .b(signed_b[2]), .cin(cout[1]), .s(addsub[2]), .cout(cout[2]));
    Adder add3(.a(signed_a[3]), .b(signed_b[3]), .cin(cout[2]), .s(addsub[3]), .cout(cout[3]));

    //increment b or decrement a
    wire [3:0] operand, inc_dec;
    assign operand = sel[2] ? b : a;

    wire posneg;
    assign posneg = sel[2] ^ 1'b1;

    Adder inc_dec0(.a(operand[0]), .b(posneg), .cin(sel[0]), .s(inc_dec[0]), .cout(cout[0]));
    Adder inc_dec1(.a(operand[1]), .b(1'b0), .cin(cout[0]), .s(inc_dec[1]), .cout(cout[1]));
    Adder inc_dec2(.a(operand[2]), .b(1'b0), .cin(cout[1]), .s(inc_dec[2]), .cout(cout[2]));
    Adder inc_dec3(.a(operand[3]), .b(1'b0), .cin(cout[2]), .s(inc_dec[3]), .cout(cout[3]));

    //Multiplier
    wire [5:0] cout_mul;
    wire a2_a1, a3_a2, a3_a2_a1, overflow;
    assign prdct[0] = a[0] & b[0];
    Adder prdct1(.a(a[0] & b[1]), .b(a[1] & b[0]), .cin(1'b0), .s(prdct[1]), .cout(cout_mul[0]));
    Adder prdct2(.a(a[2] & b[0]), .b(a[1] & b[1]), .cin(cout_mul[0]), .s(a2_a1), .cout(cout_mul[1]));
    Adder prdct3(.a(a2_a1), .b(a[0] & b[2]), .cin(1'b0), .s(prdct[2]), .cout(cout_mul[2]));
    Adder prdct4(.a(a[3] & b[0]), .b(a[2] & b[1]), .cin(cout_mul[1]), .s(a3_a2), .cout(cout_mul[3]));
    Adder prdct5(.a(a3_a2), .b(a[1] & b[2]), .cin(cout_mul[2]), .s(a3_a2_a1), .cout(cout_mul[4]));
    Adder prdct6(.a(a3_a2_a1), .b(a[0] & b[3]), .cin(1'b0), .s(prdct[3]), .cout(cout_mul[5]));

    assign overflow = cout_mul[3] | cout_mul[4] | cout_mul[5];
    
    //Output
    always @* begin
        trans_a = a;
        sum = addsub;
        diff = addsub;
        inc_b = inc_dec;
        dec_a = inc_dec;
    end  
    
endmodule