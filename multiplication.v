module multiplication (num0,num1,clk,resetButton, result);  
    input [3:0] num0,num1;                     
    input clk,resetButton;
    output reg [7:0] result;
    reg [3:0] firstNum;   
    reg [3:0] secondNum;     
    reg [7:0] product; 
    integer i;
    always @(posedge clk or negedge resetButton) begin
        if (~resetButton) begin
				firstNum<= num0;  
            secondNum <= num1;    
            product <= 8'b0;  
            result <= 8'b0;         
        end else begin
            product = 8'b0;  
            for (i = 0; i < 4; i = i + 1) begin
                if (secondNum[i]) begin
                    product = product + (firstNum << i); 
                end
            end
            result = product;  
        end
    end
endmodule
