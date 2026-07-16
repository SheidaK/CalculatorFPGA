//This file previously submitted as part of lab2 and lab 3.
module display (in, out);
	input [3:0] in;
	output wire [6:0] out;
	assign a=in[0];
	assign b=in[1];
	assign c=in[2];
	assign d=in[3];
	assign f1=(~a&~b&~c&d)|(~a&b&~c&~d)|(a&~b&c&d)|(a&b&~c&d);
	assign f2=(~a&b&~c&d)|(~a&b&c&~d)|(a&~b&c&d)|(a&b&~c&~d)|(a&b&c&~d)|(a&b&c&d);
	assign f3=(~a&~b&c&~d)|(a&b&~c&~d)|(a&b&c&~d)|(a&b&c&d);
	assign f4=(~a&~b&~c&d)|(~a&b&~c&~d)|(~a&b&c&d)|(a&~b&c&~d)|(a&b&c&d);
	assign f5=(~a&~b&~c&d)|(~a&~b&c&d)|(~a&b&~c&~d)|(~a&b&~c&d)|(~a&b&c&d)|(a&~b&~c&d);
	assign f6=(~a&~b&~c&d)|(~a&~b&c&~d)|(~a&~b&c&d)|(~a&b&c&d)|(a&b&~c&d);
	assign f7=(~a&~b&~c)|(~a&b&c&d)|(a&b&~c&~d);
	assign out={f1,f2,f3,f4,f5,f6,f7};
endmodule