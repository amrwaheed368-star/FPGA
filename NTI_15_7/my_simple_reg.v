// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 15/7
// Course      : NTI
// Description : Simple Register for Generate Chain
// ============================================================================
module my_simple_reg ( 
    input  wire clk_sig,
    input  wire rst_sig,
    input  wire d_in,
    output reg  q_out 
);
    
    always @(posedge clk_sig) begin  
        if (rst_sig) begin
            q_out <= 1'b0;
        end
        else begin
            q_out <= d_in;
        end
    end
    
endmodule
