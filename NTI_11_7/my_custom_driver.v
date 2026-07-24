// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 11/7
// Course      : NTI
// Description : Custom Driver Module
// ============================================================================
module my_custom_driver #(parameter W = 8)(
    input  wire         enable,
    input  wire [W-1:0] val_in,
    output reg  [W-1:0] val_out
);
 
always @(*) begin
    if (enable) 
        val_out = val_in;
    else
        val_out = {W{1'bZ}};
end
endmodule
