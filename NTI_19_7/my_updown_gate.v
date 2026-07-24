// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 19/7
// Course      : NTI
// Description : Up/Down Counter (Gate Level logic equations)
// ============================================================================
module my_updown_gate (
  input  wire sys_clk,    
  input  wire sys_rst,
  input  wire dir_up,      
  output reg  [1:0] cnt_val  
);
  
  reg next_d1, next_d0, curr_q1, curr_q0;

  always @(*) begin 
    curr_q0 = cnt_val[0];
    curr_q1 = cnt_val[1];
    next_d0 = ~curr_q0;
    next_d1 = (dir_up & (curr_q1 ^ curr_q0)) | (~dir_up & ~(curr_q1 ^ curr_q0));
  end

  always @(posedge sys_clk or posedge sys_rst) begin
      if (sys_rst) begin
        cnt_val <= 2'b00;
      end else begin
        cnt_val <= {next_d1, next_d0};
      end
  end
endmodule
