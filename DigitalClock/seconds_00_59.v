module seconds_00_59 (
    input        clk_1hz,
    input        rst_n,
    output [3:0] s1,
    output [3:0] s10,
    output       sec_carry
);

    reg [3:0] r_s1;
    reg [3:0] r_s10;

    assign s1 = r_s1;
    assign s10 = r_s10;
    assign sec_carry = (r_s10 == 4'd5 && r_s1 == 4'd9);

    always @(posedge clk_1hz or negedge rst_n) 
		begin
        if (!rst_n) 
			begin
            r_s1  <= 4'd0;
            r_s10 <= 4'd0;
			end 
		  else 
			begin
            if (r_s1 == 4'd9) 
					begin
                r_s1 <= 4'd0;
                if (r_s10 == 4'd5)
                    r_s10 <= 4'd0;
                else
                    r_s10 <= r_s10 + 4'd1;
					end 
				else 
					begin
                r_s1 <= r_s1 + 4'd1;
            end
        end
    end

endmodule
