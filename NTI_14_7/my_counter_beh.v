// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 14/7
// Course      : NTI
// Description : Custom Behavioral Counter
// ============================================================================
module my_counter_beh #(parameter W = 5) (
    input  wire         clk_in,
    input  wire         en_in,
    input  wire         ld_in,
    input  wire         rst_in,
    input  wire [W-1:0] val_in,
    output reg  [W-1:0] val_out
);

always @(posedge clk_in or posedge rst_in) begin
    if (rst_in) begin
        val_out <= {W{1'b0}};
    end else if (ld_in) begin
        val_out <= val_in;
    end else if (en_in) begin
        val_out <= val_out + 1'b1;
    end else begin
        val_out <= val_out;
    end
end

endmodule
