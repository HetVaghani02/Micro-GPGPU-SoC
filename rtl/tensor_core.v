module tensor_core (
    input clk,
    // 2x2 Weight Matrix (8-bit elements)
    input signed [7:0] w1, input signed [7:0] w2,
    input signed [7:0] w3, input signed [7:0] w4,
    // 2-element Activation Vector (8-bit elements)
    input signed [7:0] a1, input signed [7:0] a2,
    // 2-element Output Vector (16-bit)
    output reg signed [15:0] out1, output reg signed [15:0] out2
);
    always @(posedge clk) begin
        out1 <= (w1 * a1) + (w2 * a2);
        out2 <= (w3 * a1) + (w4 * a2);
    end
endmodule
