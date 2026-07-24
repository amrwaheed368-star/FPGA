// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 12/7
// Course      : NTI
// Description : Custom Controller Module
// ============================================================================
module my_custom_controller (
    input  wire [2:0] op_code,
    input  wire [2:0] state_phase,
    input  wire       is_zero,
    input  wire       val_a,
    input  wire       val_b,
    output reg        alu_res,
    output reg        mux_sel,
    output reg        mem_rd,
    output reg        ld_inst_reg,
    output reg        pc_inc,
    output reg        sys_halt,
    output reg        pc_ld,
    output reg        bus_en,
    output reg        ac_ld,
    output reg        mem_wr
);

always @(*) begin
    // ALU Logic
    case (op_code)
        3'b000: alu_res = val_a;            // HLT
        3'b001: alu_res = val_a;            // SKZ
        3'b010: alu_res = val_a + val_b;    // ADD
        3'b011: alu_res = val_a & val_b;    // AND
        3'b100: alu_res = val_a ^ val_b;    // XOR
        3'b101: alu_res = val_b;            // LDA
        3'b110: alu_res = val_a;            // STO
        3'b111: alu_res = val_a;            // JMP
        default:alu_res = 1'b0;
    endcase

    // FSM Control Logic
    case (state_phase)
        3'b000: begin
            mux_sel = 1'b1; 
            {mem_rd, ld_inst_reg, sys_halt, pc_inc, ac_ld, pc_ld, mem_wr, bus_en} = 8'b0;
        end         
        3'b001: begin
            {mux_sel, mem_rd} = 2'b11;
            {ld_inst_reg, sys_halt, pc_inc, ac_ld, pc_ld, mem_wr, bus_en} = 7'b0;
        end
        3'b010: begin
            {mux_sel, mem_rd, ld_inst_reg} = 3'b111;
            {sys_halt, pc_inc, ac_ld, pc_ld, mem_wr, bus_en} = 6'b0;
        end
        3'b011: begin
            {mux_sel, mem_rd, ld_inst_reg} = 3'b111;
            {sys_halt, pc_inc, ac_ld, pc_ld, mem_wr, bus_en} = 6'b0;
        end
        3'b100: begin
            {mux_sel, mem_rd, ld_inst_reg, ac_ld, pc_ld, mem_wr, bus_en} = 7'b0;
            pc_inc = 1'b1;
            if (op_code == 3'b000) sys_halt = 1'b1;    
            else sys_halt = 1'b0;
        end
        3'b101: begin
            {mux_sel, ld_inst_reg, sys_halt, pc_inc, ac_ld, pc_ld, mem_wr, bus_en} = 8'b0;
            if (op_code == 3'b010 || op_code == 3'b011 || op_code == 3'b100 || op_code == 3'b101) 
                mem_rd = 1'b1;
            else mem_rd = 1'b0;
        end
        3'b110: begin
            {mux_sel, ld_inst_reg, sys_halt, ac_ld, mem_wr} = 5'b0;
            
            if (op_code == 3'b010 || op_code == 3'b011 || op_code == 3'b100 || op_code == 3'b101) 
                mem_rd = 1'b1;
            else mem_rd = 1'b0;
            
            if (op_code == 3'b001 && is_zero) pc_inc = 1'b1;
            else pc_inc = 1'b0;
            
            if (op_code == 3'b111) pc_ld = 1'b1;
            else pc_ld = 1'b0;
            
            if (op_code == 3'b110) bus_en = 1'b1;
            else bus_en = 1'b0;
        end
        3'b111: begin
            {mux_sel, ld_inst_reg, sys_halt, pc_inc} = 4'b0;
            
            if (op_code == 3'b010 || op_code == 3'b011 || op_code == 3'b100 || op_code == 3'b101) 
                mem_rd = 1'b1;
            else mem_rd = 1'b0;
            
            if (op_code == 3'b010 || op_code == 3'b011 || op_code == 3'b100 || op_code == 3'b101) 
                ac_ld = 1'b1;
            else ac_ld = 1'b0;
            
            if (op_code == 3'b111) pc_ld = 1'b1;
            else pc_ld = 1'b0;
            
            if (op_code == 3'b110) {bus_en, mem_wr} = 2'b11;
            else {bus_en, mem_wr} = 2'b00;
        end
        default: {mux_sel, mem_rd, ld_inst_reg, sys_halt, pc_inc, ac_ld, pc_ld, mem_wr, bus_en} = 9'b0;
    endcase
end
endmodule
