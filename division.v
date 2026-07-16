module division (num0,num1,clk,resetButton,result, remainder); 
    input [7:0] num0,num1;             
    input clk,resetButton;       
    output reg [7:0] result, remainder; 
	 reg [7:0] firstNum;     
    reg [7:0] secondNum;      
    reg [7:0] temp; 
    integer i;
    always @(posedge clk or negedge resetButton) begin
        if (~resetButton) begin
            firstNum = 8'b0;  
            secondNum = 8'b0;   
            result = 8'b0;   
            remainder = 8'b0;  
            temp = 8'b0; 
        end else if (num1 != 0) begin
            firstNum = num0;  
            secondNum = num1;   
				result = 8'b0;   
            remainder = 8'b0;  
            temp = 8'b0; 
            for (i = 7; i >= 0; i = i - 1) begin
                temp = temp << 1;  
                temp[0] = firstNum[7];   
                firstNum = firstNum << 1;           
                if (temp >= secondNum) begin
                    temp = temp - secondNum; 
                    result[i] = 1;  
                end
            end
            remainder = temp;  
        end
    end
endmodule
