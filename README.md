# CNN_Accelerator
Building a 3×3 convolution engine for image processing, with line buffers and multiply-accumulate (MAC) units; tested through simulation.

## Features

-   3x3 sliding-window generation
-   Line buffers for pixel storage
-   Parallel multiply-accumulate (MAC) logic
-   Pipelined arithmetic and saturation
-   Simulation testbenches

## RTL Module Details

### MAC and Pipelined MAC

- `mac/` contains the multiplier and accumulator modules.
- `pipelined_mac/` uses the MAC modules for pipelined convolution calculations.
- `adder_tree` and `mac_engine` are part of the pipelined MAC design.

### Window Generator

- `window_generator/` generates pixel windows for convolution.
- `linebuffer_chain` contains line buffers that store image rows and provide pixels for the sliding window.

## Getting Started

1.  Open the Vivado project.
2.  Review the RTL source modules.
3.  Select a testbench under Simulation Sources.
4.  Run Behavioral Simulation and inspect the waveforms.

## Tools

-   Xilinx Vivado
-   SystemVerilog

## Status

**Ongoing**

RTL development and simulation are in progress. FPGA board deployment and final hardware validation are pending.
