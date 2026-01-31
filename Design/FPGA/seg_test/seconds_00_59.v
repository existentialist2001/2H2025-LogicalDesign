module seconds_00_59 (
    input        clk_1hz,
    input        rst_n,      // active-low reset
    output [3:0] s1,         // seconds ones
    output [3:0] s10,        // seconds tens
    output       sec_carry   // 59 -> 00 넘어갈 때 1 (minute로 넘길 carry)
);

    wire c1;
    wire c10;

    // 1의 자리: 0~9, 항상 enable=1
    bcd_counter_max #(.MAX(9)) u_s1 (
        .clk   (clk_1hz),
        .rst_n (rst_n),
        .en    (1'b1),
        .q     (s1),
        .carry (c1)
    );

    // 10의 자리: 0~5, enable = (1의 자리에서 carry가 나올 때만)
    bcd_counter_max #(.MAX(5)) u_s10 (
        .clk   (clk_1hz),
        .rst_n (rst_n),
        .en    (c1),
        .q     (s10),
        .carry (c10)
    );

    // 59 -> 00 넘어갈 때만 분으로 carry 전달
    assign sec_carry = c10;

endmodule
