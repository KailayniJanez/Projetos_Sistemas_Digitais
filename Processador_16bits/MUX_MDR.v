
module MUX_MDR (
    input wire [15:0] MEM_data,
    input wire [15:0] AC_data,
    input wire sel,
    output wire [15:0] data_out
);

assign data_out = sel ? AC_data : MEM_data;

endmodule
