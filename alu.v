module alu (
    input  [7:0] a, b,
    input  [2:0] op,       // operation selector
    output reg [7:0] result,
    output zero, carry_out
);
    reg carry;
    always @(*) begin
        carry = 0;
        case (op)
            3'b000: {carry, result} = a + b;   // ADD
            3'b001: {carry, result} = a - b;   // SUB
            3'b010: result = a & b;             // AND
            3'b011: result = a | b;             // OR
            3'b100: result = a ^ b;             // XOR
            3'b101: result = ~a;                // NOT
            default: result = 8'b0;
        endcase
    end
    assign zero      = (result == 8'b0);
    assign carry_out = carry;
endmodule