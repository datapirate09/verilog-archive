module spi_byte_counter(input sclk, input rst, input ctr_start, input ctr_en, 
    input [3:0] bytes, input byte_done, output logic ctr_elapsed);

    logic [3:0] total_bytes;

    assign ctr_elapsed = (total_bytes == 4'd1) && ctr_en && byte_done;

    always_ff @ (negedge sclk) begin
        if (rst) begin
            total_bytes <= bytes;
        end
        else begin
            if (ctr_start) total_bytes <= bytes;
            else if (ctr_en && byte_done) total_bytes <= total_bytes - 1'b1;
        end
    end

endmodule
