module fac_tb(
	output reg a,output reg b,output reg c_in,
	output sum,output c_out);
fac UUT(.a(a),.b(b),.c_in(c_in),.c_out(c_out),.sum(sum));
initial begin
	a=0;b=0;c_in=0;#10
	a=0;b=0;c_in=1;#10
	a=0;b=1;c_in=0;#10
	a=1;b=0;c_in=0;#10
	a=0;b=1;c_in=1;#10
	a=1;b=0;c_in=1;#10
	a=1;b=1;c_in=0;#10
	a=1;b=1;c_in=1;
end
endmodule	
