module control_unit (
    input      [7:0] instruction,
    input            zero, carry,
    output reg       load_a, load_b, mem_we,
    output reg [2:0] alu_op,
    output reg       alu_en, out_en, jmp, load_mem, store_mem,
    output reg [7:0] jump_addr
);
    // Instruction format: [7:4] = opcode, [3:0] = operand
    always @(*) begin
        // defaults
        {load_a, load_b, mem_we, alu_en, out_en, jmp, load_mem, store_mem} = 8'b0;
        alu_op = 3'b0;
        jump_addr = 8'b0;
        case (instruction[7:4])
            4'h1: begin load_a = 1; end             // LDA imm
            4'h2: begin load_b = 1; end             // LDB imm
            4'h3: begin alu_op = 3'b000; alu_en = 1; load_a = 1; end  // ADD
            4'h4: begin alu_op = 3'b001; alu_en = 1; load_a = 1; end  // SUB
            4'h5: begin alu_op = 3'b010; alu_en = 1; load_a = 1; end  // AND
            4'h6: begin alu_op = 3'b011; alu_en = 1; load_a = 1; end  // OR
            4'h7: begin out_en = 1; end             // OUT
            4'h8: begin alu_op = 3'b001; alu_en = 1; end  // CMP
            4'h9: begin jmp = 1; jump_addr = {4'b0, instruction[3:0]}; end  // JMP
            4'hA: begin if (zero) begin jmp = 1; jump_addr = {4'b0, instruction[3:0]}; end end  // JZ
            4'hB: begin if (carry) begin jmp = 1; jump_addr = {4'b0, instruction[3:0]}; end end  // JC
            4'hC: begin store_mem = 1; end  // STA
            4'hD: begin load_a = 1; load_mem = 1; end  // LDA mem
            4'hE: begin load_b = 1; load_mem = 1; end  // LDB mem
            4'hF: begin end                         // HLT
        endcase
    end
endmodule