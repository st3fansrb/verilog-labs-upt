module rca_tb(
         output reg [3:0]a, output reg [3:0]b, output reg c_in,
         output [3:0]sum, output c_out);


rca UUT(.a(a),.b(b),.c_in(c_in),.sum(sum),.c_out(c_out));

initial begin
	a=4'b0011;b=4'b0010;c_in=0;#20
	a=4'b0101;b=4'b0001;c_in=0;

end
endmodule
