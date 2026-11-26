// Extensor de inmediato de 16 a 32 bits
// ext_op = 0 -> extension con signo | ext_op = 1 -> extension con ceros
module imm_extender (
    input [15:0] imm_in,
    input ext_op,
    output [31:0] imm_out
);
    assign imm_out = ext_op ? {16'h0000, imm_in} : {{16{imm_in[15]}}, imm_in};
endmodule
