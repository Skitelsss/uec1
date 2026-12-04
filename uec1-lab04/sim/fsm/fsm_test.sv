/* Copyright (C) 2025  AGH University of Krakow */

module fsm_test;


/* Local variables and signals */

localparam int MAX_COUNT = 20;
localparam int DONE_COUNT = 5;
localparam int LED_DELAY = 12;
localparam int LED_BLINKING = 40;

logic clk, rst_n;
logic trigger, en, done, led;


/* Submodules placement */

fsm #(
    .MAX_COUNT(6'(MAX_COUNT)),
    .DONE_COUNT(6'(DONE_COUNT)),
    .LED_DELAY(6'(LED_DELAY)),
    .LED_BLINKING(6'(LED_BLINKING))
) dut (
    .clk,
    .rst_n,
    .done,
    .led,
    .trigger,
    .en
);


/* Tasks and functions definitions */

task automatic reset();
    for (int i = 0; i < 2; ++i) begin
        @(negedge clk);
        rst_n = i[0];
    end
endtask

task automatic test_non_triggered_fsm();
    for (int i = 0; i < 55; ++i) begin
        assert (!done && !led) else begin
            $error("idle: done=%b led=%b", done, led);
        end
        @(negedge clk);
    end
endtask

task automatic test_triggered_fsm(input logic enable_led);
    logic exp_done;
    logic exp_led;

    en = enable_led;
    @(negedge clk);
    trigger = 1'b1;

    fork
        begin
            @(negedge clk);
            trigger = 1'b0;
        end
        begin
            for (int i = 0; i < (LED_DELAY + LED_BLINKING); ++i) begin
                @(negedge clk);
                exp_done = (i >= MAX_COUNT) &&
                           (i < (MAX_COUNT + DONE_COUNT));
                exp_led = enable_led && (i >= LED_DELAY) && i[2];

                assert (done == exp_done) else begin
                    $error("c=%0d done=%b", i, done);
                end
                assert (led == exp_led) else begin
                    $error("c=%0d led=%b", i, led);
                end
            end

            @(negedge clk);
            assert (!done && !led) else begin
                $error("end: done=%b led=%b", done, led);
            end
        end
    join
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
    trigger = 1'b0;
    en = 1'b1;

    reset();

    test_non_triggered_fsm();
    test_triggered_fsm(1'b0);
    test_triggered_fsm(1'b1);

    @(negedge clk);
    trigger = 1'b1;
    @(negedge clk);
    trigger = 1'b0;
    repeat (14) @(negedge clk);
    #2ns en = 1'b0;
    repeat (40) @(negedge clk);

    $finish();
end

endmodule
