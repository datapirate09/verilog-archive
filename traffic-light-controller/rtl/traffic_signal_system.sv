module traffic_signal_system(input clk, input rst, input walk_req,
    input reprogram, input [1:0] time_param_sel, input [3:0] time_value,
    output logic [6:0] led_out);

    logic walk_req_debounced, reprogram_debounced;
    logic walk_req_reset;
    logic walk_req_out;
    logic [1:0] interval;
    logic [3:0] time_value_out;
    logic seconds_pulse;
    logic start_timer, timer_expired;
    all_inputs_debouncer a1(.clk(clk), .rst(rst), .walk_req(walk_req),
        .reprogram(reprogram), .walk_req_debounced(walk_req_debounced), .reprogram_debounced(reprogram_debounced));
    walk_register w1(.clk(clk), .rst(rst), .walk_req(walk_req_debounced), 
        .walk_req_reset(walk_req_reset), .req_out(walk_req_out));
    timer_parameter_selector t1(.clk(clk), .rst(rst), .selector(time_param_sel), 
        .reprogram(reprogram_debounced), .interval(interval), .set_time_value(time_value),
        .time_value(time_value_out));
    time_seconds_generator t2(.clk(clk), .rst(rst), .seconds_pulse(seconds_pulse));
    timer t3(.clk(clk), .rst(rst), .seconds_value(seconds_pulse), .time_value(time_value_out),
        .start_timer(start_timer), .timer_expired(timer_expired));
    traffic_signal_fsm t_fsm(.clk(clk), .rst(rst), .walk_req(walk_req_out), 
        .timer_expired(timer_expired), .walk_req_rst(walk_req_reset), .interval(interval), 
        .start_timer(start_timer), .led_out(led_out));

endmodule