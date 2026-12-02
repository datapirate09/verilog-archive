module timer_parameters(input clk, input rst, input [1:0] sel, 
    input [3:0] time_value, input [1:0] interval, input reprogram, output logic [3:0] value);

    logic [3:0] all_time_values[3:0];
    always @ (posedge clk) begin
        if (rst) begin
            all_time_values[0] <= 4'b0110;
            all_time_values[1] <= 4'b1000;
            all_time_values[2] <= 4'b1111;
            all_time_values[3] <= 4'b1010;
            value <= 4'b0110;
        end
        else if (reprogram) begin
            all_time_values[sel] <=  time_value;
        end
        else begin
            value <= all_time_values[interval];
        end
    end
endmodule
