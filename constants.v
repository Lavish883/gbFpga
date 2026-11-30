`ifndef CONSTANTS_V
`define CONSTANTS_V

localparam ROM_NAME = "tests/bin/03_op_sp_hl.bin";
localparam REG_B = 4'd0;
localparam REG_C = 4'd1;
localparam REG_D = 4'd2;
localparam REG_E = 4'd3;
localparam REG_H = 4'd4;
localparam REG_L = 4'd5;
localparam REG_A = 4'd7;
localparam AT_HL = 4'd6; // Not a real register, but used to select memory location pointed by HL
localparam OPCODE_AT_HL = 3'd6; // not real
localparam REG_IR = 4'd8;
localparam REG_F = 4'd9;
localparam REG_Z = 4'd10; // Scratch register to make it easier to read/write to memory location pointed by HL

localparam ENABLED = 1'b1;
localparam DISABLED = 1'b0;

// IDU related constants
localparam IDU_OP_INC = 2'b00;
localparam IDU_OP_DEC = 2'b01;
localparam IDU_SEL_PC = 1'b0;
localparam IDU_SEL_SP = 1'b1;

// ALU related constants
localparam ALU_OP_ADD = 4'b0000;
localparam ALU_OP_SUB = 4'b0001;
localparam ALU_OP_AND = 4'b0010;
localparam ALU_OP_OR  = 4'b0011;
localparam ALU_OP_XOR = 4'b0100;
localparam ALU_OP_NOT = 4'b0101;
localparam ALU_OP_SHL = 4'b0110;
localparam ALU_OP_SHR = 4'b0111;
localparam ALU_OP_INC = 4'b1000;
localparam ALU_OP_DEC = 4'b1001;
// can be used to move between registers
localparam ALU_OP_MVB = 4'b1010;
localparam ALU_OP_MVA = 4'b1011;

localparam ALU_OP_NOP = 4'b1111;

`endif
