#!/usr/bin/env python3
"""
Basic Compiler for 8-bit CPU ISA
Converts assembly code to hex bytes for program.hex

Supported instructions:
- NOP          ; No operation
- LDI <imm>    ; Load immediate (0-15) to A
- LBI <imm>    ; Load immediate (0-15) to B
- ADD          ; A = A + B
- SUB          ; A = A - B
- AND          ; A = A & B
- OR           ; A = A | B
- CMP          ; Compare A and B (set flags)
- JMP <addr>   ; Jump to address (0-15)
- JZ <addr>    ; Jump if zero flag set
- JC <addr>    ; Jump if carry flag set
- STA <addr>   ; Store A to memory[addr]
- LDA <addr>   ; Load A from memory[addr]
- LDB <addr>   ; Load B from memory[addr]
- OUT          ; Output A
- HLT          ; Halt

Usage: python compiler.py input.asm > program.hex
"""

import sys

# Opcode mappings (4-bit) - matching isa.vh
OPCODES = {
    'NOP': 0x0,
    'LDI': 0x1,  # Load immediate to A
    'LBI': 0x2,  # Load immediate to B
    'ADD': 0x3,
    'SUB': 0x4,
    'AND': 0x5,
    'OR': 0x6,
    'OUT': 0x7,
    'STA': 0x8,  # Store A to memory
    'LDA': 0x9,  # Load A from memory
    'LDB': 0xA,  # Load B from memory
    'JMP': 0xB,
    'JZ': 0xC,
    'JC': 0xD,
    'CMP': 0xE,
    'HLT': 0xF
}

def parse_operand(token, max_value=255):
    """Parse a numeric token from assembly."""
    try:
        value = int(token, 0)
    except ValueError:
        raise ValueError(f"Invalid operand: {token}")
    if not (0 <= value <= max_value):
        raise ValueError(f"Operand out of range (0-{max_value}): {value}")
    return value


def parse_line(line):
    """Parse a single line of assembly."""
    line = line.split('//', 1)[0].strip()
    if not line:
        return []

    parts = line.replace(',', ' ').split()
    mnemonic = parts[0].upper()

    if mnemonic in ('DB', 'DATA'):
        if len(parts) < 2:
            raise ValueError('DATA directive requires at least one byte value')
        return [parse_operand(token, 255) for token in parts[1:]]

    operand = None
    if len(parts) > 1:
        operand = parse_operand(parts[1], 15)

    if mnemonic not in OPCODES:
        raise ValueError(f"Unknown mnemonic: {mnemonic}")

    opcode = OPCODES[mnemonic]
    instruction = (opcode << 4) | (operand if operand is not None else 0)
    return [instruction]

def main():
    if len(sys.argv) != 2:
        print("Usage: python compiler.py input.asm", file=sys.stderr)
        sys.exit(1)

    input_file = sys.argv[1]
    output_file = "./out/program.hex"  # Output to parent directory

    try:
        with open(input_file, 'r') as f, open(output_file, 'w') as out:
            for line in f:
                bytes_out = parse_line(line)
                for byte in bytes_out:
                    out.write(f"{byte:02X}\n")
        print(f"Compiled successfully to {output_file}")
    except FileNotFoundError:
        print(f"Error: File '{input_file}' not found", file=sys.stderr)
        sys.exit(1)
    except ValueError as e:
        print(f"Error: {e}", file=sys.stderr)
        sys.exit(1)

if __name__ == "__main__":
    main()