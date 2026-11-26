`timescale 1ns / 1ps
// Testbench del procesador monociclo MIPS de 32 bits
module tb_mips_monociclo;
    reg clk;
    reg rst;
    wire [31:0] pc_out;
    wire [31:0] instr_out;
    wire [31:0] alu_result_out;
    wire [31:0] write_data_reg_out;
    wire zero_out;
    wire pc_src_out;

    integer pass_count;
    integer fail_count;

    mips_monociclo dut (
        .clk(clk),
        .rst(rst),
        .pc_out(pc_out),
        .instr_out(instr_out),
        .alu_result_out(alu_result_out),
        .write_data_reg_out(write_data_reg_out),
        .zero_out(zero_out),
        .pc_src_out(pc_src_out)
    );

    // Reloj de 10 ns
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("mips_monociclo.vcd");
        $dumpvars(0, tb_mips_monociclo);

        pass_count = 0;
        fail_count = 0;

        // Reset inicial
        rst = 1;
        @(posedge clk);
        #1;
        rst = 0;
        #1;

        // 1. add $t3, $t0, $t1 -> 20 + 10 = 30 (0x1E)
        @(posedge clk); #1;
        if (dut.u_regfile.regs[11] === 32'h0000001E) begin
            $display("PASS 01 (add): $t3 = 0x%h", dut.u_regfile.regs[11]);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 01 (add): esperado 0x0000001E, obtenido 0x%h", dut.u_regfile.regs[11]);
            fail_count = fail_count + 1;
        end

        // 2. sub $t4, $t0, $t1 -> 20 - 10 = 10 (0x0A)
        @(posedge clk); #1;
        if (dut.u_regfile.regs[12] === 32'h0000000A) begin
            $display("PASS 02 (sub): $t4 = 0x%h", dut.u_regfile.regs[12]);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 02 (sub): esperado 0x0000000A, obtenido 0x%h", dut.u_regfile.regs[12]);
            fail_count = fail_count + 1;
        end

        // 3. and $t5, $s1, $s2 -> 0x00000F0F
        @(posedge clk); #1;
        if (dut.u_regfile.regs[13] === 32'h00000F0F) begin
            $display("PASS 03 (and): $t5 = 0x%h", dut.u_regfile.regs[13]);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 03 (and): esperado 0x00000F0F, obtenido 0x%h", dut.u_regfile.regs[13]);
            fail_count = fail_count + 1;
        end

        // 4. or $t6, $s1, $s2 -> 0x0000FF0F
        @(posedge clk); #1;
        if (dut.u_regfile.regs[14] === 32'h0000FF0F) begin
            $display("PASS 04 (or): $t6 = 0x%h", dut.u_regfile.regs[14]);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 04 (or): esperado 0x0000FF0F, obtenido 0x%h", dut.u_regfile.regs[14]);
            fail_count = fail_count + 1;
        end

        // 5. slt $t7, $t2, $t1 -> (-5 < 10) = 1
        @(posedge clk); #1;
        if (dut.u_regfile.regs[15] === 32'h00000001) begin
            $display("PASS 05 (slt true): $t7 = 0x%h", dut.u_regfile.regs[15]);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 05 (slt true): esperado 0x00000001, obtenido 0x%h", dut.u_regfile.regs[15]);
            fail_count = fail_count + 1;
        end

        // 6. slt $s3, $t1, $t2 -> (10 < -5) = 0
        @(posedge clk); #1;
        if (dut.u_regfile.regs[19] === 32'h00000000) begin
            $display("PASS 06 (slt false): $s3 = 0x%h", dut.u_regfile.regs[19]);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 06 (slt false): esperado 0x00000000, obtenido 0x%h", dut.u_regfile.regs[19]);
            fail_count = fail_count + 1;
        end

        // 7. add $zero, $t0, $t1 -> $zero debe seguir en 0
        @(posedge clk); #1;
        if (dut.u_regfile.regs[0] === 32'h00000000) begin
            $display("PASS 07 ($zero): $zero = 0x%h", dut.u_regfile.regs[0]);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 07 ($zero): esperado 0x00000000, obtenido 0x%h", dut.u_regfile.regs[0]);
            fail_count = fail_count + 1;
        end

        // 8. addi $s4, $t0, -5 -> 20 + (-5) = 15 (0x0F)
        @(posedge clk); #1;
        if (dut.u_regfile.regs[20] === 32'h0000000F) begin
            $display("PASS 08 (addi neg): $s4 = 0x%h", dut.u_regfile.regs[20]);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 08 (addi neg): esperado 0x0000000F, obtenido 0x%h", dut.u_regfile.regs[20]);
            fail_count = fail_count + 1;
        end

        // 9. slti $s5, $t2, -2 -> (-5 < -2) = 1
        @(posedge clk); #1;
        if (dut.u_regfile.regs[21] === 32'h00000001) begin
            $display("PASS 09 (slti neg): $s5 = 0x%h", dut.u_regfile.regs[21]);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 09 (slti neg): esperado 0x00000001, obtenido 0x%h", dut.u_regfile.regs[21]);
            fail_count = fail_count + 1;
        end

        // 10. andi $s6, $t2, 0x800F -> extension con ceros = 0x0000800B
        @(posedge clk); #1;
        if (dut.u_regfile.regs[22] === 32'h0000800B) begin
            $display("PASS 10 (andi): $s6 = 0x%h", dut.u_regfile.regs[22]);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 10 (andi): esperado 0x0000800B, obtenido 0x%h", dut.u_regfile.regs[22]);
            fail_count = fail_count + 1;
        end

        // 11. ori $s7, $t1, 0x80F0 -> extension con ceros = 0x000080FA
        @(posedge clk); #1;
        if (dut.u_regfile.regs[23] === 32'h000080FA) begin
            $display("PASS 11 (ori): $s7 = 0x%h", dut.u_regfile.regs[23]);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 11 (ori): esperado 0x000080FA, obtenido 0x%h", dut.u_regfile.regs[23]);
            fail_count = fail_count + 1;
        end

        // 12. sw $t3, 8($s0) -> guarda 0x1E en Mem[0x18] (ram[6])
        @(posedge clk); #1;
        if (dut.u_dmem.ram[6] === 32'h0000001E) begin
            $display("PASS 12 (sw): Mem[0x18] = 0x%h", dut.u_dmem.ram[6]);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 12 (sw): esperado 0x0000001E, obtenido 0x%h", dut.u_dmem.ram[6]);
            fail_count = fail_count + 1;
        end

        // 13. lw $t8, 0($s0) -> lee 0x12345678 de Mem[0x10]
        @(posedge clk); #1;
        if (dut.u_regfile.regs[24] === 32'h12345678) begin
            $display("PASS 13 (lw): $t8 = 0x%h", dut.u_regfile.regs[24]);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 13 (lw): esperado 0x12345678, obtenido 0x%h", dut.u_regfile.regs[24]);
            fail_count = fail_count + 1;
        end

        // 14. beq $t0, $t1, 2 -> no tomado, PC avanza a 0x38
        @(posedge clk); #1;
        if (pc_out === 32'h00000038) begin
            $display("PASS 14 (beq no tomado): PC = 0x%h", pc_out);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 14 (beq no tomado): esperado 0x00000038, obtenido 0x%h", pc_out);
            fail_count = fail_count + 1;
        end

        // 15. beq $t1, $t4, 1 -> tomado, salta a PC = 0x40
        @(posedge clk); #1;
        if (pc_out === 32'h00000040) begin
            $display("PASS 15 (beq tomado): PC = 0x%h", pc_out);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 15 (beq tomado): esperado 0x00000040, obtenido 0x%h", pc_out);
            fail_count = fail_count + 1;
        end

        // 16. j 0x000004C -> salto directo a PC = 0x4C
        @(posedge clk); #1;
        if (pc_out === 32'h0000004C) begin
            $display("PASS 16 (j): PC = 0x%h", pc_out);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 16 (j): esperado 0x0000004C, obtenido 0x%h", pc_out);
            fail_count = fail_count + 1;
        end

        // 17. add $t9, $t0, $t4 -> $t9 = 0x1E (confirma que se saltaron las centinelas)
        @(posedge clk); #1;
        if (dut.u_regfile.regs[25] === 32'h0000001E) begin
            $display("PASS 17 (post-salto): $t9 = 0x%h", dut.u_regfile.regs[25]);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL 17 (post-salto): esperado 0x0000001E, obtenido 0x%h", dut.u_regfile.regs[25]);
            fail_count = fail_count + 1;
        end

        $display("Total: %0d pasadas, %0d fallidas", pass_count, fail_count);
        $finish;
    end
endmodule
