// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 19/7
// Course      : NTI
// Description : Rising Edge Detector (Moore Machine)
// ============================================================================
module my_edge_moore (
  input  wire lvl_in,
  input  wire sys_clk,
  input  wire sys_rst_n,
  output reg  tick_out 
);

  localparam [1:0] ST_ZERO = 2'b00, 
                   ST_EDG  = 2'b01, 
                   ST_ONE  = 2'b10; 
  reg [1:0] curr_state, next_state;
  
  always @(posedge sys_clk or negedge sys_rst_n) begin
    if(!sys_rst_n)
      curr_state <= ST_ZERO;
    else 
      curr_state <= next_state;
  end
  
  always @(*) begin
    tick_out = 1'b0;
    case(curr_state)
      ST_ZERO: next_state = lvl_in ? ST_EDG : ST_ZERO;
      ST_EDG: begin
        next_state = lvl_in ? ST_ONE : ST_ZERO;
        tick_out = 1'b1;
      end
      ST_ONE: begin
        next_state = lvl_in ? ST_ONE : ST_ZERO;
        tick_out = 1'b0;
      end
      default: next_state = ST_ZERO;
    endcase
  end
endmodule
