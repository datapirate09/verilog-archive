module traffic_signal_system_tb;

    logic clk;
    logic rst;
    logic walk_req;
    logic reprogram;
    logic [1:0] time_param_sel;
    logic [3:0] time_value;
    logic [6:0] led_out;

    traffic_signal_system t1(.clk(clk), .rst(rst), .walk_req(walk_req),
        .reprogram(reprogram), .time_param_sel(time_param_sel), .time_value(time_value),
        .led_out(led_out));
    
    always #5 clk = ~clk;
    
    initial begin
        clk = 1'b0;
        rst = 1'b1;
        walk_req = 1'b0;
        #20;
        rst = 1'b0;
        reprogram = 1'b1;
        time_param_sel = 2'b00;
        time_value = 4'b0110;
        repeat (10) @(posedge clk);
        reprogram = 1'b1;
        time_param_sel = 2'b01;
        time_value = 4'b0011;
        repeat (10) @(posedge clk);
        reprogram = 1'b1;
        time_param_sel = 2'b10;
        time_value = 4'b0010;
        repeat (10) @(posedge clk);
        reprogram = 1'b0;
        repeat (300) @ (posedge clk);
        walk_req = 1'b1;
        repeat (10) @(posedge clk);
        walk_req = 1'b0;
        repeat (300) @ (posedge clk);

        $finish;
    end

endmodule