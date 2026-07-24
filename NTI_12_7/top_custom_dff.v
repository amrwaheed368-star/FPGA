// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 12/7
// Course      : NTI
// Description : Custom DFF and Top Module (Fixed syntax)
// ============================================================================
module my_custom_dff (
    input  wire clk_in,
    input  wire d_in,
    output reg  q_out    
);
  always @(posedge clk_in) begin
      q_out <= d_in;
  end
endmodule 

module top_custom_dff ( 
    input  wire clk,
    input  wire d,
    output wire q 
);
    wire w1, w2;
    
    // Fixed port mapping and wiring
    my_custom_dff dff1 (.clk_in(clk), .d_in(d),  .q_out(w1));
    my_custom_dff dff2 (.clk_in(clk), .d_in(w1), .q_out(w2));
    my_custom_dff dff3 (.clk_in(clk), .d_in(w2), .q_out(q));

endmodule
