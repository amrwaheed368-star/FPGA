// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 12/7
// Course      : NTI
// Description : Custom Register Testbench (Re-run)
// ============================================================================
module tb_my_custom_reg_2;
  localparam W = 8;

  reg          t_clk;
  reg          t_rst;
  reg          t_load;
  reg  [W-1:0] t_in;
  wire [W-1:0] t_out;

  // Assuming it tests the same register from the previous prompt
  my_custom_reg #(.W(W)) uut_reg ( 
    .clk_sig (t_clk),
    .rst_sig (t_rst),
    .ld_sig  (t_load),
    .d_in    (t_in),
    .d_out   (t_out) 
  );

  task verify_reg;
    input [W-1:0] exp;
    begin
        if (t_out !== exp) begin
            $display("[FAIL] time=%0d rst=%b load=%b in=%b out=%b", $time, t_rst, t_load, t_in, t_out);
            $finish;
        end else begin
            $display("[PASS] time=%0d rst=%b load=%b in=%b out=%b", $time, t_rst, t_load, t_in, t_out);
        end
    end
  endtask

  initial begin
      t_clk = 0;
      repeat (10) #5 t_clk = ~t_clk; 
  end

  initial @(negedge t_clk) begin
    t_rst=0; t_load=1; t_in=8'h55; @(negedge t_clk) verify_reg(8'h55);
    t_rst=0; t_load=1; t_in=8'hAA; @(negedge t_clk) verify_reg(8'hAA);
    t_rst=0; t_load=1; t_in=8'hFF; @(negedge t_clk) verify_reg(8'hFF);
    t_rst=1; t_load=1; t_in=8'hFF; @(negedge t_clk) verify_reg(8'h00);
    $display(">> All Register tests passed <<");
    $finish;
  end
endmodule
