# Non-Pipelined FIR Filter

## Description
This stage implements an 8-tap FIR digital low-pass filter using Verilog HDL without pipelining.

## Architecture
- Input sample delay line
- Coefficient multiplication
- Accumulation of multiplication results
- Filter output generation

## Verification
A Verilog testbench is used to verify the filter functionality.

## Results
Simulation waveforms will demonstrate the non-pipelined FIR filter operation and output response.

## Purpose
This implementation serves as a baseline for comparison with the pipelined FIR architecture.
