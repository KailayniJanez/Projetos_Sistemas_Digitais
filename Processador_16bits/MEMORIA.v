
module MEMORIA (
    input wire clk,
    input wire [7:0] address,
    input wire [15:0] data_in,
    input wire we,
    output wire [15:0] data_out
);

reg [15:0] mem [0:255];

integer i;

// Inicializacao da memoria
initial begin
    for (i = 0; i < 256; i = i + 1)
        mem[i] = 16'h0000;

    // Programa
    mem[8'h00] = 16'h0210; // LOAD 10
    mem[8'h01] = 16'h0011; // ADD 11
    mem[8'h02] = 16'h0112; // STORE 12
    mem[8'h03] = 16'h0212; // LOAD 12
    mem[8'h04] = 16'h0304; // JUMP 04

    // Dados
    mem[8'h10] = 16'hAAAA; // B
    mem[8'h11] = 16'h5555; // C
    mem[8'h12] = 16'h0000; // A
end

// Leitura assincrona
assign data_out = mem[address];

// Escrita sincronizada com clock
always @(posedge clk) begin
    if (we)
        mem[address] <= data_in;
end

endmodule
