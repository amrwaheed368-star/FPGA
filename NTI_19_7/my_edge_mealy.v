// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 19/7
// Course      : NTI
// Description : Rising Edge Detector (Mealy Machine)
// ============================================================================
module my_edge_mealy (
  input  wire lvl_in,
  input  wire sys_clk,
  input  wire sys_rst_n,
  output reg  tick_out 
);

  localparam  ST_ZERO = 1'b0, ST_ONE = 1'b1;
  reg  curr_state, next_state;
  
  always @(posedge sys_clk or negedge sys_rst_n) begin
    if(!sys_rst_n)
      curr_state <= ST_ZERO;
    else 
      curr_state <= next_state;
  end
  
  always @(*) begin
    tick_out = 1'b0;
    case(curr_state)
      ST_ZERO: begin
        if (lvl_in) begin
            next_state = ST_ONE;
            tick_out = 1'b1;
        end else begin
            next_state = ST_ZERO;
        end
      end
      ST_ONE: begin
        if (lvl_in) begin
            next_state = ST_ONE;
            tick_out = 1'b0;
        end else begin
            next_state = ST_ZERO;
            tick_out = 1'b0;
        end
      end 
      default : next_state = ST_ZERO;
    endcase
  end
endmodule
