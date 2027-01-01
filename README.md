# Pipelined FIR Digital Filter with AXI-Stream Interface

## Project Overview

This project focuses on the design and simulation of an 8-tap Finite Impulse Response (FIR) digital low-pass filter using Verilog HDL.

The design progresses from basic delay-line implementation to multiplier-based FIR architectures, followed by pipelining and AXI-Stream interface integration.

MATLAB is used to develop the reference model and verify the digital filter response. Xilinx Vivado is used for RTL simulation, synthesis and timing analysis.

## Project Objectives

- Design an 8-tap FIR digital low-pass filter.
- Implement and verify individual RTL modules.
- Develop non-pipelined and pipelined FIR architectures.
- Integrate an AXI-Stream interface.
- Compare MATLAB reference outputs with Verilog simulation results.
- Evaluate synthesis and timing performance.

## Design Development Stages

1. MATLAB Reference Design
2. Delay Line Implementation
3. Multiplier Implementation
4. Non-Pipelined FIR Filter
5. Pipelined FIR Filter
6. AXI-Stream Integration
7. Final Simulation and Synthesis Results
8. Project Documentation

## Tools and Technologies

- Verilog HDL
- MATLAB
- Xilinx Vivado
- Artix-7 FPGA target

## Repository Structure

| Folder | Contents |
|---|---|
| 01_MATLAB_REFERENCE | MATLAB code and reference graphs |
| 02_DELAY_LINE | Delay-line RTL and simulation |
| 03_MULTIPLIER | Multiplier RTL and simulation |
| 04_NON_PIPELINED_FIR | Non-pipelined FIR design |
| 05_PIPELINED_FIR | Pipelined FIR architecture |
| 06_AXI_STREAM_INTEGRATION | AXI-Stream implementation |
| 07_FINAL_RESULTS | Simulation and synthesis results |
| 08_DOCUMENTATION | Technical documentation |

## Verification

Each development stage is verified using Verilog testbenches and simulation waveforms. MATLAB reference results are used for functional comparison.

## Final Outcome

The project demonstrates the step-by-step RTL development, simulation and timing evaluation of an 8-tap pipelined FIR digital filter with AXI-Stream interface.

---

**Project Type:** Digital Design | RTL Design | DSP | FPGA Simulation
