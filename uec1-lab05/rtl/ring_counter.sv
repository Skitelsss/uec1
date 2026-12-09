/* Copyright (C) 2025  AGH University of Krakow */

module ring_counter #(
    parameter logic HOT_BIT = 1'b1,
    parameter int SIZE = 4
) (
    output logic [SIZE-1:0] value,
    input logic clk,
    input logic rst_n,
    input logic enabled
);


/* Local variables and signals */

logic [SIZE-1:0] value_nxt;


/* Module internal logic */

always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        value <= {{HOT_BIT}, {(SIZE-1){~HOT_BIT}}};
    end else begin
        value <= value_nxt;
    end
end

always_comb begin
    if (enabled) begin
        value_nxt = {value[0], value[SIZE-1:1]};
    end else begin
        value_nxt = value;
    end
end

endmodule