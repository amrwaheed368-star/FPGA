// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 13/7
// Course      : NTI
// Description : Custom Casez Module
// ============================================================================
module my_casez_module (
    input  wire [3:0] in_val1, in_val2, in_val3,
    input  wire [2:0] select_sig,
    output reg  [3:0] out_res
);

always @(*) begin
    casez (select_sig)
        3'b000 : out_res = in_val1;
        3'b0??, 3'b?0? : out_res = in_val2; 
        3'b11z : out_res = in_val3;
        default : out_res = 4'bx;
    endcase
end

endmodule
