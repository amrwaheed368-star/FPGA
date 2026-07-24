// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 13/7
// Course      : NTI
// Description : Custom Casex Module
// ============================================================================
module my_casex_module (
    input  wire [3:0] in_val1, in_val2, in_val3,
    input  wire [2:0] select_sig,
    output reg  [3:0] out_res
);

always @(*) begin
    casex (select_sig)
        3'b000 : out_res = in_val1; 
        3'b0xx, 3'bx0x : out_res = in_val2; 
        3'b11x : out_res = in_val3;
        default : out_res = 4'bx;
    endcase
end

endmodule
