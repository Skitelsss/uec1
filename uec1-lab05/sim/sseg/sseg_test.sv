/* Copyright (C) 2026  AGH University of Krakow */

module sseg_test;


/* Local variables and signals */

logic clk, rst_n;
logic enabled;
logic [3:0] digit0, digit1, digit2, digit3;
logic [3:0] sseg_an;
logic [6:0] sseg_ca;


/* Submodules placement */

sseg dut (
    .clk,
    .rst_n,
    .sseg_an,
    .sseg_ca,
    .enabled,
    .digit0,
    .digit1,
    .digit2,
    .digit3
);


/* Clock generation */

initial begin
    clk = 1'b0;

    forever begin
        clk = #5ns ~clk;
    end
end


/* Test */

initial begin
    rst_n = 1'b1;
    enabled = 1'b0;
    digit0 = 4'h0;
    digit1 = 4'h1;
    digit2 = 4'h2;
    digit3 = 4'h3;
    @(negedge clk);

    rst_n = 1'b0;
    @(negedge clk);

    rst_n = 1'b1;
    enabled = 1'b1;

    /* Cyfry 0, 1, 2, 3 */
    repeat (4) @(negedge clk);

    /* Cyfry 4, 5, 6, 7 */
    digit0 = 4'h4;
    digit1 = 4'h5;
    digit2 = 4'h6;
    digit3 = 4'h7;
    repeat (4) @(negedge clk);

    /* Cyfry 8, 9, A, B */
    digit0 = 4'h8;
    digit1 = 4'h9;
    digit2 = 4'hA;
    digit3 = 4'hB;
    repeat (4) @(negedge clk);

    /* Cyfry C, D, E, F */
    digit0 = 4'hC;
    digit1 = 4'hD;
    digit2 = 4'hE;
    digit3 = 4'hF;
    repeat (4) @(negedge clk);

    $finish;
end

endmodule
