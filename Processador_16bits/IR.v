module IR (
    input clk,
    input reset,
    input enable,
    input [15:0] data_in,
    output reg [15:0] data_out,
    output wire [7:0] opcode,
    output wire [7:0] address
);

    always @(posedge clk) begin
        if (reset)
            data_out <= 16'b0;
        else if (enable)
            data_out <= data_in;
    end

    assign opcode = data_out[15:8];
    assign address = data_out[7:0];

endmodule