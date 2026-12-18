module spi_tx_fsm(input sclk, input rst, input bytes_complete, input start, input byte_req_next, input load_next, 
    output logic byte_req, output logic chip_select, output logic ctr1_start, 
    output logic ctr1_en, output logic ctr2_start, output logic ctr2_en, output logic load,
    output logic shift, output logic byte_done, output logic transfer_complete);

    logic [2:0] state, next_state;
    parameter IDLE = 3'b000;
    parameter FIRST_BYTE_REQ = 3'b001;
    parameter LOAD = 3'b011;
    parameter TRANSMIT = 3'b111;

    always_comb begin
        next_state = state;
        byte_req = 1'b0;
        chip_select = 1'b1;
        ctr1_start = 1'b0;
        ctr1_en = 1'b0;
        ctr2_start = 1'b0;
        ctr2_en = 1'b0;
        load = 1'b0;
        shift = 1'b0;
        byte_done = load_next;

        case(state)
            IDLE: if (start) next_state = FIRST_BYTE_REQ;

            FIRST_BYTE_REQ: begin
                byte_req = 1'b1;
                next_state = LOAD;
                chip_select = 1'b1;
            end

            LOAD: begin
                load = 1'b1;
                next_state = TRANSMIT;
                chip_select = 1'b1;
                ctr1_start = 1'b1;
                ctr1_en = 1'b1;
                ctr2_start = 1'b1;
                ctr2_en = 1'b1;
            end

            TRANSMIT: begin
                ctr1_en = 1'b1;
                ctr2_en = 1'b1;
                chip_select = 1'b0;
                if (bytes_complete) begin
                    next_state = IDLE;
                end
                else if (byte_req_next) begin
                    byte_req = 1'b1;
                end
                else if (load_next) begin
                    load = 1'b1;
                    ctr1_start = 1'b1;
                end
                else shift = 1'b1;
            end

            default: next_state = IDLE;
        endcase
    end

    always_ff @ (negedge sclk) begin
        if (rst) begin
            state <= IDLE;
            transfer_complete = 1'b0;
        end
        else begin
            if (state == TRANSMIT) begin
                if (bytes_complete) transfer_complete = 1'b1;
            end 
            state <= next_state;
        end
    end

endmodule
