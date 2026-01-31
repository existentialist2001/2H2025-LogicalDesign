//full_adder_behav.v

module full_adder_behav(x,y,c_in,s_out,c_out);

input x,y,c_in;
output s_out, c_out;
reg s_out, c_out;

reg[1:0] sum2;

always @* begin
//sum of 3 bit
sum2 = x + y + c_in;

//case1) all of 3 bit are zero
if (sum2 == 2'd0) begin
	s_out = 1'b0; c_out = 1'b0;
end
//case2) one of 3 bit are 1
else if (sum2 == 2'd1) begin
	s_out = 1'b1; c_out = 1'b0;
end
//case3) two of 3 bit are 1
else if (sum2 == 2'd2) begin
	s_out = 1'b0; c_out = 1'b1; 
end
//case4) all of 3 bit are 1
else begin
	s_out = 1'b1; c_out = 1'b1;
end
end
endmodule
