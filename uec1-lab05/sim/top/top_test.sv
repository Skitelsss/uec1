/* Copyright (C) 2026  AGH University of Krakow */

module top_test;


/* Local variables and signals */

logic clk, rst_n;
logic [3:0] digit0, digit1, digit2, digit3;
logic [3:0] sseg_an;
logic [6:0] sseg_ca;


/* Submodules placement */

top dut (
    .clk,
    .rst_n,
    .sseg_an,
    .sseg_ca,
    .digit0,
    .digit1,
    .digit2,
    .digit3
);

defparam dut.u_counter.MAX_COUNT = 10;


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
    digit0 = 4'hA;
    digit1 = 4'hB;
    digit2 = 4'hC;
    digit3 = 4'hD;
    @(negedge clk);

    rst_n = 1'b0;
    @(negedge clk);

    rst_n = 1'b1;

    /* 4 cyfry * 11 taktow = 44 takty na pelny obieg */
    repeat (50) @(negedge clk);

    $finish;
end

endmodule
