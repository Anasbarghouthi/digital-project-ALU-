module OrGate(output [3:0]r ,input [3:0] a,b);
//or gate module
or (r[0],a[0],b[0]);
or (r[1],a[1],b[1]);
or (r[2],a[2],b[2]);
or (r[3],a[3],b[3]);
endmodule
