`ifndef OPCODE_V
`define OPCODE_V


module opcode_decoder(
    input wire [7:0] opcode,
    input wire [2:0] on_m_cycle,
    input wire [15:0] reg_PC_out,

    output reg [3:0] alu_op,
    output reg [1:0] idu_op,
    output reg idu_target_select,
    output reg reg_PC_write_enable,
    output reg [2:0] m_cycle_required_by_instruction,
    output reg reg8_write_enable_1,
    output reg reg8_write_enable_2,
    output reg [3:0] reg8_select_1,
    output reg [3:0] reg8_select_2,
    output reg [15:0] memory_addr
);

    always @(*) begin
        casez (opcode)
            8'b00000000: begin // NOP
                m_cycle_required_by_instruction = 3'b001;
                idu_op = 2'b00; // Increment PC, for fetch
                idu_target_select = 1'b0;
                reg_PC_write_enable = 1'b1;
                reg8_write_enable_1 = 1'b1;
                reg8_write_enable_2 = 1'b0;
                reg8_select_1 = 4'b1000; // IR
                reg8_select_2 = 4'b0000; // B
                alu_op = 4'b1111; // No ALU operation
                memory_addr = reg_PC_out; // Should be +1 by the time next m_cycle is around because of idu incrementing PC
            end
            default: begin
                m_cycle_required_by_instruction = 3'b001;
                idu_op = 2'b00; // Increment PC, for fetch
                idu_target_select = 1'b0;
                reg_PC_write_enable = 1'b1;
                reg8_write_enable_1 = 1'b1;
                reg8_write_enable_2 = 1'b0;
                reg8_select_1 = 4'b1000; // IR
                reg8_select_2 = 4'b0000; // B
                alu_op = 4'b1111; // No ALU operation
                memory_addr = reg_PC_out; // Should be +1 by the time next m_cycle is around because of idu incrementing PC
            end
        endcase
    end



endmodule
`endif
