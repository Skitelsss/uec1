/* Copyright (C) 2025  AGH University of Krakow */

module counters_test;

    localparam int WIDTH = 4;
    localparam int MAX_COUNT_INNER = 5;
    localparam int MAX_COUNT_OUTER = 3;
    
    
    /* Local variables and signals */
    
    logic clk, rst_n;
    logic enabled;
    logic overflow;
    logic [WIDTH-1:0] value_inner;
    logic [WIDTH-1:0] value_outer;
    
    
    /* Submodules placement */
    
    counters #(
        .MAX_COUNT_INNER(MAX_COUNT_INNER),
        .WIDTH_INNER(WIDTH),
        .MAX_COUNT_OUTER(MAX_COUNT_OUTER),
        .WIDTH_OUTER(WIDTH)
    ) dut (
        .clk,
        .rst_n,
        .overflow,
        .value_inner,
        .value_outer,
        .enabled
    );
    
    
    /* Tasks and functions definitions */
    
    task automatic reset();
        for (int i = 0; i < 2; ++i) begin
            @(negedge clk);
            rst_n = i[0];
        end
    endtask
    
    task automatic test_disabled_counters();
        enabled = 1'b0;
    
        reset();
    
        for (int outer = 0; outer <= MAX_COUNT_OUTER; ++outer) begin
            for (int inner = 0; inner <= MAX_COUNT_INNER; ++inner) begin
                assert (value_inner == '0) else begin
                    $error("value_inner: exp: %1d, rcv: %1d", 0, value_inner);
                end
                assert (value_outer == '0) else begin
                    $error("value_outer: exp: %1d, rcv: %1d", 0, value_outer);
                end
                assert (overflow == 1'b0) else begin
                    $error("overflow: exp: 0, rcv: %1b", overflow);
                end
                @(negedge clk);
            end
        end
    endtask
    
    task automatic test_enabled_counters();
        enabled = 1'b1;
    
        reset();
    
        for (int outer = 0; outer <= MAX_COUNT_OUTER; ++outer) begin
            for (int inner = 0; inner <= MAX_COUNT_INNER; ++inner) begin
                assert (value_inner == WIDTH'(inner)) else begin
                    $error("value_inner: exp: %1d, rcv: %1d", inner, value_inner);
                end
                assert (value_outer == WIDTH'(outer)) else begin
                    $error("value_outer: exp: %1d, rcv: %1d", outer, value_outer);
                end
                assert (overflow == ((outer == MAX_COUNT_OUTER) && (inner == MAX_COUNT_INNER))) else begin
                    $error("overflow: exp: %1b, rcv: %1b",
                        ((outer == MAX_COUNT_OUTER) && (inner == MAX_COUNT_INNER)), overflow);
                end
                @(negedge clk);
            end
        end
    endtask
    
    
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
    
        test_disabled_counters();
        test_enabled_counters();
    
        $finish;
    end
    
    endmodule