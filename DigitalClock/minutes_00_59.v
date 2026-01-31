module minutes_00_59 (
    input        clk_min,
    input        rst_n,
    output [3:0] m1,
    output [3:0] m10,
    output       min_carry
);

    reg [3:0] r_m1;
    reg [3:0] r_m10;

    assign m1 = r_m1;
    assign m10 = r_m10;
    assign min_carry = (r_m10 == 4'd5 && r_m1 == 4'd9);

    always @(posedge clk_min or negedge rst_n) 
		begin
			if (!rst_n) 
				begin
					r_m1  <= 4'd0;
					r_m10 <= 4'd0;
				end 
			
			else 
				begin
            if (r_m1 == 4'd9) 
					begin
               r_m1 <= 4'd0;
               if (r_m10 == 4'd5)
                    r_m10 <= 4'd0;
					else
                    r_m10 <= r_m10 + 4'd1;
					end 
				else 
					begin
                r_m1 <= r_m1 + 4'd1;
					end
        end
		end
endmodule
