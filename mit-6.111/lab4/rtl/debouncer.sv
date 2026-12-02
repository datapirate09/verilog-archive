module debouncer(input clk, input rst, input brake_switch, input hidden_switch,
    input ignition_switch, input driver_door, input passenger_door, 
    input reprogram, output logic brake, output logic hidden, output logic ignition,
    output logic driver_door_out, output logic passenger_door_out, output logic reprogram_out);

    logic [5:0] raw_inputs;
    logic [5:0] clean_outputs;
    logic [5:0] pulsed_outputs;

    assign raw_inputs = {
        brake_switch,
        hidden_switch,
        ignition_switch,
        driver_door,
        passenger_door,
        reprogram
    };

    genvar i;
    generate
        for (i = 0; i < 6; i++) begin : debounce_gen
            debouncer_single_input db (
                .in(raw_inputs[i]),
                .clk(clk),
                .rst(rst),
                .out(clean_outputs[i])
            );
        end
    endgenerate

    assign reprogram_out = clean_outputs[5];
    assign brake = clean_outputs[4];
    assign hidden = clean_outputs[3];
    assign ignition = clean_outputs[2];
    assign driver_door_out = clean_outputs[1];
    assign passenger_door_out = clean_outputs[0];

endmodule