module reg8(
  input clk,
  input rst_b,
  input ld,
  input [7:0] d,
  output reg [7:0] q
);

always @(posedge clk or negedge rst_b) begin
  if (!rst_b)
    q <= 8'h00;
  else if (ld)
    q <= d;
end

endmodule
