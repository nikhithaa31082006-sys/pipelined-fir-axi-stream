# Pipelined FIR Filter

## 1. Overview

This folder contains the Verilog HDL implementation of an 8-tap pipelined FIR digital low-pass filter.

The pipelined architecture divides the filter computation into multiple stages using pipeline registers. This allows operations to be processed across successive clock cycles and improves the operating speed of the design.

## 2. Purpose

- To implement an 8-tap pipelined FIR filter.
- To divide the computation into multiple stages.
- To reduce the combinational delay between registers.
- To improve the timing performance of the FIR filter.
- To compare pipelined and non-pipelined architectures.

## 3. Design Description

The design uses delayed input samples, coefficient multipliers, pipeline registers and accumulation stages to calculate the filtered output.

Intermediate results are stored in pipeline registers before being passed to the next processing stage.

## 4. Contents

- Pipelined FIR Verilog source code (`.v`)
- Pipelined FIR testbench (`.v`)
- RTL simulation waveform screenshots
- Synthesis and timing reports

## 5. Tools Used

- Xilinx Vivado
- Verilog HDL

## 6. Verification

The design is verified using RTL simulation in Vivado. Simulation waveforms are analysed to check the output behaviour and pipeline operation.

## 7. Expected Outcome

Successful implementation of an 8-tap pipelined FIR filter with improved timing performance.
