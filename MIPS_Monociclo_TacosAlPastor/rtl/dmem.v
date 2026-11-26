// Memoria de datos (RAM 256 x 32 bits)
module dmem (
    input clk,
    input mem_write,
    input mem_read,
    input [31:0] addr,
    input [31:0] write_data,
    output [31:0] read_data
);
    reg [31:0] ram [0:255];
    integer i;

    initial begin
        for (i = 0; i < 256; i = i + 1)
            ram[i] = 32'h00000000;
        $readmemh("dmem.mem", ram);
    end

    always @(posedge clk) begin
        if (mem_write)
            ram[addr[9:2]] <= write_data;
    end

    assign read_data = mem_read ? ram[addr[9:2]] : 32'h00000000;
endmodule
