# 4-Bit ALU – RTL Design Notes

## 1. RTL Design Approach

The ALU is designed using combinational logic in Verilog HDL.

The design uses an always block with a sensitivity list of `(*)` to ensure that the output responds whenever an input signal used in the block changes.

## 2. Opcode-Based Selection

A case statement is used to select the required operation based on the 3-bit opcode.

Each opcode represents one arithmetic or logical operation.

The default branch assigns zero to the output for unsupported opcodes.

## 3. Arithmetic Operations

### Addition

The addition operation performs:

Y = A + B

Since the output width is four bits, any carry beyond the fourth bit is discarded.

### Subtraction

The subtraction operation performs:

Y = A - B

Negative results are represented using 4-bit two's complement arithmetic.

## 4. Logical Operations

The ALU supports four bitwise logical operations:

- AND: Produces 1 when both corresponding bits are 1.
- OR: Produces 1 when at least one corresponding bit is 1.
- XOR: Produces 1 when corresponding bits are different.
- NOT: Inverts every bit of operand A.

## 5. Zero Flag Generation

The Zero flag is generated using a continuous assignment.

Zero = (Y == 4'b0000)

It becomes high whenever the ALU output is zero.

## 6. Combinational Logic and Latch Avoidance

All possible opcode conditions are covered using a case statement with a default branch.

The output Y is assigned in every branch.

This ensures that the design does not infer an unintended latch.

## 7. Important Design Considerations

- The ALU has no clock input.
- The design does not contain sequential storage elements.
- The output width is fixed at four bits.
- Arithmetic overflow and carry flags are not separately implemented.
- All operations are selected through the opcode input.

## 8. Learning Outcomes

Through this project, the following concepts were implemented and studied:

- Combinational RTL design.
- Verilog modules and ports.
- Procedural assignments.
- Case-based operation selection.
- Bitwise operators.
- Two's complement arithmetic.
- Continuous assignments.
- Functional testbench development.
- Simulation and waveform analysis.

## 9. Future Improvements

Possible extensions include:

- Carry and borrow flags.
- Overflow flag.
- Additional arithmetic and logical instructions.
- Parameterized ALU width.
- Synthesis and hardware resource analysis.
- FPGA implementation and hardware testing.