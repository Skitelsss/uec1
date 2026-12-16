/* Copyright (C) 2026  AGH University of Krakow */

module top (
    input logic clk,
    input logic rst_n,
    output logic [3:0] sseg_an,
    output logic [6:0] sseg_ca,
    input logic [3:0] digit0,
    input logic [3:0] digit1,
    input logic [3:0] digit2,
    input logic [3:0] digit3
);


/* Local variables and signals */

logic overflow;


/* Submodules placement */

counter #(
    .WIDTH(19),
    .MAX_COUNT(399_999)
) u_counter (
    .clk,
    .rst_n,
    .value(),
    .overflow,
    .enabled(1'b1)
);

sseg u_sseg (
    .clk,
    .rst_n,
    .sseg_an,
    .sseg_ca,
    .enabled(overflow),
    .digit0,
    .digit1,
    .digit2,
    .digit3
);

endmodule
