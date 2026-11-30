`ifndef IDU_V
`define IDU_V
`include "constants.v"

module idu(
    input wire [15:0] a,
    output reg [15:0] result,
    input wire [1:0] op
);
    always @(*) begin
        case (op)
            IDU_OP_INC: result = a + 1; // Increment
            IDU_OP_DEC: result = a - 1; // Decrement
            default: result = a;
        endcase
    end
endmodule
`endif
