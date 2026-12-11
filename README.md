# 4-Bit ALU Design Using Verilog HDL

## Project Overview
This project implements a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL. The ALU performs five arithmetic and logical operations and includes carry generation and zero flag detection.

## Features
- 4-bit input operands (A and B)
- Addition
- Subtraction
- Bitwise AND
- Bitwise OR
- Bitwise XOR
- Carry generation
- Zero flag detection
- Testbench-based functional verification

## Operation Selection

| Select | Operation |
|---|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | AND |
| 011 | OR |
| 100 | XOR |

## Hardware Description
- HDL: Verilog
- Design Type: Combinational Logic
- Operand Width: 4 bits
- Output Width: 4 bits
- Simulator: Icarus Verilog
- Platform: EDA Playground

## Project Files
- `design.v` – ALU hardware implementation.
- `testbench.v` – Testbench for functional verification.

## Verification
The ALU was simulated using EDA Playground. All five operations were tested with different binary input combinations.

Additional verification was performed for carry generation and zero flag functionality.

## Learning Outcomes
- Understanding combinational circuit design.
- Implementing arithmetic and logical operations.
- Learning Verilog HDL coding.
- Developing testbenches for digital circuit verification.
- Understanding carry and zero flag generation.

## Author
Swetha G V

Electronics and Communication Engineering (ECE)
