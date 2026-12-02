module fuel_pump_control (
    input clk,
    input rst,
    input brake_switch,
    input hidden_switch,
    input ignition_switch,
    output logic pump_enable
);
    logic [1:0] state, next_state;
    logic pump_enable_condn;
    assign pump_enable_condn = brake_switch & hidden_switch;
    always_comb begin
        case (state)
            2'b00: begin
                if (ignition_switch) next_state = 2'b01;
                else next_state = 2'b00;
            end
            2'b01: begin
                if (pump_enable_condn) next_state = 2'b11;
                else next_state = 2'b01;
            end
            2'b11: begin
                if (ignition_switch) next_state = 2'b11;
                else next_state = 2'b00;
            end
            default: next_state = 2'b00;
        endcase
    end
    always_ff @ (posedge clk) begin
        if (rst) begin 
            state <= 2'b00;
            next_state <= 2'b00;
            pump_enable <= 1'b0;
        end
        else begin
            if (state == 2'b11) pump_enable <= 1'b1;
            else pump_enable <= 1'b0;
            state <= next_state;
        end
    end

endmodule