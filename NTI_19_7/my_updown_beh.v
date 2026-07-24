// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 19/7
// Course      : NTI
// Description : Up/Down Counter (Behavioral)
// ============================================================================
module my_updown_beh (
  input  wire sys_clk,    
  input  wire sys_rst,
  input  wire dir_up,      
  output reg  [1:0] cnt_val  
);

  always @(posedge sys_clk or posedge sys_rst) begin
      if (sys_rst) begin
        cnt_val <= 2'b00;
      end else begin
        cnt_val <= dir_up ? (cnt_val + 1'b1) : (cnt_val - 1'b1);
      end
  end
endmodule
