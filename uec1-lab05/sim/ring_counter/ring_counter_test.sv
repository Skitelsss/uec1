/* Copyright (C) 2025  AGH University of Krakow */

module ring_counter_test;

    localparam int SIZE = 4;
    
    logic clk;
    logic rst_n;
    logic enabled;
    logic [SIZE-1:0] value_hot1;
    logic [SIZE-1:0] value_hot0;
    
    
    /* Submodules placement */
    
    ring_counter #(
        .SIZE(SIZE),
        .HOT_BIT(1'b1)
    ) dut_hot1 (
        .clk,
        .rst_n,
        .value(value_hot1),
        .enabled
    );
    
    ring_counter #(
        .SIZE(SIZE),
        .HOT_BIT(1'b0)
    ) dut_hot0 (
        .clk,
        .rst_n,
        .value(value_hot0),
        .enabled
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
        @(negedge clk);
    
        rst_n = 1'b0;
        @(negedge clk);
    
        rst_n = 1'b1;
        repeat (6) @(negedge clk);
    
        enabled = 1'b1;
        repeat (6) @(negedge clk);
    
        enabled = 1'b0;
        repeat (6) @(negedge clk);
    
        enabled = 1'b1;
        repeat (6) @(negedge clk);
    
        $finish;
    end
    
    endmodule