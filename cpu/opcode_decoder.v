`ifndef OPCODE_V
`define OPCODE_V
`include "constants.v"

module opcode_decoder(
    input wire [7:0] opcode,
    input wire [2:0] on_m_cycle,
    input wire [15:0] reg_PC_out,
    input wire [15:0] reg_HL_out,
    input wire [15:0] reg_DE_out,
    input wire [15:0] reg_BC_out,
    input wire [15:0] reg_AF_out,

    output reg [3:0] alu_op,
    output reg [1:0] idu_op,
    output reg idu_target_select,
    output reg reg_PC_write_enable,
    output reg [2:0] m_cycle_required_by_instruction,
    output reg reg8_write_enable_1,
    output reg reg8_write_enable_2,
    output reg [3:0] reg8_select_1,
    output reg [3:0] reg8_select_2,
    output reg [15:0] memory_addr,
    output reg reg8_src_mem_1,
    output reg reg8_src_mem_2
);

    task inc_pc;
        begin
            idu_op = IDU_OP_INC; // Increment PC
            idu_target_select = IDU_SEL_PC;
            reg_PC_write_enable = ENABLED;
        end
    endtask

    task inc_and_fetch_pc;
        begin
            inc_pc();
            memory_addr = reg_PC_out; // Should be +1 by the time next m_cycle is around because of idu incrementing PC
        end
    endtask

    task ld_r8_to_r8(input [3:0] dest, input [3:0] src);
        begin
            // 1 = dest, 2 = src
            reg8_select_1 = dest; // ALU a
            reg8_select_2 = src; // ALU b
            alu_op = ALU_OP_MVB; // result = b
            reg8_write_enable_1 = ENABLED; // a = result
            reg8_write_enable_2 = DISABLED;
        end
    endtask

    task ld_hl_from_mem_to_z;
        begin
            reg8_select_1 = REG_Z;
            reg8_src_mem_1 = ENABLED;
            reg8_write_enable_1 = ENABLED;
            memory_addr = reg_HL_out;
        end
    endtask

    always @(*) begin
        reg8_src_mem_1 = DISABLED;
        reg8_src_mem_2 = DISABLED;
        casez (opcode)
            // Divide the opcode into groups based on the first two bits
            8'b00??????: begin
            end
            8'b01??????: begin  // All Load 8 bit register to another
                if (opcode[5:3] == OPCODE_AT_HL) begin
                    m_cycle_required_by_instruction = 3'd2;
                    if (on_m_cycle == 3'd1) begin
                        
                    end else if (on_m_cycle == 3'd2) begin
                        
                    end
                end else if (opcode[2:0] == OPCODE_AT_HL) begin
                    m_cycle_required_by_instruction = 3'd2;
                    if (on_m_cycle == 3'd1) begin
                        ld_hl_from_mem_to_z();
                    end else if (on_m_cycle == 3'd2) begin
                        ld_r8_to_r8({1'b0, opcode[5:3]}, REG_Z);
                        inc_and_fetch_pc();
                    end
                end else begin
                    m_cycle_required_by_instruction = 3'b001;
                    ld_r8_to_r8({1'b0, opcode[5:3] }, {1'b0, opcode[2:0] });
                    inc_and_fetch_pc();
                end
            end
            8'b10??????: begin
            end
            8'b11??????: begin
            end


            default: begin  // NOP, get next instruction
                m_cycle_required_by_instruction = 3'b001;
                reg8_write_enable_1 = DISABLED;
                reg8_write_enable_2 = DISABLED;
                alu_op = ALU_OP_NOP;
                inc_and_fetch_pc();
            end
        endcase
    end



endmodule
`endif
