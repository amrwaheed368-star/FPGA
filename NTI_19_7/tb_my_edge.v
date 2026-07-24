// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 19/7
// Course      : NTI
// Description : Testbench for Edge Detectors
// ============================================================================
module tb_my_edge;
  reg  t_lvl;
  reg  t_clk;
  reg  t_rst_n;
  wire t_mo_tick, t_me_tick; 

  my_edge_moore uut_moore (
    .lvl_in    (t_lvl),
    .sys_clk   (t_clk),
    .sys_rst_n (t_rst_n),
    .tick_out  (t_mo_tick)
  );

  my_edge_mealy uut_mealy (
    .lvl_in    (t_lvl),
    .sys_clk   (t_clk),
    .sys_rst_n (t_rst_n),
    .tick_out  (t_me_tick)
  );

  initial t_clk = 0;
  always #5 t_clk = ~t_clk;

  initial begin
    t_rst_n = 1;
    t_lvl = 0;
    #12;
    t_lvl = 1;
    #18;
    t_lvl = 0;
    #2;
    t_lvl = 1; // Glitch 
    #2;
    t_lvl = 0;
    #8;
    t_lvl = 1;
    #5;
    t_lvl = 0;
    
    #10;
    $display(">> Edge Detector Tests Finished <<");
    $finish;
  end
endmodule
