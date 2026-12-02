module pulse_detector(input clk, input rst, input in, output logic out);
    logic old;
    always @ (posedge clk) begin
        if (rst) begin
            old <= 1'b0;
            out <= 1'b0;
        end
        else begin
            old <= in;
            if (old == 1'b0 & in == 1'b1) begin
                out <= 1'b1;
            end
            else out <= 1'b0;
        end
    end
endmodule