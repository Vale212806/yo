// Banco de 32 registros de 32 bits ($0 siempre vale 0)
module regfile (
    input clk,
    input rst,
    input reg_write,
    input [4:0] ra1,
    input [4:0] ra2,
    input [4:0] wa,
    input [31:0] wd,
    output [31:0] rd1,
    output [31:0] rd2
);
    reg [31:0] regs [0:31];
    reg [31:0] regs_init [0:31];
    integer i;

    initial begin
        for (i = 0; i < 32; i = i + 1) begin
            regs[i] = 32'h00000000;
            regs_init[i] = 32'h00000000;
        end
        $readmemh("reg_init.mem", regs_init);
        regs_init[0] = 32'h00000000;
        for (i = 0; i < 32; i = i + 1)
            regs[i] = regs_init[i];
    end

    always @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 32; i = i + 1)
                regs[i] <= regs_init[i];
            regs[0] <= 32'h00000000;
        end else if (reg_write && (wa != 5'd0)) begin
            regs[wa] <= wd;
        end
    end

    assign rd1 = (ra1 == 5'd0) ? 32'h00000000 : regs[ra1];
    assign rd2 = (ra2 == 5'd0) ? 32'h00000000 : regs[ra2];
endmodule
