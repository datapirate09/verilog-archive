module traffic_signal_fsm(input clk, input rst, input walk_req, 
    input timer_expired, output logic walk_req_rst,
    output logic [1:0] interval, output logic start_timer,
    output logic [6:0] led_out);

    logic [3:0] state, next_state;
    logic time_count;
    always_comb begin
        next_state = 4'b0000;
        interval = 2'b00;
        start_timer = 1'b0;
        led_out = 7'b0000000;
        walk_req_rst = 1'b0;
        case (state)
            4'b0000: begin
                interval = 2'b00;
                start_timer = 1'b1;
                next_state = 4'b0001;
                led_out = 7'b0011000;
            end
            4'b0001: begin
                start_timer = 1'b0;
                interval = 2'b00;
                led_out = 7'b0011000;
                if (timer_expired) begin
                    if (time_count == 1'b0) next_state = 4'b0010;
                    else next_state = 4'b0000;
                end
                else next_state = 4'b0001;
            end
            4'b0010: begin
                interval = 2'b10;
                start_timer = 1'b1;
                next_state = 4'b0011;
                led_out = 7'b0101000;
            end
            4'b0011: begin
                interval = 2'b10;
                start_timer = 1'b0;
                led_out = 7'b0101000;
                if (timer_expired) begin
                    if (walk_req) next_state = 4'b1000;
                    else next_state = 4'b0100; 
                end
                else next_state = 4'b0011;
            end
            4'b0100: begin
                interval = 2'b00;
                start_timer = 1'b1;
                led_out = 7'b1000010;
                next_state = 4'b0101; 
            end
            4'b0101: begin
                interval = 2'b00;
                start_timer = 1'b0;
                led_out = 7'b1000010;
                if (timer_expired) next_state = 4'b0110;
                else next_state = 4'b0101;
            end
            4'b0110: begin
                interval = 2'b10;
                start_timer = 1'b1;
                led_out = 7'b1000100;
                next_state = 4'b0111; 
            end
            4'b0111: begin
                interval = 2'b10;
                start_timer = 1'b0;
                led_out = 7'b1000100;
                if (timer_expired) next_state = 4'b0000;
                else next_state = 4'b0111;
            end
            4'b1000: begin
                interval = 2'b01;
                start_timer = 1'b1;
                led_out = 7'b1001001;
                next_state = 4'b1001;
            end
            4'b1001: begin
                interval = 2'b01;
                start_timer = 1'b0;
                led_out = 7'b1001001;
                walk_req_rst = 1'b1;
                if (timer_expired) next_state = 4'b0100;
                else next_state = 4'b1001;
            end
            default: begin
                next_state = 4'b0000;
                interval = 2'b00;
                start_timer = 1'b0;
                led_out = 7'b0000000;
                walk_req_rst = 1'b0;
            end 
        endcase
    end

    always_ff @ (posedge clk) begin
        if (rst) begin
            state <= 4'b0000;
            time_count <= 1'b1;
        end
        else begin
            state <= next_state;
            if (state == 4'b0001 && timer_expired == 1'b1) begin
                time_count <= time_count - 1'b1;
            end
        end
    end
endmodule
