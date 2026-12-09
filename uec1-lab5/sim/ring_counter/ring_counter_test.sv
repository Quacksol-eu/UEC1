/* Copyright (C) 2025  AGH University of Krakow */

module ring_counter_test;


/* Local variables and signals */

logic clk, rst_n;

logic [3:0] value;
logic enabled;


/* Submodules placement */

ring_counter dut (
    .clk,
    .rst_n,
    .enabled,
    .value
);



initial begin
    clk = 1'b0;

    forever begin
        clk = #5ns ~clk;
    end
end


/* Test */

initial begin
    rst_n = 1'b0;
    enabled = 1'b1;

    

    repeat (2) @(posedge clk);
    rst_n = 1'b1;
 
    repeat (30) @(posedge clk);
    enabled = 1'b0;

    $finish;
end

endmodule
