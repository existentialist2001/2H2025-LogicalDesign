// Test Bench - RCA4 (two implementations)

`timescale 1ns/1ns

module tb_rca4_dual();
  reg [3:0] x, y;
  reg c_in;

  // sum of full adder, sum of using '+'
  wire [3:0] sum_fa, sum_plus;
  wire cout_fa, cout_plus;

  // full_adder ?? RCA
  rca4_from_fa u0(.x(x), .y(y), .c_in(c_in), .sum(sum_fa), .c_out(cout_fa));
  // assign + '+' ?? RCA
  rca4_assign_plus u1(.x(x), .y(y), .c_in(c_in), .sum(sum_plus), .c_out(cout_plus));

  initial begin
    x=4'b0000; y=4'b0000; c_in=1'b0;   // 0 + 0 + 0
    #250; x=4'b0001; y=4'b0001; c_in=1'b0; // 1 + 1 + 0
    #250; x=4'b0011; y=4'b0101; c_in=1'b0; // 3 + 5 + 0
    #250; x=4'b0111; y=4'b0001; c_in=1'b1; // 7 + 1 + 1
    #250; x=4'b1000; y=4'b1000; c_in=1'b0; // 8 + 8 + 0
    #250; x=4'b1111; y=4'b0000; c_in=1'b1; // 15 + 0 + 1
    #250; x=4'b1010; y=4'b0101; c_in=1'b0; // 10 + 5 + 0
    #250; x=4'b1111; y=4'b1111; c_in=1'b0; // 15 + 15 + 0 (?? ???)
    end
endmodule