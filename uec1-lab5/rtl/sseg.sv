/* Copyright (C) 2025  AGH University of Krakow */

module sseg #(
    parameter logic HOT_BIT = 1'b0
) (
    input logic clk,
    input logic rst_n,
    input logic enabled,
    input logic [3:0] digit0,
    input logic [3:0] digit1,
    input logic [3:0] digit2,
    input logic [3:0] digit3,
    output logic [6:0] sseg_ca,
    output logic [3:0] sseg_an
);

localparam int SIZE = 4;

logic [SIZE-1:0] sseg_an_nxt;
logic [3:0] digit_selected;

ring_counter #(
    .SIZE(SIZE),
    .HOT_BIT(HOT_BIT)
) u_ring_counter (
    .clk,
    .rst_n,
    .enabled,
    .value(sseg_an_nxt)
);

sseg_mux #(
    .HOT_BIT(HOT_BIT)
) u_sseg_mux (
    .input0(digit0),
    .input1(digit1),
    .input2(digit2),
    .input3(digit3),
    .sel(sseg_an_nxt),
    .input_selected(digit_selected)
);

hex2sseg u_hex2sseg (
    .hex(digit_selected),
    .sseg(sseg_ca)
);

assign sseg_an = sseg_an_nxt;

endmodule