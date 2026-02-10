module tb_regfl_4x8;
reg clk, rst_b, wr_e;
reg [7:0] wr_data;
reg [1:0] wr_addr, rd_addr;
wire [7:0] rd_data;


regfl_4x8 dut (
.clk(clk), .rst_b(rst_b),
.wr_data(wr_data), .wr_addr(wr_addr), .wr_e(wr_e),
.rd_data(rd_data), .rd_addr(rd_addr)
);


initial begin
clk = 0;
forever #50 clk = ~clk;
end

initial begin

rst_b = 1;
wr_e = 0;
wr_addr = 2'h0;
wr_data = 8'ha2;
rd_addr = 2'h3;

#10 rst_b = 0; 
#5 rst_b = 1;


#85; wr_addr = 2'h2; wr_data = 8'h8e; wr_e = 1;
#100; wr_addr = 2'h1; wr_data = 8'h98;
#100; wr_addr = 2'h3; wr_data = 8'h55;
#100; wr_addr = 2'h0; wr_data = 8'h20;
#100; wr_addr = 2'h1; wr_data = 8'hff;
#100; wr_addr = 2'h2; wr_data = 8'hc7;
#100; wr_addr = 2'h3; wr_data = 8'hb5;
#100; wr_addr = 2'h0; wr_data = 8'h91;


#100; wr_e = 0;

rd_addr = 2'h2; #100;
rd_addr = 2'h0; #100;
rd_addr = 2'h1; #100;
rd_addr = 2'h3; #100;
rd_addr = 2'h0; #100;
rd_addr = 2'h2; #100;
rd_addr = 2'h3; #100;


end




endmodule




