module MDR (
    input wire clk,
    input wire reset,
    input wire enable,
    input wire [15:0] data_in,
    output reg [15:0] data_out
);

always @(posedge clk) begin
    if (reset)
        data_out <= 16'd0;
    else if (enable)
        data_out <= data_in;
end

endmodule
