module hours_00_23 (
    input        clk_hour,
    input        rst_n,
    output [3:0] h1,
    output [3:0] h10
);

    reg [3:0] r_h1;
    reg [3:0] r_h10;

    assign h1  = r_h1;
    assign h10 = r_h10;

    always @(posedge clk_hour or negedge rst_n) 
		begin
         if (!rst_n) 
				begin
					r_h1  <= 4'd0;
					r_h10 <= 4'd0;
				end 
			else 
				begin
					if (r_h10 == 4'd2 && r_h1 == 4'd3) 
						begin
							r_h1  <= 4'd0;
							r_h10 <= 4'd0;
						end 
					else if (r_h1 == 4'd9) 
						begin
							r_h1 <= 4'd0;
							r_h10 <= r_h10 + 4'd1;
						end 
					else 
						begin
                r_h1 <= r_h1 + 4'd1;
						end
				end
		end
endmodule
