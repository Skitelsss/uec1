/* Copyright (C) 2026  AGH University of Krakow */

module sseg_mux (
    output logic [3:0] digit_selected,
    input logic [3:0] digit0,
    input logic [3:0] digit1,
    input logic [3:0] digit2,
    input logic [3:0] digit3,
    input logic [3:0] sel
);


/* Module internal logic */

always_comb begin
    case (sel)
        4'b1110: digit_selected = digit0;
        4'b1101: digit_selected = digit1;
        4'b1011: digit_selected = digit2;
        4'b0111: digit_selected = digit3;
        default: digit_selected = 4'b0000;
    endcase
end

endmodule
