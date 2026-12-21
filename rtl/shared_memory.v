module shared_memory (
    input clk,
    input write_enable,
    input [7:0] addr,
    input [255:0] write_data,
    output reg [255:0] read_data
);
    reg [255:0] bram_array [255:0];

    always @(posedge clk) begin
        if (write_enable) begin
            bram_array[addr] <= write_data;
        end
        read_data <= bram_array[addr];
    end
endmodule
