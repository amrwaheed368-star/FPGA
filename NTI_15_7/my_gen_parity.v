// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 15/7
// Course      : NTI
// Description : Stream Parity Generator with Generate Block
// ============================================================================
module my_gen_parity #(parameter WIDTH_P = 8)(
    input  wire sys_clk,
    input  wire sys_reset,
    input  wire s_in,
    output wire p_out
);

    reg  [WIDTH_P-1:0] s_reg;
    wire [WIDTH_P:0]   conn_net;
    
    assign conn_net[0] = s_in;
    
    genvar k;
    generate
        for (k = 0; k < WIDTH_P; k = k + 1) begin : reg_chain
            my_simple_reg dff_inst (
                .clk_sig(sys_clk),
                .rst_sig(sys_reset),
                .d_in(conn_net[k]),
                .q_out(conn_net[k+1])
            );
        end
    endgenerate

    function calc_p_window;
        input [WIDTH_P-1:0] w_data;
        begin
            calc_p_window = ^w_data; 
        end
    endfunction
  
    always @(posedge sys_clk) begin 
       s_reg <= conn_net[WIDTH_P:1];
    end

    assign p_out = calc_p_window(s_reg);

endmodule
