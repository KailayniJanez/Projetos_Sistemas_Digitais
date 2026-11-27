
module MUX_MAR (
    input wire [7:0] PC_data,
    input wire [7:0] IR_address,
    input wire sel,
    output wire [7:0] data_out
);

assign data_out = sel ? IR_address : PC_data;

endmodule
