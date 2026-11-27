
module PC (
    input wire clk,
    input wire reset,
    input wire enable,
    input wire increment,
    input wire [7:0] data_in,
    output reg [7:0] data_out
);

always @(posedge clk) begin
    if (reset)
        data_out <= 8'd0;
    else if (enable)
        data_out <= data_in;
    else if (increment)
        data_out <= data_out + 8'd1;
end

endmodule
