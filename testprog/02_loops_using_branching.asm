// Test 2: Loop and branching with JMP and JZ
LDI 5
STA 0
LDA 0
OUT
LBI 1
SUB
STA 0
LDA 0
LBI 0
CMP
JZ 12
JMP 2
HLT
