module walk_register(input clk, input rst, input walk_req,
    input walk_req_reset, output logic req_out);

    always_ff @ (posedge clk) begin
        if (rst) begin
            req_out <= 1'b0;
        end
        else begin
            if (walk_req) req_out <= 1'b1;
            else if (walk_req_reset) req_out <= 1'b0;
        end
    end

endmodule