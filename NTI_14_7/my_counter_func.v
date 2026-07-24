// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 14/7
// Course      : NTI
// Description : Custom Counter using Function
// ============================================================================
module my_counter_func #(parameter W = 5) ( 
    input  wire         clk_in,
    input  wire         rst_in,
    input  wire         ld_in,
    input  wire         en_in,
    input  wire [W-1:0] val_in,
    output reg  [W-1:0] val_out   
);
  
  function [W-1:0] calc_cnt (
      input [W-1:0] c_in, c_out_val,
      input l_sig, e_sig
  );
    begin
      if (l_sig) begin
          calc_cnt = c_in;
      end else begin
          if(e_sig) begin
            calc_cnt = c_out_val + 1'b1;
          end else begin
            calc_cnt = c_out_val;
          end
      end
    end
  endfunction 

  always @(posedge clk_in) begin 
      if(rst_in) begin
        val_out <= {W{1'b0}};
      end else begin
        val_out <= calc_cnt(val_in, val_out, ld_in, en_in);
      end
  end  
endmodule
