//rca4_from_full_adder

module rca4_from_fa(x,y,c_in,sum,c_out);

input [3:0] x,y;
input c_in;
output [3:0] sum;
output c_out;

wire c1,c2,c3;

full_adder_behav FA0(x[0],y[0],c_in,sum[0],c1);
full_adder_behav FA1(x[1],y[1],c1,sum[1],c2);
full_adder_behav FA2(x[2],y[2],c2,sum[2],c3);
full_adder_behav FA3(x[3],y[3],c3,sum[3],c_out);

endmodule
