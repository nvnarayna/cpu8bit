iverilog -o cpu_sim cpu_tb.v cpu.v alu.v regfile.v memory.v control_unit.v
vvp cpu_sim