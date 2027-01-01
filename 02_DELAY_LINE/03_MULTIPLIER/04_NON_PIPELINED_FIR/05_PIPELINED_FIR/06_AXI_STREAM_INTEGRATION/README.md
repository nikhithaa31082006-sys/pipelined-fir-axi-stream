# AXI-Stream Integration

## Description
This stage integrates the pipelined FIR filter with the AXI-Stream interface.

## Interface Signals
- ACLK
- ARESETN
- S_AXIS_TDATA
- S_AXIS_TVALID
- S_AXIS_TREADY
- M_AXIS_TDATA
- M_AXIS_TVALID
- M_AXIS_TREADY

## Functionality
- Accepts input samples through the AXI-Stream interface.
- Uses TVALID and TREADY handshake signals.
- Processes samples through the pipelined FIR filter.
- Transfers filtered output samples through the output interface.

## Verification
An AXI-Stream testbench verifies input and output handshaking and filter operation.

## Results
Simulation waveforms demonstrate data transfer, handshake operation and filtered output.
