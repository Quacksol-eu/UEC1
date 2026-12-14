module top_basys3 (
    input  wire [15:0] sw,
    input  wire        clk,
    input  wire        btnC,
    output wire [6:0]  seg,
    output wire [3:0]  an
);

    wire rst_n;
    
    assign rst_n = ~btnC;

    top U_top (
        .digit0  (sw[3:0]),
        .digit1  (sw[7:4]),
        .digit2  (sw[11:8]),
        .digit3  (sw[15:12]),
        .clk   (clk),
        .rst_n (rst_n),
        .sseg_an(an),
        .sseg_ca(seg)
    );

endmodule
