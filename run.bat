iverilog -o cpu_sim cpu_tb.v cpu.v alu.v registers.v memory.v control_unit.v
vvp cpu_sim