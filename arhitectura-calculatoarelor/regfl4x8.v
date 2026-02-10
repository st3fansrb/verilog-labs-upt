module regfl_4x8 (
input clk,
input rst_b,
input [7:0] wr_data,
input [1:0] wr_addr,
input wr_e,
output [7:0] rd_data,
input [1:0] rd_addr
);

wire [3:0] ld;
wire [7:0] q0, q1, q2, q3;

decoder2to4 dec(.sel(wr_addr),.en(wr_e),.y(ld));


reg8 reg0(.clk(clk), .rst_b(rst_b), .ld(ld[0]), .d(wr_data), .q(q0));
reg8 reg1(.clk(clk), .rst_b(rst_b), .ld(ld[1]), .d(wr_data), .q(q1));
reg8 reg2(.clk(clk), .rst_b(rst_b), .ld(ld[2]), .d(wr_data), .q(q2));
reg8 reg3(.clk(clk), .rst_b(rst_b), .ld(ld[3]), .d(wr_data), .q(q3));


mux2s mux(
.d0(q0), .d1(q1), .d2(q2), .d3(q3), .s(rd_addr), .o(rd_data)
);

endmodule
