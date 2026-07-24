// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 19/7
// Course      : NTI
// Description : Up/Down Counter (Structural with D-FFs)
// ============================================================================
module my_updown_struct (
  input  wire sys_clk,    
  input  wire sys_rst,
  input  wire dir_up,      
  output wire [1:0] cnt_val  
);
  reg next_d1, next_d0, curr_q1, curr_q0;

  always @(*) begin 
    curr_q0 = cnt_val[0];
    curr_q1 = cnt_val[1];
    next_d0 = ~curr_q0;
    next_d1 = (dir_up & (curr_q1 ^ curr_q0)) | (~dir_up & ~(curr_q1 ^ curr_q0));
  end

  // Fixed instance names and missing wire connections
  my_dff ff0 (.d_in(next_d0), .clk(sys_clk), .rst(sys_rst), .q_out(cnt_val[0]));
  my_dff ff1 (.d_in(next_d1), .clk(sys_clk), .rst(sys_rst), .q_out(cnt_val[1]));

endmodule

module my_dff (
    input  wire d_in,
    input  wire clk,
    input  wire rst,
    output reg  q_out
);
    always @(posedge clk or posedge rst) begin
        if (rst) q_out <= 1'b0;
        else     q_out <= d_in;
    end
endmodule
