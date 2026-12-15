# Asynchronous FIFO Verification Using SystemVerilog and UVM

## 1. Project Overview

This project focuses on the functional verification of an Asynchronous FIFO (First-In, First-Out) using SystemVerilog and Universal Verification Methodology (UVM).

A reusable UVM-based testbench is developed to verify FIFO read and write operations, data integrity, full and empty conditions, overflow and underflow handling, and simultaneous read/write operations.

The verification environment follows a modular architecture consisting of write and read agents, sequences, sequencers, drivers, monitor, scoreboard, functional coverage collector, and environment.

A scoreboard is implemented to maintain the expected FIFO data and compare it with the actual DUT read data to identify mismatches.

## 2. Tools and Technologies

- Verilog HDL
- SystemVerilog
- UVM 1.2
- QuestaSim 10.7c
- SystemVerilog Assertions (SVA)
- Functional Coverage
- Constrained-Random Verification

## 3. DUT Specifications

| Parameter | Specification |
|---|---|
| FIFO Type | Asynchronous FIFO |
| Data Width | 8 bits |
| FIFO Depth | 16 locations |
| Write Clock | Independent write clock |
| Read Clock | Independent read clock |
| Write Operation | Controlled by wr_en |
| Read Operation | Controlled by rd_en |
| Full Flag | Indicates FIFO full condition |
| Empty Flag | Indicates FIFO empty condition |
| Overflow Flag | Indicates write attempt when FIFO is full |
| Underflow Flag | Indicates read attempt when FIFO is empty |
| Reset | Active-high reset |

## 4. Interface Signals

| Signal | Description |
|---|---|
| wr_clk | Write clock |
| rd_clk | Read clock |
| rst | Active-high reset |
| wr_en | Write enable |
| rd_en | Read enable |
| wdata | FIFO write data |
| rdata | FIFO read data |
| full | FIFO full status |
| empty | FIFO empty status |
| overflow | Overflow indication |
| underflow | Underflow indication |

## 5. UVM Testbench Architecture

The verification environment follows a modular UVM architecture with separate write and read agents.

### UVM Components

1. **Transaction Class (fifo_tx)**
   - Defines FIFO transaction properties.
   - Contains write data, read data, write enable, and read enable.
   - Supports randomized transaction generation and configurable delays.

2. **Sequence (seq_lib)**
   - Generates FIFO read and write transactions.
   - Supports normal and delayed read/write operations.
   - Generates different transaction scenarios.

3. **Sequencers (wr_sqr and rd_sqr)**
   - Control transaction flow from sequences to their respective drivers.

4. **Drivers (wr_dvr and rd_dvr)**
   - Receive transactions from sequencers.
   - Drive write and read operations onto the FIFO interface.
   - Apply transactions according to the respective clock domains.

5. **Monitor (fifo_mon)**
   - Observes FIFO read and write interface signals.
   - Collects transaction information.
   - Sends monitored transactions to the scoreboard and coverage collector.

6. **Agents (wr_agent and rd_agent)**
   - Write agent handles write-side transactions.
   - Read agent handles read-side transactions.
   - Each agent contains a sequencer and driver.

7. **Scoreboard (fifo_sbd)**
   - Maintains an expected data queue.
   - Compares expected data with actual FIFO read data.
   - Reports data mismatches.

8. **Coverage Collector (fifo_cov)**
   - Collects functional coverage for FIFO read and write operations.
   - Tracks important transaction scenarios.

9. **Environment (fifo_env)**
   - Instantiates and connects write agent, read agent, monitor, scoreboard, and coverage collector.

10. **Test (test_lib)**
    - Configures the verification environment.
    - Executes different FIFO verification sequences.

11. **Assertions (fifo_assertions)**
    - Checks FIFO overflow and underflow behavior.
    - Checks full and empty flag conditions.
    - Provides assertion-based checks for important FIFO conditions.

## 6. Verification Scenarios

| Test Scenario | Description |
|---|---|
| Write Operation | Writes data into the FIFO |
| Read Operation | Reads data from the FIFO |
| Write and Read | Verifies written data through read operations |
| FIFO Full | Checks FIFO full condition |
| FIFO Empty | Checks FIFO empty condition |
| Overflow | Attempts a write when FIFO is full |
| Underflow | Attempts a read when FIFO is empty |
| Delayed Write and Read | Verifies transactions with configurable delays |
| Simultaneous Read/Write | Exercises read and write activity in overlapping clock cycles |
| Data Integrity | Compares expected and actual read data using the scoreboard |

## 7. Scoreboard-Based Data Checking

The scoreboard uses a reference queue to verify FIFO data integrity.

Verification flow:

1. Monitor observes a valid write transaction.
2. Write data is stored in the expected data queue.
3. Monitor observes a valid read transaction.
4. Scoreboard retrieves the expected data from the queue.
5. Expected data is compared with actual FIFO read data.
6. Any mismatch is reported as a verification error.

## 8. Simulation Results

Simulator: QuestaSim 10.7c

The following test scenarios are included in the UVM testbench:

- fifo_wr_rd_test
- fifo_underflow_test
- fifo_overflow_test
- fifo_wr_rd_dly_test

Simulation results should be updated with the actual test execution logs.

| Metric | Result |
|---|---|
| Simulator | QuestaSim 10.7c |
| Test Scenarios | 4 |
| UVM Errors | Update after simulation |
| UVM Warnings | Update after simulation |
| Assertion Results | Update after assertion-enabled simulation |

## 9. Skills Demonstrated

- Verilog RTL understanding
- SystemVerilog programming
- UVM testbench development
- Asynchronous FIFO verification
- Sequence and sequencer implementation
- Write and read agent development
- Driver and monitor implementation
- Scoreboard and data integrity checking
- Functional coverage
- SystemVerilog Assertions
- Simulation and waveform debugging using QuestaSim

## 10. Author

Gonumakula Muni Kumari

B.Tech – Electronics and Communication Engineering

Interested in Design Verification and Functional Verification Engineering.

GitHub: https://github.com/munikumari409
