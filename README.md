# UVM-Based Memory Verification using SystemVerilog

## 1. Project Overview

This project focuses on the functional verification of a synchronous memory module using SystemVerilog and Universal Verification Methodology (UVM).

A reusable UVM-based testbench is developed to verify memory read and write operations, data integrity, address handling, and reset functionality.

The verification environment follows a modular architecture consisting of sequences, sequencer, driver, monitor, agent, scoreboard, coverage collector, and environment.

A reference memory model is implemented in the scoreboard to compare expected read data with actual DUT output.

## 2. Tools and Technologies

- Verilog
- SystemVerilog
- UVM 1.2
- QuestaSim 10.7c
- SystemVerilog Assertions (SVA)
- Functional Coverage
- Constrained-Random Verification

## 3. DUT Specifications

| Parameter | Specification |
|---|---|
| Data Width | 32 bits |
| Memory Depth | 16 locations |
| Address Width | 4 bits |
| Clock | Positive-edge triggered |
| Reset | Synchronous, Active High |
| Write Operation | wr_rd_i = 1 |
| Read Operation | wr_rd_i = 0 |
| Request Signal | valid_i |
| Response Signal | ready_o |

## 4. Interface Signals

| Signal | Description |
|---|---|
| clk_i | Clock input |
| rst_i | Active-high reset |
| wr_rd_i | Read/Write control |
| valid_i | Request valid signal |
| addr_i | Memory address |
| wdata_i | Write data |
| rdata_o | Read data |
| ready_o | Response signal from DUT |

## 5. UVM Testbench Architecture

The verification environment follows a layered UVM architecture.

### UVM Components

**1. Transaction Class (mem_tx)**
- Defines memory transaction properties.
- Contains address, write data, read data, and read/write control.
- Supports randomized transaction generation.

**2. Sequence (seq_lib)**
- Generates memory read and write transactions.
- Supports single and multiple memory operations.
- Generates unique addresses for full-memory verification.

**3. Sequencer (mem_sqr)**
- Transfers sequence items from sequences to the driver.

**4. Driver (mem_dvr)**
- Receives transactions from the sequencer.
- Drives memory interface signals.
- Waits for DUT ready response.

**5. Monitor (mem_mon)**
- Observes DUT interface signals.
- Collects completed transactions.
- Sends transactions to scoreboard and coverage collector.

**6. Agent (mem_agent)**
- Instantiates driver, sequencer, monitor, and coverage collector.

**7. Scoreboard (mem_sbd)**
- Maintains a reference memory model.
- Compares actual read data with expected data.
- Reports mismatches.

**8. Coverage Collector (mem_cov)**
- Collects functional coverage of memory transactions.

**9. Environment (mem_env)**
- Instantiates and connects the agent and scoreboard.

**10. Test (test_lib)**
- Configures the verification environment.
- Starts the required sequences.

**11. Assertions (mem_assertions)**
- Checks reset behavior.
- Checks ready response behavior.
- Checks address and write-data stability.
- Detects unknown address and write-data values.

## 6. Verification Scenarios

| Test | Description |
|---|---|
| Single Write | Write data into one memory location |
| Single Read | Read data from one memory location |
| Write and Read | Write data and verify the corresponding read |
| Multiple Write and Read | Verify multiple memory locations |
| Full Memory Write and Read | Write and read all 16 memory locations |
| Reset Check | Verify reset behavior |

## 7. Full Memory Verification

The full memory write/read sequence performs the following operations:

1. Generates 16 unique memory addresses.
2. Writes randomized 32-bit data into all 16 locations.
3. Reads data from all 16 locations.
4. Sends monitored transactions to the scoreboard.
5. Compares actual read data against the reference memory model.
6. Reports any data mismatches.

## 8. Simulation Results

**Simulator:** QuestaSim 10.7c

**Test Name:** mem_full_wr_rd_test

| Metric | Simulation Result |
|---|---:|
| Write Transactions | 16 |
| Read Transactions | 16 |
| Total Transactions | 32 |
| UVM Errors | 0 |
| UVM Warnings | 0 |
| UVM Fatal Errors | 0 |

### Result

The full memory write and read test completed successfully at the UVM level.

All 16 memory locations were written and subsequently read. The simulation log showed matching read data for the written addresses.

Note: SystemVerilog assertion results must be checked separately from the UVM report summary.

## 9. Skills Demonstrated

- Verilog RTL understanding
- SystemVerilog programming
- UVM testbench development
- Constrained-random verification
- Sequence and sequencer implementation
- Driver and monitor development
- Scoreboard and reference model
- Functional coverage
- SystemVerilog Assertions
- Simulation and debugging using QuestaSim

## 10. Author

**Gonumakula Muni Kumari**

B.Tech – Electronics and Communication Engineering

Interested in Design Verification and Functional Verification Engineering.

GitHub: https://github.com/munikumari409

## 11. Project Documentation

### 11.1 UVM Testbench Architecture

![UVM Testbench Architecture](docs/tb.png)

### 11.2 Simulation Waveform

![Memory Verification Waveform](docs/mem_waveform.png)

### 11.3 QuestaSim Transcript

![Memory Verification Transcript](docs/mem_transcript.png)

### 11.4 Functional Coverage Report

![Functional Coverage Report](docs/mem_coverage_report.png)
