module  dataflowALU(output [3:0]result,output c4,output cary1,input [3:0] a,b,input c0,input [2:0]opcode);
//ALU using dataflow
wire [3:0]andg;
wire [3:0]org;
wire [3:0]addm;
wire [3:0]subm;
//and gat
AndGate(andg,a,b);

//or gat
OrGate(org , a,b);

//Adder module 
Adder(addm ,cary1, a,b,~c0);
//sub module
Subtractor(subm,c4, a,b , c0);
assign result = (opcode==3'b000)?addm:
(opcode==3'b001)?subm:
(opcode==3'b010)?andg:
(opcode==3'b011)?org:3'bz;  

endmodule
