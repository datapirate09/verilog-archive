module sar_adc_tb;

    logic clk;
    logic rst;
    logic start_conv;
    logic comp_out;
    logic [3:0] dac_code;
    logic [3:0] digital_out;
    logic conv_complete;
    logic busy;

    sar_adc_fsm dut(.clk(clk),
                    .rst(rst),
                    .start_conv(start_conv),
                    .comp_out(comp_out),
                    .dac_code(dac_code),
                    .digital_out(digital_out),
                    .conv_complete(conv_complete),
                    .busy(busy));
    
    always #5 clk = ~clk;

    initial begin
        rst = 1'b1;
        clk = 1'b1;
        start_conv = 1'b0;
        comp_out = 1'b0;
        #20;

        rst = 1'b0;
        #10;
        start_conv = 1'b1; // Start conversion
        #10;
        comp_out = 1'b1; // Simulate comparator output
        #20;
        start_conv = 1'b0; // Clear start conversion signal
        comp_out = 1'b0; // Simulate comparator output
        #40;
        comp_out = 1'b1; // Simulate comparator output
        #60;
        $finish;

    end

endmodule