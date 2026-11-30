/* Copyright (C) 2025  AGH University of Krakow */

module fsm_test;


/* Local variables and signals */

localparam logic [4:0] MAX_COUNT = 5'd12;
localparam logic [7:0] DONE_LENGTH = 8'd40;

logic clk, rst_n;

logic trigger, done;

logic led;

logic ena;


/* Submodules placement */

fsm #(
    .MAX_COUNT(MAX_COUNT),
    .DONE_LENGTH(DONE_LENGTH)
) dut (
    .clk,
    .rst_n,
    .done,
    .trigger,
    .led,
    .ena
);


/* Tasks and functions definitions */

task reset();
    for (int i = 0; i < 2; ++i) begin
        @(negedge clk);
        rst_n = i[0];
    end
endtask

task test_non_triggered_fsm();
    for (int i = 0; i < 15; ++i) begin
        assert (!done) else begin
            $error("done: exp: %b, rcv: %b", 1'b0, done);
        end
        @(negedge clk);
    end
endtask

task test_triggered_fsm();
    @(negedge clk);
    trigger = 1'b1;

    fork
        begin
            @(negedge clk);
            trigger = 1'b0;
        end
        begin
            for (int i = 0; i < MAX_COUNT; ++i) begin
                @(negedge clk);
                assert (!done) else begin
                    $error("done: exp: %b, rcv: %b", 1'b0, done);
                end
            end

            for (int i = 0; i < (DONE_LENGTH); i++) begin
                @(negedge clk);
                assert (done) else begin
                    $error("done: exp: %b, rcv: %b", 1'b1, done);
                end
            end

        end
    join
endtask


/* Clock generation */

initial begin
    clk = 1'b0;

    forever begin
        clk = #5ns ~clk;
    end
end


/* Test */

initial begin
    trigger = 1'b0;
    ena = 1'b0;

    reset();

    test_non_triggered_fsm();
    test_triggered_fsm();

    reset();

    ena = 1'b1;
    test_non_triggered_fsm();
    test_triggered_fsm();

    @(negedge clk);
    @(negedge clk);
    @(negedge clk);
    @(negedge clk);
    @(negedge clk);

    $finish();
end

endmodule
