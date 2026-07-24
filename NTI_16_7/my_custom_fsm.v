// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 16/7
// Course      : NTI
// Description : Custom 2-Segment FSM
// ============================================================================
module my_custom_fsm (
  input  wire sig_a,
  input  wire sig_b,
  input  wire sys_clk,
  input  wire sys_rst_n,
  output reg  out_y0,
  output reg  out_y1
);

  // State Encoding
  localparam [1:0] ST_IDLE = 2'b00,
                   ST_ONE  = 2'b01,
                   ST_TWO  = 2'b10;
  
  reg [1:0] curr_state, next_state;
  
  // State Register (Segment 1)
  always @(posedge sys_clk or negedge sys_rst_n) begin
      if (!sys_rst_n)
          curr_state <= ST_IDLE;
      else 
          curr_state <= next_state;
  end
  
  // Next State & Output Logic (Segment 2)
  always @(*) begin
      // Default assignments to prevent latches
      next_state = curr_state;
      out_y0 = 1'b0;
      out_y1 = 1'b0;

      case (curr_state)
        ST_IDLE: begin
            out_y1 = 1'b1;
            if (!sig_a) begin
                next_state = ST_IDLE;
                out_y0 = 1'b0;
            end else begin
                if (sig_b) begin
                    next_state = ST_TWO;
                    out_y0 = 1'b1;
                end else begin
                    next_state = ST_ONE;
                    out_y0 = 1'b0;
                end
            end
        end
        
        ST_ONE: begin
            out_y0 = 1'b0;
            out_y1 = 1'b1;
            if (!sig_a)
                next_state = ST_ONE;
            else 
                next_state = ST_IDLE;
        end
        
        ST_TWO: begin
            out_y1 = 1'b0;
            out_y0 = 1'b0;
            next_state = ST_IDLE;
        end
        
        default: next_state = ST_IDLE;
      endcase
  end
endmodule
