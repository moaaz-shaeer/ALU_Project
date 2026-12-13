module Comparator(input [3:0] a, input [3:0] b, output wire gte);
    wire gt3, gt2, gt1, gt0, eq3, eq2, eq1, eq;
    assign gt3 = a[3] & ~b[3];
    assign eq3 = ~(a[3] ^ b[3]);
    assign gt2 = eq3 & (a[2] & ~b[2]);
    assign eq2 = eq3 & ~(a[2] ^ b[2]);
    assign gt1 = eq2 & (a[1] & ~b[1]);
    assign eq1 = eq2 & ~(a[1] ^ b[1]);
    assign gt0 = eq1 & (a[0] & ~b[0]);
    assign eq = eq1 & ~(a[0] ^ b[0]);
    assign gte = gt3 | gt2 | gt1 | gt0 | eq;
endmodule