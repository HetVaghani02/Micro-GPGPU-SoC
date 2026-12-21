module rt_core(
    input clk,
    // 3D Ray Vector
    input signed [15:0] ray_x, input signed [15:0] ray_y, input signed [15:0] ray_z,
    // 3D Surface Normal Vector
    input signed [15:0] norm_x, input signed [15:0] norm_y, input signed [15:0] norm_z,
    // Hit Detection Output
    output reg signed [31:0] dot_product
);
    always @(posedge clk) begin
        dot_product <= (ray_x * norm_x) + (ray_y * norm_y) + (ray_z * norm_z);
    end
endmodule
