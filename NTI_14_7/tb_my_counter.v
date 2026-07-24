// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 14/7
// Course      : NTI
// Description : Custom Testbench for Counter
// ============================================================================
module tb_my_counter;
  localparam W = 5;

  reg          t_clk;
  reg          t_rst;
  reg          t_ld;
  reg          t_en;
  reg  [W-1:0] t_in;
  wire [W-1:0] t_out;

  my_counter_func #(.W(W)) uut_cnt ( 
    .clk_in  (t_clk),
    .rst_in  (t_rst),
    .ld_in   (t_ld),
    .en_in   (t_en),
    .val_in  (t_in),
    .val_out (t_out) 
  );

  task verify_cnt;
    input [W-1:0] exp;
    begin
        if (t_out !== exp) begin
            $display("[FAIL] time=%0d rst=%b ld=%b en=%b in=%b out=%b (expected %b)",
                      $time, t_rst, t_ld, t_en, t_in, t_out, exp);
            $finish;
        end else begin
            $display("[PASS] time=%0d rst=%b ld=%b en=%b in=%b out=%b",
                      $time, t_rst, t_ld, t_en, t_in, t_out);
        end
    end
  endtask

  initial repeat (7) begin #5 t_clk=1; #5 t_clk=0; end

  initial @(negedge t_clk) begin
    t_rst=0; t_ld=1; t_en=1; t_in=5'h15; @(negedge t_clk) verify_cnt (5'h15);
    t_rst=0; t_ld=1; t_en=1; t_in=5'h0A; @(negedge t_clk) verify_cnt (5'h0A);
    t_rst=0; t_ld=1; t_en=1; t_in=5'h1F; @(negedge t_clk) verify_cnt (5'h1F);
    t_rst=1; t_ld=1; t_en=1; t_in=5'h1F; @(negedge t_clk) verify_cnt (5'h00);
    t_rst=0; t_ld=1; t_en=1; t_in=5'h1F; @(negedge t_clk) verify_cnt (5'h1F);
    t_rst=0; t_ld=0; t_en=1; t_in=5'h1F; @(negedge t_clk) verify_cnt (5'h00);
    $display(">> All Counter tests passed <<");
    $finish;
  end
endmodule
