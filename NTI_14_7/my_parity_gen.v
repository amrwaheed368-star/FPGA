// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 14/7
// Course      : NTI
// Description : Custom Stream Parity Generator
// ============================================================================
module my_parity_gen ( 
    input  wire       sys_clk,
    input  wire       sys_rst,
    input  wire       s_in,
    output reg  [7:0] s_buffer,
    output reg        p_out   
);
  
  function calc_p(input [7:0] val); 
    begin
      calc_p = ^val;
    end
  endfunction 

  always @(posedge sys_clk) begin 
    if(sys_rst) begin
      s_buffer <= 8'b0;
      p_out    <= 1'b0;
    end else begin
      s_buffer <= {s_buffer[6:0], s_in};
      p_out    <= calc_p({s_buffer[6:0], s_in}); 
    end
  end
  
endmodule
