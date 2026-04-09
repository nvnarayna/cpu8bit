`include "isa.vh"
module alu (
    input  [7:0] a, b,
    input  [3:0] op,
    output reg [7:0] result,
    output reg       zero, carry
);
    reg [8:0] tmp;
    always @(*) begin
        tmp    = 9'b0;
        result = a;
        carry  = 0;
        case (op)
            `ADD: begin tmp = {1'b0,a} + {1'b0,b}; result = tmp[7:0]; carry = tmp[8]; end
            `SUB: begin tmp = {1'b0,a} - {1'b0,b}; result = tmp[7:0]; carry = tmp[8]; end
            `AND: result = a & b;
            `OR:  result = a | b;
            `CMP: begin tmp = {1'b0,a} - {1'b0,b}; result = tmp[7:0]; carry = tmp[8]; end
            // `CMP: begin
            //     tmp = {1'b0,a} - {1'b0,b};
            //     carry = tmp[8];
            //     zero  = (tmp[7:0] == 8'b0);
            // end
        endcase
        zero = (result == 8'b0);
    end
endmodule