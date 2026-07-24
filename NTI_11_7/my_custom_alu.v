// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 11/7
// Course      : NTI
// Description : Custom ALU Module
// ============================================================================
module my_custom_alu #(parameter W = 8)(
    input  wire [W-1 : 0] op_a,
    input  wire [W-1 : 0] op_b,
    input  wire [2 : 0]   op_sel,
    output reg  [W-1 : 0] result_out,
    output reg            flag_z
);

always @(*) begin
    if (op_a == 0) begin
        flag_z = 1'b1;
        result_out = {W{1'b0}};
    end
    else begin
        flag_z = 1'b0;
        case(op_sel)
            3'b000: result_out = op_a;
            3'b001: result_out = op_a;
            3'b010: result_out = op_a + op_b;
            3'b011: result_out = op_a & op_b;
            3'b100: result_out = op_a ^ op_b;
            3'b101: result_out = op_b;
            3'b110: result_out = op_a;
            3'b111: result_out = op_a;
            default: result_out = {W{1'b0}};
        endcase
    end
end
endmodule
