iverilog -o out/cpu_sim cpu_tb.v cpu.v alu.v registers.v memory.v control_unit.v
vvp out/cpu_sim