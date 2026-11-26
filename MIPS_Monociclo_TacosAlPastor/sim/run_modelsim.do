# Script de automatización para ModelSim / QuestaSim
if {[file exists work]} {
    vdel -lib work -all
}
vlib work
vmap work work
vlog ../rtl/*.v tb_mips_monociclo.v
vsim -voptargs=+acc work.tb_mips_monociclo
add wave -divider "Reloj y Control de Flujo"
add wave -hex /tb_mips_monociclo/clk
add wave -hex /tb_mips_monociclo/rst
add wave -hex /tb_mips_monociclo/pc_out
add wave -hex /tb_mips_monociclo/instr_out
add wave -hex /tb_mips_monociclo/dut/pc_next
add wave -divider "Señales de Control"
add wave /tb_mips_monociclo/dut/reg_dst
add wave /tb_mips_monociclo/dut/jump
add wave /tb_mips_monociclo/dut/branch
add wave /tb_mips_monociclo/dut/mem_read
add wave /tb_mips_monociclo/dut/mem_to_reg
add wave -bin /tb_mips_monociclo/dut/alu_op
add wave /tb_mips_monociclo/dut/mem_write
add wave /tb_mips_monociclo/dut/alu_src
add wave /tb_mips_monociclo/dut/reg_write
add wave /tb_mips_monociclo/dut/ext_op
add wave -bin /tb_mips_monociclo/dut/alu_ctrl
add wave /tb_mips_monociclo/zero_out
add wave /tb_mips_monociclo/pc_src_out
add wave -divider "Buses de Datos y ALU"
add wave -hex /tb_mips_monociclo/dut/reg_rd1
add wave -hex /tb_mips_monociclo/dut/reg_rd2
add wave -hex /tb_mips_monociclo/dut/imm_ext
add wave -hex /tb_mips_monociclo/dut/alu_src_b
add wave -hex /tb_mips_monociclo/alu_result_out
add wave -hex /tb_mips_monociclo/write_data_reg_out
run -all
wave zoom full
