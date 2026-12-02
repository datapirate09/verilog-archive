
`timescale 1ns/1ps

module anti_theft_system_tb;

    logic clk;
    logic rst;
    logic brake_switch;
    logic hidden_switch;
    logic ignition_switch;
    logic driver_door;
    logic passenger_door;
    logic reprogram;
    logic [1:0] time_param;
    logic [3:0] time_val;

    logic fuel_pump_enable;
    logic status_indicator;
    logic siren;

    anti_theft_system dut (
        .clk(clk),
        .rst(rst),
        .brake_switch(brake_switch),
        .hidden_switch(hidden_switch),
        .ignition_switch(ignition_switch),
        .driver_door(driver_door),
        .passenger_door(passenger_door),
        .reprogram(reprogram),
        .time_param(time_param),
        .time_val(time_val),
        .fuel_pump_enable(fuel_pump_enable),
        .status_indicator(status_indicator),
        .siren(siren)
    );

    // 100 MHz clock
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        brake_switch = 0;
        hidden_switch = 0;
        ignition_switch = 0;
        driver_door = 0;
        passenger_door = 0;
        reprogram = 0;
        time_param = 2'b00;
        time_val = 4'b0000;
        repeat (30) @(posedge clk);
        rst = 0;
        repeat (200) @(posedge clk);
        driver_door = 1;
        repeat (250) @(posedge clk);
        driver_door = 0;
        repeat (200) @(posedge clk);
        ignition_switch = 1;
        repeat (50) @(posedge clk);
        ignition_switch = 0;
        repeat (50) @(posedge clk);
        driver_door = 1;
        passenger_door = 1;
        repeat (50) @(posedge clk);
        driver_door = 0;
        passenger_door = 0;
        repeat (100) @(posedge clk);
        $finish;

    end

endmodule
