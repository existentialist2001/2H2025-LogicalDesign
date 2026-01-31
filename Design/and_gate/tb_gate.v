//tb_gate.v
`timescale 1ns/1ns
module tb_gate;
reg x,y;
wire s;

//change this
xor2 u0(x,y,s);

initial begin
 x = 0; y = 0;
 #10 x = 0; y = 1;
 #10 x = 1; y = 0;
 #10 x = 1; y = 1;
end
endmodule
