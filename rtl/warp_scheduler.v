module warp_scheduler (
    input clk,
    input reset,
    input start,
    output reg done,
    output reg [31:0] fetch_addr,
    input [31:0] fetch_instruction,
    output reg [3:0] decoded_opcode,
    output reg reg_write_enable,
    output reg [3:0] reg_read_addr1,
    output reg [3:0] reg_read_addr2,
    output reg [3:0] reg_write_addr
);
    localparam IDLE    = 2'b00;
    localparam FETCH   = 2'b01;
    localparam DECODE  = 2'b10;
    localparam EXECUTE = 2'b11;

    reg [1:0] state, next_state;
    reg [31:0] program_counter;

    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE;
            program_counter <= 32'd0;
        end else begin
            state <= next_state;
            if (state == EXECUTE) begin
                program_counter <= program_counter + 32'd4;
            end
        end
    end

    always @(*) begin
        next_state = state;
        done = 1'b0;
        reg_write_enable = 1'b0;
        fetch_addr = program_counter;
        decoded_opcode = 4'b0000;

        case (state)
            IDLE: begin
                if (start) next_state = FETCH;
            end
            FETCH: begin
                fetch_addr = program_counter;
                next_state = DECODE;
            end
            DECODE: begin
                if (fetch_instruction[31:28] == 4'b1111) begin
                    done = 1'b1;
                    next_state = IDLE;
                end else begin
                    next_state = EXECUTE;
                end
            end
            EXECUTE: begin
                decoded_opcode = fetch_instruction[31:28];
                reg_write_addr = fetch_instruction[27:24];
                reg_read_addr1 = fetch_instruction[23:20];
                reg_read_addr2 = fetch_instruction[19:16];
                reg_write_enable = 1'b1;
                next_state = FETCH;
            end
        endcase
    end
endmodule
