module lock_fsm(input clk, input rst, input btn0, input btn1, input [4:0] code, output logic unlock);
    logic [2:0] index, index_next;
    logic [1:0] state, next_state;
    logic code_condition;
    logic incorrect_code;
    logic input_valid;
    assign input_valid = btn0 ^ btn1;
    assign code_condition = (input_valid) & ((index < 3'd5) && ((btn0 & code[index] == 1'b0) | (btn1 & code[index] == 1'b1)));
    assign incorrect_code = (input_valid) & ((index < 3'd5) && ((btn0 & code[index] == 1'b1) | (btn1 & code[index] == 1'b0)));
    always_comb begin
        next_state = state;
        index_next = index;
        case (state)
            2'b00: if (code_condition) begin
                        next_state = 2'b01;
                        index_next = index + 1;
                    end
                    else if (incorrect_code) next_state = 2'b11;
                    
            2'b01: if (code_condition) begin
                        index_next = index + 1;
                        if (index == 3'd4) next_state = 2'b11;
                        else next_state = 2'b01;
                    end
                    else if (incorrect_code) next_state = 2'b11;
            2'b11: next_state = 2'b11;
        endcase
    end
    assign unlock = (index == 3'd5);
    always_ff @ (posedge clk) begin
        if (rst) begin
            state <= 2'b00;
            index <= 3'b00;
        end
        else begin
            state <= next_state;
            index <= index_next;
        end
    end 
endmodule
