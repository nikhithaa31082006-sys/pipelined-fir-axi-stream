# AXI-Stream Interface Integration

## 1. Overview

This folder contains the Verilog HDL implementation of the AXI-Stream interface integrated with the pipelined FIR digital filter.

The AXI-Stream protocol is used to transfer input and output data between the filter and external processing blocks using a valid-ready handshake mechanism.

## 2. Purpose

- To integrate the AXI-Stream interface with the pipelined FIR filter.
- To enable streaming input and output data transfer.
- To implement valid-ready handshaking.
- To control data transfer between the source, FIR filter and destination.
- To verify the integrated design through simulation.

## 3. Design Description

The design uses the following AXI-Stream signals:

- ACLK – Clock signal
- ARESETN – Active-low reset
- S_AXIS_TDATA – Input data
- S_AXIS_TVALID – Input data valid
- S_AXIS_TREADY – Input ready signal
- M_AXIS_TDATA – Output data
- M_AXIS_TVALID – Output data valid
- M_AXIS_TREADY – Output ready signal

Data transfer takes place when both TVALID and TREADY are asserted.

## 4. Contents

- AXI-Stream FIR Verilog source code (`.v`)
- AXI-Stream testbench (`.v`)
- Simulation waveform screenshots

## 5. Tools Used

- Xilinx Vivado
- Verilog HDL

## 6. Verification

The integrated design is verified using RTL simulation. The waveforms are analysed to check data transfer, valid-ready handshaking and FIR filter output.

## 7. Expected Outcome

Successful integration of the pipelined FIR filter with an AXI-Stream interface.
