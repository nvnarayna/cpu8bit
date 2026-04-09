module registers (
    input        clk, rst,
    input  [7:0] data_in,
    input        load_a, load_b,
    output reg [7:0] reg_a, reg_b
);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            reg_a <= 0; reg_b <= 0;
        end else begin
            if (load_a) reg_a <= data_in;
            if (load_b) reg_b <= data_in;
        end
    end
endmodule