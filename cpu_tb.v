module cpu_tb;
    reg clk = 0, rst = 1;
    wire [7:0] out;
    integer cycle = 0;

    cpu dut (.clk(clk), .rst(rst), .out_data(out));

    always #5 clk = ~clk;       // 10ns clock period

    initial begin
        $dumpfile("cpu.vcd");
        $dumpvars(0, cpu_tb);
        $display("\n========== MEMORY DUMP ==========");
        dump_memory();
        $display("\n========== SIMULATION START ==========\n");
        #20 rst = 0;
        #1000 $finish;
    end

    // Monitor output changes
    always @(out) begin
        if (!rst) $display("[OUTPUT] Time: %0t | Out: %h (%d)", $time, out, out);
    end

    // Print state after each instruction completes
    always @(posedge clk) begin
        if ($time > 20) begin
            cycle = cycle + 1;
            #1; // Small delay to let all updates complete
            $display("[Cycle %0d] PC: %h | IR: %h | A: %h | B: %h | Opcode: %h | Operand: %h", 
                     cycle, dut.pc, dut.ir, dut.reg_a, dut.reg_b, dut.ir[7:4], dut.ir[3:0]);
            
            // Show control signals
            if (dut.load_a) $display("           ** LDA with data: %h", {4'b0, dut.ir[3:0]});
            if (dut.load_b) $display("           ** LDB with data: %h", {4'b0, dut.ir[3:0]});
            if (dut.load_mem) $display("           ** LOAD from mem[%h]", {4'b0, dut.ir[3:0]});
            if (dut.store_mem) $display("           ** STORE to mem[%h]: %h", dut.mem_addr, dut.reg_a);
            if (dut.alu_en) $display("           ** ALU op %h, result: %h", dut.alu_op, dut.alu_result);
            if (dut.jmp) $display("           ** JUMP to addr: %h", dut.jump_addr);
        end
    end

    task dump_memory();
        integer i;
        begin
            for (i = 0; i < 20; i = i + 1) begin
                $display("mem[%2d] = %h", i, dut.mem.mem[i]);
            end
        end
    endtask
endmodule
