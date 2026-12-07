# Parameterized PWM Generator using SystemVerilog

A parameterized Pulse-Width Modulation (PWM) generator designed using SystemVerilog and verified through a self-checking testbench in AMD Vivado.

This mini-project focuses on clean RTL design, sequential and combinational logic separation, parameterized counter implementation, and functional verification of multiple PWM duty-cycle configurations.

## 1. Project Overview

Pulse-Width Modulation (PWM) is a technique used to control the average power delivered to a load by varying the proportion of time a digital signal remains HIGH during each period.

This project implements a configurable PWM generator using SystemVerilog. The PWM period is determined by a resolution parameter, while the duty cycle is controlled through a digital input.

The design was simulated and synthesized using AMD Vivado without requiring a physical FPGA board.

## 2. Design Specifications

| Parameter | Description |
|---|---|
| Design module | `pwm_generator` |
| HDL | SystemVerilog |
| Default resolution | `PWM_RES = 4` |
| Counter width | `PWM_RES` bits |
| PWM period | \(2^{PWM\_RES}\) clock cycles |
| Default period | 16 clock cycles |
| Reset | Synchronous, active-low |
| Verification | Self-checking SystemVerilog testbench |
| Development tool | AMD Vivado |

### Module Interface

| Signal | Direction | Description |
|---|---|---|
| `clk` | Input | System clock |
| `rst_n` | Input | Active-low synchronous reset |
| `duty_cycle` | Input | Digital duty-cycle control value |
| `pwm_out` | Output | Generated PWM signal |

**Parameter:**

- `PWM_RES`: Determines the counter width and PWM period. Its default value is 4, resulting in a 16-clock-cycle period.

## 3. RTL Architecture

The design follows a structured RTL implementation with separate sequential and combinational logic.

### Sequential Logic

An `always_ff @(posedge clk)` block maintains the registered counter and PWM state.

The reset is synchronous and active-low, meaning the reset is applied on the rising edge of the clock when `rst_n` is LOW.

### Combinational Logic

An `always_comb` block calculates the next counter value and PWM output.

The PWM output is generated using a comparison between the period counter and the programmed duty-cycle value.

The implementation also handles the zero-duty-cycle condition explicitly.

### Key Design Features

- Parameterized counter resolution.
- Configurable PWM duty cycle.
- Separate sequential and combinational logic.
- Explicit combinational assignments to avoid unintended latch inference.
- Synthesizable SystemVerilog RTL.

## 4. Functional Verification

A self-checking SystemVerilog testbench was developed to verify the PWM generator.

The testbench uses a 100 MHz clock with a 10 ns clock period.

For the default configuration (`PWM_RES = 4`), the PWM period is 16 clock cycles.

### Test Cases

| Duty-cycle input | Expected HIGH cycles | Expected duty cycle |
|---:|---:|---:|
| 0 / 16 | 0 | 0% |
| 4 / 16 | 4 | 25% |
| 8 / 16 | 8 | 50% |
| 12 / 16 | 12 | 75% |

The testbench measures the actual number of HIGH clock cycles over complete PWM periods and compares them against the expected values.

`$fatal` is used to report verification failures, while `$display` reports successful checks.

**Verification methodology:** Automated, self-checking testbench rather than manual waveform inspection alone.

## 5. Simulation and Synthesis

The project was developed and tested using AMD Vivado.

The following workflow was completed:

1. RTL design development.
2. Simulation testbench development.
3. Functional simulation.
4. Elaboration and schematic inspection.
5. RTL synthesis.
6. Implementation flow execution.

The PWM generator was maintained as the design and synthesis top module, while the testbench was maintained under Simulation Sources (`sim_1`).

The design was also checked for unintended latch inference during synthesis.

### Documentation and Results

Screenshots and supporting evidence are provided in the `docs/` directory.

- Simulation waveform.
- Elaborated schematic.

## 6. Tools and Technologies

- SystemVerilog
- AMD Vivado
- RTL design and synthesis
- Functional simulation
- Self-checking testbench verification

## 7. Repository Structure

```text
w1-pwm-generator/
│
├── .gitignore
├── README.md
│
├── rtl/
│   └── pwm_generator.sv
│
├── tb/
│   └── tb_pwm_generator.sv
│
└── docs/
    ├── waveform.png
    └── elaborated_schematic.png
```

## 8. Key Learning Outcomes

Through this mini-project, I gained practical experience in:

- Writing parameterized SystemVerilog RTL.
- Understanding sequential and combinational logic.
- Implementing PWM using counter-based comparison.
- Using `always_ff` and `always_comb`.
- Developing self-checking verification environments.
- Measuring and validating PWM duty cycles.
- Understanding Vivado simulation, elaboration, synthesis, and implementation workflows.
- Maintaining a clean separation between design RTL and verification code.

## 9. Future Improvements

- Implement the PWM generator on a physical FPGA board.
- Explore higher-resolution PWM configurations.
- Add runtime duty-cycle updates and additional test scenarios.
- Explore PWM-based LED brightness control and motor-speed control applications.

---

**Project Category:** Digital Design | RTL Development | SystemVerilog | Functional Verification | FPGA Design

*Week 1 – Mini-Project 1 of an ongoing RTL Design and Verification learning progression.*
