// ALU de 32 bits (basada en MIPSALU de clase con SLT con signo)
module alu (
    input [31:0] a,
    input [31:0] b,
    input [3:0] alu_ctrl,
    output reg [31:0] result,
    output zero
);
    assign zero = (result == 32'd0);

    always @(*) begin
        case (alu_ctrl)
            4'd0:  result = a & b;
            4'd1:  result = a | b;
            4'd2:  result = a + b;
            4'd6:  result = a - b;
            4'd7:  result = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;
            4'd12: result = ~(a | b);
            default: result = 32'd0;
        endcase
    end
endmodule
