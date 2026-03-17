Synchronous FIFO Buffer in Verilog

This project implements a parameterized synchronous FIFO (First-In-First-Out) buffer in Verilog. 
The design uses a circular buffer architecture with separate read and write pointers to ensure ordered data flow.
The FIFO supports controlled data transfer between modules operating at the same clock, preventing data loss during speed mismatches.

Key Features:
- Parameterized design (configurable data width and depth).
- Circular buffer implementation using read/write pointers.
- Full and empty condition handling using count logic.
- Safe operation during simultaneous read and write.
- Synthesizable and hardware-efficient design.

Working Principle:
- Data is written into memory at the write pointer when write enable is active and FIFO is not full.
- Data is read from memory at the read pointer when read enable is active and FIFO is not empty.
- Pointers increment circularly, enabling continuous data flow.
- A count register tracks the number of elements to determine full and empty states.

Verification:
The design is verified using a comprehensive testbench that includes:
- Sequential write and read operations
- FIFO full condition and write blocking
- FIFO empty condition and read blocking
- Simultaneous read and write operations
Simulation waveforms confirm correct data ordering and robust edge-case handling.

Project Structure:
├── src/    -> FIFO RTL design
├── tb/     -> Testbench for verification
├── sim/    -> Simulation waveforms
