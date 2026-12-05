module timer_parameter_selector (
    input clk,
    input rst,
    input [1:0] selector,
    input reprogram,
    input [1:0] interval,
    input [3:0] set_time_value,
    output logic [3:0] time_value
);
    logic [3:0] intervals [2:0];
    always_ff @(posedge clk) begin
        if (rst) begin
            intervals[0] <= 4'd0;
            intervals[1] <= 4'd0;
            intervals[2] <= 4'd0;
        end
        else begin
            if (reprogram) begin
                intervals[selector] <= set_time_value;
            end
        end
    end

    always_comb begin
        time_value = intervals[interval];
    end

endmodule