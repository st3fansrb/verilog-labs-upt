module prod(
  input clk,
  input rst_b,
  output reg val,
  output reg [7:0] data
);

reg [3:0] counter;

always @(posedge clk or negedge rst_b) begin
  if (!rst_b) begin
    counter <= 0;
    val <= 0;
    data <= 8'h00;
  end else begin
    counter <= counter + 1;
    
    // Toggle val every 4 clock cycles
    val <= (counter[1:0] == 2'b00);
    
    // Generate incrementing data pattern
    if (val)
      data <= data + 8'h05;
  end
end

endmodule
