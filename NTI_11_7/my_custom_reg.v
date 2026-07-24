// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 11/7
// Course      : NTI
// Description : Custom Register Module
// ============================================================================
module my_custom_reg #(parameter W = 8)(
    input  wire         clk_sig,
    input  wire         rst_sig,  // Added rst to match testbench
    input  wire         ld_sig,
    input  wire [W-1:0] d_in,
    output reg  [W-1:0] d_out
);

always @(posedge clk_sig or posedge rst_sig) begin
    if (rst_sig)
        d_out <= {W{1'b0}};
    else if (ld_sig)
        d_out <= d_in;
end
endmodule
