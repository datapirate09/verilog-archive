module spi_bit_counter(input sclk, input rst, input ctr_start, input ctr_en,
    output logic ctr_threshold_1, output logic ctr_threshold_2);

    logic [3:0] total_bits;

    assign ctr_threshold_1 = (total_bits == 4'd2) && ctr_en;
    assign ctr_threshold_2 = (total_bits == 4'd1) && ctr_en;

    always_ff @ (negedge sclk) begin
        if (rst) begin
            total_bits <= 4'd8;
        end 
        else begin
            if (ctr_start) total_bits <= 4'd8;
            else if (ctr_en) total_bits <= total_bits - 1'b1;
        end
    end

endmodule
