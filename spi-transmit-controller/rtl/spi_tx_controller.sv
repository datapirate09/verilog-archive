module spi_tx_controller(input sclk, input rst, input start, input [3:0] bytes, input [7:0] data_in, 
    output logic transfer_complete, output logic byte_req, output logic chip_select, 
    output logic serial_out_bit);

    logic byte_req_next, load_next;
    logic ctr1_start, ctr1_en, ctr2_start, ctr2_en;
    logic load, shift, byte_done, bytes_complete;

    spi_bit_counter sbc1(
        .sclk(sclk),
        .rst(rst),
        .ctr_start(ctr1_start),
        .ctr_en(ctr1_en),
        .ctr_threshold_1(byte_req_next),
        .ctr_threshold_2(load_next)
    );

    spi_byte_counter sbc2(
        .sclk(sclk),
        .rst(rst),
        .ctr_start(ctr2_start),
        .ctr_en(ctr2_en),
        .bytes(bytes),
        .byte_done(byte_done),
        .ctr_elapsed(bytes_complete)
    );

    spi_tx_fsm fsm(
        .sclk(sclk),
        .rst(rst),
        .bytes_complete(bytes_complete),
        .start(start),
        .byte_req_next(byte_req_next),
        .load_next(load_next),
        .byte_req(byte_req),
        .chip_select(chip_select),
        .ctr1_start(ctr1_start),
        .ctr1_en(ctr1_en),
        .ctr2_start(ctr2_start),
        .ctr2_en(ctr2_en),
        .load(load),
        .shift(shift),
        .byte_done(byte_done),
        .transfer_complete(transfer_complete)
    );

    tx_shift_reg shift_reg(
        .sclk(sclk),
        .rst(rst),
        .data_in(data_in),
        .load(load),
        .shift(shift),
        .serial_out_bit(serial_out_bit)
    );
endmodule
