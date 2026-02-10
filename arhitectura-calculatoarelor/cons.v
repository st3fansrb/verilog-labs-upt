module cons(input clk, input rst_b, input val, input [7:0]data, output reg[7:0]sum);
  
  reg [7:0]previous_data;
  always@(posedge clk or negedge rst_b)
  begin
    if(!rst_b) begin
      sum<=8'b0;
      previous_data<=8'b0;
    end
  else begin
    if(val)
      begin
        if(data>=previous_data)
          sum<=sum+data;
          previous_data<=data;
        end
    else 
      begin
        previous_data<=0;
        sum<=0;
      end
    end
end
endmodule
