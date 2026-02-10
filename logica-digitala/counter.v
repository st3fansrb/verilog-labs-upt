module counter(
   input clk,
   input rst,
   output reg[3:0]cnt
);

always@(posedge clk or posedge rst)

        if(rst)
		begin
		cnt <= 4'b0000;
		end
		
	else if(cnt >= 4'b1010)
		begin
		cnt <= 4'b0000;
		end
			
	else
		begin
		cnt <= cnt + 1;
		end
		
endmodule
