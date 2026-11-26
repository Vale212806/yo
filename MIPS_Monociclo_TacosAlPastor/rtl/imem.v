// Memoria de instrucciones (ROM 256 x 32 bits)
module imem (
    input [31:0] addr,
    output [31:0] instr
);
    reg [31:0] rom [0:255];
    integer i;

    initial begin
        for (i = 0; i < 256; i = i + 1)
            rom[i] = 32'h00000000;
        $readmemh("imem.mem", rom);
    end

    // Direccionamiento alineado a palabra (PC / 4)
    assign instr = rom[addr[9:2]];
endmodule
