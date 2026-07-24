// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 11/7
// Course      : NTI
// Description : Custom ALU Testbench
// ============================================================================
module tb_my_custom_alu;
  localparam W = 8;
  localparam S0=0, S1=1, OP_ADD=2, OP_AND=3, OP_XOR=4, SB=5, S6=6, S7=7;

  reg  [2:0]   t_sel;
  reg  [W-1:0] t_a;
  reg  [W-1:0] t_b;
  wire         t_z;
  wire [W-1:0] t_res;

  my_custom_alu #(.W(W)) uut_alu (
    .op_sel     (t_sel),
    .op_a       (t_a),
    .op_b       (t_b),
    .flag_z     (t_z),
    .result_out (t_res) 
  );

  task verify_alu;
    input         exp_z;
    input [W-1:0] exp_r;
    begin
        if (t_z !== exp_z || t_res !== exp_r) begin
            $display("[FAIL] time=%0d sel=%b a=%b b=%b z=%b res=%b", $time, t_sel, t_a, t_b, t_z, t_res);
            $finish;
        end else begin
            $display("[PASS] time=%0d sel=%b a=%b b=%b z=%b res=%b", $time, t_sel, t_a, t_b, t_z, t_res);
        end
    end
  endtask

  initial begin
    t_sel=S0;     t_a=8'h42; t_b=8'h86; #1 verify_alu(1'b0, 8'h42);
    t_sel=S1;     t_a=8'h42; t_b=8'h86; #1 verify_alu(1'b0, 8'h42);
    t_sel=OP_ADD; t_a=8'h42; t_b=8'h86; #1 verify_alu(1'b0, 8'hC8);
    t_sel=OP_AND; t_a=8'h42; t_b=8'h86; #1 verify_alu(1'b0, 8'h02);
    t_sel=OP_XOR; t_a=8'h42; t_b=8'h86; #1 verify_alu(1'b0, 8'hC4);
    t_sel=SB;     t_a=8'h42; t_b=8'h86; #1 verify_alu(1'b0, 8'h86);
    t_sel=S6;     t_a=8'h42; t_b=8'h86; #1 verify_alu(1'b0, 8'h42);
    t_sel=S7;     t_a=8'h42; t_b=8'h86; #1 verify_alu(1'b0, 8'h42);
    t_sel=S7;     t_a=8'h00; t_b=8'h86; #1 verify_alu(1'b1, 8'h00);
    $display(">> All ALU tests passed <<");
  end
endmodule
