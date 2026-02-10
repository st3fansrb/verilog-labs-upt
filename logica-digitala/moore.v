`define S0 3'b000
`define S1 3'b001
`define S2 3'b010
`define S3 3'b011	
`define S4 3'b100

module moore(
	input clk,rst,x,
	output [2:0]current_state,
	output reg y,
	
);
reg[2:0]state_reg,state_next;
assign current_state=state_reg;

always @(posedge clk or posedge rst)begin
	if(rst)
		state_reg<=`S0;
	else
		state_reg<=state_next;
end
always@(state_reg,x)begin
state_next=state_reg;
y=0;
case(state_reg)
	`S0:begin
		if(x==0)
		state_next=`S1;
	end
	`S1:begin
		if(x==1)
		state_next=`S2;
		else
		state_next=`S1;
	end
	`S2:begin
		if(x==1)
		state_next=`S3;
		else
		state_next=`S1;
	end
	`S3:begin
		if(x==0)
		state_next=`S4;
		else
		state_next=`S0;
	end
	`S4:begin
		y=1;
		if(x==0)
		state_next=`S1;
		else
		state_next=`S2;
	end
	default:state_next=`S0;
	endcase
end
endmodule
