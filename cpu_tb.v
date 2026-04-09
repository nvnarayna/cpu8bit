`timescale 1ns/1ps
module cpu_tb;
    reg  clk = 0, rst = 1;
    wire [7:0] out;
    wire       out_valid, halted;
    // Debug wires
    wire [7:0] pc, ir, reg_a, reg_b;
    wire       state, zero, carry;

    cpu dut (.clk(clk), .rst(rst), .out_data(out), .out_valid(out_valid), .halted_out(halted),
             .pc_out(pc), .ir_out(ir), .state_out(state), .reg_a_out(reg_a), .reg_b_out(reg_b),
             .zero_out(zero), .carry_out(carry));

    function [8*5:1] opcode_name;
        input [3:0] op;
        begin
            case (op)
                4'h0: opcode_name = "NOP";
                4'h1: opcode_name = "LDI";
                4'h2: opcode_name = "LBI";
                4'h3: opcode_name = "ADD";
                4'h4: opcode_name = "SUB";
                4'h5: opcode_name = "AND";
                4'h6: opcode_name = "OR";
                4'h7: opcode_name = "OUT";
                4'h8: opcode_name = "STA";
                4'h9: opcode_name = "LDA";
                4'hA: opcode_name = "LDB";
                4'hB: opcode_name = "JMP";
                4'hC: opcode_name = "JZ";
                4'hD: opcode_name = "JC";
                4'hE: opcode_name = "CMP";
                4'hF: opcode_name = "HLT";
                default: opcode_name = "???";
            endcase
        end
    endfunction

    always @(posedge clk) begin
        if (!rst) begin
            $display("Time: %0t | State: %s | PC: %0d | IR: %h (%s %h) | A: %0d | B: %0d | Z: %b | C: %b | Halted: %b",
                     $time, state ? "EXEC" : "FETCH", pc, ir, opcode_name(ir[7:4]), ir[3:0], reg_a, reg_b, zero, carry, halted);
        end
    end

    always #5 clk = ~clk;

    initial begin
        $dumpfile("out/cpu.vcd");
        $dumpvars(0, cpu_tb);
        #20 rst = 0;
        // wait for halt
        @(posedge halted);
        $display("CPU HALTED");
        $finish;
    end

    always @(posedge clk)
        if (out_valid)
            $display("OUTPUT: %0d  (0x%h)", out, out);
endmodule