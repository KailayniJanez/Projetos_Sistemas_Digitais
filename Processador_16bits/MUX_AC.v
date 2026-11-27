
module MUX_AC (
    input wire [15:0] MDR_data,
    input wire [15:0] ULA_result,
    input wire sel,
    output wire [15:0] data_out
);

assign data_out = sel ? ULA_result : MDR_data;

endmodule
