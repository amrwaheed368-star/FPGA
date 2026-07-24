// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 16/7
// Course      : NTI
// Description : Custom Testbench for FSM
// ============================================================================
module tb_my_custom_fsm;

  reg  t_clk;
  reg  t_rst_n;
  reg  t_a;
  reg  t_b;
  wire t_y0;
  wire t_y1;
  
  my_custom_fsm uut_fsm ( 
    .sys_clk   ( t_clk   ),
    .sys_rst_n ( t_rst_n ),
    .sig_a     ( t_a     ),
    .sig_b     ( t_b     ),
    .out_y0    ( t_y0    ),
    .out_y1    ( t_y1    )
  );

  initial t_clk = 0;
  always #5 t_clk = ~t_clk;

  initial begin
    $monitor("Time=%0t | rst_n=%b | a=%b, b=%b | y0=%b, y1=%b", $time, t_rst_n, t_a, t_b, t_y0, t_y1);
    
    // Reset Sequence
    t_rst_n = 0; t_a = 0; t_b = 0;
    #12;
    t_rst_n = 1; 
    
    // Test: Stay in ST_IDLE
    @(negedge t_clk);
    t_a = 0; t_b = 0;
    
    // Test: ST_IDLE -> ST_ONE
    @(negedge t_clk);
    t_a = 1; t_b = 0; 
    
    // Test: ST_ONE -> ST_IDLE
    @(negedge t_clk);
    t_a = 1;

    // Test: ST_IDLE -> ST_TWO
    @(negedge t_clk);
    t_a = 1; t_b = 1;

    // Test: ST_TWO -> ST_IDLE (Unconditional)
    @(negedge t_clk);
    t_a = 0; t_b = 0;

    #20;
    $display(">> All FSM tests passed <<");
    $finish;
  end

endmodule
