# SAR ADC Digital Interface

## Overview
A 4-bit Successive Approximation Register (SAR) ADC digital controller implemented in SystemVerilog.

The controller performs successive bit trials from MSB to LSB, using comparator feedback to determine the final digital output.

## Features
- FSM-based conversion control.
- Successive approximation using a 4-bit SAR register.
- Comparator-driven bit decisions.
- Bit-position tracking.
- Conversion status signals (`busy` and `conv_complete`).

## Interface
- **Inputs:** `clk`, `rst`, `start_conv`, `comp_out`
- **Outputs:** `dac_code`, `digital_out`, `busy`, `conv_complete`

## Tools
- SystemVerilog
- Questa FPGA Starter Edition

## Verification
Functional simulation using a SystemVerilog testbench. Behavioral DAC and comparator models can be used for system-level verification.