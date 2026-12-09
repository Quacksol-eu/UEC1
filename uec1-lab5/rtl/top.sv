/* Copyright (C) 2025  AGH University of Krakow */

module top (
    input  logic clk,
    input  logic rst_n,
    input  logic [3:0] digit0,
    input  logic [3:0] digit1,
    input  logic [3:0] digit2,
    input  logic [3:0] digit3,
    output logic [6:0] sseg_ca,
    output logic [3:0] sseg_an
);

localparam int REFRESH_COUNT = 400_000;

logic [$clog2(REFRESH_COUNT)-1:0] counter_value;
logic overflow;

counter #(
    .MAX_COUNT(REFRESH_COUNT)
) u_counter (
    .clk,
    .rst_n,
    .enabled(1'b1),
    .value(counter_value),
    .overflow
);

sseg u_sseg (
    .clk,
    .rst_n,
    .enabled(overflow),
    .digit0,
    .digit1,
    .digit2,
    .digit3,
    .sseg_ca,
    .sseg_an
);

endmodule
