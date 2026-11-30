`ifndef ALU_V
`define ALU_V
`include "constants.v"
module alu(
    input wire [7:0] a,
    input wire [7:0] b,
    input wire [3:0] op,
    output reg [7:0] result
);
    always @(*) begin
        case (op)
            ALU_OP_ADD: result = a + b;
            ALU_OP_SUB: result = a - b;
            ALU_OP_AND: result = a & b;
            ALU_OP_OR: result = a | b;
            ALU_OP_XOR: result = a ^ b;
            ALU_OP_NOT: result = ~a;    
            ALU_OP_SHL: result = a << 1; 
            ALU_OP_SHR: result = a >> 1; 
            ALU_OP_INC: result = a + 1; 
            ALU_OP_DEC: result = a - 1; 
            ALU_OP_MVB: result = b;
            ALU_OP_MVA: result = a; // NOP
            default: result = a; // No operation, just move a to result
        endcase
    end
endmodule
`endif
