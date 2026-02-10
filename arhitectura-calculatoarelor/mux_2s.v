module mux_2s #(parameter w = 4) (
input [w-1:0] d0,
input [w-1:0] d1,
input [w-1:0] d2,
input [w-1:0] d3,
input [1:0] s,
output [w-1:0] o
);

assign o = (s == 2'b00) ? d0 :
           (s == 2'b01) ? d1 :
           (s == 2'b10) ? d2 :
                          d3;

endmodule
