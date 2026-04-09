# 8-bit CPU Compiler

A basic Python compiler for the 8-bit CPU ISA.

## Usage

1. Write your assembly code in a `.asm` file (see `test.asm` for example).
2. Run: `python compiler.py test.asm > ../program.hex`
3. Compile and run your CPU simulation.

## Supported Instructions

See the docstring in `compiler.py` for the full list.

## Example

Input (`test.asm`):
```
LDA 1
LDB 2
ADD
OUT
HLT
```

Output (`program.hex`):
```
11
22
30
70
F0
```

## Notes

- Operands are 0-15 (decimal or hex with 0x prefix).
- Comments start with `//`.
- Memory operations: `LDA mem 10` for load from address 10.