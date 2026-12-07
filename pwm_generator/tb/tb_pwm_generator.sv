`timescale 1ns / 1ps

module tb_pwm_generator;

    localparam int unsigned PWM_RES     = 4;  // 16 clocks per PWM period (0..15)
    localparam int unsigned PERIOD_CLKS = 1 << PWM_RES;

    logic               clk;
    logic               rst_n;
    logic [PWM_RES-1:0] duty_cycle;
    logic               pwm_out;

    pwm_generator #(
        .PWM_RES (PWM_RES)
    ) dut (
        .clk        (clk),
        .rst_n      (rst_n),
        .duty_cycle (duty_cycle),
        .pwm_out    (pwm_out)
    );

    // 100 MHz clock => 10 ns period (5 ns half-period)
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    task automatic measure_one_period(
        input  logic [PWM_RES-1:0] target_duty,
        output int                 high_clks
    );
        int i;
        begin
            duty_cycle = target_duty;
            // Align to counter wrap (when period_cnt_q reaches max, next posedge is start of new period)
            wait (dut.period_cnt_q == {PWM_RES{1'b1}});
            @(posedge clk);

            high_clks = 0;
            // Because pwm_out is registered (1-cycle latency behind period_cnt_q), sample across 1 full period
            for (i = 0; i < PERIOD_CLKS; i++) begin
                @(posedge clk);
                #1;
                if (pwm_out === 1'b1) begin
                    high_clks++;
                end
            end
        end
    endtask

    int observed_high;

    initial begin
        rst_n      = 1'b0;
        duty_cycle = '0;

        repeat (3) @(posedge clk);
        #1;
        if (pwm_out !== 1'b0) begin
            $fatal(1, "FAIL: Expected pwm_out=0 during reset, got %b", pwm_out);
        end

        @(posedge clk);
        rst_n = 1'b1;

        // Test 0% duty (duty_cycle = 0 -> 0 high clocks out of 16)
        measure_one_period(4'd0, observed_high);
        if (observed_high !== 0) begin
            $fatal(1, "FAIL: duty=0 expected 0 high clks, got %0d", observed_high);
        end
        $display("INFO: duty=0/16 -> observed %0d/%0d high clocks", observed_high, PERIOD_CLKS);

        // Test 25% duty (duty_cycle = 4 -> 4 high clocks out of 16)
        measure_one_period(4'd4, observed_high);
        if (observed_high !== 4) begin
            $fatal(1, "FAIL: duty=4 expected 4 high clks, got %0d", observed_high);
        end
        $display("INFO: duty=4/16 -> observed %0d/%0d high clocks", observed_high, PERIOD_CLKS);

        // Test 50% duty (duty_cycle = 8 -> 8 high clocks out of 16)
        measure_one_period(4'd8, observed_high);
        if (observed_high !== 8) begin
            $fatal(1, "FAIL: duty=8 expected 8 high clks, got %0d", observed_high);
        end
        $display("INFO: duty=8/16 -> observed %0d/%0d high clocks", observed_high, PERIOD_CLKS);

        // Test 75% duty (duty_cycle = 12 -> 12 high clocks out of 16)
        measure_one_period(4'd12, observed_high);
        if (observed_high !== 12) begin
            $fatal(1, "FAIL: duty=12 expected 12 high clks, got %0d", observed_high);
        end
        $display("INFO: duty=12/16 -> observed %0d/%0d high clocks", observed_high, PERIOD_CLKS);

        $display("PASS: All PWM duty-cycle checks passed at t=%0t ns", $time);
        $finish;
    end

endmodule