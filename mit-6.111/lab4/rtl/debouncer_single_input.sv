module debouncer_single_input (input in, input clk, input rst, output logic out);
    parameter stable_constant = 249999;
    logic [31:0] count;
    logic counter_en;
    logic old_val;
    always @ (posedge clk) begin
        if (rst) begin
            old_val <= 1'b0;
            out <= 1'b0;
            count <= 32'b0;
            counter_en = 1'b0;
        end
        else begin
            if (count == stable_constant) begin
                out <= old_val;
                count <= 32'b0;
                counter_en = 1'b0;
            end
            else begin
                old_val <= in;
                if (old_val == in && counter_en) begin
                    count <= count + 1'b1;
                end
                else if (old_val != in) begin
                    count <= 32'b0;
                    counter_en = 1'b1;
                end
            end
        end
    end
endmodule