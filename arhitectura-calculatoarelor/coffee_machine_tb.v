module coffee_machine_tb;
 
    reg        clk;
    reg        rst_b;
    reg        credit5;
    reg        credit10;
    reg        sel;
    wire       cafea;
    wire       ceai;
    wire       ci;
 
    coffee_machine uut (
        .clk(clk),
        .rst_b(rst_b),
        .credit5(credit5),
        .credit10(credit10),
        .sel(sel),
        .cafea(cafea),
        .ceai(ceai),
        .ci(ci)
    );
 
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
 
    initial begin
       
 
        rst_b    = 0;
        credit5  = 0;
        credit10 = 0;
        sel      = 0;
 
        #15 rst_b = 1;
        #10;
 
        @(posedge clk) credit5 = 1;
        @(posedge clk) credit5 = 0;
        #10;
 
        @(posedge clk) credit5 = 1;
        @(posedge clk) credit5 = 0;
        #10;
 
        @(posedge clk) credit5 = 1;
        @(posedge clk) credit5 = 0;
        #20;
 
        sel = 1;
        @(posedge clk) credit5 = 1;
        @(posedge clk) credit5 = 0;
        #10;
 
        @(posedge clk) credit10 = 1;
        @(posedge clk) credit10 = 0;
        #20;
 
        sel = 0;
        @(posedge clk) credit10 = 1;
        @(posedge clk) credit10 = 0;
        #10;
 
        @(posedge clk) credit5 = 1;
        @(posedge clk) credit5 = 0;
        #20;
 
        sel = 1;
        @(posedge clk) credit10 = 1;
        @(posedge clk) credit10 = 0;
        #10;
 
        @(posedge clk) credit10 = 1;
        @(posedge clk) credit10 = 0;
 

    end
 
  
 
endmodule