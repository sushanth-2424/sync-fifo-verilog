# Synchronous FIFO Design in Verilog

## Overview
This project implements a Synchronous First-In First-Out (FIFO) memory using Verilog HDL.

A FIFO is a memory buffer that follows the First-In First-Out principle, where the first data written into the buffer is the first data to be read.

## Design Specifications
- FIFO Type: Synchronous FIFO
- Data Width: 32 bits
- FIFO Depth: 8 entries
- Clock: Single clock
- Reset: Active-low reset

## Features
- Write and read operations
- Full and empty status flags
- Read and write pointers
- Synchronous operation
- Testbench-based functional verification

## Project Structure
```text
sync-fifo-verilog/
├── sync_fifo.v
├── tb_sync_fifo.v
└── README.md
```

## Verification
The FIFO design is tested using a Verilog testbench that verifies its read and write operations and status flags.

## Tools Used
- Verilog HDL
- EDA Playground

## Verification

The FIFO design was tested using a Verilog testbench in EDA Playground with Icarus Verilog.

The testbench includes:

- Basic write and read operations using different data values.
- Verification of FIFO data ordering through read operations.
- Multiple consecutive write operations.
- An attempt to exceed the FIFO capacity by performing nine writes into an eight-entry FIFO.
- Monitoring of FIFO full and empty status flags during read and write operations.

Simulation waveforms and console output are included in the repository.

## Author
Sushanth Reddy
