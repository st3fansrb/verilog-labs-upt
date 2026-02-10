module mux_treetb(
	output reg [7:0]in,
	output reg [2:0]sel,
	output out);
	
mux_tree UUT(.in(in),.sel(sel),.out(out));

initial begin
	in=8'b11010011; sel=3'b101; #10

end 
endmodule
	
