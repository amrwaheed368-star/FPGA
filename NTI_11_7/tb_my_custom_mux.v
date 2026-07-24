// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 11/7
// Course      : NTI
// Description : Custom Multiplexor Testbench
// ============================================================================
module tb_my_custom_mux;
  localparam W = 5;

  reg          t_sel;
  reg  [W-1:0] t_in0;
  reg  [W-1:0] t_in1;
  wire [W-1:0] t_out;

  my_custom_mux #(.W(W)) uut_mux (
    .s_line (t_sel),
    .d0     (t_in0),
    .d1     (t_in1),
    .m_out  (t_out) 
  );

  task verify_mux;
    input [W-1:0] exp;
    begin
        if (t_out !== exp) begin
            $display("[FAIL] time=%0d sel=%b in0=%b in1=%b out=%b", $time, t_sel, t_in0, t_in1, t_out);
            $finish;
        end else begin
            $display("[PASS] time=%0d sel=%b in0=%b in1=%b out=%b", $time, t_sel, t_in0, t_in1, t_out);
        end
    end
  endtask

  initial begin
    t_sel=0; t_in0=5'h15; t_in1=5'h00; #1 verify_mux(5'h15);
    t_sel=0; t_in0=5'h0A; t_in1=5'h00; #1 verify_mux(5'h0A);
    t_sel=1; t_in0=5'h00; t_in1=5'h15; #1 verify_mux(5'h15);
    t_sel=1; t_in0=5'h00; t_in1=5'h0A; #1 verify_mux(5'h0A);
    $display(">> All MUX tests passed <<");
  end
endmodule
