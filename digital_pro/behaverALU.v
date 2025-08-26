module behaverALU(output reg [3:0] result,output cary1,cary2,input [3:0] a,b,input [2:0] opcode,input c0);
// ALU using behaver
wire [3:0] addw,andw,orw,subw;
AndGate(andw,a,b);
OrGate(orw,a,b);
Adder(addw,cary1,a,b,~c0);
Subtractor(subw,cary2, a,b , c0);
 
always @(*)begin
if (opcode==3'b000) result =addw;
else if (opcode==3'b001) result =subw;
else if (opcode==3'b010) result =andw;
else if (opcode==3'b011) result =orw;
else result =3'bz;
end

endmodule
