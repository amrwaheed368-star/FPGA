// ============================================================================
// Engineer    : Amr Waheed Mohamed Abdallah
// Date        : 13/7
// Course      : NTI
// Description : Custom Testbench for Casex and Casez
// ============================================================================
module tb_casexz_modules;
    reg  [3:0] t_a, t_b, t_c;
    reg  [2:0] t_sel;
    wire [3:0] t_out_z;
    wire [3:0] t_out_x;

    my_casez_module inst_z (
        .in_val1(t_a), .in_val2(t_b), .in_val3(t_c),
        .select_sig(t_sel),
        .out_res(t_out_z)
    );

    my_casex_module inst_x (
        .in_val1(t_a), .in_val2(t_b), .in_val3(t_c),
        .select_sig(t_sel),
        .out_res(t_out_x)
    );

    initial begin
        $monitor("Time=%0t | sel=%b | a=%d, b=%d, c=%d | out_z=%b | out_x=%b", 
                 $time, t_sel, t_a, t_b, t_c, t_out_z, t_out_x);

        t_a = 1; t_b = 2; t_c = 3;  
        t_sel[2] = 1'b0;
        #20;
        t_sel = 3'b000;
        #10;
        t_sel = 3'b011; 
        #10;
        t_sel = 3'b101; 
        #10;
        t_sel = 3'bx1x;
        #10;
        t_sel = 3'b10x;
        #10;
        t_sel = 3'bz0z;
        #10;
        t_sel = 3'b111;
        #10;
        t_sel = 3'b11x;
        #10;
        t_sel = 3'b001;
        #10;
        t_sel = 3'b010;
        #10;
        t_sel = 3'b100;
        #10;
        t_sel = 3'b110;
        #10;

        $finish;
    end

endmodule
