module vector_register_file (
    input clk,
    input write_enable,
    input [3:0] read_addr1,
    input [3:0] read_addr2,
    input [3:0] write_addr,
    input [63:0] write_data,
    output [63:0] read_data1,
    output [63:0] read_data2
);
    reg [63:0] registers [15:0];

    assign read_data1 = registers[read_addr1];
    assign read_data2 = registers[read_addr2];

    always @(posedge clk) begin
        if (write_enable) begin
            registers[write_addr] <= write_data;
        end
    end
endmodule
