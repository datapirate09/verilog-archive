module time_seconds_generator (
    input clk,
    input rst,
    output logic seconds_pulse
);

    logic [31:0] counter;
    always_ff @ (posedge clk) begin
        if (rst) begin
            counter <= 32'd0;
            seconds_pulse <= 1'b0;
        end else begin
            if (counter == 32'd5) begin
            // if (counter == 32'd26999999) begin
                counter <= 32'd0;
                seconds_pulse <= 1'b1;
            end else begin
                counter <= counter + 1;
                seconds_pulse <= 1'b0;
            end
        end
    end

endmodule