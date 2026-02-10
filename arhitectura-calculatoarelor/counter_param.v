module counter #(parameter WIDTH = 8,parameter INIT = 8'h00)
(
input clk,
input rst_b,
input c_up,
input clr,
output reg [WIDTH-1:0] q
);

always @(posedge clk or negedge rst_b) begin
  if (!rst_b)
      q <= INIT;
  else if (clr)
      q <= INIT;
  else if (c_up)
      q <= q + 1;
end
endmodule
