module tx_shift_reg(input sclk, input rst, input [7:0] data_in, input load, input shift, 
    output logic serial_out_bit);

    logic [7:0] data_val;
    assign serial_out_bit = data_val[0];
    always_ff @ (negedge sclk) begin
        if (rst) begin
            data_val <= 8'b11111111;
        end
        else begin
            if (load) begin
                data_val <= data_in;
            end
            else if (shift) begin
                data_val <= data_val >> 1'b1;
            end
        end
    end

endmodule