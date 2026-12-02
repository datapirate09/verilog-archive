module anti_theft_system(input clk, input rst, input brake_switch, input hidden_switch,
    input ignition_switch, input driver_door, input passenger_door, input reprogram,
    input [1:0] time_param, input [3:0] time_val, output logic fuel_pump_enable, 
    output logic status_indicator, output logic siren);

    logic brake_switch_debounced, hidden_switch_debounced, ignition_switch_debounced;
    logic driver_door_debounced, passenger_door_debounced, reprogram_debounced;
    logic timer_expired;
    logic [1:0] interval;
    logic [3:0] time_value;
    logic timer_start;
    logic siren_fsm;


    debouncer d1(.clk(clk), .rst(rst), .brake_switch(brake_switch), .hidden_switch(hidden_switch),
        .ignition_switch(ignition_switch), .driver_door(driver_door), .passenger_door(passenger_door),
        .reprogram(reprogram), .brake(brake_switch_debounced), .hidden(hidden_switch_debounced),
        .ignition(ignition_switch_debounced), .driver_door_out(driver_door_debounced),
        .passenger_door_out(passenger_door_debounced), .reprogram_out(reprogram_debounced));
    
    fuel_pump_control f1(.clk(clk), .rst(rst), .brake_switch(brake_switch_debounced),
        .hidden_switch(hidden_switch_debounced), .ignition_switch(ignition_switch_debounced),
        .pump_enable(fuel_pump_enable));
    
    timer_parameters t1(.clk(clk), .rst(rst), .sel(time_param), .time_value(time_val),
        .interval(interval), .reprogram(reprogram_debounced), .value(time_value));
    
    timer t2(.clk(clk), .rst(rst), .start_timer(timer_start), .countdown_value(time_value),
        .expired(timer_expired));
    
    anti_theft_fsm a1(.clk(clk), .rst(rst), .ignition_switch(ignition_switch_debounced),
        .driver_door(driver_door_debounced), .passenger_door(passenger_door_debounced), .timer_expired(timer_expired),
        .interval(interval), .timer_start(timer_start), .status_indicator(status_indicator), .siren(siren_fsm));
    
    waveform_generator w1(.clk(clk), .rst(rst), .start_siren(siren_fsm), .siren_sound(siren));

endmodule
