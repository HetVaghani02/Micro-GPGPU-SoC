`timescale 1ns / 1ps

module tb_gpu();
    reg clk;
    reg reset;
    reg start;
    wire done;

    wire [31:0] bram_addr;
    wire [31:0] bram_dout;
    wire [3:0] bram_we;
    reg [31:0] bram_din;

    gpu_top uut (
        .clk(clk),
        .reset(reset),
        .bram_addr(bram_addr),
        .bram_din(bram_din),
        .bram_dout(bram_dout),
        .bram_we(bram_we),
        .start(start),
        .done(done)
    );

    always #5 clk = ~clk;

    reg [31:0] mock_bram [0:15];

    always @(*) begin
        bram_din = mock_bram[bram_addr >> 2];
    end

    initial begin
        clk = 0;
        reset = 1;
        start = 0;

        mock_bram[0] = 32'h0123_0000; // ADD R1, R2, R3
        mock_bram[1] = 32'hF000_0000; // HALT

        #20;
        reset = 0;

        #20;
        start = 1;
        #10;
        start = 0;

        wait(done == 1);

        #50;
        $display("GPU Simulation Complete!");
        $stop;
    end
endmodule
