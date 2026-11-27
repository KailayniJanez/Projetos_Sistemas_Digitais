module ULA (
    input wire [15:0] entrada_A,
    input wire [15:0] entrada_B,
    output wire [15:0] resultado,
    output wire negativo
);

assign resultado = entrada_A + entrada_B;
assign negativo = resultado[15];

endmodule
