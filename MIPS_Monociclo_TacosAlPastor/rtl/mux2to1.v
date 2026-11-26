// Multiplexor 2 a 1 parametrizable
module mux2to1 #(
    parameter WIDTH = 32
)(
    input [WIDTH-1:0] d0,
    input [WIDTH-1:0] d1,
    input sel,
    output [WIDTH-1:0] y
);
    assign y = sel ? d1 : d0;
endmodule
