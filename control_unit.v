`include "isa.vh"
module control_unit (
    input  [3:0] opcode,
    input        zero, carry,
    output reg   we_a, we_b,      // write reg A or B
    output reg   mem_we,           // write memory
    output reg   out_en, halt,
    output reg [1:0] a_src,        // what feeds reg A: 0=imm 1=mem 2=alu
    output reg       b_src,        // what feeds reg B: 0=imm 1=mem
    output reg       do_jump
);
    // a_src values
    localparam A_IMM = 2'd0;
    localparam A_MEM = 2'd1;
    localparam A_ALU = 2'd2;

    always @(*) begin
        // safe defaults — everything off
        we_a = 0; we_b = 0; mem_we = 0;
        out_en = 0; halt = 0; do_jump = 0;
        a_src = A_IMM; b_src = 0;

        case (opcode)
            `NOP: ;
            `LDI: begin we_a = 1; a_src = A_IMM; end
            `LBI: begin we_b = 1; b_src = 0;     end
            `ADD: begin we_a = 1; a_src = A_ALU;  end
            `SUB: begin we_a = 1; a_src = A_ALU;  end
            `AND: begin we_a = 1; a_src = A_ALU;  end
            `OR:  begin we_a = 1; a_src = A_ALU;  end
            `CMP: ;                               // flags set in ALU, no writeback
            `OUT: begin out_en = 1;               end
            `STA: begin mem_we = 1;               end
            `LDA: begin we_a = 1; a_src = A_MEM;  end
            `LDB: begin we_b = 1; b_src = 1;      end
            `JMP: begin do_jump = 1;               end
            `JZ:  begin do_jump = zero;            end
            `JC:  begin do_jump = carry;           end
            `HLT: begin halt = 1;                  end
        endcase
    end
endmodule