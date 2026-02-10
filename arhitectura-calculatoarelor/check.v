module check(
  input [4:0]i,
  output o
);
wire [4:0] aux;
assign aux=i+5'b00011;

assign o=(~aux[0])&(~aux[1]);
endmodule
  
