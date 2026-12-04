# 4-Bit ALU in Verilog

A 4-bit Arithmetic Logic Unit (ALU) implemented in Verilog HDL and verified using a testbench on EDA Playground.

## Overview
This project implements a combinational 4-bit ALU that performs arithmetic and logical operations based on a 3-bit select line. It produces a 4-bit result along with 'zero' and 'carry' flags.

## Features
- 4-bit inputs: 'a', 'b'
- 3-bit select line: 'sel'
- 4-bit output: 'result'
- Flags: 'zero', 'carry'
- Combinational design using always @(*)'

## Operations

| Sel | Operation | Description |
| :--- | :--- | :--- |
| 000 | ADD | result = a + b |
| 001 | SUB | result = a - b |
| 010 | AND | result = a & b |
| 011 | OR | result = a \| b |
| 100 | XOR | result = a ^ b |
| 101 | NOT | result = ~a |

## Project Structure

alu_4bit.v - design file
alu_4bit_tb.v - testbench file
README - project documentation

## Simulation Results

Tool: EDA Playground - https://www.edaplayground.com
Simulator: Icarus Verilog 12.0
Waveform Viewer: EPWave

| Test Case | Input | Output | Status |
| :--- | :--- | :--- | :--- |
| ADD | 10 + 5 | 15 | PASS |
| SUB | 10 - 3 | 7 | PASS |
| AND | 10 & 5 | 0, zero = 1 | PASS |
| OR | 10 \| 5 | 15 | PASS |
| XOR | 10 ^ 5 | 15 | PASS |
| NOT | ~10 | 5 | PASS |

All test cases passed successfully.

## How to Run
1. Open EDA Playground - https://www.edaplayground.com
2. Paste 'alu_4bit.v' in Design
3. Paste 'alu_4bit_tb.v' in Testbench
4. Select Icarus Verilog 12.0
5. Click Run and open EPWave to view waveform

## Tools Used
- Verilog HDL
- EDA Playground
- Icarus Verilog 12.0
- EPWave

## Skills
Verilog HDL, Digital Logic Design, Testbench and Verification
