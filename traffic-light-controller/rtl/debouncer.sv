module debouncer(input clk, input rst, input in, output logic debounced_output);
    logic [31:0] count_match_value;
    logic old_val;

    always_ff @ (posedge clk) begin
        if (rst) begin
            count_match_value <= 32'd5;
            // count_match_value <= 32'd10000;
            old_val <= 1'b0;
            debounced_output <= 1'b0;
        end
        else begin
            if (count_match_value == 0) begin
                count_match_value <= 32'd5;
                // count_match_value <= 32'd10000;
                debounced_output <= old_val;      
            end
            else begin
                if (old_val == in) begin
                    count_match_value <= count_match_value - 1'b1;
                end
                else begin
                    count_match_value <= 32'd5;
                    // count_match_value <= 32'd10000;
                    old_val <= in;
                end
            end
        end
    end
endmodule