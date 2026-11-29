
`timescale 1ns / 1ps

module lock_fsm_tb;

    logic clk;
    logic rst;
    logic btn0;
    logic btn1;
    logic [4:0] code;
    logic unlock;

    lock_fsm dut(
        .clk(clk),
        .rst(rst),
        .btn0(btn0),
        .btn1(btn1),
        .code(code),
        .unlock(unlock)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 0;
        btn0 = 0;
        btn1 = 0;
        code = 5'b11010;

        // Reset
        #10;
        rst = 1;
        #10;
        rst = 0;

        // CASE 1: Correct combination 01011
        #10; btn0 = 1; #10; btn0 = 0;
        #10; btn1 = 1; #10; btn1 = 0;
        #10; btn0 = 1; #10; btn0 = 0;
        #10; btn1 = 1; #10; btn1 = 0;
        #10; btn1 = 1; #10; btn1 = 0;

        #10;
        if (unlock)
            $display("CASE 1 PASSED: Correct code unlocked!");
        else
            $display("CASE 1 FAILED");

        // Reset before next attempt
        #10; rst = 1;
        #10; rst = 0;

        // CASE 2: Incorrect combination 01111
        #10; btn0 = 0; btn1 = 1; #10; btn1 = 0;

        #10;
        if (!unlock)
            $display("CASE 2 PASSED: Incorrect code rejected!");
        else
            $display("CASE 2 FAILED");

        #20;
        $finish;
    end

endmodule

