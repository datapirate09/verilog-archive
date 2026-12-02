

`timescale 1ns/1ps

module timer_tb;

    logic clk;
    logic rst;
    logic start_timer;
    logic [3:0] countdown_value;
    logic expired;

    timer dut (
        .clk(clk),
        .rst(rst),
        .start_timer(start_timer),
        .countdown_value(countdown_value),
        .expired(expired)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        start_timer = 0;
        countdown_value = 0;

        // Reset
        repeat(2) @(posedge clk);
        @(negedge clk);
        rst = 0;

        // Case 1: Zero-second countdown
        countdown_value = 0;
        start_timer = 1;
        @(negedge clk);
        start_timer = 0;

        repeat(2) @(posedge clk);
        $display("Case 1: Zero countdown, expired = %b", expired);

        // Reset
        @(negedge clk);
        rst = 1;
        @(negedge clk);
        rst = 0;

        // Case 2: Normal countdown from 3
        countdown_value = 3;
        start_timer = 1;
        @(negedge clk);
        start_timer = 0;

        repeat(35) @(posedge clk);
        $display("Case 2: Countdown from 3, expired = %b", expired);

                // Reset
        @(negedge clk);
        rst = 1;
        @(negedge clk);
        rst = 0;

        // Case 3: Restart during an active countdown
        countdown_value = 3;
        start_timer = 1;
        @(negedge clk);
        start_timer = 0;

        // Let the countdown run for 1 second
        repeat(12) @(posedge clk);

        // Restart with a new value of 2 seconds
        @(negedge clk);
        countdown_value = 2;
        start_timer = 1;
        @(negedge clk);
        start_timer = 0;

        // Wait for the restarted countdown to expire
        repeat(25) @(posedge clk);
        @(negedge clk);
        $display("Case 3: Restart countdown, expired = %b", expired);

        $finish;
    end

endmodule
