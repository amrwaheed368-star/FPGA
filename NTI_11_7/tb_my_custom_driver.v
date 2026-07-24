// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 11/7
// Course      : NTI
// Description : Custom Driver Testbench
// ============================================================================
module tb_my_custom_driver;
  localparam W = 8;

  reg          t_en;
  reg  [W-1:0] t_in;
  wire [W-1:0] t_out;

  my_custom_driver #(.W(W)) uut_driver (
    .enable  (t_en),
    .val_in  (t_in),
    .val_out (t_out) 
  );

  task verify_drv;
    input [W-1:0] exp;
    begin
        if (t_out !== exp) begin
            $display("[FAIL] time=%0d en=%b in=%b out=%b (expected %b)", $time, t_en, t_in, t_out, exp);
            $finish;
        end else begin
            $display("[PASS] time=%0d en=%b in=%b out=%b", $time, t_en, t_in, t_out);
        end
    end
  endtask

  initial begin
    t_en=1'b0; t_in=8'hXX; #1 verify_drv(8'hZZ);
    t_en=1'b1; t_in=8'h55; #1 verify_drv(8'h55);
    t_en=1'b1; t_in=8'hAA; #1 verify_drv(8'hAA);
    $display(">> All Driver tests passed <<");
  end
endmodule
