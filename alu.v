always @(*) begin
    tmp    = 9'b0;
    result = a;
    carry  = 0;
    zero   = 0;

    case (op)
        `ADD: begin
            tmp = {1'b0,a} + {1'b0,b};
            result = tmp[7:0];
            carry = tmp[8];
            zero  = (result == 0);
        end

        `SUB: begin
            tmp = {1'b0,a} - {1'b0,b};
            result = tmp[7:0];
            carry = tmp[8];
            zero  = (result == 0);
        end

        `AND: begin
            result = a & b;
            zero   = (result == 0);
        end

        `OR: begin
            result = a | b;
            zero   = (result == 0);
        end

        `CMP: begin
            tmp = {1'b0,a} - {1'b0,b};
            carry = tmp[8];
            zero  = (tmp[7:0] == 0);
        end
    endcase
end