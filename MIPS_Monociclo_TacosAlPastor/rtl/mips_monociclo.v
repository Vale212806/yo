
module mips_monociclo (
    input clk,
    input rst,
    output [31:0] pc_out,
    output [31:0] instr_out,
    output [31:0] alu_result_out,
    output [31:0] write_data_reg_out,
    output zero_out,
    output pc_src_out
);
    wire [31:0] pc_current, pc_plus_4, pc_branch, pc_jump;
    wire [31:0] pc_mux_branch_out, pc_next;
    wire [31:0] instr, reg_rd1, reg_rd2, reg_wd;
    wire [31:0] imm_ext, imm_shifted, alu_src_b, alu_result, mem_read_data;
    wire [4:0]  write_reg;
    wire [2:0]  alu_op;
    wire [3:0]  alu_ctrl;
    wire reg_dst, jump, branch, mem_read, mem_to_reg;
    wire mem_write, alu_src, reg_write, ext_op, zero, pc_src;

    // Logica de PC y saltos
    pc u_pc (
        .clk(clk),
        .rst(rst),
        .pc_next(pc_next),
        .pc_current(pc_current)
    );

    adder32 u_adder_pc4 (
        .a(pc_current),
        .b(32'd4),
        .y(pc_plus_4)
    );

    assign imm_shifted = {imm_ext[29:0], 2'b00};

    adder32 u_adder_branch (
        .a(pc_plus_4),
        .b(imm_shifted),
        .y(pc_branch)
    );

    assign pc_src  = branch & zero;
    assign pc_jump = {pc_plus_4[31:28], instr[25:0], 2'b00};

    mux2to1 #(.WIDTH(32)) u_mux_branch (
        .d0(pc_plus_4),
        .d1(pc_branch),
        .sel(pc_src),
        .y(pc_mux_branch_out)
    );

    mux2to1 #(.WIDTH(32)) u_mux_jump (
        .d0(pc_mux_branch_out),
        .d1(pc_jump),
        .sel(jump),
        .y(pc_next)
    );

    // Memoria de instrucciones
    imem u_imem (
        .addr(pc_current),
        .instr(instr)
    );

    // Unidad de control
    control_unit u_control (
        .opcode(instr[31:26]),
        .reg_dst(reg_dst),
        .jump(jump),
        .branch(branch),
        .mem_read(mem_read),
        .mem_to_reg(mem_to_reg),
        .alu_op(alu_op),
        .mem_write(mem_write),
        .alu_src(alu_src),
        .reg_write(reg_write),
        .ext_op(ext_op)
    );

    // Banco de registros
    mux2to1 #(.WIDTH(5)) u_mux_regdst (
        .d0(instr[20:16]),
        .d1(instr[15:11]),
        .sel(reg_dst),
        .y(write_reg)
    );

    regfile u_regfile (
        .clk(clk),
        .rst(rst),
        .reg_write(reg_write),
        .ra1(instr[25:21]),
        .ra2(instr[20:16]),
        .wa(write_reg),
        .wd(reg_wd),
        .rd1(reg_rd1),
        .rd2(reg_rd2)
    );

    // Extensor de inmediato y ALU
    imm_extender u_imm_ext (
        .imm_in(instr[15:0]),
        .ext_op(ext_op),
        .imm_out(imm_ext)
    );

    mux2to1 #(.WIDTH(32)) u_mux_alusrc (
        .d0(reg_rd2),
        .d1(imm_ext),
        .sel(alu_src),
        .y(alu_src_b)
    );

    alu_control u_alu_ctrl (
        .alu_op(alu_op),
        .funct(instr[5:0]),
        .alu_ctrl(alu_ctrl)
    );

    alu u_alu (
        .a(reg_rd1),
        .b(alu_src_b),
        .alu_ctrl(alu_ctrl),
        .result(alu_result),
        .zero(zero)
    );

    // Memoria de datos y write-back
    dmem u_dmem (
        .clk(clk),
        .mem_write(mem_write),
        .mem_read(mem_read),
        .addr(alu_result),
        .write_data(reg_rd2),
        .read_data(mem_read_data)
    );

    mux2to1 #(.WIDTH(32)) u_mux_memtoreg (
        .d0(alu_result),
        .d1(mem_read_data),
        .sel(mem_to_reg),
        .y(reg_wd)
    );

    // Senales de salida para monitoreo en simulacion
    assign pc_out             = pc_current;
    assign instr_out          = instr;
    assign alu_result_out     = alu_result;
    assign write_data_reg_out = reg_wd;
    assign zero_out           = zero;
    assign pc_src_out         = pc_src;
endmodule
