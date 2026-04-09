module cpu (
    input        clk, rst,
    output reg [7:0] out_data,
    output reg       out_valid,
    output reg       halted_out,
    // Debug outputs
    output [7:0] pc_out, ir_out,
    output       state_out,
    output [7:0] reg_a_out, reg_b_out,
    output       zero_out, carry_out
);
    // FSM states
    localparam FETCH   = 1'b0;
    localparam EXECUTE = 1'b1;
    reg state;

    reg [7:0] pc, ir;
    reg       halted;
    reg       zero_r, carry_r;   // registered flags

    // internal wires
    wire [7:0] mem_out, reg_a, reg_b, alu_result;
    wire       alu_zero, alu_carry;
    wire       we_a, we_b, mem_we, out_en, halt, do_jump;
    wire [1:0] a_src;
    wire       b_src;

    // memory address: PC during fetch, operand during execute
    wire [7:0] mem_addr = (state == FETCH) ? pc : {4'b0, ir[3:0]};

    // what goes into reg A
    wire [7:0] a_in = (a_src == 2'd2) ? alu_result   // from ALU
                    : (a_src == 2'd1) ? mem_out       // from memory
                    :                   {4'b0, ir[3:0]}; // immediate

    // what goes into reg B
    wire [7:0] b_in = b_src ? mem_out : {4'b0, ir[3:0]};

    // only write registers/memory during EXECUTE
    wire do_exec = (state == EXECUTE) && !halted;

    memory       mem0 (.clk(clk), .addr(mem_addr),
                       .data_in(reg_a), .we(mem_we && do_exec),
                       .data_out(mem_out));

    regfile      regs (.clk(clk), .rst(rst),
                       .data_a(a_in), .data_b(b_in),
                       .we_a(we_a && do_exec),
                       .we_b(we_b && do_exec),
                       .reg_a(reg_a), .reg_b(reg_b));

    alu          alu0 (.a(reg_a), .b(reg_b), .op(ir[7:4]),
                       .result(alu_result),
                       .zero(alu_zero), .carry(alu_carry));

    control_unit cu0  (.opcode(ir[7:4]),
                       .zero(zero_r), .carry(carry_r),
                       .we_a(we_a), .we_b(we_b), .mem_we(mem_we),
                       .out_en(out_en), .halt(halt),
                       .a_src(a_src), .b_src(b_src),
                       .do_jump(do_jump));

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pc <= 0; ir <= 0; state <= FETCH;
            halted <= 0; out_valid <= 0;
            zero_r <= 0; carry_r <= 0;
            halted_out <= 0;
        end
        else begin
            halted_out <= halted;
            out_valid <= 0;

            case (state)
                FETCH: begin
                    ir    <= mem_out;          // latch instruction
                    pc    <= pc + 1;
                    state <= EXECUTE;
                end
                EXECUTE: begin
                    if (halt)    halted    <= 1;
                    if (out_en)  begin out_data <= reg_a; out_valid <= 1; end
                    if (do_jump) pc        <= {4'b0, ir[3:0]};

                    // latch flags after any ALU operation
                    if (we_a && (ir[7:4] >= 4'h3 && ir[7:4] <= 4'h6)
                        || ir[7:4] == 4'hE) begin
                        zero_r  <= alu_zero;
                        carry_r <= alu_carry;
                    end

                    state <= FETCH;
                end
            endcase
        end
    end

    // Debug outputs
    assign pc_out = pc;
    assign ir_out = ir;
    assign state_out = state;
    assign reg_a_out = reg_a;
    assign reg_b_out = reg_b;
    assign zero_out = zero_r;
    assign carry_out = carry_r;
endmodule