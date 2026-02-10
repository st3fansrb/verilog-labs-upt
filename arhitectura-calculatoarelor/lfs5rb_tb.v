module lfs5rb_tb;
  reg clk;
  reg rst_b;
  wire [4:0]q;
  
lfs5rb uut(.clk(clk),.rst_b(rst_b),.q(q));

initial begin
  clk=1'b0;
  rst_b=1'b1;
  forever #50 clk=~clk;
end
initial begin
  #80 rst_b=~rst_b;
  #15 rst_b=~rst_b;
end
endmodule
