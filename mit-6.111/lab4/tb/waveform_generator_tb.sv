module waveform_generator_tb;
    logic clk;
    logic rst;
    logic start_siren;
    logic siren_sound;

    waveform_generator w(.clk(clk), .rst(rst), .start_siren(start_siren), .siren_sound(siren_sound));

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        start_siren = 0;

        repeat(2) @(posedge clk);
        @(negedge clk);
        rst = 0;
        start_siren = 1;
        repeat(2000) @(posedge clk);

        start_siren = 0;
        repeat(20) @(posedge clk);

        $finish;        
    end
endmodule