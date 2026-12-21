module cuda_core (
    input clk,
    input [3:0] opcode,
    input signed [15:0] a,
    input signed [15:0] b,
    output reg signed [15:0] result
);
    always @(posedge clk) begin
        case(opcode)
            4'b0000: result <= a + b;       // ADD
            4'b0001: result <= a - b;       // SUB
            4'b0010: result <= a * b;       // MUL (Maps to DSP slices)
            4'b0011: result <= a & b;       // AND
            4'b0100: result <= a | b;       // OR
            4'b0101: result <= a ^ b;       // XOR
            4'b0110: result <= a << 1;      // SLL
            default: result <= 16'd0;
        endcase
    end
endmodule
