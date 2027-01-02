# Non-Pipelined FIR Filter

## 1. Overview

This folder contains the Verilog HDL implementation of an 8-tap non-pipelined FIR digital low-pass filter.

In the non-pipelined architecture, the multiplication and accumulation operations are performed within a single combinational data path to generate the filtered output.

## 2. Purpose

- To implement the complete 8-tap FIR filter.
- To combine delay line, multiplication and accumulation operations.
- To understand the non-pipelined architecture.
- To establish a reference design for comparison with the pipelined FIR filter.

## 3. Design Description

The design uses delayed input samples and corresponding filter coefficients. Each sample is multiplied by its coefficient, and the resulting products are added to generate the final filter output.

The computation is performed without inserting intermediate pipeline registers between the multiplication and accumulation stages.

## 4. Contents

- Non-pipelined FIR Verilog source code (`.v`)
- FIR testbench (`.v`)
- RTL simulation waveform screenshots

## 5. Tools Used

- Xilinx Vivado
- Verilog HDL

## 6. Verification

The design is verified through RTL simulation in Vivado. The waveform is analysed to check the filter output for different input samples.

## 7. Expected Outcome

Successful implementation and verification of the 8-tap non-pipelined FIR digital filter.
