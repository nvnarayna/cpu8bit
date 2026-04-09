module cpu (
    input        clk, rst,
    output [7:0] out_data
);
    reg  [7:0] pc, ir;
    wire [7:0] mem_out, alu_result, reg_a, reg_b;
    wire        load_a, load_b, mem_we, alu_en, out_en, zero, carry, jmp, load_mem, store_mem;
    wire [2:0]  alu_op;
    wire [7:0]  jump_addr;

    wire [7:0] mem_addr = (load_mem || store_mem) ? {4'b0, ir[3:0]} : pc;

    memory       mem  (.clk(clk), .addr(mem_addr), .data_in(reg_a), .we(store_mem), .data_out(mem_out));
    control_unit cu   (.instruction(ir), .zero(zero), .carry(carry),
                       .load_a(load_a), .load_b(load_b),
                       .mem_we(mem_we), .alu_op(alu_op), .alu_en(alu_en), .out_en(out_en),
                       .jmp(jmp), .load_mem(load_mem), .store_mem(store_mem), .jump_addr(jump_addr));
    alu          alu0 (.a(reg_a), .b(reg_b), .op(alu_op), .result(alu_result),
                       .zero(zero), .carry_out(carry));
    registers    regs (.clk(clk), .rst(rst),
                       .data_in(alu_en ? alu_result : (load_mem ? mem_out : {4'b0, ir[3:0]})),
                       .load_a(load_a), .load_b(load_b),
                       .reg_a(reg_a), .reg_b(reg_b));

    always @(posedge clk or posedge rst) begin
        if (rst) begin pc <= 0; ir <= 0; end
        else     begin ir <= mem_out; if (jmp) pc <= jump_addr; else pc <= pc + 1; end
    end

    assign out_data = out_en ? reg_a : 8'bz;
endmodule