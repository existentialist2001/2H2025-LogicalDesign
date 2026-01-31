odule bcd_counter_max #(
    parameter integer MAX = 9
)(
    input        clk,
    input        rst_n,     // active-low reset
    input        en,        // enable
    output reg [3:0] q,
    output reg       carry  // q가 MAX에서 0으로 넘어갈 때 1 (한 클럭 펄스)
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q     <= 4'd0;
            carry <= 1'b0;
        end else begin
            if (en) begin
                if (q == MAX[3:0]) begin
                    q     <= 4'd0;
                    carry <= 1'b1;
                end else begin
                    q     <= q + 4'd1;
                    carry <= 1'b0;
                end
            end else begin
                carry <= 1'b0;
            end
        end
    end

endmodule
