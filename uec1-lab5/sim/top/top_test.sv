/* Copyright (C) 2025  AGH University of Krakow */

module top_test;

localparam int REFRESH_COUNT = 400_000;
localparam int FULL_REFRESH_CYCLES = 4 * REFRESH_COUNT + 1;

logic clk;
logic rst_n;
logic [3:0] digit0;
logic [3:0] digit1;
logic [3:0] digit2;
logic [3:0] digit3;
logic [6:0] sseg_ca;
logic [3:0] sseg_an;

top dut (
    .clk,
    .rst_n,
    .digit0,
    .digit1,
    .digit2,
    .digit3,
    .sseg_ca,
    .sseg_an
);

initial begin
    clk = 1'b0;
    forever #5ns clk = ~clk;
end

initial begin
    rst_n = 1'b0;
    digit0 = 4'h1;
    digit1 = 4'h4;
    digit2 = 4'hA;
    digit3 = 4'hE;

    repeat (2) @(negedge clk);
    rst_n = 1'b1;

    repeat (FULL_REFRESH_CYCLES) @(posedge clk);

    repeat (10) @(negedge clk);

    //finished

    $finish;
end

endmodule
