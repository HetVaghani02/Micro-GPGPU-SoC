module warp_unit (
    input clk,
    input [3:0] opcode,
    input [63:0] cuda_a_vec,
    input [63:0] cuda_b_vec,
    output [63:0] cuda_out_vec
);
    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : cuda_lanes
            cuda_core alu (
                .clk(clk),
                .opcode(opcode),
                .a(cuda_a_vec[i*16 +: 16]),
                .b(cuda_b_vec[i*16 +: 16]),
                .result(cuda_out_vec[i*16 +: 16])
            );
        end
    endgenerate

    // Instantiated with inputs tied to 0 to prevent compilation floating-port warnings
    tensor_core tcore (
        .clk(clk),
        .w1(8'd0), .w2(8'd0), .w3(8'd0), .w4(8'd0),
        .a1(8'd0), .a2(8'd0),
        .out1(), .out2()
    );
endmodule
