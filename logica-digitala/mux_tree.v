module mux_tree(
	input [7:0]in,
	input [2:0]sel,
	output out);

wire [1:0]out_1, out_2, out_3;

mux2_1 mux01(.in(in[1:0]),.sel(sel[0]),.out(out_1[0]));
mux2_1 mux02(.in(in[3:2]),.sel(sel[0]),.out(out_1[1]));
mux2_1 mux03(.in(in[5:4]),.sel(sel[0]),.out(out_2[0]));
mux2_1 mux04(.in(in[7:6]),.sel(sel[0]),.out(out_2[1]));
mux2_1 mux11(.in(out_1),.sel(sel[1]),.out(out_3[0]));
mux2_1 mux12(.in(out_2),.sel(sel[1]),.out(out_3[1]));
mux2_1 mux21(.in(out_3),.sel(sel[2]),.out(out));
endmodule
