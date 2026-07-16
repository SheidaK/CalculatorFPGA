//This module was submitted as part of the solution for lab3.
module fullAdder(a0,a1,cin,r,cout);
	input a1,a0,cin;
	output cout,r;
	assign r=(a0^a1)^cin;
	assign cout= (a0&~a1&cin)|(a0&a1&~cin)|(a0&a1&cin)|(~a0&a1&cin);
endmodule