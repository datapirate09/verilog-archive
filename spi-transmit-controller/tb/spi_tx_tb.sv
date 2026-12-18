module spi_tx_tb;

    logic sclk;
    logic rst;
    logic start;
    logic [3:0] bytes;
    logic [7:0] data_in;
    logic transfer_complete;
    logic byte_req;
    logic chip_select;
    logic serial_out_bit;

    spi_tx_controller stc(
        .sclk(sclk),
        .rst(rst),
        .start(start),
        .bytes(bytes),
        .data_in(data_in),
        .transfer_complete(transfer_complete),
        .byte_req(byte_req),
        .chip_select(chip_select),
        .serial_out_bit(serial_out_bit)
    );

    always #5 sclk = ~sclk;

    initial begin
        sclk = 1'b0;
        rst = 1'b1;
        start = 1'b0;
        bytes = 4'd3;
        data_in = 8'hA5;

        repeat (2) @(negedge sclk);
        rst = 1'b0;
        start = 1'b1;
        @(negedge sclk);
        start = 1'b0;

        repeat (8) @(negedge sclk);
        data_in = 8'h3C;

        repeat (8) @(negedge sclk);
        data_in = 8'hD7;

        repeat (12) @(negedge sclk);
        $finish;
    end

endmodule
