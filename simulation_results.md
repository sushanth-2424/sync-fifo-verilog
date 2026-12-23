# Synchronous FIFO – Simulation Results

## Simulation Environment

- **Platform:** EDA Playground
- **Simulator:** Icarus Verilog
- **Waveform viewer:** EPWave
- **FIFO depth:** 8 entries
- **Data width:** 32 bits in the design/testbench configuration

## Testbench Scenarios

The updated testbench drives control and data inputs on the falling clock edge. The FIFO samples them on the following rising edge. Read data and status flags are displayed after a short delay so the DUT's nonblocking assignments have taken effect.

### Scenario 1: Basic write and read

- Wrote decimal values 10 and 55.
- Read the values back in the same order.
- The waveform shows the corresponding values on data_out.

### Scenario 2: Repeated write/read

- Repeated a write followed by a read for eight iterations.
- Used powers of two as input values: 1, 2, 4, 8, 16, 32, 64 and 128.
- The waveform shows the read data following the written sequence, and the empty flag returning high after each item is read.

### Scenario 3: FIFO capacity

- Attempted nine writes into the eight-entry FIFO.
- The waveform shows the full flag asserting when the FIFO reaches capacity.
- The ninth write attempt occurs while full is asserted and is therefore blocked by the DUT's !full write condition.
- Eight read operations then drain the stored entries.

## Observed Results

The EPWave trace is consistent with the expected FIFO behaviour for the three stimulus scenarios:

- Data is read in first-in, first-out order.
- The empty flag deasserts when data is present and asserts again when the FIFO is drained.
- The full flag asserts at the eight-entry capacity.
- The write enable is prevented from advancing the FIFO when full is asserted.

## Simulation Status

**Simulation completed and waveform inspected.**

This is a stimulus-and-observation testbench. It displays data and flags but does not automatically compare expected and actual values or issue PASS/FAIL results. The waveform inspection is therefore not a substitute for a self-checking testbench.

## Waveform

The waveform screenshot from the updated EDA Playground run is stored in the repository as [waveform.png](waveform.png).
