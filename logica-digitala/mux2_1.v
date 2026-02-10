module mux2_1(
		input [1:0]in,
		input sel, 
		output out);
assign out=(in[0] & ~sel )|(in[1] & sel);

endmodule
