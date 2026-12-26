# Synchronous-FIFO-using-Verilog
Design and verification of a synchronous First-In First-Out (FIFO) memory using Verilog HDL, including read/write operations, full and empty flags, and simulation.
# Synchronous FIFO using Verilog HDL

## Project Overview
This project implements a synchronous First-In First-Out
(FIFO) memory using Verilog HDL. Read and write operations
are synchronized with a common clock.

## Features
- Synchronous read and write operations
- Read and write pointers
- Full and empty status flags
- Reset functionality
- Testbench-based simulation

## Working Principle
- Data is written when write is enabled and FIFO is not full.
- Data is read when read is enabled and FIFO is not empty.
- The oldest stored data is read first.
- Full and empty flags indicate FIFO status.

## Project Files
- synchronous_fifo.v - FIFO design module
- synchronous_fifo_tb.v - Testbench
- waveform.png - Simulation waveform

## Verification
The testbench can be used to check:
- Reset behavior
- Sequential write and read operations
- FIFO full condition
- FIFO empty condition
- Prevention of overflow and underflow

## Simulation Waveform

![Synchronous FIFO simulation](Screenshot%202026-12-26%20215024.png))

## Learning Outcomes
- Verilog HDL
- Sequential circuit design
- FIFO architecture
- Testbench development
- Simulation and debugging
