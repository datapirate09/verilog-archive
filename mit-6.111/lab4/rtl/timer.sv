module timer(input clk, input rst, input start_timer, input [3:0] countdown_value, output logic expired);
    logic one_hz_enable; 
    logic [3:0] timer_count;
    logic timer_running;
    always_ff @ (posedge clk) begin
        if (rst) begin
            timer_count <= 4'd0;
            expired <= 1'b0;
            timer_running <= 1'b0;
        end
        else if (start_timer) begin
            timer_count <= countdown_value;
            expired <= 1'b0;
            timer_running <= 1'b1;
        end
        else if (timer_running) begin
            if (one_hz_enable) begin
                timer_count <= timer_count - 1;
            end
            else if (timer_count == 4'd0) begin
                expired <= 1'b1;
                timer_running <= 1'b0;
            end
        end
        else begin
            expired <= 1'b0;
        end
    end
    divider_for_timer d_timer(.start_timer(start_timer), .clk(clk), .rst(rst), .one_hz_enable(one_hz_enable));

endmodule
