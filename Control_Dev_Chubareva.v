`timescale 1ns / 1ps
module Control_Dev_Chubareva(output reg [2:0] MI); 
    reg clk = 0, reset, x;
    reg [1:0] state, next_state;
    parameter a1=2'b00, a2=2'b01, a3=2'b10;

    always #5 clk = ~clk; 

    initial begin 
        reset = 1; x = 0;
        #12 reset = 0;
        #25 x = 1; 
        #20 x = 0;
        #30 $finish;
    end

    always @(posedge clk or posedge reset) begin
        if (reset) state <= a1;
        else state <= next_state;
    end

    always @(*) begin
        case(state)
            a1: begin MI = 3'b010; next_state = a2; end
            a2: begin MI = 3'b100; next_state = a3; end
            a3: begin MI = 3'b011; next_state = x ? a2 : a1; end
            default: begin MI = 3'b000; next_state = a1; end
        endcase
    end
endmodule