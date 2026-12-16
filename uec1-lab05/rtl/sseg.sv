/* Copyright (C) 2026  AGH University of Krakow */

module sseg (
    input logic clk,
    input logic rst_n,
    output logic [3:0] sseg_an,
    output logic [6:0] sseg_ca,
    input logic enabled,
    input logic [3:0] digit0,
    input logic [3:0] digit1,
    input logic [3:0] digit2,
    input logic [3:0] digit3
);


/* Local variables and signals */

logic [3:0] digit_selected;


/* Submodules placement */

ring_counter #(
    .SIZE(4),
    .HOT_BIT(1'b0)
) u_ring_counter (
    .clk,
    .rst_n,
    .value(sseg_an),
    .enabled
);

sseg_mux u_sseg_mux (
    .digit_selected,
    .digit0,
    .digit1,
    .digit2,
    .digit3,
    .sel(sseg_an)
);

hex2sseg u_hex2sseg (
    .sseg(sseg_ca),
    .hex(digit_selected)
);

endmodule
