# Synchronous FIFO Design in Verilog

## Overview

This project implements a parameterized synchronous First-In First-Out (FIFO) buffer using Verilog HDL. A FIFO returns data in the same order in which it was written.

## Design Specifications

- **FIFO type:** Synchronous FIFO
- **Data width:** 32 bits (default)
- **FIFO depth:** 8 entries (default)
- **Clock:** Single clock
- **Reset:** Active-low asynchronous reset for the read and write pointers
- **Control:** Chip select, write enable, and read enable

The pointer-wrap and full-detection logic is intended for power-of-two FIFO depths.

## Features

- Parameterized data width and FIFO depth
- Register-array-based FIFO storage
- Read and write pointers with an extra wrap bit
- Full and empty status flags
- Write protection when full and read protection when empty

## Architecture

The FIFO uses a shared clock and two independent pointer-control paths. The write path stores input data at the address selected by the write pointer. The read path presents stored data from the address selected by the read pointer. The pointer values are used to generate the full and empty flags.

```mermaid
flowchart LR
    IN[ data_in ] --> WM[ FIFO memory ]
    WP[Write pointer] --> WM
    WM --> RM[Read data path]
    RP[Read pointer] --> RM
    RM --> OUT[data_out]

    CLK((clk)) --> WC[Write control]
    CLK --> RC[Read control]
    CS[cs and wr_en] --> WC
    CS2[cs and rd_en] --> RC
    WC --> WP
    RC --> RP

    WP --> FE[Full / Empty logic]
    RP --> FE
    FE --> FLAGS[full and empty]
    RST[rst_n] --> WP
    RST --> RP
```

## Project Structure

```text
sync-fifo-verilog/
├── fifo_sync.v
├── tb_sync_fifo.v
├── README.md
├── simulation_results.md
└── sync_fifo_waveform.png
```

## Verification

The testbench in `tb_sync_fifo.v` runs these stimulus scenarios:

1. Writes two values (10 and 55), then reads them back.
2. Repeats a write followed by a read for eight iterations, using powers of two as input data.
3. Attempts nine writes into an eight-entry FIFO, then performs eight reads to exercise the capacity limit.

The testbench drives control and data inputs on the falling clock edge, allowing them to settle before the FIFO samples them on the next rising edge. Read data and status flags are displayed after a short delay following the rising edge so nonblocking assignments in the DUT have updated.

This is a stimulus-and-observation testbench, not a self-checking testbench: it does not automatically compare expected data or issue PASS/FAIL results.

## Simulation Tools

- EDA Playground
- Icarus Verilog
- EPWave

See [simulation results](simulation_results.md) and the [simulation waveform](sync_fifo_waveform.png). The waveform and simulation log should be regenerated after running the updated testbench.

## Author

Sushanth Reddy
