    module memory (
        input        clk,
        input  [7:0] addr,
        input  [7:0] data_in,
        input        we,           // write enable
        output [7:0] data_out
    );
        reg [7:0] mem [0:255];
        initial $readmemh("program.hex", mem);   // load your program
        always @(posedge clk) if (we) mem[addr] <= data_in;
        assign data_out = mem[addr];
    endmodule