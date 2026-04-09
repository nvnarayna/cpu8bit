// Test 1: Simple addition and subtraction
// Uses LDI/LBI for immediate values and LDA with DB for memory load.
DB 7, 3
LDI 5
LBI 2
ADD
OUT
LDA 0
LDB 1
SUB
OUT
HLT
