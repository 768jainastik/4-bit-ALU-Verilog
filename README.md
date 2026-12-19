# 4-Bit ALU Design using Verilog HDL

## Project Overview
A 4-bit Arithmetic Logic Unit (ALU) designed using Verilog HDL. The ALU performs arithmetic and bitwise logical operations based on a 3-bit opcode.

## Features
- 4-bit input operands (A and B)
- 6 arithmetic and logical operations
- Zero flag generation
- Combinational logic design
- Verilog testbench with automatic output checking
- Functional simulation using Icarus Verilog
- Waveform inspection using GTKWave

## Operation Table

| Opcode | Operation | Description |
|---|---|---|
| 000 | Addition | A + B |
| 001 | Subtraction | A - B |
| 010 | AND | A & B |
| 011 | OR | A \| B |
| 100 | XOR | A ^ B |
| 101 | NOT | ~A |
| 110 | Default | 0000 |
| 111 | Default | 0000 |

## Design Specifications
- Data width: 4 bits
- Opcode width: 3 bits
- Output width: 4 bits
- Zero flag: 1 bit
- Design type: Combinational

**Note:** Arithmetic results are 4 bits wide. Carry and overflow flags are not separately implemented.

## Simulation Results

The design was tested using a Verilog testbench containing 12 directed test cases.

- Tests passed: 12
- Tests failed: 0
- Verification status: PASS

## Waveform

![ALU GTKWave Simulation](documentation/ALU_waveform.png)

## Project Structure

```text
01_4bit_ALU/
├── rtl/
│   └── alu.v
├── testbench/
│   └── alu_tb.v
├── documentation/
│   ├── ALU_Architecture.md
│   ├── Design_Notes.md
│   ├── Verification_Report.md
│   └── ALU_waveform.png
├── simulation/
├── .gitignore
└── README.md
```

## Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code
- Git and GitHub

## Future Improvements
- Add Carry and Overflow flags
- Implement parameterized ALU design
- Perform synthesis and hardware resource analysis
- FPGA implementation

## Author
**Astik Jain**

Electronics and Communication Engineering

GitHub: [768jainastik](https://github.com/768jainastik)