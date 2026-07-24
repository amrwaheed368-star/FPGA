// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 14/7
// Course      : NTI
// Description : Custom Testbench for Parity Generator
// ============================================================================
module tb_my_parity;
  reg  t_clk;
  reg  t_rst;
  reg  t_sin;
  wire t_pout;
  
  my_parity_gen uut_parity ( 
    .sys_clk  (t_clk),
    .sys_rst  (t_rst),
    .s_in     (t_sin),
    .p_out    (t_pout) 
  );
  
  task verify_p;
    input exp_p;
    begin
        if (t_pout !== exp_p) begin
            $display("[FAIL] time=%0d rst=%b p_out=%b", $time, t_rst, t_pout);
            $finish;
        end else begin
            $display("[PASS] time=%0d rst=%b p_out=%b", $time, t_rst, t_pout);
        end
    end
  endtask

  task send_byte(input [7:0] d_val);
    integer k;
    begin
        for (k = 7; k >= 0; k = k - 1) begin
            @(negedge t_clk);
            t_sin = d_val[k];              
        end
    end
  endtask

  task test_all(input [7:0] limit);
    integer idx;
    reg temp_p;
    begin
        for(idx = 1; idx <= limit; idx = idx + 1) begin
            send_byte(idx); 
            @(negedge t_clk);
            temp_p = ^idx;
            verify_p(temp_p);
        end
    end
  endtask

  initial t_clk = 0;
  always #5 t_clk = ~t_clk;

  initial begin
    t_rst = 1; 
    t_sin = 0;
    @(negedge t_clk);
    t_rst = 0; 
    
    test_all(255);
    
    $display(">> All Parity tests passed <<");
    $finish;
  end
endmodule
