// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 11/7
// Course      : NTI
// Description : Custom Multiplexor Module
// ============================================================================
module my_custom_mux #(parameter W = 6)(
  input  wire [W-1:0] d0,
  input  wire [W-1:0] d1,
  input  wire         s_line,
  output reg  [W-1:0] m_out
);
  always @(*) begin
      if (!s_line)
          m_out = d0;
      else 
          m_out = d1;
  end
endmodule
