module cons_tb();
  
  reg clk;
  reg rst_b;
  wire val;
  wire [7:0] data;
  wire [7:0] sum;
  
  prod prod_inst(
    .clk(clk),
    .rst_b(rst_b),
    .val(val),
    .data(data)
    );
    
  cons cons_inst(
  .clk(clk),
    .rst_b(rst_b),
    .val(val),
    .data(data),
    .sum(sum)
  );
  
  initial begin
    clk = 0;
    forever #5 clk=~clk;
  end
  
  initial begin
    rst_b=0;
    #25 rst_b=1;
     #1000;

   end
 endmodule
    
    
    
    
    
  
