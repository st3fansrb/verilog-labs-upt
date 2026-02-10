module coffee_machine (
    input  wire clk,
    input  wire rst_b,
    input  wire credit5,
    input  wire credit10,
    input  wire sel,
    output reg  cafea,
    output reg  ceai,
    output reg  ci
);
 
    localparam [2:0] IDLE  = 3'b000,
                      CREDIT_5   = 3'b001,
                     CREDIT_10  = 3'b010,
                     CREDIT_15  = 3'b011,
                     DISPENSE   = 3'b100;
 
    reg [2:0] current_state, next_state;
 
    always @(posedge clk or negedge rst_b) begin
        if (!rst_b)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end
 
    always @(*) begin
        next_state = current_state;
 
        case (current_state)
            IDLE: begin
                if (credit5)
                    next_state = CREDIT_5;
                else if (credit10)
                    next_state = CREDIT_10;
            end
 
            CREDIT_5: begin
                if (credit5)
                    next_state = CREDIT_10;
                else if (credit10)
                    next_state = CREDIT_15;
            end
 
            CREDIT_10: begin
                if (credit5)
                    next_state = CREDIT_15;
                else if (credit10)
                    next_state = CREDIT_15;
            end
 
            CREDIT_15: begin
                next_state = DISPENSE;
            end
 
            DISPENSE: begin
                next_state = IDLE;
            end
 
            default: next_state = IDLE;
        endcase
    end
 
    always @(posedge clk or negedge rst_b) begin
        if (!rst_b) begin
            cafea <= 1'b0;
            ceai  <= 1'b0;
            ci    <= 1'b1;
        end
        else begin
            case (current_state)
                CREDIT_15: begin
                    cafea <= 1'b0;
                    ceai  <= 1'b0;
                    ci    <= 1'b0;
                end
 
                DISPENSE: begin
                    ci <= 1'b0;
                    if (sel == 1'b0) begin
                        cafea <= 1'b1;
                        ceai  <= 1'b0;
                    end
                    else begin
                        cafea <= 1'b0;
                        ceai  <= 1'b1;
                    end
                end
 
                default: begin
                    cafea <= 1'b0;
                    ceai  <= 1'b0;
                    ci    <= 1'b1;
                end
            endcase
        end
    end
 
endmodule