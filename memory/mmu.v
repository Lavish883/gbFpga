`ifndef MMU_V
`define MMU_V
`include "constants.v"

module mmu(
    input clk,
    input wire [15:0] addr, // 16 bit address bus
    output reg [7:0] val    // meaning ready to read next t-cycle
);
    reg [7:0] rom [0:32767]; // 32kb rom 
    
    initial begin
        $readmemh(ROM_NAME, rom);
    end

    always @(posedge clk) begin
        // Read from ROM, no ROM banking for now
        if (addr <= 16'h7FFF ) begin
            val <= rom[addr[14:0]];
        end
    end

endmodule
`endif
