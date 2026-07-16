//This module was submitted as part of the solution for lab3.
module fourAdder(a0,a1,cin, out,cout);
	input [7:0] a0;
	input [7:0] a1;
	output [7:0] out;
	input cin;
	output cout;
	wire [7:0] c1;
	fullAdder f0(a0[0],a1[0],cin,out[0],c1[0]);
	fullAdder f1(a0[1],a1[1],c1[0],out[1],c1[1]);
	fullAdder f2(a0[2],a1[2],c1[1],out[2],c1[2]);
	fullAdder f3(a0[3],a1[3],c1[2],out[3],c1[3]);
	fullAdder f4(a0[4],a1[4],c1[3],out[4],c1[4]);
	fullAdder f5(a0[5],a1[5],c1[4],out[5],c1[5]);
	fullAdder f6(a0[6],a1[6],c1[5],out[6],c1[6]);
	fullAdder f7(a0[7],a1[7],c1[6],out[7],c1[7]);
	assign cout=c1[7];
endmodule
