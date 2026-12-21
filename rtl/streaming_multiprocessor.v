module streaming_multiprocessor (
    input clk,
    input [3:0] opcode,
    input [255:0] sm_cuda_a,
    input [255:0] sm_cuda_b,
    output [255:0] sm_cuda_out,
    input [47:0] rt_ray,
    input [47:0] rt_norm,
    output [31:0] rt_hit
);
    genvar j;
    generate
        for (j = 0; j < 4; j = j + 1) begin : warps
            warp_unit warp_inst (
                .clk(clk),
                .opcode(opcode),
                .cuda_a_vec(sm_cuda_a[j*64 +: 64]),
                .cuda_b_vec(sm_cuda_b[j*64 +: 64]),
                .cuda_out_vec(sm_cuda_out[j*64 +: 64])
            );
        end
    endgenerate

    rt_core rt_inst (
        .clk(clk),
        .ray_x(rt_ray[15:0]), .ray_y(rt_ray[31:16]), .ray_z(rt_ray[47:32]),
        .norm_x(rt_norm[15:0]), .norm_y(rt_norm[31:16]), .norm_z(rt_norm[47:32]),
        .dot_product(rt_hit)
    );
endmodule
