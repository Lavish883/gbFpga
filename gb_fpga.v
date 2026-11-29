`include "constants.v"
`include "ppu/ppu.v"
`include "cpu/cpu.v"
`include "memory/mmu.v"

module gb_fpga_top(
  input clk, 
  output [31:0] rgba,
  output [7:0] LY,
  output wire [7:0] memory_val
);
  // combine signals for RGB output
  wire [7:0] r = {8{1'b1}};
  wire [7:0] g = {8{1'b0}};
  wire [7:0] b = {8{1'b0}};
  wire [7:0] a = {8{1'b1}};
  wire [7:0] reg8_out_1;


  // For MMU
  wire [15:0] memory_addr_cpu;
  wire [15:0] memory_addr_ppu;
  // wire [7:0] memory_val;

  // For now, later make it so that the CPU and PPU can't access the same memory more strictly 
  wire [15:0] memory_addr = (memory_addr_cpu != 16'h0000) ? memory_addr_cpu : memory_addr_ppu;

  ppu ppu_inst(
    .clk(clk),
    .reset(1'b0),
    .LY(LY),
    .memory_addr(memory_addr_ppu),
    .memory_val(memory_val)
  );

  cpu cpu_inst(
    .clk(clk),
    .reset(1'b0),
    .reg8_out_1(reg8_out_1),
    .memory_addr(memory_addr_cpu),
    .memory_val(memory_val)
  );
  
  mmu mmu_inst(
    .clk(clk),
    .addr(memory_addr),
    .val(memory_val)
  );

  assign rgba = { a, LY ^ 8'hF0, LY & 8'hF0, LY | 8'hF0};

endmodule
