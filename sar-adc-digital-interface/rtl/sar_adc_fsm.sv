module sar_adc_fsm(input clk, input rst, input comp_out, input start_conv, 
    output logic [3:0] dac_code, output logic [3:0] digital_out, output logic conv_complete,
    output logic busy);
    // assuming comp out is 0 when dac_code > analog input and 1 otherwise
    logic [1:0] state, next_state;
    logic [1:0] index;

    always_comb begin
        next_state = 2'b00; // Default state
        conv_complete = 1'b0;
        busy = 1'b0;
        digital_out = 4'b0000; // Default output
        case (state)
            2'b00: begin
                conv_complete = 1'b0;
                busy = 1'b0;
                if (start_conv) begin
                    next_state = 2'b01;
                end
            end
            2'b01: begin // unconditionally move to next
                conv_complete = 1'b0;
                busy = 1'b1;
                next_state = 2'b10; 
            end

            2'b10: begin
                conv_complete = 1'b0;
                busy = 1'b1;
                if (index == 2'd0) begin
                    next_state = 2'b11; // Move to final state after last bit
                end else begin
                    next_state = 2'b01; // Move to trial phase for next bit
                end
            end

            2'b11: begin
                digital_out = dac_code; // Output the final DAC code
                conv_complete = 1'b1;
                busy = 1'b0;
                next_state = 2'b00;
            end
        endcase
    end

    always_ff @(posedge clk) begin
        if (rst) begin
            state <= 2'b00;
            index <= 2'd3;
            dac_code <= 4'b0000; // Assuming 4-bit DAC code starts at mid-scale
        end else begin
            state <= next_state;
            if (state == 2'b00) begin
                index <= 2'd3; // Reset index for new conversion
                dac_code <= 4'b0000; // Reset DAC code for new conversion
            end
            else if (state == 2'b01) begin
                dac_code[index] <= 1'b1; // trial phase
            end
            else if (state == 2'b10) begin
                if (~comp_out) begin
                    dac_code[index] <= 1'b0; // clear the bit if comp_out is 0
                end
                index <= index - 1'b1; // move to next bit
            end
            else index <= 2'd3; // reset index for next conversion
        end
    end

endmodule

module sar_adc_fsm_fsm_d_seperate(input clk, input rst, input comp_out, input start_conv, 
    output logic [3:0] dac_code, output logic [3:0] digital_out, output logic conv_complete,
    output logic busy);
    // assuming comp out is 0 when dac_code > analog input and 1 otherwise
    logic [1:0] state, next_state;
    logic [1:0] index;
    logic set_cur_bit;
    logic clear_cur_bit;
    logic dec_index;

    always_comb begin
        next_state = 2'b00;
        conv_complete = 1'b0;
        busy = 1'b0;
        digital_out = 4'b0000; // Default output
        set_cur_bit = 1'b0;
        clear_cur_bit = 1'b0;
        dec_index = 1'b0;
        case (state)

            2'b00: begin
                conv_complete = 1'b0;
                busy = 1'b0;
                if (start_conv) begin
                    next_state = 2'b01;
                end
            end

            2'b01: begin
                set_cur_bit = 1'b1;
                conv_complete = 1'b0;
                busy = 1'b1;
                next_state = 2'b10;
            end

            2'b10: begin
                if (~comp_out) begin
                    clear_cur_bit = 1'b1;
                end
                busy = 1'b1;
                dec_index = 1'b1;
                if (index == 2'd0) begin
                    next_state = 2'b11;
                end else begin
                    next_state = 2'b01;
                end 
            end

            2'b11: begin
                digital_out = dac_code; // Output the final DAC code
                conv_complete = 1'b1;
                busy = 1'b0;
                next_state = 2'b00;
            end
        endcase
    end

    always_ff @(posedge clk) begin
        if (rst) begin
            state <= 2'b00;
        end else begin
            state <= next_state;
        end
    end

    always_ff @(posedge clk) begin
        if (rst | state == 2'b00) begin
            index <= 2'd3;
            dac_code <= 4'b0000; // Reset DAC code for new conversion
        end else begin
            if (set_cur_bit) begin
                dac_code[index] <= 1'b1; // trial phase
            end 
            if (clear_cur_bit) begin
                dac_code[index] <= 1'b0; // clear the bit if comp_out is 0
            end
            if (index > 2'd0 && dec_index) begin
                index <= index - 1'b1; // move to next bit
            end
        end
    end

endmodule