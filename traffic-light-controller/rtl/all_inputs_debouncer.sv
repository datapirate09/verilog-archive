module all_inputs_debouncer(input clk, input rst, input walk_req,
    input reprogram, output logic walk_req_debounced,
    output logic reprogram_debounced);

    logic [1:0] raw_inputs;
    logic [1:0] debounced_outputs;

    assign raw_inputs[0] = walk_req;
    assign raw_inputs[1] = reprogram;

    assign walk_req_debounced = debounced_outputs[0];
    assign reprogram_debounced = debounced_outputs[1];

    genvar i;
    generate
        for (i=0; i<2; i++) begin : all_inputs_deb
            debouncer d(.clk(clk), .rst(rst), .in(raw_inputs[i]), .debounced_output(debounced_outputs[i]));
        end
    endgenerate

endmodule