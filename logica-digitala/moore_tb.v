module moore_tb(
 
	output reg clk,rst,x,
	output [2:0]current_state,
	output  y
);
 moore dut (.clk(clk),.rst(rst),.x(x),.current_state(current_state),.y(y));

always #5 clk = ~clk;

initial begin
 

        clk = 0;
        rst = 1;
        x = 0;
 
        #12 rst = 0;  
 

        #10 x = 0;
        #10 x = 1;
        #10 x = 1;
        #10 x = 0; 
 

        #10 x = 1;
        #10 x = 1;
        #10 x = 0;
 

        #10 x = 1;
        #10 x = 1;
        #10 x = 1;
        #10 x = 0;
 
        #20 $finish;
    end
 
endmodule




