# 4-Bit ALU – Functional Verification Report

## 1. Verification Overview

The 4-bit ALU was verified using a Verilog testbench and simulated using Icarus Verilog.

GTKWave was used to inspect the generated Value Change Dump (VCD) waveform.

The verification process checks all six supported operations, boundary conditions, Zero flag behaviour, and unsupported opcodes.

## 2. Verification Environment

| Parameter | Tool / Specification |

| HDL | Verilog |
| Simulator | Icarus Verilog |
| Waveform Viewer | GTKWave |
| Testbench | alu_tb.v |
| Design Under Test | alu.v |
| Waveform File | alu.vcd |

## 3. Test Cases

| No. | A | B | Opcode | Operation | Expected Y | Zero |

| 1 | 0101 | 0011 | 000 | Addition | 1000 | 0 |
| 2 | 0101 | 0011 | 001 | Subtraction | 0010 | 0 |
| 3 | 0101 | 0011 | 010 | AND | 0001 | 0 |
| 4 | 0101 | 0011 | 011 | OR | 0111 | 0 |
| 5 | 0101 | 0011 | 100 | XOR | 0110 | 0 |
| 6 | 0101 | 0011 | 101 | NOT A | 1010 | 0 |
| 7 | 1111 | 0001 | 000 | Addition overflow | 0000 | 1 |
| 8 | 0011 | 0011 | 001 | Subtraction zero | 0000 | 1 |
| 9 | 0000 | 0000 | 010 | AND zero | 0000 | 1 |
| 10 | 0000 | 0001 | 001 | Subtraction negative | 1111 | 0 |
| 11 | 0101 | 0011 | 110 | Invalid opcode | 0000 | 1 |
| 12 | 0101 | 0011 | 111 | Invalid opcode | 0000 | 1 |

## 4. Verification Methodology

The testbench applies input operands and opcode values to the ALU.

After each input assignment, the testbench waits for the combinational logic to settle and compares the actual output with the expected result.

The comparison uses case inequality (`!==`) so that unknown or high-impedance values are also detected as failures.

A PASS message is printed when the output and Zero flag match the expected values. Otherwise, a FAIL message is generated and the error counter is incremented.

## 5. Simulation Results

Total test cases: 12

Passed test cases: 12

Failed test cases: 0

Total errors: 0

Final simulation result: ALL TESTS PASSED

## 6. Verification Conclusion

The ALU successfully passed all 12 functional test cases.

The results confirm the correct operation of all six supported instructions, proper Zero flag generation, expected 4-bit arithmetic behaviour, and default handling of unsupported opcodes.

The design is functionally verified for the tested input combinations.

Note: This is directed functional verification, not exhaustive verification of every possible input combination.