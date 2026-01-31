module top_digital_clock (
    input        clk,
    input        rst,
    output [6:0] seg_s1,
    output [6:0] seg_s10,
    output [6:0] seg_m1,
    output [6:0] seg_m10,
    output [6:0] seg_h1,
    output [6:0] seg_h10
);

    wire clk_1hz;

    wire [3:0] s1, s10;
    wire [3:0] m1, m10;
    wire [3:0] h1, h10;

    wire sec_carry;
    wire min_carry;

    clk_dll u0 (
        .rst	  (rst),
        .clk     (clk),
        .out_clk (clk_1hz)
    );

    seconds_00_59 u1 (
        .clk_1hz   (clk_1hz),
        .rst_n     (rst),
        .s1        (s1),
        .s10       (s10),
        .sec_carry (sec_carry)
    );

    minutes_00_59 u2 (
        .clk_min   (sec_carry),
        .rst_n     (rst),
        .m1        (m1),
        .m10       (m10),
        .min_carry (min_carry)
    );

    hours_00_23 u3 (
        .clk_hour  (min_carry),
        .rst_n     (rst),
        .h1        (h1),
        .h10       (h10)
    );
    seg7 u4 (.digit(s1),  .seg(seg_s1));
    seg7 u5 (.digit(s10), .seg(seg_s10));
    seg7 u6 (.digit(m1),  .seg(seg_m1));
    seg7 u7 (.digit(m10), .seg(seg_m10));
    seg7 u8 (.digit(h1),  .seg(seg_h1));
    seg7 u9 (.digit(h10), .seg(seg_h10));
endmodule
