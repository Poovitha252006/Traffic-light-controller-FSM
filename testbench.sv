`timescale 1ns/1ps

module testbench;

    reg clk;
    reg reset;

    wire Q1, Q0;
    wire red, yellow, green;

    traffic_light_fsm DUT (
        .clk(clk),
        .reset(reset),
        .Q1(Q1),
        .Q0(Q0),
        .red(red),
        .yellow(yellow),
        .green(green)
    );

    // Clock generation
    always #5 clk = ~clk;

    // VCD waveform generation
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);
    end

    // FSM simulation
    initial begin
        clk = 0;
        reset = 1;

        #12 reset = 0;

        // Observe all 3 states
        repeat (6) begin
            @(posedge clk);
            #1;
        end

        #10;
        $finish;
    end

endmodule
