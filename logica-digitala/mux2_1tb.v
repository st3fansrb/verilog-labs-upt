module mux2_1tb(
		output reg [1:0]in,
		output reg sel,
		output out);
		
mux2_1 UUT(.in(in),.sel(sel),.out(out));

initial begin
	in=2'b00,sel=0;#10
	in=2'b00,sel=1;#10
	in=2'b01,sel=0;#10
	in=2'b01,sel=1;#10
	in=2'b10,sel=0;#10
	in=2'b10,sel=1;#10
	in=2'b11,sel=0;#10
	in=2'b11,sel=1;
	
end
endmodule
