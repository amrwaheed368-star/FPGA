// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 14/7
// Course      : NTI
// Description : Custom Testbench for Memory
// ============================================================================
module tb_my_memory;
  localparam integer AW = 5;
  localparam integer DW = 8;

  reg           t_clk;
  reg           t_wr;
  reg           t_rd;
  reg  [AW-1:0] t_addr;
  wire [DW-1:0] t_data;
  reg  [DW-1:0] t_rdata;

  assign t_data = t_rdata;

  // Assuming module memory is instantiated as uut_mem
  memory #(.AWIDTH(AW), .DWIDTH(DW)) uut_mem (
    .clk  (t_clk),
    .wr   (t_wr),
    .rd   (t_rd),
    .addr (t_addr),
    .data (t_data) 
  );

  task check_mem;
    input [DW-1:0] exp_d;
    begin
        if (t_data !== exp_d) begin
            $display("[FAIL] time=%0d addr=%b data=%b (expected %b)", $time, t_addr, t_data, exp_d);
            $finish;
        end else begin                          
            $display("       data MATCHED _/");
        end 
    end
  endtask

  task write_mem(
      input [AW-1:0] a_in,
      input [DW-1:0] d_in
  );
    begin
      $display("Writing addr=%b data=%b", a_in, d_in);
      t_wr=1; t_rd=0; t_addr=a_in; t_rdata=d_in; 
      @(negedge t_clk);
    end  
  endtask 

  task read_mem(
      input [AW-1:0] a_in,
      input [DW-1:0] d_exp
  );
    begin
      $display("Reading addr=%b data=%b", a_in, d_exp);
      t_wr=0; t_rd=1; t_addr=a_in; t_rdata='bz; 
      @(negedge t_clk) check_mem(d_exp);
    end
  endtask

  initial t_clk = 0;
  always #5 t_clk = ~t_clk;

  initial @(negedge t_clk) begin : TEST_BLOCK
    reg [AW-1:0] current_addr;
    reg [DW-1:0] current_data;
    
    $display("Writing ascending data to descending addresses");
    current_addr = -1; 
    current_data = 0;
    while (current_addr) begin
      write_mem(current_addr, current_data);
      current_addr = current_addr - 1;
      current_data = current_data + 1;
    end
    
    $display("Reading ascending data from descending addresses");
    current_addr = -1; 
    current_data = 0;
    while (current_addr) begin
      read_mem(current_addr, current_data);
      current_addr = current_addr - 1;
      current_data = current_data + 1;
    end
    
    $display(">> All Memory tests passed <<");
    $finish;
  end
endmodule
