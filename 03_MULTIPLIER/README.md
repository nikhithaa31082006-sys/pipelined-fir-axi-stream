# FIR Multiplier Design

## 1. Overview

The multiplier is an important component of the 8-tap FIR digital filter. It multiplies each delayed input sample with its corresponding filter coefficient to generate the product values required for filtering.

The multiplier is implemented using Verilog HDL with signed arithmetic.

## 2. Purpose

- To multiply input samples with FIR filter coefficients.
- To perform signed multiplication.
- To generate product values for the accumulation stage.
- To support the FIR filter computation.

## 3. Design Description

The multiplier receives a delayed input sample and its corresponding filter coefficient. It performs multiplication and produces the product output.

The generated products are used in the subsequent accumulation stage to calculate the filtered output.

## 4. Contents

- Multiplier Verilog source code (`.v`)
- Multiplier testbench (`.v`)
- Simulation waveform screenshots

## 5. Tools Used

- Xilinx Vivado
- Verilog HDL

## 6. Verification

The multiplier functionality is verified through RTL simulation in Vivado. The simulation waveform is used to check the multiplication results for different input samples and coefficients.

## 7. Expected Outcome

Correct generation of signed multiplication results for the FIR filter computation.
