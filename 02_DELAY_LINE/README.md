# FIR Delay Line

## 1. Overview

The FIR Delay Line is an important building block of the 8-tap Finite Impulse Response (FIR) digital filter. It stores the previous input samples and provides delayed versions of the input signal to the multiplier stage.

The delay line is implemented using sequential registers in Verilog HDL and operates synchronously with the clock signal.

## 2. Purpose

- To store previous input samples.
- To generate the required delayed samples.
- To provide input data to the multiplier stage.
- To maintain the correct sample sequence during FIR filter operation.

## 3. Design Description

The delay line consists of a sequence of registers that introduce one clock-cycle delay between consecutive stages.

For every valid clock cycle, the input sample moves through the delay stages, making the current and previous samples available for FIR computation.

## 4. Contents

- FIR delay line Verilog source code (`.v`)
- Delay line testbench (`.v`)
- Simulation waveform screenshots

## 5. Tools Used

- Xilinx Vivado
- Verilog HDL

## 6. Verification

The delay line functionality is verified using RTL simulation in Vivado. The simulation waveform is used to observe the input sample and its corresponding delayed outputs.

## 7. Expected Outcome

Successful generation of sequentially delayed input samples for use in the 8-tap FIR digital filter.
