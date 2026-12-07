`timescale 1ns / 1ps

module pwm_generator #(
    parameter int unsigned PWM_RES = 4
) (
    input  logic               clk,
    input  logic               rst_n,      // Active-low synchronous reset
    input  logic [PWM_RES-1:0] duty_cycle, // 0 to (2**PWM_RES)-1
    output logic               pwm_out
);

    logic [PWM_RES-1:0] period_cnt_q, period_cnt_d;
    logic               pwm_d;

    // Sequential period counter and registered PWM output
    always_ff @(posedge clk) begin
        if (!rst_n) begin
            period_cnt_q <= '0;
            pwm_out      <= 1'b0;
        end else begin
            period_cnt_q <= period_cnt_d;
            pwm_out      <= pwm_d;
        end
    end

    // Combinational next-count and duty comparator (zero latches)
    always_comb begin
        period_cnt_d = period_cnt_q + PWM_RES'(1);
        pwm_d        = (duty_cycle == '0) ? 1'b0 : (period_cnt_q < duty_cycle);
    end

endmodule