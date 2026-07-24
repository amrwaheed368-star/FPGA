// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 12/7
// Course      : NTI
// Description : Custom Controller Testbench
// ============================================================================
module tb_my_custom_controller;

  localparam integer OP_HLT=0, OP_SKZ=1, OP_ADD=2, OP_AND=3, OP_XOR=4, OP_LDA=5, OP_STO=6, OP_JMP=7;

  reg  [2:0] t_opcode ;
  reg  [2:0] t_phase  ;
  reg        t_zero   ; 
  wire       t_sel    ; 
  wire       t_rd     ; 
  wire       t_ld_ir  ; 
  wire       t_inc_pc ; 
  wire       t_halt   ; 
  wire       t_ld_pc  ; 
  wire       t_data_e ; 
  wire       t_ld_ac  ; 
  wire       t_wr     ; 

  my_custom_controller uut_ctrl (
    .op_code     ( t_opcode ),
    .state_phase ( t_phase  ),
    .is_zero     ( t_zero   ),
    .mux_sel     ( t_sel    ),
    .mem_rd      ( t_rd     ),
    .ld_inst_reg ( t_ld_ir  ),
    .pc_inc      ( t_inc_pc ),
    .sys_halt    ( t_halt   ),
    .pc_ld       ( t_ld_pc  ),
    .bus_en      ( t_data_e ),
    .ac_ld       ( t_ld_ac  ),
    .mem_wr      ( t_wr     ) 
  );

  task verify_ctrl;
    input [8:0] exp_out;
    begin
      if ({t_sel,t_rd,t_ld_ir,t_inc_pc,t_halt,t_ld_pc,t_data_e,t_ld_ac,t_wr} !== exp_out) begin
        $display("\n[FAILED]");
        $display("time\top phase zero sel rd ld_ir inc_pc halt ld_pc data_e ld_ac wr");
        $display("====\t== ===== ==== === == ===== ====== ==== ===== ====== ===== ==");
        $display("%0d\t%d   %d     %b    %b   %b  %b     %b      %b    %b     %b      %b     %b",
                 $time, t_opcode, t_phase, t_zero, t_sel, t_rd, t_ld_ir, t_inc_pc, t_halt, t_ld_pc,
                 t_data_e, t_ld_ac, t_wr);
        $display("WANT\t                  %b   %b  %b     %b      %b    %b     %b      %b     %b",
                 exp_out[8],exp_out[7],exp_out[6],exp_out[5],exp_out[4],exp_out[3],exp_out[2],exp_out[1],exp_out[0]);
        $finish;
      end
    end
  endtask

  initial begin
    t_zero=0;

    $write("Testing HLT phase"); t_opcode=OP_HLT;
    $write(" 0"); t_phase=0; #1 verify_ctrl (9'b100000000); 
    $write(" 1"); t_phase=1; #1 verify_ctrl (9'b110000000); 
    $write(" 2"); t_phase=2; #1 verify_ctrl (9'b111000000); 
    $write(" 3"); t_phase=3; #1 verify_ctrl (9'b111000000); 
    $write(" 4"); t_phase=4; #1 verify_ctrl (9'b000110000); 
    $write(" 5"); t_phase=5; #1 verify_ctrl (9'b000000000); 
    $write(" 6"); t_phase=6; #1 verify_ctrl (9'b000000000); 
    $write(" 7"); t_phase=7; #1 verify_ctrl (9'b000000000); 
    $write("\n");

    $write("Testing SKZ phase"); t_opcode=OP_SKZ;
    $write(" 0"); t_phase=0; #1 verify_ctrl (9'b100000000); 
    $write(" 1"); t_phase=1; #1 verify_ctrl (9'b110000000); 
    $write(" 2"); t_phase=2; #1 verify_ctrl (9'b111000000); 
    $write(" 3"); t_phase=3; #1 verify_ctrl (9'b111000000); 
    $write(" 4"); t_phase=4; #1 verify_ctrl (9'b000100000); 
    $write(" 5"); t_phase=5; #1 verify_ctrl (9'b000000000); 
    $write(" 6"); t_phase=6; #1 verify_ctrl (9'b000000000); 
                  t_zero=1;  #1 verify_ctrl (9'b000100000); 
    $write(" 7"); t_phase=7; #1 verify_ctrl (9'b000000000); 
    $write("\n");

    $write("Testing ADD phase"); t_opcode=OP_ADD;
    $write(" 0"); t_phase=0; #1 verify_ctrl (9'b100000000); 
    $write(" 1"); t_phase=1; #1 verify_ctrl (9'b110000000); 
    $write(" 2"); t_phase=2; #1 verify_ctrl (9'b111000000); 
    $write(" 3"); t_phase=3; #1 verify_ctrl (9'b111000000); 
    $write(" 4"); t_phase=4; #1 verify_ctrl (9'b000100000); 
    $write(" 5"); t_phase=5; #1 verify_ctrl (9'b010000000); 
    $write(" 6"); t_phase=6; #1 verify_ctrl (9'b010000000); 
    $write(" 7"); t_phase=7; #1 verify_ctrl (9'b010000010); 
    $write("\n");

    $write("Testing AND phase"); t_opcode=OP_AND;
    $write(" 0"); t_phase=0; #1 verify_ctrl (9'b100000000); 
    $write(" 1"); t_phase=1; #1 verify_ctrl (9'b110000000); 
    $write(" 2"); t_phase=2; #1 verify_ctrl (9'b111000000); 
    $write(" 3"); t_phase=3; #1 verify_ctrl (9'b111000000); 
    $write(" 4"); t_phase=4; #1 verify_ctrl (9'b000100000); 
    $write(" 5"); t_phase=5; #1 verify_ctrl (9'b010000000); 
    $write(" 6"); t_phase=6; #1 verify_ctrl (9'b010000000); 
    $write(" 7"); t_phase=7; #1 verify_ctrl (9'b010000010); 
    $write("\n");

    $write("Testing XOR phase"); t_opcode=OP_XOR;
    $write(" 0"); t_phase=0; #1 verify_ctrl (9'b100000000); 
    $write(" 1"); t_phase=1; #1 verify_ctrl (9'b110000000); 
    $write(" 2"); t_phase=2; #1 verify_ctrl (9'b111000000); 
    $write(" 3"); t_phase=3; #1 verify_ctrl (9'b111000000); 
    $write(" 4"); t_phase=4; #1 verify_ctrl (9'b000100000); 
    $write(" 5"); t_phase=5; #1 verify_ctrl (9'b010000000); 
    $write(" 6"); t_phase=6; #1 verify_ctrl (9'b010000000); 
    $write(" 7"); t_phase=7; #1 verify_ctrl (9'b010000010); 
    $write("\n");

    $write("Testing LDA phase"); t_opcode=OP_LDA;
    $write(" 0"); t_phase=0; #1 verify_ctrl (9'b100000000); 
    $write(" 1"); t_phase=1; #1 verify_ctrl (9'b110000000); 
    $write(" 2"); t_phase=2; #1 verify_ctrl (9'b111000000); 
    $write(" 3"); t_phase=3; #1 verify_ctrl (9'b111000000); 
    $write(" 4"); t_phase=4; #1 verify_ctrl (9'b000100000); 
    $write(" 5"); t_phase=5; #1 verify_ctrl (9'b010000000); 
    $write(" 6"); t_phase=6; #1 verify_ctrl (9'b010000000); 
    $write(" 7"); t_phase=7; #1 verify_ctrl (9'b010000010); 
    $write("\n");

    $write("Testing STO phase"); t_opcode=OP_STO;
    $write(" 0"); t_phase=0; #1 verify_ctrl (9'b100000000); 
    $write(" 1"); t_phase=1; #1 verify_ctrl (9'b110000000); 
    $write(" 2"); t_phase=2; #1 verify_ctrl (9'b111000000); 
    $write(" 3"); t_phase=3; #1 verify_ctrl (9'b111000000); 
    $write(" 4"); t_phase=4; #1 verify_ctrl (9'b000100000); 
    $write(" 5"); t_phase=5; #1 verify_ctrl (9'b000000000); 
    $write(" 6"); t_phase=6; #1 verify_ctrl (9'b000000100); 
    $write(" 7"); t_phase=7; #1 verify_ctrl (9'b000000101); 
    $write("\n");

    $write("Testing JMP phase"); t_opcode=OP_JMP;
    $write(" 0"); t_phase=0; #1 verify_ctrl (9'b100000000); 
    $write(" 1"); t_phase=1; #1 verify_ctrl (9'b110000000); 
    $write(" 2"); t_phase=2; #1 verify_ctrl (9'b111000000); 
    $write(" 3"); t_phase=3; #1 verify_ctrl (9'b111000000); 
    $write(" 4"); t_phase=4; #1 verify_ctrl (9'b000100000); 
    $write(" 5"); t_phase=5; #1 verify_ctrl (9'b000000000); 
    $write(" 6"); t_phase=6; #1 verify_ctrl (9'b000001000); 
    $write(" 7"); t_phase=7; #1 verify_ctrl (9'b000001000); 

    $display("\n[PASSED] All tests completed.");
    $finish;
  end
endmodule
