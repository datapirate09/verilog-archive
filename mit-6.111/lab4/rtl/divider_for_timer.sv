module divider_for_timer(input start_timer, input clk, input rst, output logic one_hz_enable);
    logic [31:0] cycle_counter;
    always_ff @ (posedge clk) begin
        if (rst | start_timer) begin
            cycle_counter <= 32'b0;
            one_hz_enable <= 1'b0;
        end
        else begin
            cycle_counter <= cycle_counter + 1;
            //if (cycle_counter == 24999999) begin
            if (cycle_counter == 9) begin
                one_hz_enable <= 1'b1;
                cycle_counter <= 0;
            end
            else one_hz_enable <= 1'b0;
        end
    end
endmodule