// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 19/7
// Course      : NTI
// Description : Testbench for Debouncer
// ============================================================================
`timescale 10ns / 10ps

module tb_my_debouncer;

    reg  t_clk;
    reg  t_rst;
    reg  t_sw;
    wire t_db;
    
    my_debouncer uut_db (
        .sys_clk(t_clk), 
        .sys_rst(t_rst), 
        .sw_in(t_sw), 
        .db_out(t_db)
    );
    
    always #5 t_clk = ~t_clk;

    initial begin
        t_clk = 0;
        t_rst = 1;
        t_sw = 0;
        #25;
        t_rst = 0;
        #15;

        #400;
        // Ripple 1
        t_sw = 1; #30;       
        t_sw = 0; #30;     
        t_sw = 1; #30;       
        t_sw = 0; #30;
        t_sw = 1; #30;       
        t_sw = 0; #30;     
        t_sw = 1; #30;       
        t_sw = 0; #30;
        t_sw = 1; #3500;
        
        // Ripple 2      
        t_sw = 0; #30;       
        t_sw = 1; #30;       
        t_sw = 0; #30;     
        t_sw = 1; #30;       
        t_sw = 0; #30;      
        t_sw = 1; #30;
        t_sw = 0; #500;      

        $display(">> Debouncer test complete <<");
        $finish;
    end
endmodule
