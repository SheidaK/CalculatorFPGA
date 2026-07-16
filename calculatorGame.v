module calculatorGame(clk,resetButton,sw,n0,n1,n2,n3,n4,n5,led,newNumber,negativeSwitch);
	input wire clk,resetButton,newNumber;// if resetButton=1, the answer inputted by the user is checked, 
	//if newNumber=1, two new random numbers and a new random operation appears on the displays
	input negativeSwitch;// for negative results of subtractions, negativeSwitch which represents SW9 must be on.
	input [7:0] sw;
	output reg [9:0] led;// leds are on if the answer inputted by the user is correct.
	output wire [6:0] n0,n1,n2,n3,n4,n5;// represents the six 7-led segment displays
	reg [8:0] num1,num2;
	reg[1:0] sign;
	reg [7:0] result;
	reg [3:0] lfsr1, lfsr2;
	reg [1:0] lfsr3;
	wire bit1, bit2, bit3;
//	//create two random 4-bit numbers and one 2 bits number representing the operator
	assign bit1=lfsr1[2] ^ lfsr1[1];
	assign bit2=lfsr2[3] ^ lfsr2[2];
	assign bit3=lfsr3[1] ^ lfsr3[0];
	always @(posedge clk) begin
		if(newNumber) begin
			lfsr1<=4'b0001;
			lfsr3<=2'b01;
		end else begin
			lfsr1<={lfsr1[2:0],bit1};
			lfsr3<={lfsr2[0],bit3};
			num1<= {4'b0,lfsr1};
			sign<=lfsr3;
		end
	end
	always @(posedge clk) begin
		if(newNumber) begin
			lfsr2<=4'b0001;
		end else begin
			lfsr2<={lfsr2[2:0],bit2};
			num2<= {4'b0,lfsr2};
		end
	end
	reg [3:0] num3,num4;
	always @* begin
		num3[0]= num1[3];
		num3[1]= num1[2];
		num3[2]= num1[1];
		num3[3]= num1[0];
		num4[0]= num2[3];
		num4[1]= num2[2];
		num4[2]= num2[1];
		num4[3]= num2[0];

	end
	reg [3:0] symbol;
	//display the random numbers and operator
	display d0(num3, n0);
	display d1(symbol, n1);
	display d2(num4,n2);
	//add num1 and num2
	wire [7:0] outA;
	wire cout1;
	fourAdder fa0(num1,num2,0, outA,cout1);	

	//subtract num1 and num2
	wire [7:0] i0;
	assign i0[0] = num2[0]^1;
	assign i0[1] = num2[1]^1;
	assign i0[2] = num2[2]^1;
	assign i0[3] = num2[3]^1;
	assign i0[4] = num2[4]^1;
	assign i0[5] = num2[5]^1;
	assign i0[6] = num2[6]^1;
	assign i0[7] = num2[7]^1;
	wire [7:0] outS;
	fourAdder fa2(num1,i0,1, outS,cout);
	wire [7:0] i1;
	assign i1[0] = outS[0]^~cout;
	assign i1[1] = outS[1]^~cout;
	assign i1[2] = outS[2]^~cout;
	assign i1[3] = outS[3]^~cout;
	assign i1[4] = outS[4]^~cout;
	assign i1[5] = outS[5]^~cout;
	assign i1[6] = outS[6]^~cout;
	assign i1[7] = outS[7]^~cout;
	wire c2;
	wire [7:0] outN;
	fourAdder fa3(i1,0,~cout, outN,c2);
	

	//multiply num1 and num2
	wire [7:0] outM;
	multiplication multiplier(num1[3:0],num2[3:0],clk,newNumber,outM);
	
	//divide num1 by num2 (num1//num2).
	wire [7:0] outD;
	wire [7:0] remainder;
	division d(num1,num2,clk,resetButton,outD,remainder);

	always @* 
	begin
		if(sign==2'b00) begin
			symbol <= 4'b1011;//division sign
			result<=outD;	
		end else if(sign==2'b01) begin
			symbol<=4'b1100;// 3 represents multiplication sign
			result<=outM;
		end else if(sign==2'b10) begin
			symbol<=4'b0101;// addition
			result<=outA;
		end else begin
			symbol<= 4'b1010;// subtraction sign
			result<=outN;
		end
	end

	//display the number entered by player
	reg[3:0] hundreds, tens, ones;
	reg[3:0] hundreds1, tens1, ones1;

	always @* begin
		hundreds= sw /100;
		tens= (sw-(hundreds*100))/10;
		ones=sw%10;
	end
	
	always @* begin
		hundreds1[0] = hundreds[3];
		hundreds1[1] = hundreds[2];
		hundreds1[2] = hundreds[1];
		hundreds1[3] = hundreds[0];

		
		tens1[0] = tens[3];
		tens1[1] = tens[2];
		tens1[2] = tens[1];
		tens1[3] = tens[0];

		
		ones1[0] = ones[3];
		ones1[1] = ones[2];
		ones1[2] = ones[1];
		ones1[3] = ones[0];

	end
	display d3(hundreds1, n3);
	display d4(tens1, n4);
	display d5(ones1, n5);
	initial begin
		led = 10'b0000000000;//leds are all off
	end
	always @(posedge clk) begin
		 if(newNumber) begin
		 led = 10'b0000000000;//leds are all off
		 end 
       if (~resetButton) begin
            led = 10'b0000000000; //leds are all off		
		end else if(sw==result) begin
			//negative result
			if((symbol== 4'b1010) & (outN != outS) & (negativeSwitch!=1)) begin
				led = 10'b0000000000; //leds are all off if the negative switch is not turned on for negative answers
			end else begin
			led =  10'b1111111111;//leds are all on
			end

		end
	end	
endmodule