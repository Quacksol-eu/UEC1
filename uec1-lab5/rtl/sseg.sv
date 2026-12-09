/* Copyright (C) 2025  AGH University of Krakow */

module sseg #(
    
    ) (
    input logic clk,
    input logic rst_n,
    input logic enabled,
    input logic [3:0] digit0,
    input logic [3:0] digit1,
    input logic [3:0] digit2,
    input logic [3:0] digit3,
    output logic [7:0] sseg_ca,
    output logic [3:0] sseg_an
);

assign sseg_ca[0] = 1'b1;


endmodule