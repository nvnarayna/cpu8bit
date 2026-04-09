module regfile (
    input        clk, rst,
    input  [7:0] data_a, data_b,
    input        we_a, we_b,
    output reg [7:0] reg_a, reg_b
);
    always @(posedge clk or posedge rst) begin
        if (rst) begin reg_a <= 0; reg_b <= 0; end
        else begin
            if (we_a) reg_a <= data_a;
            if (we_b) reg_b <= data_b;
        end
    end
endmodule