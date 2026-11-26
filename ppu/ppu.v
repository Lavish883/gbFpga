`include "ppu/ly_driver.v"

`ifndef PPU_V
`define PPU_V

module ppu(
  input clk,
  input reset,
  input [7:0] memory_val,
  output wire [15:0] memory_addr,
  output reg [7:0] LY
);
  // Drives the LY register
  ly_driver ly_driver_inst(
    .clk(clk),
    .reset(reset),
    .LY(LY)
  );
  
endmodule

`endif
