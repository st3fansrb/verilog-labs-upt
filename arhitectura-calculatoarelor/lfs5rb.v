module lfs5rb(
  input clk,
  input rst_b,
  output [4:0]q);
  
wire[4:0]d;

assign d[0]=q[4];
assign d[1]=q[0];
assign d[2]=q[1]^q[4];
assign d[3]=q[2];
assign d[4]=q[3];

genvar i;
generate
  for(i=0;i<=4;i=i+1)begin
    d_ff d_ff_i(.clk(clk),.set_b(rst_b),.rst_b(1'b1),.d(d[i]),.q(q[i]));
  end
  endgenerate
  endmodule