# 8-Bit Parameterized ALU

A fully parameterized **8-bit Arithmetic Logic Unit** written in SystemVerilog, supporting 8 operations via a 3-bit opcode.

## Operations

| Opcode | Operation | Description |
|--------|-----------|-------------|
| `000`  | ADD       | Unsigned addition with carry flag |
| `001`  | SUB       | Unsigned subtraction with borrow |
| `010`  | AND       | Bitwise AND |
| `011`  | OR        | Bitwise OR |
| `100`  | XOR       | Bitwise XOR |
| `101`  | SLL       | Shift Left Logical |
| `110`  | SRL       | Shift Right Logical |
| `111`  | SRA       | Shift Right Arithmetic |

## Features
- Parameterizable data width (default 8-bit)
- **Carry**, **overflow**, and **zero** flag outputs
- Signed overflow detection for ADD/SUB using MSB comparison
- Opcodes abstracted via `common_pkg.sv` using SystemVerilog enumerated types

## Verification
Self-checking testbench with:
- 5 directed edge-case vectors
- 50 randomized stimulus cycles using `$urandom`

## How to Run
```bash
# Requires Icarus Verilog
make sim
```

## File Structure
```
├── common_pkg.sv   # Shared opcode definitions
├── alu.sv          # ALU design module
├── alu_tb.sv       # Self-checking testbench
└── Makefile
```
