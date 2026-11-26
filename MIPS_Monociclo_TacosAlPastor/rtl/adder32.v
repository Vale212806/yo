// Sumador de 32 bits
module adder32 (
    input [31:0] a,
    input [31:0] b,
    output [31:0] y
);
    assign y = a + b;
endmodule
