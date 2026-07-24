// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 15/7
// Course      : NTI
// Description : Custom Testbench for Memory
// ============================================================================
module tb_my_custom_mem;
  localparam integer ADDR_W = 5;
  localparam integer DATA_W = 8;

  reg               t_clk;
  reg               t_wr;
  reg               t_rd;
  reg  [ADDR_W-1:0] t_addr;
  wire [DATA_W-1:0] t_data;
  reg  [DATA_W-1:0] t_rdata;

  assign t_data = t_rdata;

  // Assumes the underlying memory module is named 'memory'
  memory #(
    .AWIDTH ( ADDR_W ),
    .DWIDTH ( DATA_W ) 
  ) mem_uut (
    .clk  ( t_clk  ),
    .wr   ( t_wr   ),
    .rd   ( t_rd   ),
    .addr ( t_addr ),
    .data ( t_data ) 
  );

  task verify_mem;
    input [DATA_W-1:0] exp_val;
    if (t_data !== exp_val) begin
      $display("[FAIL] At time %0d addr=%b data=%b (expected %b)", $time, t_addr, t_data, exp_val);
      $finish;
    end else begin                          
      $display("       data MATCHED _/");
    end 
  endtask

  task mem_write(
    input [ADDR_W-1:0] a_in,
    input [DATA_W-1:0] d_in
  );
    begin
      $display("Writing addr=%b data=%b", a_in, d_in);
      t_wr = 1; t_rd = 0; t_addr = a_in; t_rdata = d_in; 
      @(negedge t_clk);
    end  
  endtask 

  task mem_read(
    input [ADDR_W-1:0] a_in,
    input [DATA_W-1:0] d_exp
  );
    begin
      $display("Reading addr=%b data=%b", a_in, d_exp);
      t_wr = 0; t_rd = 1; t_addr = a_in; t_rdata = 'bz; 
      @(negedge t_clk) verify_mem(d_exp);
    end
  endtask

  initial t_clk = 0;
  always #5 t_clk = ~t_clk;

  initial @(negedge t_clk) begin : TEST_ROUTINE
    reg [ADDR_W-1:0] curr_addr;
    reg [DATA_W-1:0] curr_data;
    
    $display("Writing ascending data to descending addresses");
    curr_addr = -1; curr_data = 0;
    while (curr_addr) begin
      mem_write(curr_addr, curr_data);
      curr_addr = curr_addr - 1;
      curr_data = curr_data + 1;
    end
    
    $display("Reading ascending data from descending addresses");
    curr_addr = -1; curr_data = 0;
    while (curr_addr) begin
      mem_read(curr_addr, curr_data);
      curr_addr = curr_addr - 1;
      curr_data = curr_data + 1;
    end
    
    $display(">> All Memory tests passed <<");
    $finish;
  end
endmodule
