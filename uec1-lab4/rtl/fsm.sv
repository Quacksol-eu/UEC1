/* Copyright (C) 2025 AGH University of Krakow */

module fsm #(
    parameter logic [4:0] MAX_COUNT = 5'd12,
    parameter logic [7:0] DONE_LENGTH = 8'd40
) (
    input logic clk,
    input logic rst_n,
    output logic done,
    input logic trigger,
    output logic led,
    input ena
);


/* User defined types and constants */

typedef enum logic [1:0] {
    IDLE,
    ACTIVE,
    DONE
} state_t;


/* Local variables and signals */

state_t state, state_nxt;
logic [7:0] counter, counter_nxt;


/* Module internal logic */

/* State Sequencer Logic */
always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        state <= IDLE;
        counter <= '0;
    end else begin
        state <= state_nxt;
        counter <= counter_nxt;
    end
end

/* Next State Decode Logic */
always_comb begin
    state_nxt = state;
    counter_nxt = counter;

    case (state)
        IDLE: begin
            if (trigger) begin
                state_nxt = ACTIVE;
            end
        end
        ACTIVE: begin
            if (counter == MAX_COUNT) begin
                state_nxt = DONE;
                counter_nxt = '0;
            end else begin
                counter_nxt = counter + 1;
            end
        end
        DONE: begin
            if (counter == (DONE_LENGTH)) begin
                state_nxt = IDLE;
                counter_nxt = '0;
            end else begin
                counter_nxt = counter + 1;
            end
        end
    endcase
end

/* Output Decode Logic */
always_comb begin
    done = 1'b0;
    led = 1'b0;
    case (state)
        IDLE: ;
        ACTIVE: ;
        DONE: begin
            if ((counter > 8) & (counter < 13)) begin
                done = 1'b1;
            end
            if (ena & counter[2]) begin
                led = 1'b1;
            end
        end
    endcase
end

endmodule
