`timescale 1ns/1ps
module cpu_tb;
    reg  clk = 0, rst = 1;
    wire [7:0] out;
    wire       out_valid;

    cpu dut (.clk(clk), .rst(rst), .out_data(out), .out_valid(out_valid));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("cpu.vcd");
        $dumpvars(0, cpu_tb);
        #20 rst = 0;
        #2000 $finish;
    end

    always @(posedge clk)
        if (out_valid)
            $display("OUTPUT: %0d  (0x%h)", out, out);
endmodule