module counter_tb(

	output reg clk, output reg rst, 
	output [7:0]seg);
wire [3:0]w1;
counter UUT ( .clk(clk), .rst(rst), .cnt(w1));
seven_seg_decoder UUT2(.in(w1),.seg(seg));
always #5 clk = ~clk;

initial begin

 clk = 0;
 rst = 1; #10
 rst = 0; #50
 
 rst = 1; #10
 rst = 0; #50
 
 rst = 1; #10 
 rst = 0; 


end
 
endmodule
