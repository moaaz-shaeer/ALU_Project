`timescale 1ns/1ps

module ALU_tb;
    reg clk;
    reg [3:0] a, b, sel;
    wire [3:0] y;

    ALU dut (
        .clk(clk),
        .a(a),
        .b(b),
        .sel(sel),
        .y(y)
    );

    // 100 MHz clock (10 ns period)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    integer ia, ib, op;
    integer total_tests, total_errors;
    integer op_tests, op_errors;
    reg [3:0] expected;
    reg check_it;

    function [3:0] calc_expected;
        input [3:0] fa, fb, fsel;
        begin
            case (fsel)
                4'b0000: calc_expected = fa;
                4'b0001: calc_expected = fb + 4'd1;
                4'b0010: calc_expected = fa + fb;
                4'b0011: calc_expected = (fa >= fb) ? (fa - fb) : (fb - fa);
                4'b0100: calc_expected = fa * fb;
                4'b0101,
                4'b0110: calc_expected = fb / fa;
                4'b0111: calc_expected = fa - 4'd1;
                4'b1000: calc_expected = ~fa;
                4'b1001: calc_expected = (~fb) + 4'd1;
                4'b1010: calc_expected = fa & fb;
                4'b1011: calc_expected = fa ^ fb;
                4'b1100: calc_expected = ~(fa & fb);
                4'b1101: calc_expected = ~(fa ^ fb);
                4'b1110: calc_expected = ~(fa | fb);
                4'b1111: calc_expected = fa | fb;
                default: calc_expected = 4'b0000;
            endcase
        end
    endfunction

    initial begin
        $dumpfile("alu_wave.vcd");
        $dumpvars(0, ALU_tb);

        a = 4'd0;
        b = 4'd0;
        sel = 4'd0;
        total_tests = 0;
        total_errors = 0;

        $display("=============================================");
        $display("  4-bit Clocked ALU Verification Testbench");
        $display("=============================================");

        for (op = 0; op < 16; op = op + 1) begin
            op_tests = 0;
            op_errors = 0;

            for (ia = 0; ia < 16; ia = ia + 1) begin
                for (ib = 0; ib < 16; ib = ib + 1) begin
                    @(negedge clk);
                    sel = op[3:0];
                    a   = ia[3:0];
                    b   = ib[3:0];

                    // For division (0101 / 0110), only verify power-of-2 divisors (a = 1, 2, 4, 8)
                    if (sel == 4'b0101 || sel == 4'b0110) begin
                        check_it = (a == 4'd1 || a == 4'd2 || a == 4'd4 || a == 4'd8);
                    end else begin
                        check_it = 1'b1;
                    end

                    // Wait for input FF capture + output FF capture (2 rising edges)
                    @(posedge clk);
                    @(posedge clk);
                    #1;

                    if (check_it) begin
                        expected = calc_expected(a, b, sel);
                        op_tests = op_tests + 1;
                        total_tests = total_tests + 1;

                        if (y !== expected) begin
                            op_errors = op_errors + 1;
                            total_errors = total_errors + 1;
                            $display("FAIL sel=%b a=%0d (%b) b=%0d (%b) | got=%0d (%b) exp=%0d (%b)",
                                     sel, a, a, b, b, y, y, expected, expected);
                        end
                    end
                end
            end

            $display("sel=%b | tests=%0d | errors=%0d | %s",
                     op[3:0], op_tests, op_errors, (op_errors == 0) ? "PASS" : "FAIL");
        end

        $display("=============================================");
        $display("Total tests = %0d | Total errors = %0d", total_tests, total_errors);
        $display("=============================================");
        $finish;
    end
endmodule
