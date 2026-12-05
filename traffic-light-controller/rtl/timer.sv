module timer (
    input clk,
    input rst,
    input seconds_value,
    input [3:0] time_value,
    input start_timer,
    output logic timer_expired
);
    logic [3:0] timer_counter;
    always_ff @(posedge clk) begin
        if (rst) begin
            timer_expired <= 1'b0;
            timer_counter <= 4'd0;
        end
        else if (start_timer) begin
            timer_counter <= time_value;
            timer_expired <= 1'b0;
        end
        else begin
            if (seconds_value) begin
                if (timer_counter == 4'd0) begin
                    timer_expired <= 1'b1;
                end
                else begin
                    timer_counter <= timer_counter - 1;
                    timer_expired <= 1'b0;
                end
            end
        end
    end
endmodule