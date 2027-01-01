# Pipelined FIR Filter

## Description
This stage implements an 8-tap pipelined FIR digital low-pass filter using Verilog HDL.

## Architecture
- Input delay line
- Coefficient multipliers
- Intermediate multiplication stages
- Pipelined accumulation stages
- Registered filter output

## Functionality
Pipeline registers are introduced to divide the computational operations into stages and improve timing performance.

## Verification
A Verilog testbench is used to verify the pipelined filter operation over multiple clock cycles.

## Results
Simulation waveforms demonstrate intermediate multiplier outputs, pipeline operation and final filter output.

## Performance Analysis
Timing analysis is performed using Vivado to evaluate the design's timing performance.
