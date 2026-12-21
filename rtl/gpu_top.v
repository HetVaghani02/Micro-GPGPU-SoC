module gpu_top (
    input clk,
    input reset,
    output [31:0] bram_addr,
    input  [31:0] bram_din,
    output [31:0] bram_dout,
    output [3:0]  bram_we,
    input start,
    output done
);
    wire [3:0] sm_opcode;
    wire sm_reg_we;
    wire [3:0] sm_reg_r1, sm_reg_r2, sm_reg_waddr;

    assign bram_dout = 32'd0;
    assign bram_we = 4'b0000;

    warp_scheduler scheduler (
        .clk(clk),
        .reset(reset),
        .start(start),
        .done(done),
        .fetch_addr(bram_addr),
        .fetch_instruction(bram_din),
        .decoded_opcode(sm_opcode),
        .reg_write_enable(sm_reg_we),
        .reg_read_addr1(sm_reg_r1),
        .reg_read_addr2(sm_reg_r2),
        .reg_write_addr(sm_reg_waddr)
    );

    genvar k;
    generate
        for (k = 0; k < 4; k = k + 1) begin : sms
            streaming_multiprocessor sm_inst (
                .clk(clk),
                .opcode(sm_opcode),
                .sm_cuda_a(256'd0),
                .sm_cuda_b(256'd0),
                .sm_cuda_out(),
                .rt_ray(48'd0),
                .rt_norm(48'd0),
                .rt_hit()
            );
        end
    endgenerate
endmodule
