// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 12/7
// Course      : NTI
// Description : Custom Shift Register
// ============================================================================
module my_custom_shiftreg #(parameter W = 20) (
    input  wire         clk_sig, 
    input  wire         rst_n_sig, 
    input  wire         shift_en_sig,
    input  wire         serial_in_sig,
    output reg  [W-1:0] p_out
);

always @(posedge clk_sig or negedge rst_n_sig) begin
    if (!rst_n_sig) begin
        p_out <= {W{1'b0}}; // Added reset logic
    end else if (shift_en_sig) begin
        p_out <= {p_out[W-2:0], serial_in_sig};
    end
end
endmodule
