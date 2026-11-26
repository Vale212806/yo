// Control secundario de ALU (decodifica alu_op y campo funct)
module alu_control (
    input [2:0] alu_op,
    input [5:0] funct,
    output reg [3:0] alu_ctrl
);
    always @(*) begin
        case (alu_op)
            3'b000: alu_ctrl = 4'd2; // ADD (lw, sw, addi)
            3'b001: alu_ctrl = 4'd6; // SUB (beq)
            3'b011: alu_ctrl = 4'd7; // SLT (slti)
            3'b100: alu_ctrl = 4'd0; // AND (andi)
            3'b101: alu_ctrl = 4'd1; // OR  (ori)
            3'b010: begin            // Tipo R
                case (funct)
                    6'b100000: alu_ctrl = 4'd2; // add
                    6'b100010: alu_ctrl = 4'd6; // sub
                    6'b100100: alu_ctrl = 4'd0; // and
                    6'b100101: alu_ctrl = 4'd1; // or
                    6'b101010: alu_ctrl = 4'd7; // slt
                    default:   alu_ctrl = 4'd2;
                endcase
            end
            default: alu_ctrl = 4'd2;
        endcase
    end
endmodule
