module memory (
    input        clk,
    input  [7:0] addr, data_in,
    input        we,
    output [7:0] data_out
);
    reg [7:0] mem [0:255];
    initial $readmemh("out/program.hex", mem);
    always @(posedge clk) if (we) mem[addr] <= data_in;
    assign data_out = mem[addr];   // async read — instant, no clock needed
endmodule