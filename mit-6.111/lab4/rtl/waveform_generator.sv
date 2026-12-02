module waveform_generator(input clk, input rst, input start_siren, output logic siren_sound);
    // parameter logic [31:0] ticks_count_freq [3:0] = '{
    //     32'd28408,  // 440 Hz
    //     32'd22726,  // 550 Hz
    //     32'd18938,  // 660 Hz
    //     32'd14204   // 880 Hz
    // };
    // below used to test
    parameter logic [31:0] ticks_count_freq [3:0] = '{
        32'd5,  
        32'd10,  
        32'd15,  
        32'd20   
    };
    logic [31:0] ticks_count;
    logic [3:0] count;
    logic [1:0] index;
    logic freq_count_elapsed;
    always_ff @ (posedge clk) begin
        if (rst | ~start_siren) begin
            index <= 2'b00;
            count <= 4'b0;
            siren_sound <= 1'b0;
            ticks_count <= 32'b0;
            freq_count_elapsed <= 1'b0; 
        end
        else if (start_siren) begin
            if (freq_count_elapsed) begin
                // here change freq by modifying index
                count <= 4'd0;
                ticks_count <= 32'b0;
                freq_count_elapsed <= 1'b0;
                if (index == 2'b11) index <= 2'b00;
                else index <= index + 1'b1;
            end
            else begin
                if (ticks_count == ticks_count_freq[index]) begin
                    ticks_count <= 32'b0;
                    siren_sound <= ~siren_sound;
                    if (count == 4'd9) begin
                        freq_count_elapsed <= 1'b1;
                    end
                    else count <= count + 1'b1;
                end
                else ticks_count <= ticks_count + 1;
            end
        end
    end

endmodule