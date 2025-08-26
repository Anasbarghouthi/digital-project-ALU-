module Adder(output [3:0] sum ,output c4,input [3:0] a,b,input c0);
//useing for add 4 bit num. to 4 bit num. using 4 full_adder that already done 
wire c1,c2,c3;
full_adder(sum[0],c1,a[0],b[0],c0);
full_adder(sum[1],c2,a[1],b[1],c1);
full_adder(sum[2],c3,a[2],b[2],c2);
full_adder(sum[3],c4,a[3],b[3],c3);
endmodule
