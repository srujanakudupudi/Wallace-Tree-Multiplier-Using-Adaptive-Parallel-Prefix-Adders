Wallace Tree Multiplier Using Adaptive Parallel Prefix Adders

Project Overview

This project focuses on the design and Verilog implementation of a Wallace Tree Multiplier using parallel prefix addition.

The multiplier uses partial product generation, carry-save addition, and a parallel prefix adder to perform multiplication efficiently.

Tools Used

- Verilog HDL
- Xilinx Vivado
- Vivado Simulator (XSim)

Design Specifications

- Input A: 4-bit
- Input B: 4-bit
- Output: 8-bit Product

Simulation and Verification

A self-checking Verilog testbench was used to verify all possible input combinations.

- Total test cases: 256
- Passed test cases: 256
- Failed test cases: 0
- Simulation time: 2560 ns

Result: All 256 test cases passed successfully.

Project Status

- Verilog design completed
- Functional simulation completed
- FPGA implementation: Not performed
- Simulation Results

Testbench Verification

"Simulation Test Results" (stimulation_test_results.jpg)

Result: All 256 test cases passed successfully with zero mismatches.

Vivado Waveform

"Vivado Waveform" (waveform_verification.jpg)

The waveform demonstrates the input operands and corresponding multiplication output.

Author

Kudupudi Srujana Durga# Wallace-Tree-Multiplier-Using-Adaptive-Parallel-Prefix-Adders
Verilog implementation and simulation of a Wallace Tree Multiplier using parallel prefix addition
