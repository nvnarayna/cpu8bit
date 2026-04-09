`define NOP  4'h0   // do nothing
`define LDI  4'h1   // A = immediate (4-bit)
`define LBI  4'h2   // B = immediate (4-bit)
`define ADD  4'h3   // A = A + B
`define SUB  4'h4   // A = A - B
`define AND  4'h5   // A = A & B
`define OR   4'h6   // A = A | B
`define OUT  4'h7   // output A
`define STA  4'h8   // mem[addr] = A
`define LDA  4'h9   // A = mem[addr]
`define LDB  4'hA   // B = mem[addr]
`define JMP  4'hB   // PC = addr
`define JZ   4'hC   // jump if zero flag
`define JC   4'hD   // jump if carry flag
`define CMP  4'hE   // set flags from A-B, A unchanged
`define HLT  4'hF   // stop