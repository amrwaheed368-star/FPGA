// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 22/7
// Course      : NTI
// Description : Timing Paths Module
// ============================================================================
`timescale 1ns / 1ps

module my_timing_paths (
    input  wire sys_clk,
    input  wire d_in_sync,      
    input  wire d_in_async,      
    output wire d_out_sync,   
    output wire d_out_async     
);

    reg ff_stage1;
    reg ff_stage2;

    always @(posedge sys_clk) begin
        ff_stage1 <= d_in_sync; 
    end

    always @(posedge sys_clk) begin
        ff_stage2 <= ~ff_stage1; 
    end

    assign d_out_sync  = ff_stage2;
    assign d_out_async = d_in_async & 1'b1;

endmodule
