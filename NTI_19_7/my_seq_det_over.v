// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 19/7
// Course      : NTI
// Description : Sequence Detector (Overlapping) 110101
// ============================================================================
module my_seq_det_over (
  input  wire s_in,
  input  wire sys_clk,
  input  wire sys_rst_n,
  output reg  det_out 
);

  localparam [2:0] ST_0 = 3'b000,
                   ST_1 = 3'b001,
                   ST_2 = 3'b010,
                   ST_3 = 3'b100,
                   ST_4 = 3'b101,
                   ST_5 = 3'b110;

  reg [2:0] curr_state, next_state;
  
  always @(posedge sys_clk or negedge sys_rst_n) begin
    if(!sys_rst_n)
      curr_state <= ST_0;
    else 
      curr_state <= next_state;
  end
  
  always @(*) begin
    next_state = curr_state;
    det_out = 1'b0;
    case(curr_state)
      ST_0: next_state = s_in ? ST_1 : ST_0;
      ST_1: next_state = s_in ? ST_1 : ST_2;
      ST_2: next_state = s_in ? ST_3 : ST_0;
      ST_3: next_state = s_in ? ST_1 : ST_4;
      ST_4: next_state = s_in ? ST_5 : ST_0;
      ST_5: begin
        if (s_in) begin
          det_out = 1'b1;
          next_state = ST_1;
        end else begin
          next_state = ST_4;
        end
      end
      default: next_state = ST_0;
    endcase
  end
endmodule
