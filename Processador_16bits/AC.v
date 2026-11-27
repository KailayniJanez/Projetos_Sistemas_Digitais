module AC (
    input clk,
    input reset,
    input enable,
    input [15:0] data_in,
    output reg [15:0] data_out,
    output wire negativo
);

    always @(posedge clk) begin
        if (reset)
            data_out <= 16'b0;
        else if (enable)
            data_out <= data_in;
    end

    assign negativo = data_out[15];

endmodule