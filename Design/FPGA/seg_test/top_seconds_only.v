module top_seconds_only (
    input        rst,       
    input        clk,       
    output [6:0] seg_s10,   
    output [6:0] seg_s1     
);

    wire clk_1hz;
    wire [3:0] s1;
    wire [3:0] s10;
    wire sec_carry; 

    
    clk_dll u0 (
        .rst     (rst),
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

seg7 u_seg1 (
        .digit (s1),
        .seg   (seg_s1)
    );

    seg7 u_seg10 (
        .digit (s10),
        .seg   (seg_s10)
    );

endmodule
