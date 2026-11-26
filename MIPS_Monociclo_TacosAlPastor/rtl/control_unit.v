// Unidad de control principal del procesador monociclo MIPS
module control_unit (
    input [5:0] opcode,
    output reg reg_dst,
    output reg jump,
    output reg branch,
    output reg mem_read,
    output reg mem_to_reg,
    output reg [2:0] alu_op,
    output reg mem_write,
    output reg alu_src,
    output reg reg_write,
    output reg ext_op
);
    always @(*) begin
        // Valores por defecto
        reg_dst    = 1'b0;
        jump       = 1'b0;
        branch     = 1'b0;
        mem_read   = 1'b0;
        mem_to_reg = 1'b0;
        alu_op     = 3'b000;
        mem_write  = 1'b0;
        alu_src    = 1'b0;
        reg_write  = 1'b0;
        ext_op     = 1'b0;

        case (opcode)
            6'b000000: begin // Tipo R (add, sub, and, or, slt)
                reg_dst   = 1'b1;
                alu_op    = 3'b010;
                reg_write = 1'b1;
            end
            6'b001000: begin // addi
                alu_src   = 1'b1;
                alu_op    = 3'b000;
                reg_write = 1'b1;
                ext_op    = 1'b0;
            end
            6'b001010: begin // slti
                alu_src   = 1'b1;
                alu_op    = 3'b011;
                reg_write = 1'b1;
                ext_op    = 1'b0;
            end
            6'b001100: begin // andi
                alu_src   = 1'b1;
                alu_op    = 3'b100;
                reg_write = 1'b1;
                ext_op    = 1'b1;
            end
            6'b001101: begin // ori
                alu_src   = 1'b1;
                alu_op    = 3'b101;
                reg_write = 1'b1;
                ext_op    = 1'b1;
            end
            6'b100011: begin // lw
                alu_src    = 1'b1;
                mem_to_reg = 1'b1;
                reg_write  = 1'b1;
                mem_read   = 1'b1;
                alu_op     = 3'b000;
                ext_op     = 1'b0;
            end
            6'b101011: begin // sw
                alu_src   = 1'b1;
                mem_write = 1'b1;
                alu_op    = 3'b000;
                ext_op    = 1'b0;
            end
            6'b000100: begin // beq
                branch = 1'b1;
                alu_op = 3'b001;
                ext_op = 1'b0;
            end
            6'b000010: begin // j
                jump = 1'b1;
            end
            default: begin
                reg_dst    = 1'b0;
                jump       = 1'b0;
                branch     = 1'b0;
                mem_read   = 1'b0;
                mem_to_reg = 1'b0;
                alu_op     = 3'b000;
                mem_write  = 1'b0;
                alu_src    = 1'b0;
                reg_write  = 1'b0;
                ext_op     = 1'b0;
            end
        endcase
    end
endmodule
