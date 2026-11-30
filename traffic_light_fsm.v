`timescale 1ns/1ps

module traffic_light_fsm (
    input  wire clk,
    input  wire reset,

    output reg Q1,
    output reg Q0,

    output wire red,
    output wire yellow,
    output wire green
);

    // Next-state logic from 3-state FSM
    wire D1;
    wire D0;

    assign D1 = (~Q1) & Q0;
    assign D0 = (~Q1) & (~Q0);

    // Two flip-flops
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            Q1 <= 1'b0;
            Q0 <= 1'b0;
        end
        else begin
            Q1 <= D1;
            Q0 <= D0;
        end
    end

    // LED output logic
    assign red    = (~Q1) & (~Q0);
    assign yellow = (~Q1) & Q0;
    assign green  = Q1 & (~Q0);

endmodule
