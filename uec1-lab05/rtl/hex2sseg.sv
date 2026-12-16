/* Copyright (C) 2026  AGH University of Krakow */

module hex2sseg (
    output logic [6:0] sseg,
    input logic [3:0] hex
);


/* Module internal logic */

always_comb begin
    case (hex)
        4'h0: sseg = 7'b100_0000;
        4'h1: sseg = 7'b111_1001;
        4'h2: sseg = 7'b010_0100;
        4'h3: sseg = 7'b011_0000;
        4'h4: sseg = 7'b001_1001;
        4'h5: sseg = 7'b001_0010;
        4'h6: sseg = 7'b000_0010;
        4'h7: sseg = 7'b111_1000;
        4'h8: sseg = 7'b000_0000;
        4'h9: sseg = 7'b001_0000;
        4'hA: sseg = 7'b000_1000;
        4'hB: sseg = 7'b000_0011;
        4'hC: sseg = 7'b100_0110;
        4'hD: sseg = 7'b010_0001;
        4'hE: sseg = 7'b000_0110;
        4'hF: sseg = 7'b000_1110;
        default: sseg = 7'b111_1111;
    endcase
end

endmodule
