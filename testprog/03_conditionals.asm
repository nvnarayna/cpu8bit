LDI 5
LBI 5
CMP

JZ 11
JC 8

LDI 1       // A > B
OUT
HLT

LDI 0       // A < B
OUT
HLT

LDI 2       // A == B
OUT
HLT

//Condition | Z | C | Output
//----------|---|---|--------
//A == B    | 1 | 0 | 2
//A < B     | 0 | 1 | 0
//A > B     | 0 | 0 | 1
