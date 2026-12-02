module anti_theft_fsm (
    input clk,
    input rst,
    input ignition_switch,
    input driver_door,
    input passenger_door,
    input timer_expired,
    output logic [1:0] interval,
    output logic timer_start,
    output logic status_indicator,
    output logic siren
);

    logic [2:0] state, next_state;
    logic transition_condition_one;
    logic transition_condition_two;
    logic [31:0] led_period_count = 32'd25000000; 
    assign transition_condition_one = driver_door ^ passenger_door;
    assign transition_condition_two = ~(driver_door | passenger_door);
    
    always_comb begin
        interval = 2'b00;
        timer_start = 1'b0;
        case (state)
            3'b000: begin
                siren = 1'b0;
                if (transition_condition_one) begin
                    next_state = 3'b001;
                    if (driver_door) interval = 2'b01;
                    else interval = 2'b10;
                    timer_start = 1'b1;
                end
                else if (ignition_switch) next_state = 3'b100;
                else next_state = 3'b000;
            end

            3'b001: begin
                siren = 1'b0;
                if (timer_expired) next_state = 3'b010;
                else if (ignition_switch) next_state = 3'b100;
                else next_state = 3'b001;
            end

            3'b010: begin
                siren = 1'b1;
                if (transition_condition_two) begin
                    interval = 2'b11;
                    timer_start = 1'b1;
                    next_state = 3'b011;
                end
                else if (ignition_switch) next_state = 3'b100;
                else next_state = 3'b010;
            end

            3'b011: begin
                siren = 1'b1;
                if (transition_condition_one) next_state = 3'b010;
                else if (timer_expired) next_state = 3'b000;
                else if (ignition_switch) next_state = 3'b100;
                else next_state = 3'b011;
            end

            3'b100: begin
                siren = 1'b0;
                if (~ignition_switch & (driver_door | passenger_door)) next_state = 3'b101;
                else next_state = 3'b100;
            end

            3'b101: begin
                siren = 1'b0;
                if (~(driver_door | passenger_door)) begin
                    interval = 2'b00;
                    timer_start = 1'b1;
                    next_state = 3'b110;
                end
                else next_state = 3'b101;
            end
            
            3'b110: begin
                siren = 1'b0;
                if (timer_expired) next_state = 3'b000;
                else next_state = 3'b110;
            end

            default: begin
                siren = 1'b0;
                next_state = 3'b000;
                timer_start = 1'b0;
                interval = 2'b00;
            end
        endcase
    end

    always_ff @ (posedge clk) begin
        if (rst) begin 
            state <= 3'b000;
        end
        else begin
            state <= next_state;
        end
    end

    always_ff @(posedge clk) begin
        if (rst) begin
            status_indicator <= 1'b0;
            led_period_count <= 32'd25000000;
        end
        else begin
            case (state)
                3'b000: begin
                    if (led_period_count == 32'd0) begin
                        status_indicator <= ~status_indicator;
                        led_period_count <= 32'd25000000;
                    end
                    else begin
                        led_period_count <= led_period_count - 1'b1;
                    end
                end

                3'b001, 3'b010, 3'b011: begin
                    status_indicator <= 1'b1;
                    led_period_count <= 32'd25000000;
                end

                3'b100, 3'b101, 3'b110: begin
                    status_indicator <= 1'b0;
                    led_period_count <= 32'd25000000;
                end

                default: begin
                    status_indicator <= 1'b0;
                    led_period_count <= 32'd25000000;
                end
            endcase
        end
    end
endmodule